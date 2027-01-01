import { describe, expect, it } from "vitest";
import { catalog } from "../src/engine/catalog";
import { priceQuote } from "../src/engine/price";

describe("pricing engine", () => {
  it("applies volume discount to the whole line quantity", () => {
    const result = priceQuote(catalog, {
      priceBook: "STANDARD",
      requestedDiscountPercent: 0,
      lines: [{ sku: "CL-DESK-01", quantity: 3 }],
    });
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.lines[0]?.tierPercent).toBe(4);
    expect(result.waterfall.finalCents).toBe(256320);
  });

  it("does not bundle leftover units", () => {
    const result = priceQuote(catalog, {
      priceBook: "STANDARD",
      requestedDiscountPercent: 0,
      lines: [{ sku: "CL-CABLE-06", quantity: 6 }],
    });
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.appliedBundles).toEqual([
      { id: "CABLE_FOURPACK", name: "Cable Four-Pack", instances: 1, discountCents: 1344 },
    ]);
    expect(result.lines[0]?.bundleDiscountCents).toBe(1344);
  });

  it("escalates a floor clamp to Finance", () => {
    const result = priceQuote(catalog, {
      priceBook: "STANDARD",
      requestedDiscountPercent: 35,
      lines: [{ sku: "CL-CABLE-06", quantity: 1 }],
    });
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.lines[0]?.floorApplied).toBe(true);
    expect(result.approval.role).toBe("FINANCE");
    expect(result.waterfall.finalCents).toBe(1900);
  });
});
