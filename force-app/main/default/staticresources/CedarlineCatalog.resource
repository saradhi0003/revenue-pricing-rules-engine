{
  "catalogVersion": "2026.1",
  "company": "Cedarline Commerce",
  "currency": "USD",
  "priceBooks": [
    { "id": "STANDARD", "name": "Standard", "adjustmentPercent": 0 },
    { "id": "PARTNER", "name": "Partner", "adjustmentPercent": 12 },
    { "id": "ENTERPRISE", "name": "Enterprise", "adjustmentPercent": 18 }
  ],
  "volumeTiers": [
    { "family": "FURNITURE", "minQty": 1, "maxQty": 2, "discountPercent": 0 },
    { "family": "FURNITURE", "minQty": 3, "maxQty": 5, "discountPercent": 4 },
    { "family": "FURNITURE", "minQty": 6, "maxQty": 11, "discountPercent": 7 },
    { "family": "FURNITURE", "minQty": 12, "maxQty": 9999, "discountPercent": 10 },
    { "family": "ELECTRONICS", "minQty": 1, "maxQty": 4, "discountPercent": 0 },
    { "family": "ELECTRONICS", "minQty": 5, "maxQty": 9, "discountPercent": 5 },
    { "family": "ELECTRONICS", "minQty": 10, "maxQty": 24, "discountPercent": 8 },
    { "family": "ELECTRONICS", "minQty": 25, "maxQty": 9999, "discountPercent": 12 },
    { "family": "ACCESSORY", "minQty": 1, "maxQty": 9, "discountPercent": 0 },
    { "family": "ACCESSORY", "minQty": 10, "maxQty": 24, "discountPercent": 6 },
    { "family": "ACCESSORY", "minQty": 25, "maxQty": 49, "discountPercent": 10 },
    { "family": "ACCESSORY", "minQty": 50, "maxQty": 9999, "discountPercent": 15 },
    { "family": "SERVICE", "minQty": 1, "maxQty": 9999, "discountPercent": 0 }
  ],
  "bundles": [
    {
      "id": "WORKSPACE_STARTER",
      "name": "Workspace Starter",
      "priority": 10,
      "discountPercent": 8,
      "components": [
        { "sku": "CL-DESK-01", "quantity": 1 },
        { "sku": "CL-CHAIR-02", "quantity": 1 },
        { "sku": "CL-LAMP-03", "quantity": 1 }
      ]
    },
    {
      "id": "FOCUS_NOOK",
      "name": "Focus Nook",
      "priority": 15,
      "discountPercent": 6,
      "components": [
        { "sku": "CL-CHAIR-02", "quantity": 1 },
        { "sku": "CL-LAMP-03", "quantity": 1 },
        { "sku": "CL-MAT-07", "quantity": 1 }
      ]
    },
    {
      "id": "DUAL_DISPLAY",
      "name": "Dual Display",
      "priority": 20,
      "discountPercent": 10,
      "components": [
        { "sku": "CL-MON-04", "quantity": 2 },
        { "sku": "CL-DOCK-05", "quantity": 1 }
      ]
    },
    {
      "id": "CABLE_FOURPACK",
      "name": "Cable Four-Pack",
      "priority": 30,
      "discountPercent": 12,
      "components": [
        { "sku": "CL-CABLE-06", "quantity": 4 }
      ]
    }
  ],
  "approvalBands": [
    { "maxDiscountPercent": 0, "role": "NONE", "required": false, "status": "APPROVED" },
    { "maxDiscountPercent": 10, "role": "SALES_REP", "required": false, "status": "APPROVED" },
    { "maxDiscountPercent": 18, "role": "SALES_MANAGER", "required": true, "status": "PENDING" },
    { "maxDiscountPercent": 25, "role": "DEAL_DESK", "required": true, "status": "PENDING" },
    { "maxDiscountPercent": 35, "role": "VP_SALES", "required": true, "status": "PENDING" },
    { "maxDiscountPercent": 100, "role": "FINANCE", "required": true, "status": "BLOCKED" }
  ],
  "products": [
    {
      "sku": "CL-DESK-01",
      "name": "Oak Standing Desk",
      "family": "FURNITURE",
      "listCents": 89000,
      "floorCents": 52000
    },
    {
      "sku": "CL-CHAIR-02",
      "name": "Mesh Task Chair",
      "family": "FURNITURE",
      "listCents": 42000,
      "floorCents": 24000
    },
    {
      "sku": "CL-SHELF-08",
      "name": "Wall Shelf Pair",
      "family": "FURNITURE",
      "listCents": 14000,
      "floorCents": 8000
    },
    {
      "sku": "CL-LAMP-03",
      "name": "Arc Desk Lamp",
      "family": "ELECTRONICS",
      "listCents": 9500,
      "floorCents": 5400
    },
    {
      "sku": "CL-MON-04",
      "name": "27-inch Studio Monitor",
      "family": "ELECTRONICS",
      "listCents": 31000,
      "floorCents": 18000
    },
    {
      "sku": "CL-DOCK-05",
      "name": "USB-C Dock",
      "family": "ELECTRONICS",
      "listCents": 18000,
      "floorCents": 10000
    },
    {
      "sku": "CL-CABLE-06",
      "name": "Braided Cable 2m",
      "family": "ACCESSORY",
      "listCents": 2800,
      "floorCents": 1900
    },
    {
      "sku": "CL-MAT-07",
      "name": "Felt Desk Mat",
      "family": "ACCESSORY",
      "listCents": 4600,
      "floorCents": 2500
    },
    {
      "sku": "CL-SVC-10",
      "name": "Onsite Setup",
      "family": "SERVICE",
      "listCents": 25000,
      "floorCents": 14000
    }
  ]
}
