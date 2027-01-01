# Revenue Cloud pricing procedure mapping

This note maps the Cedarline Commerce rules engine onto Salesforce Revenue Cloud pricing procedure elements. The Apex and TypeScript engines in this repository are standalone and do not call a Revenue Cloud org.

## Procedure sequence

A Cedarline quote can be expressed as one pricing procedure version with this element order:

1. **Pricing Setting**  
   Bind line item, quantity, net unit price, and the price waterfall output.

2. **List Price**  
   Read the selected price book. Cedarline stores Standard, Partner, and Enterprise as separate books. Partner is 12% below catalog list. Enterprise is 18% below catalog list. In Revenue Cloud this is a Price Book Entry lookup keyed by product and price book.

3. **Volume Discount**  
   Apply the family quantity band to the whole line. Furniture, electronics, accessories, and services each have their own bands. This matches the Volume Discount element, which writes one net unit price for the line quantity, rather than Tier Discount, which prices each band separately.

4. **Bundle-Based Price** or a **manual bundle adjustment**  
   Workspace Starter, Focus Nook, Dual Display, and Cable Four-Pack consume complete instances in priority order. Leftover units stay at the post-tier price. A line can contribute to only one bundle.

5. **Manual Discount**  
   Apply the requested discretionary percent to the post-bundle line total.

6. **Formula / price floor**  
   If the line total is below `floor unit × quantity`, raise it to the floor. Revenue Cloud can express this with a formula element or a derived minimum price.

7. **Rounding**  
   All money is integer cents. Percent math uses half-up rounding.

## Approval routing

Revenue Cloud prices the quote. Approval is a separate routing step after the waterfall:

| Requested discount | Approver | Quote status |
| --- | --- | --- |
| 0% | None | Approved |
| Greater than 0% and up to 10% | Sales Rep | Approved |
| Greater than 10% and up to 18% | Sales Manager | Pending |
| Greater than 18% and up to 25% | Deal Desk | Pending |
| Greater than 25% and up to 35% | VP Sales | Pending |
| Greater than 35% | Finance | Blocked |
| Any floor clamp | Finance | Pending, unless already blocked |

Price book, volume, and bundle reductions are standard commercial terms. Only the requested discretionary discount and a floor clamp change the approval path.

## What this repository does not deploy

The Salesforce DX project contains the Apex engine, tests, and static resources. It does not include Pricing Procedure metadata, decision tables, or a connected Revenue Cloud org.
