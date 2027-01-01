import { describe, expect, it } from "vitest";
import { applyPercentOff, formatUsd, percentOfCents } from "../src/engine/money";

describe("money", () => {
  it("rounds half-up to the nearest cent", () => {
    expect(percentOfCents(1, 50)).toBe(1);
    expect(percentOfCents(100, 10)).toBe(10);
    expect(percentOfCents(89000, 12)).toBe(10680);
    expect(applyPercentOff(89000, 12)).toBe(78320);
  });

  it("formats USD from integer cents", () => {
    expect(formatUsd(89000)).toBe("$890.00");
    expect(formatUsd(1900)).toBe("$19.00");
  });
});
