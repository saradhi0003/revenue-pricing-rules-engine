import { copyFileSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const root = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const staticDir = resolve(root, "force-app/main/default/staticresources");
mkdirSync(staticDir, { recursive: true });

copyFileSync(resolve(root, "fixtures/catalog.json"), resolve(staticDir, "CedarlineCatalog.resource"));
copyFileSync(resolve(root, "fixtures/golden-cases.json"), resolve(staticDir, "PricingGoldenCases.resource"));

const catalogMeta = `<?xml version="1.0" encoding="UTF-8"?>
<StaticResource xmlns="http://soap.sforce.com/2006/04/metadata">
    <cacheControl>Private</cacheControl>
    <contentType>application/json</contentType>
</StaticResource>
`;

writeFileSync(resolve(staticDir, "CedarlineCatalog.resource-meta.xml"), catalogMeta);
writeFileSync(resolve(staticDir, "PricingGoldenCases.resource-meta.xml"), catalogMeta);

const catalog = readFileSync(resolve(root, "fixtures/catalog.json"), "utf8");
const golden = readFileSync(resolve(root, "fixtures/golden-cases.json"), "utf8");
if (!catalog.includes("Cedarline Commerce") || !golden.includes("\"G01\"")) {
  throw new Error("Fixture sync produced unexpected content.");
}
console.log("Synced catalog and golden cases into Salesforce static resources.");
