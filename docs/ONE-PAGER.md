# Pricing Rules Engine: the same price everywhere

One set of pricing rules written in TypeScript and Apex, checked against the same test cases so quotes never drift.

Built by Raghu Ramaraju · [github.com/saradhi0003](https://github.com/saradhi0003)

Fictional data · personal project

Visual one-pager: [one-pager.png](one-pager.png) · [one-pager.html](one-pager.html)

## What it is

A quote pricing engine for a fictional workplace catalog. List price, volume tiers, bundles, discounts and floors are applied in one fixed order, and approval routing follows the requested discount.

## The idea

Quotes drift when the same catalog is priced in different orders or in different languages. Cedarline Commerce needs one path that TypeScript and Apex both follow, with shared test cases that fail if the two engines disagree.

## How it works

1. **Quote** — A quote line comes in.
2. **Price** — Tiers, bundles and discounts apply in a fixed order.
3. **Protect** — A floor stops the price going too low.
4. **Route** — The discount decides who must approve.

## Key features

- **Two languages, one answer.** TypeScript and Apex share test cases.
- **Integer money.** Cents only, with consistent rounding.
- **Bundles and tiers.** Volume and bundle pricing built in.
- **Price floor.** Discounts cannot cross the floor.
- **Approval routing.** Bigger discounts go to higher approvers.
- **Step-by-step calculator.** Shows how each price was reached.

## Tech stack

- TypeScript
- Apex
- Salesforce
- Vitest
- Shared JSON fixtures

## Demo

Live Price Desk: [https://price-desk.apps.grok.bot](https://price-desk.apps.grok.bot)

The calculator uses the synthetic Cedarline Commerce catalog. Visitors pick products, quantities, a price book, and a requested discount. The page shows the waterfall from list to floor and whether approval is needed.

## Live vs next

**Live today**

- TypeScript engine and calculator
- Shared test cases
- Hosted Price Desk calculator at [https://price-desk.apps.grok.bot](https://price-desk.apps.grok.bot)

**Next**

- Apex tests in a Salesforce org
