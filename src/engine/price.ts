import { applyPercentOff, hasAtMostTwoDecimals, percentOfCents } from "./money";
import type {
  AppliedBundle,
  ApprovalBand,
  ApprovalResult,
  BundleDefinition,
  Catalog,
  Product,
  QuoteFailure,
  QuoteInput,
  QuoteLineResult,
  QuoteResult,
  QuoteSuccess,
  VolumeTier,
  Waterfall,
} from "./types";

const MAX_QTY = 9999;

function fail(errorCode: string, message: string): QuoteFailure {
  return { ok: false, errorCode, message };
}

function productMap(catalog: Catalog): Map<string, Product> {
  return new Map(catalog.products.map((product) => [product.sku, product]));
}

function findPriceBook(catalog: Catalog, priceBookId: string) {
  return catalog.priceBooks.find((book) => book.id === priceBookId);
}

function findTier(catalog: Catalog, family: string, quantity: number): VolumeTier | undefined {
  return catalog.volumeTiers.find(
    (tier) => tier.family === family && quantity >= tier.minQty && quantity <= tier.maxQty,
  );
}

function sortedBundles(catalog: Catalog): BundleDefinition[] {
  return [...catalog.bundles].sort((a, b) => {
    if (a.priority !== b.priority) {
      return a.priority - b.priority;
    }
    return a.id.localeCompare(b.id);
  });
}

function routeApproval(
  catalog: Catalog,
  requestedDiscountPercent: number,
  floorApplied: boolean,
): ApprovalResult {
  const bands = [...catalog.approvalBands].sort(
    (a, b) => a.maxDiscountPercent - b.maxDiscountPercent,
  );
  let band: ApprovalBand | undefined;
  for (const candidate of bands) {
    if (requestedDiscountPercent <= candidate.maxDiscountPercent) {
      band = candidate;
      break;
    }
  }
  if (!band) {
    band = bands[bands.length - 1];
  }
  if (!band) {
    return {
      required: true,
      role: "FINANCE",
      status: "BLOCKED",
      reason: "NO_APPROVAL_BAND",
    };
  }

  if (band.status === "BLOCKED") {
    return {
      required: true,
      role: "FINANCE",
      status: "BLOCKED",
      reason: "DISCOUNT_ABOVE_CEILING",
    };
  }

  if (floorApplied) {
    return {
      required: true,
      role: "FINANCE",
      status: "PENDING",
      reason: "FLOOR_CLAMP",
    };
  }

  if (requestedDiscountPercent === 0) {
    return {
      required: false,
      role: "NONE",
      status: "APPROVED",
      reason: "NO_DISCRETIONARY_DISCOUNT",
    };
  }

  if (!band.required) {
    return {
      required: false,
      role: band.role,
      status: "APPROVED",
      reason: "WITHIN_REP_BAND",
    };
  }

  return {
    required: true,
    role: band.role,
    status: band.status,
    reason: "DISCOUNT_BAND",
  };
}

function validateInput(catalog: Catalog, input: QuoteInput): QuoteFailure | null {
  if (!input || typeof input !== "object") {
    return fail("INVALID_INPUT", "Quote input is required.");
  }
  if (!findPriceBook(catalog, input.priceBook)) {
    return fail("UNKNOWN_PRICE_BOOK", `Unknown price book: ${input.priceBook}`);
  }
  if (!Array.isArray(input.lines) || input.lines.length === 0) {
    return fail("EMPTY_CART", "Add at least one catalog line.");
  }
  if (typeof input.requestedDiscountPercent !== "number" || Number.isNaN(input.requestedDiscountPercent)) {
    return fail("INVALID_DISCOUNT", "Requested discount must be a number.");
  }
  if (input.requestedDiscountPercent < 0 || input.requestedDiscountPercent > 100) {
    return fail("INVALID_DISCOUNT", "Requested discount must be between 0 and 100.");
  }
  if (!hasAtMostTwoDecimals(input.requestedDiscountPercent)) {
    return fail("INVALID_DISCOUNT", "Requested discount may have at most two decimal places.");
  }

  const seen = new Set<string>();
  const products = productMap(catalog);
  for (const line of input.lines) {
    if (!line || typeof line.sku !== "string" || line.sku.length === 0) {
      return fail("INVALID_LINE", "Each line needs a SKU.");
    }
    if (seen.has(line.sku)) {
      return fail("DUPLICATE_SKU", `SKU ${line.sku} appears more than once.`);
    }
    seen.add(line.sku);
    if (!products.has(line.sku)) {
      return fail("UNKNOWN_SKU", `Unknown SKU: ${line.sku}`);
    }
    if (!Number.isInteger(line.quantity) || line.quantity < 1 || line.quantity > MAX_QTY) {
      return fail("INVALID_QUANTITY", `Quantity for ${line.sku} must be an integer from 1 to ${MAX_QTY}.`);
    }
  }
  return null;
}

