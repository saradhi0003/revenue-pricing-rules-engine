# Contributing

Thanks for looking at the Cedarline Commerce pricing rules engine. This is a personal project with a synthetic catalog. Keep contributions aligned with the TypeScript engine, the Apex engine, and the shared golden cases.

## Setup

```bash
npm install
npm test
npm run dev
```

`npm run dev` serves the Price Desk at `http://127.0.0.1:4173`.

## Changing pricing rules

1. Update the TypeScript engine in `src/engine/`.
2. Update the Apex engine in `force-app/main/default/classes/PricingEngine.cls` so both languages stay aligned.
3. Edit `fixtures/catalog.json` or `fixtures/golden-inputs.json` if the catalog or cases change.
4. Refresh expected results and Salesforce static resources:

```bash
npm run golden:write
npm run sync:fixtures
```

5. Run `npm test` and `npm run build`.
6. If you have a Salesforce org, deploy `force-app` and run `PricingEngineTest`.

## Pull requests

- Keep the catalog fictional. Do not add real customer, org, or employer data.
- Keep TypeScript and Apex results aligned on the shared golden cases.
- Update README or docs when behavior, commands, or the demo path change.
- Fill in the pull request template.

## Code of conduct

Be specific, keep discussion on the code, and do not post secrets or personal data.
