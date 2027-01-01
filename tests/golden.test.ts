import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { describe, expect, it } from "vitest";
import { catalog } from "../src/engine/catalog";
import { priceQuote } from "../src/engine/price";
import type { QuoteInput, QuoteResult } from "../src/engine/types";

interface GoldenFile {
  catalogVersion: string;
  cases: Array<{
    id: string;
    name: string;
    input: QuoteInput;
    expected: QuoteResult;
  }>;
}

const golden = JSON.parse(
  readFileSync(resolve("fixtures/golden-cases.json"), "utf8"),
) as GoldenFile;

describe("golden cases", () => {
  it("contains at least 25 shared cases", () => {
    expect(golden.cases.length).toBeGreaterThanOrEqual(25);
    expect(golden.catalogVersion).toBe(catalog.catalogVersion);
  });

  for (const testCase of golden.cases) {
    it(`${testCase.id} ${testCase.name}`, () => {
      expect(priceQuote(catalog, testCase.input)).toEqual(testCase.expected);
    });
  }
});
