# Revenue Pricing Rules Engine

[![One-page overview](docs/one-pager.png)](docs/one-pager.png)

Cedarline Commerce needs one quote path that prices a fictional workplace catalog the same way in Apex and TypeScript, including approval routing.

[![CI](https://github.com/saradhi0003/revenue-pricing-rules-engine/actions/workflows/ci.yml/badge.svg)](https://github.com/saradhi0003/revenue-pricing-rules-engine/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Demo](https://img.shields.io/badge/demo-price%20desk-0f5c4c)](#demo)

## Problem

Sales quotes drift when list price, volume tiers, bundles, discretionary discounts, and floors are applied in different orders. This repository is a pricing rules engine for the fictional Cedarline Commerce catalog. A TypeScript reference implementation and a pure Apex implementation read the same JSON fixtures and must produce the same waterfall and approval result.

## Architecture

```mermaid
flowchart TD
  A[Quote input: price book, lines, discount] --> B[List price from catalog]
  B --> C[Price book adjustment]
  C --> D[Volume tier on the whole line]
  D --> E[Bundle instances by priority]
  E --> F[Requested discretionary discount]
  F --> G[Floor clamp]
  G --> H[Approval routing]
  I[fixtures/catalog.json] --> J[TypeScript engine]
  I --> K[Apex engine]
  L[fixtures/golden-cases.json] --> J
  L --> M[Static resource PricingGoldenCases]
  M --> K
  J --> N[Price Desk demo]
```

Key decisions:

1. Money is integer cents. Percent math uses half-up rounding so Apex and TypeScript stay aligned.
2. Volume discount applies to the entire line quantity once a band is reached.
3. Bundles consume complete instances in priority order. Leftover units keep the post-tier price.
4. Price book, volume, and bundle reductions are standard terms. Approval looks at the requested discount and any floor clamp.
5. Golden cases live in JSON. TypeScript tests read `fixtures/`. Apex tests read the same files as static resources.

### Rule order

1. Resolve catalog list price.
2. Apply the selected price book: Standard 0%, Partner 12% off, Enterprise 18% off.
3. Apply the family volume tier to the book unit price.
4. Apply matching bundles to unused units.
5. Apply the requested discount to each post-bundle line total.
6. Raise any line below its floor.
7. Route approval.

### Approval thresholds

| Requested discount | Approver | Required | Status |
| --- | --- | --- | --- |
| 0% | None | No | Approved |
| Up to 10% | Sales Rep | No | Approved |
| Up to 18% | Sales Manager | Yes | Pending |
| Up to 25% | Deal Desk | Yes | Pending |
| Up to 35% | VP Sales | Yes | Pending |
| Above 35% | Finance | Yes | Blocked |
| Any floor clamp | Finance | Yes | Pending, unless blocked |

```mermaid
flowchart LR
  D[Requested discount] --> Z{0%?}
  Z -->|yes| N[No approver]
  Z -->|no| R{<= 10%?}
  R -->|yes| SR[Sales Rep]
  R -->|no| M{<= 18%?}
  M -->|yes| SM[Sales Manager]
  M -->|no| DD{<= 25%?}
  DD -->|yes| Desk[Deal Desk]
  DD -->|no| VP{<= 35%?}
  VP -->|yes| VPS[VP Sales]
  VP -->|no| BL[Finance blocks]
  F[Floor clamp] --> FIN[Finance review]
```

## Quickstart

```bash
npm install
npm test
npm run dev
```

Apex tests need a Salesforce org with this DX project deployed:

```bash
sf project deploy start --source-dir force-app
sf apex run test --class-names PricingEngineTest --result-format human --wait 10
```

Refresh the static resources after fixture edits:

```bash
npm run golden:write
npm run sync:fixtures
```

## Tests

TypeScript:

```bash
npm test
```

The suite checks money rounding, engine edge cases, and every shared golden case. There are 36 golden cases in `fixtures/golden-cases.json`.

Apex class `PricingEngineTest` loads `CedarlineCatalog` and `PricingGoldenCases` and compares each case to `PricingEngine.priceQuote`.

## Demo

The Price Desk is a browser calculator built on the TypeScript engine. Visitors pick products, quantities, a price book, and a requested discount. The page shows the waterfall from list to floor and whether approval is needed, and by whom.

Vercel project creation returned 403 from this environment, so the live preview is published on Grok Build after confirmation. The live URL is recorded here once the app is live.

Local demo:

```bash
npm run dev
```

## Security and guardrails

- The catalog, company, and roles are fictional.
- The demo runs entirely in the browser. It stores no quotes and calls no pricing API.
- No org IDs, tokens, or personal contact data belong in this repository.
- Discount above 35% is blocked. A floor clamp escalates to Finance.

## License

MIT. See [LICENSE](LICENSE).

Optional Revenue Cloud mapping: [docs/revenue-cloud-mapping.md](docs/revenue-cloud-mapping.md).