export function priceQuote(catalog: Catalog, input: QuoteInput): QuoteResult {
  const invalid = validateInput(catalog, input);
  if (invalid) {
    return invalid;
  }

  const products = productMap(catalog);
  const book = findPriceBook(catalog, input.priceBook)!;
  const working = input.lines.map((line) => {
    const product = products.get(line.sku)!;
    const bookUnitCents = applyPercentOff(product.listCents, book.adjustmentPercent);
    const tier = findTier(catalog, product.family, line.quantity);
    const tierPercent = tier?.discountPercent ?? 0;
    const tierUnitCents = applyPercentOff(bookUnitCents, tierPercent);
    return {
      sku: product.sku,
      name: product.name,
      quantity: line.quantity,
      listUnitCents: product.listCents,
      bookUnitCents,
      tierPercent,
      tierUnitCents,
      floorUnitCents: product.floorCents,
      bundleDiscountCents: 0,
    };
  });

  const remaining = new Map(working.map((line) => [line.sku, line.quantity]));
  const lineBySku = new Map(working.map((line) => [line.sku, line]));
  const appliedBundles: AppliedBundle[] = [];

  for (const bundle of sortedBundles(catalog)) {
    let instances = Number.POSITIVE_INFINITY;
    for (const component of bundle.components) {
      const available = remaining.get(component.sku) ?? 0;
      instances = Math.min(instances, Math.floor(available / component.quantity));
    }
    if (!Number.isFinite(instances) || instances <= 0) {
      continue;
    }

    let bundleDiscountCents = 0;
    for (const component of bundle.components) {
      const units = instances * component.quantity;
      remaining.set(component.sku, (remaining.get(component.sku) ?? 0) - units);
      const line = lineBySku.get(component.sku);
      if (!line) {
        continue;
      }
      const participatingExtended = units * line.tierUnitCents;
      const off = percentOfCents(participatingExtended, bundle.discountPercent);
      line.bundleDiscountCents += off;
      bundleDiscountCents += off;
    }

    appliedBundles.push({
      id: bundle.id,
      name: bundle.name,
      instances,
      discountCents: bundleDiscountCents,
    });
  }

  const lines: QuoteLineResult[] = working.map((line) => {
    const tierExtended = line.tierUnitCents * line.quantity;
    const afterBundleCents = tierExtended - line.bundleDiscountCents;
    const discountCents = percentOfCents(afterBundleCents, input.requestedDiscountPercent);
    const afterDiscountCents = afterBundleCents - discountCents;
    const floorExtended = line.floorUnitCents * line.quantity;
    const floorApplied = afterDiscountCents < floorExtended;
    const finalCents = floorApplied ? floorExtended : afterDiscountCents;
    return {
      sku: line.sku,
      name: line.name,
      quantity: line.quantity,
      listUnitCents: line.listUnitCents,
      bookUnitCents: line.bookUnitCents,
      tierPercent: line.tierPercent,
      tierUnitCents: line.tierUnitCents,
      bundleDiscountCents: line.bundleDiscountCents,
      afterBundleCents,
      discountCents,
      afterDiscountCents,
      floorUnitCents: line.floorUnitCents,
      floorApplied,
      finalCents,
    };
  });

  const waterfall: Waterfall = {
    listCents: lines.reduce((sum, line) => sum + line.listUnitCents * line.quantity, 0),
    bookCents: lines.reduce((sum, line) => sum + line.bookUnitCents * line.quantity, 0),
    tierCents: lines.reduce((sum, line) => sum + line.tierUnitCents * line.quantity, 0),
    bundleCents: lines.reduce((sum, line) => sum + line.afterBundleCents, 0),
    discountCents: lines.reduce((sum, line) => sum + line.afterDiscountCents, 0),
    floorCents: lines.reduce((sum, line) => sum + line.finalCents, 0),
    finalCents: lines.reduce((sum, line) => sum + line.finalCents, 0),
  };

  const approval = routeApproval(
    catalog,
    input.requestedDiscountPercent,
    lines.some((line) => line.floorApplied),
  );

  const success: QuoteSuccess = {
    ok: true,
    catalogVersion: catalog.catalogVersion,
    currency: catalog.currency,
    priceBook: input.priceBook,
    requestedDiscountPercent: input.requestedDiscountPercent,
    lines,
    appliedBundles,
    waterfall,
    approval,
  };
  return success;
}
