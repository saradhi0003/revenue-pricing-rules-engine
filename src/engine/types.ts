export type PriceBookId = "STANDARD" | "PARTNER" | "ENTERPRISE";

export type ProductFamily = "FURNITURE" | "ELECTRONICS" | "ACCESSORY" | "SERVICE";

export type ApprovalRole =
  | "NONE"
  | "SALES_REP"
  | "SALES_MANAGER"
  | "DEAL_DESK"
  | "VP_SALES"
  | "FINANCE";

export type ApprovalStatus = "APPROVED" | "PENDING" | "BLOCKED";

export interface PriceBook {
  id: string;
  name: string;
  adjustmentPercent: number;
}

export interface VolumeTier {
  family: string;
  minQty: number;
  maxQty: number;
  discountPercent: number;
}

export interface BundleComponent {
  sku: string;
  quantity: number;
}

export interface BundleDefinition {
  id: string;
  name: string;
  priority: number;
  discountPercent: number;
  components: BundleComponent[];
}

export interface ApprovalBand {
  maxDiscountPercent: number;
  role: ApprovalRole;
  required: boolean;
  status: ApprovalStatus;
}

export interface Product {
  sku: string;
  name: string;
  family: string;
  listCents: number;
  floorCents: number;
}

export interface Catalog {
  catalogVersion: string;
  company: string;
  currency: string;
  priceBooks: PriceBook[];
  volumeTiers: VolumeTier[];
  bundles: BundleDefinition[];
  approvalBands: ApprovalBand[];
  products: Product[];
}

export interface QuoteLineInput {
  sku: string;
  quantity: number;
}

export interface QuoteInput {
  priceBook: string;
  lines: QuoteLineInput[];
  requestedDiscountPercent: number;
}

export interface QuoteLineResult {
  sku: string;
  name: string;
  quantity: number;
  listUnitCents: number;
  bookUnitCents: number;
  tierPercent: number;
  tierUnitCents: number;
  bundleDiscountCents: number;
  afterBundleCents: number;
  discountCents: number;
  afterDiscountCents: number;
  floorUnitCents: number;
  floorApplied: boolean;
  finalCents: number;
}

export interface AppliedBundle {
  id: string;
  name: string;
  instances: number;
  discountCents: number;
}

export interface Waterfall {
  listCents: number;
  bookCents: number;
  tierCents: number;
  bundleCents: number;
  discountCents: number;
  floorCents: number;
  finalCents: number;
}

export interface ApprovalResult {
  required: boolean;
  role: ApprovalRole;
  status: ApprovalStatus;
  reason: string;
}

export interface QuoteSuccess {
  ok: true;
  catalogVersion: string;
  currency: string;
  priceBook: string;
  requestedDiscountPercent: number;
  lines: QuoteLineResult[];
  appliedBundles: AppliedBundle[];
  waterfall: Waterfall;
  approval: ApprovalResult;
}

export interface QuoteFailure {
  ok: false;
  errorCode: string;
  message: string;
}

export type QuoteResult = QuoteSuccess | QuoteFailure;
