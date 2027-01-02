# Revenue Pricing Rules Engine

Price a fictional workplace catalog the same way in TypeScript and Apex, with one waterfall and one approval result.

[![CI](https://github.com/saradhi0003/revenue-pricing-rules-engine/actions/workflows/ci.yml/badge.svg)](https://github.com/saradhi0003/revenue-pricing-rules-engine/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Demo](https://img.shields.io/badge/demo-price%20desk-0f5c4c)](https://price-desk.apps.grok.bot)

**Live demo:** [https://price-desk.apps.grok.bot](https://price-desk.apps.grok.bot) — browser calculator on the synthetic Cedarline Commerce catalog.

![Price Desk walkthrough: default desk quote, Workspace Starter bundle, Partner Dual Display, floor clamp, and a blocked discount](docs/price-desk-demo.gif)

## Walkthrough

[![Walkthrough poster](docs/demo/walkthrough-poster.png)](https://github.com/saradhi0003/revenue-pricing-rules-engine/blob/main/docs/demo/walkthrough.mp4)

Recorded from the public demo (synthetic data). It shows the Price Desk waterfall updating as items, volume tiers, a bundle and the Partner price book are applied, and a discretionary discount where the engine names the approver and checks the floor.

## The idea / problem

Sales quotes drift when list price, volume tiers, bundles, discretionary discounts, and floors are applied in different orders. Cedarline Commerce is a fictional company that needs one quote path for a workplace catalog.

This repository is that path. A TypeScript reference engine and a pure Apex engine read the same JSON fixtures and must produce the same waterfall and approval result. The Price Desk is a browser calculator on the TypeScript engine.

## Architecture

```mermaid
flowchart TD
  A[Quote input: price book, lines, discount] --> V[Validate price book, SKUs, quantity, discount]
  V --> B[List price from catalog]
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

A requested discount above 35% is blocked even if a floor clamp also applies. A floor clamp on a quote that is otherwise within the ceiling routes to Finance as Pending.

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

## Features

- Shared TypeScript and Apex pricing for the Cedarline Commerce catalog
- Integer-cent money with half-up percent rounding
- Standard, Partner, and Enterprise price books
- Family volume tiers for furniture, electronics, accessories, and services
- Priority bundles: Workspace Starter, Focus Nook, Dual Display, and Cable Four-Pack
- Discretionary discount with a 35% ceiling
- Per-product floor that raises a line total when the discounted amount would go lower
- Approval routing from Sales Rep through Finance
- Price Desk calculator that shows the list-to-floor waterfall and the named approver
- 36 shared golden cases used by TypeScript tests and Apex tests

## Quickstart

```bash
npm install
npm test
npm run dev
```

`npm test` runs the TypeScript suite. `npm run dev` serves the Price Desk at `http://127.0.0.1:4173`.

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

## Tech stack

- TypeScript pricing engine in `src/engine/`
- Apex pricing engine in `force-app/main/default/classes/PricingEngine.cls`
- Salesforce DX project (`sfdx-project.json`, API 62.0)
- Vite Price Desk in `src/demo/`
- Vitest for TypeScript tests
- Shared JSON fixtures in `fixtures/`
- GitHub Actions for TypeScript tests, production build, and fixture sync

## Testing

TypeScript:

```bash
npm test
```

The suite checks money rounding, engine edge cases, and every shared golden case. There are 36 golden cases in `fixtures/golden-cases.json`.

```bash
npm run build
```

`npm run build` typechecks with `tsc --noEmit` and builds the Price Desk.

Apex class `PricingEngineTest` loads `CedarlineCatalog` and `PricingGoldenCases` and compares each case to `PricingEngine.priceQuote`. GitHub Actions does not run Apex tests, because that job needs a Salesforce org. The Apex CI job checks that the engine class and golden static resource are present.

## Security & privacy

- The catalog, company, products, and approval roles are fictional sample data.
- The Price Desk runs in the browser. It stores no quotes and calls no pricing API.
- This repository should contain no org IDs, tokens, personal contact data, or employer records.
- Discount above 35% is blocked. A floor clamp escalates to Finance unless the quote is already blocked.

See [SECURITY.md](SECURITY.md) for reporting.

## Roadmap

- Run `PricingEngineTest` against a Salesforce org
- Keep the TypeScript and Apex engines aligned when fixtures change
- Record a walkthrough of the live Price Desk

## One-pager

- Markdown: [docs/ONE-PAGER.md](docs/ONE-PAGER.md)
- Visual: [docs/one-pager.png](docs/one-pager.png)
- HTML source: [docs/one-pager.html](docs/one-pager.html)

Optional Revenue Cloud mapping: [docs/revenue-cloud-mapping.md](docs/revenue-cloud-mapping.md).

## License

MIT. See [LICENSE](LICENSE).
