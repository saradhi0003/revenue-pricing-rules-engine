import { readFileSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { priceQuote } from "../src/engine/price";
import type { Catalog, QuoteInput } from "../src/engine/types";

const root = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const catalog = JSON.parse(readFileSync(resolve(root, "fixtures/catalog.json"), "utf8")) as Catalog;
const inputs = JSON.parse(readFileSync(resolve(root, "fixtures/golden-inputs.json"), "utf8")) as {
  catalogVersion: string;
  cases: Array<{ id: string; name: string; input: QuoteInput }>;
};

const golden = {
  catalogVersion: inputs.catalogVersion,
  cases: inputs.cases.map((testCase) => ({
    id: testCase.id,
    name: testCase.name,
    input: testCase.input,
    expected: priceQuote(catalog, testCase.input),
  })),
};

writeFileSync(resolve(root, "fixtures/golden-cases.json"), `${JSON.stringify(golden, null, 2)}\n`);
console.log(`Wrote ${golden.cases.length} golden cases.`);
