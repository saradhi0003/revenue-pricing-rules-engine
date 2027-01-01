{
  "catalogVersion": "2026.1",
  "cases": [
    {
      "id": "G01",
      "name": "Standard desk at quantity one",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 89000,
            "discountCents": 0,
            "afterDiscountCents": 89000,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 89000
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 89000,
          "bookCents": 89000,
          "tierCents": 89000,
          "bundleCents": 89000,
          "discountCents": 89000,
          "floorCents": 89000,
          "finalCents": 89000
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G02",
      "name": "Furniture volume tier at quantity three",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 3
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 3,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 4,
            "tierUnitCents": 85440,
            "bundleDiscountCents": 0,
            "afterBundleCents": 256320,
            "discountCents": 0,
            "afterDiscountCents": 256320,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 256320
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 267000,
          "bookCents": 267000,
          "tierCents": 256320,
          "bundleCents": 256320,
          "discountCents": 256320,
          "floorCents": 256320,
          "finalCents": 256320
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G03",
      "name": "Furniture volume tier at quantity six",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CHAIR-02",
            "quantity": 6
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 6,
            "listUnitCents": 42000,
            "bookUnitCents": 42000,
            "tierPercent": 7,
            "tierUnitCents": 39060,
            "bundleDiscountCents": 0,
            "afterBundleCents": 234360,
            "discountCents": 0,
            "afterDiscountCents": 234360,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 234360
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 252000,
          "bookCents": 252000,
          "tierCents": 234360,
          "bundleCents": 234360,
          "discountCents": 234360,
          "floorCents": 234360,
          "finalCents": 234360
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G04",
      "name": "Furniture volume tier at quantity twelve",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-SHELF-08",
            "quantity": 12
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-SHELF-08",
            "name": "Wall Shelf Pair",
            "quantity": 12,
            "listUnitCents": 14000,
            "bookUnitCents": 14000,
            "tierPercent": 10,
            "tierUnitCents": 12600,
            "bundleDiscountCents": 0,
            "afterBundleCents": 151200,
            "discountCents": 0,
            "afterDiscountCents": 151200,
            "floorUnitCents": 8000,
            "floorApplied": false,
            "finalCents": 151200
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 168000,
          "bookCents": 168000,
          "tierCents": 151200,
          "bundleCents": 151200,
          "discountCents": 151200,
          "floorCents": 151200,
          "finalCents": 151200
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G05",
      "name": "Electronics volume tier at quantity five",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "quantity": 5
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "name": "27-inch Studio Monitor",
            "quantity": 5,
            "listUnitCents": 31000,
            "bookUnitCents": 31000,
            "tierPercent": 5,
            "tierUnitCents": 29450,
            "bundleDiscountCents": 0,
            "afterBundleCents": 147250,
            "discountCents": 0,
            "afterDiscountCents": 147250,
            "floorUnitCents": 18000,
            "floorApplied": false,
            "finalCents": 147250
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 155000,
          "bookCents": 155000,
          "tierCents": 147250,
          "bundleCents": 147250,
          "discountCents": 147250,
          "floorCents": 147250,
          "finalCents": 147250
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G06",
      "name": "Accessory volume tier at quantity ten",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CABLE-06",
            "quantity": 10
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CABLE-06",
            "name": "Braided Cable 2m",
            "quantity": 10,
            "listUnitCents": 2800,
            "bookUnitCents": 2800,
            "tierPercent": 6,
            "tierUnitCents": 2632,
            "bundleDiscountCents": 2527,
            "afterBundleCents": 23793,
            "discountCents": 0,
            "afterDiscountCents": 23793,
            "floorUnitCents": 1900,
            "floorApplied": false,
            "finalCents": 23793
          }
        ],
        "appliedBundles": [
          {
            "id": "CABLE_FOURPACK",
            "name": "Cable Four-Pack",
            "instances": 2,
            "discountCents": 2527
          }
        ],
        "waterfall": {
          "listCents": 28000,
          "bookCents": 28000,
          "tierCents": 26320,
          "bundleCents": 23793,
          "discountCents": 23793,
          "floorCents": 23793,
          "finalCents": 23793
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G07",
      "name": "Service line has no volume discount",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-SVC-10",
            "quantity": 8
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-SVC-10",
            "name": "Onsite Setup",
            "quantity": 8,
            "listUnitCents": 25000,
            "bookUnitCents": 25000,
            "tierPercent": 0,
            "tierUnitCents": 25000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 200000,
            "discountCents": 0,
            "afterDiscountCents": 200000,
            "floorUnitCents": 14000,
            "floorApplied": false,
            "finalCents": 200000
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 200000,
          "bookCents": 200000,
          "tierCents": 200000,
          "bundleCents": 200000,
          "discountCents": 200000,
          "floorCents": 200000,
          "finalCents": 200000
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G08",
      "name": "Partner price book on a desk",
      "input": {
        "priceBook": "PARTNER",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "PARTNER",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 78320,
            "tierPercent": 0,
            "tierUnitCents": 78320,
            "bundleDiscountCents": 0,
            "afterBundleCents": 78320,
            "discountCents": 0,
            "afterDiscountCents": 78320,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 78320
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 89000,
          "bookCents": 78320,
          "tierCents": 78320,
          "bundleCents": 78320,
          "discountCents": 78320,
          "floorCents": 78320,
          "finalCents": 78320
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G09",
      "name": "Enterprise price book on a monitor",
      "input": {
        "priceBook": "ENTERPRISE",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "ENTERPRISE",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "name": "27-inch Studio Monitor",
            "quantity": 1,
            "listUnitCents": 31000,
            "bookUnitCents": 25420,
            "tierPercent": 0,
            "tierUnitCents": 25420,
            "bundleDiscountCents": 0,
            "afterBundleCents": 25420,
            "discountCents": 0,
            "afterDiscountCents": 25420,
            "floorUnitCents": 18000,
            "floorApplied": false,
            "finalCents": 25420
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 31000,
          "bookCents": 25420,
          "tierCents": 25420,
          "bundleCents": 25420,
          "discountCents": 25420,
          "floorCents": 25420,
          "finalCents": 25420
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G10",
      "name": "Partner book plus furniture volume tier",
      "input": {
        "priceBook": "PARTNER",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 4
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "PARTNER",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 4,
            "listUnitCents": 89000,
            "bookUnitCents": 78320,
            "tierPercent": 4,
            "tierUnitCents": 75187,
            "bundleDiscountCents": 0,
            "afterBundleCents": 300748,
            "discountCents": 0,
            "afterDiscountCents": 300748,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 300748
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 356000,
          "bookCents": 313280,
          "tierCents": 300748,
          "bundleCents": 300748,
          "discountCents": 300748,
          "floorCents": 300748,
          "finalCents": 300748
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G11",
      "name": "Workspace Starter bundle exact match",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          },
          {
            "sku": "CL-CHAIR-02",
            "quantity": 1
          },
          {
            "sku": "CL-LAMP-03",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 7120,
            "afterBundleCents": 81880,
            "discountCents": 0,
            "afterDiscountCents": 81880,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 81880
          },
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 1,
            "listUnitCents": 42000,
            "bookUnitCents": 42000,
            "tierPercent": 0,
            "tierUnitCents": 42000,
            "bundleDiscountCents": 3360,
            "afterBundleCents": 38640,
            "discountCents": 0,
            "afterDiscountCents": 38640,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 38640
          },
          {
            "sku": "CL-LAMP-03",
            "name": "Arc Desk Lamp",
            "quantity": 1,
            "listUnitCents": 9500,
            "bookUnitCents": 9500,
            "tierPercent": 0,
            "tierUnitCents": 9500,
            "bundleDiscountCents": 760,
            "afterBundleCents": 8740,
            "discountCents": 0,
            "afterDiscountCents": 8740,
            "floorUnitCents": 5400,
            "floorApplied": false,
            "finalCents": 8740
          }
        ],
        "appliedBundles": [
          {
            "id": "WORKSPACE_STARTER",
            "name": "Workspace Starter",
            "instances": 1,
            "discountCents": 11240
          }
        ],
        "waterfall": {
          "listCents": 140500,
          "bookCents": 140500,
          "tierCents": 140500,
          "bundleCents": 129260,
          "discountCents": 129260,
          "floorCents": 129260,
          "finalCents": 129260
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G12",
      "name": "Workspace Starter with an extra lamp left unbundled",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          },
          {
            "sku": "CL-CHAIR-02",
            "quantity": 1
          },
          {
            "sku": "CL-LAMP-03",
            "quantity": 2
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 7120,
            "afterBundleCents": 81880,
            "discountCents": 0,
            "afterDiscountCents": 81880,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 81880
          },
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 1,
            "listUnitCents": 42000,
            "bookUnitCents": 42000,
            "tierPercent": 0,
            "tierUnitCents": 42000,
            "bundleDiscountCents": 3360,
            "afterBundleCents": 38640,
            "discountCents": 0,
            "afterDiscountCents": 38640,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 38640
          },
          {
            "sku": "CL-LAMP-03",
            "name": "Arc Desk Lamp",
            "quantity": 2,
            "listUnitCents": 9500,
            "bookUnitCents": 9500,
            "tierPercent": 0,
            "tierUnitCents": 9500,
            "bundleDiscountCents": 760,
            "afterBundleCents": 18240,
            "discountCents": 0,
            "afterDiscountCents": 18240,
            "floorUnitCents": 5400,
            "floorApplied": false,
            "finalCents": 18240
          }
        ],
        "appliedBundles": [
          {
            "id": "WORKSPACE_STARTER",
            "name": "Workspace Starter",
            "instances": 1,
            "discountCents": 11240
          }
        ],
        "waterfall": {
          "listCents": 150000,
          "bookCents": 150000,
          "tierCents": 150000,
          "bundleCents": 138760,
          "discountCents": 138760,
          "floorCents": 138760,
          "finalCents": 138760
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G13",
      "name": "Dual Display bundle",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "quantity": 2
          },
          {
            "sku": "CL-DOCK-05",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "name": "27-inch Studio Monitor",
            "quantity": 2,
            "listUnitCents": 31000,
            "bookUnitCents": 31000,
            "tierPercent": 0,
            "tierUnitCents": 31000,
            "bundleDiscountCents": 6200,
            "afterBundleCents": 55800,
            "discountCents": 0,
            "afterDiscountCents": 55800,
            "floorUnitCents": 18000,
            "floorApplied": false,
            "finalCents": 55800
          },
          {
            "sku": "CL-DOCK-05",
            "name": "USB-C Dock",
            "quantity": 1,
            "listUnitCents": 18000,
            "bookUnitCents": 18000,
            "tierPercent": 0,
            "tierUnitCents": 18000,
            "bundleDiscountCents": 1800,
            "afterBundleCents": 16200,
            "discountCents": 0,
            "afterDiscountCents": 16200,
            "floorUnitCents": 10000,
            "floorApplied": false,
            "finalCents": 16200
          }
        ],
        "appliedBundles": [
          {
            "id": "DUAL_DISPLAY",
            "name": "Dual Display",
            "instances": 1,
            "discountCents": 8000
          }
        ],
        "waterfall": {
          "listCents": 80000,
          "bookCents": 80000,
          "tierCents": 80000,
          "bundleCents": 72000,
          "discountCents": 72000,
          "floorCents": 72000,
          "finalCents": 72000
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G14",
      "name": "Two Dual Display instances",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "quantity": 4
          },
          {
            "sku": "CL-DOCK-05",
            "quantity": 2
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-MON-04",
            "name": "27-inch Studio Monitor",
            "quantity": 4,
            "listUnitCents": 31000,
            "bookUnitCents": 31000,
            "tierPercent": 0,
            "tierUnitCents": 31000,
            "bundleDiscountCents": 12400,
            "afterBundleCents": 111600,
            "discountCents": 0,
            "afterDiscountCents": 111600,
            "floorUnitCents": 18000,
            "floorApplied": false,
            "finalCents": 111600
          },
          {
            "sku": "CL-DOCK-05",
            "name": "USB-C Dock",
            "quantity": 2,
            "listUnitCents": 18000,
            "bookUnitCents": 18000,
            "tierPercent": 0,
            "tierUnitCents": 18000,
            "bundleDiscountCents": 3600,
            "afterBundleCents": 32400,
            "discountCents": 0,
            "afterDiscountCents": 32400,
            "floorUnitCents": 10000,
            "floorApplied": false,
            "finalCents": 32400
          }
        ],
        "appliedBundles": [
          {
            "id": "DUAL_DISPLAY",
            "name": "Dual Display",
            "instances": 2,
            "discountCents": 16000
          }
        ],
        "waterfall": {
          "listCents": 160000,
          "bookCents": 160000,
          "tierCents": 160000,
          "bundleCents": 144000,
          "discountCents": 144000,
          "floorCents": 144000,
          "finalCents": 144000
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G15",
      "name": "Cable Four-Pack uses leftover units at list",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CABLE-06",
            "quantity": 6
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CABLE-06",
            "name": "Braided Cable 2m",
            "quantity": 6,
            "listUnitCents": 2800,
            "bookUnitCents": 2800,
            "tierPercent": 0,
            "tierUnitCents": 2800,
            "bundleDiscountCents": 1344,
            "afterBundleCents": 15456,
            "discountCents": 0,
            "afterDiscountCents": 15456,
            "floorUnitCents": 1900,
            "floorApplied": false,
            "finalCents": 15456
          }
        ],
        "appliedBundles": [
          {
            "id": "CABLE_FOURPACK",
            "name": "Cable Four-Pack",
            "instances": 1,
            "discountCents": 1344
          }
        ],
        "waterfall": {
          "listCents": 16800,
          "bookCents": 16800,
          "tierCents": 16800,
          "bundleCents": 15456,
          "discountCents": 15456,
          "floorCents": 15456,
          "finalCents": 15456
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G16",
      "name": "Focus Nook when no desk is present",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CHAIR-02",
            "quantity": 1
          },
          {
            "sku": "CL-LAMP-03",
            "quantity": 1
          },
          {
            "sku": "CL-MAT-07",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 1,
            "listUnitCents": 42000,
            "bookUnitCents": 42000,
            "tierPercent": 0,
            "tierUnitCents": 42000,
            "bundleDiscountCents": 2520,
            "afterBundleCents": 39480,
            "discountCents": 0,
            "afterDiscountCents": 39480,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 39480
          },
          {
            "sku": "CL-LAMP-03",
            "name": "Arc Desk Lamp",
            "quantity": 1,
            "listUnitCents": 9500,
            "bookUnitCents": 9500,
            "tierPercent": 0,
            "tierUnitCents": 9500,
            "bundleDiscountCents": 570,
            "afterBundleCents": 8930,
            "discountCents": 0,
            "afterDiscountCents": 8930,
            "floorUnitCents": 5400,
            "floorApplied": false,
            "finalCents": 8930
          },
          {
            "sku": "CL-MAT-07",
            "name": "Felt Desk Mat",
            "quantity": 1,
            "listUnitCents": 4600,
            "bookUnitCents": 4600,
            "tierPercent": 0,
            "tierUnitCents": 4600,
            "bundleDiscountCents": 276,
            "afterBundleCents": 4324,
            "discountCents": 0,
            "afterDiscountCents": 4324,
            "floorUnitCents": 2500,
            "floorApplied": false,
            "finalCents": 4324
          }
        ],
        "appliedBundles": [
          {
            "id": "FOCUS_NOOK",
            "name": "Focus Nook",
            "instances": 1,
            "discountCents": 3366
          }
        ],
        "waterfall": {
          "listCents": 56100,
          "bookCents": 56100,
          "tierCents": 56100,
          "bundleCents": 52734,
          "discountCents": 52734,
          "floorCents": 52734,
          "finalCents": 52734
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G17",
      "name": "Workspace Starter takes chair and lamp before Focus Nook",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          },
          {
            "sku": "CL-CHAIR-02",
            "quantity": 1
          },
          {
            "sku": "CL-LAMP-03",
            "quantity": 1
          },
          {
            "sku": "CL-MAT-07",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 7120,
            "afterBundleCents": 81880,
            "discountCents": 0,
            "afterDiscountCents": 81880,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 81880
          },
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 1,
            "listUnitCents": 42000,
            "bookUnitCents": 42000,
            "tierPercent": 0,
            "tierUnitCents": 42000,
            "bundleDiscountCents": 3360,
            "afterBundleCents": 38640,
            "discountCents": 0,
            "afterDiscountCents": 38640,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 38640
          },
          {
            "sku": "CL-LAMP-03",
            "name": "Arc Desk Lamp",
            "quantity": 1,
            "listUnitCents": 9500,
            "bookUnitCents": 9500,
            "tierPercent": 0,
            "tierUnitCents": 9500,
            "bundleDiscountCents": 760,
            "afterBundleCents": 8740,
            "discountCents": 0,
            "afterDiscountCents": 8740,
            "floorUnitCents": 5400,
            "floorApplied": false,
            "finalCents": 8740
          },
          {
            "sku": "CL-MAT-07",
            "name": "Felt Desk Mat",
            "quantity": 1,
            "listUnitCents": 4600,
            "bookUnitCents": 4600,
            "tierPercent": 0,
            "tierUnitCents": 4600,
            "bundleDiscountCents": 0,
            "afterBundleCents": 4600,
            "discountCents": 0,
            "afterDiscountCents": 4600,
            "floorUnitCents": 2500,
            "floorApplied": false,
            "finalCents": 4600
          }
        ],
        "appliedBundles": [
          {
            "id": "WORKSPACE_STARTER",
            "name": "Workspace Starter",
            "instances": 1,
            "discountCents": 11240
          }
        ],
        "waterfall": {
          "listCents": 145100,
          "bookCents": 145100,
          "tierCents": 145100,
          "bundleCents": 133860,
          "discountCents": 133860,
          "floorCents": 133860,
          "finalCents": 133860
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G18",
      "name": "Incomplete bundle leaves prices unchanged",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          },
          {
            "sku": "CL-CHAIR-02",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 89000,
            "discountCents": 0,
            "afterDiscountCents": 89000,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 89000
          },
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 1,
            "listUnitCents": 42000,
            "bookUnitCents": 42000,
            "tierPercent": 0,
            "tierUnitCents": 42000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 42000,
            "discountCents": 0,
            "afterDiscountCents": 42000,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 42000
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 131000,
          "bookCents": 131000,
          "tierCents": 131000,
          "bundleCents": 131000,
          "discountCents": 131000,
          "floorCents": 131000,
          "finalCents": 131000
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G19",
      "name": "Five percent discount stays in the rep band",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 5,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 5,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 89000,
            "discountCents": 4450,
            "afterDiscountCents": 84550,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 84550
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 89000,
          "bookCents": 89000,
          "tierCents": 89000,
          "bundleCents": 89000,
          "discountCents": 84550,
          "floorCents": 84550,
          "finalCents": 84550
        },
        "approval": {
          "required": false,
          "role": "SALES_REP",
          "status": "APPROVED",
          "reason": "WITHIN_REP_BAND"
        }
      }
    },
    {
      "id": "G20",
      "name": "Ten percent discount is the rep ceiling",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 10,
        "lines": [
          {
            "sku": "CL-CHAIR-02",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 10,
        "lines": [
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 1,
            "listUnitCents": 42000,
            "bookUnitCents": 42000,
            "tierPercent": 0,
            "tierUnitCents": 42000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 42000,
            "discountCents": 4200,
            "afterDiscountCents": 37800,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 37800
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 42000,
          "bookCents": 42000,
          "tierCents": 42000,
          "bundleCents": 42000,
          "discountCents": 37800,
          "floorCents": 37800,
          "finalCents": 37800
        },
        "approval": {
          "required": false,
          "role": "SALES_REP",
          "status": "APPROVED",
          "reason": "WITHIN_REP_BAND"
        }
      }
    },
    {
      "id": "G21",
      "name": "Ten point zero one percent needs a sales manager",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 10.01,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 10.01,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 89000,
            "discountCents": 8909,
            "afterDiscountCents": 80091,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 80091
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 89000,
          "bookCents": 89000,
          "tierCents": 89000,
          "bundleCents": 89000,
          "discountCents": 80091,
          "floorCents": 80091,
          "finalCents": 80091
        },
        "approval": {
          "required": true,
          "role": "SALES_MANAGER",
          "status": "PENDING",
          "reason": "DISCOUNT_BAND"
        }
      }
    },
    {
      "id": "G22",
      "name": "Eighteen percent stays with the sales manager",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 18,
        "lines": [
          {
            "sku": "CL-LAMP-03",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 18,
        "lines": [
          {
            "sku": "CL-LAMP-03",
            "name": "Arc Desk Lamp",
            "quantity": 1,
            "listUnitCents": 9500,
            "bookUnitCents": 9500,
            "tierPercent": 0,
            "tierUnitCents": 9500,
            "bundleDiscountCents": 0,
            "afterBundleCents": 9500,
            "discountCents": 1710,
            "afterDiscountCents": 7790,
            "floorUnitCents": 5400,
            "floorApplied": false,
            "finalCents": 7790
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 9500,
          "bookCents": 9500,
          "tierCents": 9500,
          "bundleCents": 9500,
          "discountCents": 7790,
          "floorCents": 7790,
          "finalCents": 7790
        },
        "approval": {
          "required": true,
          "role": "SALES_MANAGER",
          "status": "PENDING",
          "reason": "DISCOUNT_BAND"
        }
      }
    },
    {
      "id": "G23",
      "name": "Eighteen point five percent routes to deal desk",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 18.5,
        "lines": [
          {
            "sku": "CL-DOCK-05",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 18.5,
        "lines": [
          {
            "sku": "CL-DOCK-05",
            "name": "USB-C Dock",
            "quantity": 1,
            "listUnitCents": 18000,
            "bookUnitCents": 18000,
            "tierPercent": 0,
            "tierUnitCents": 18000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 18000,
            "discountCents": 3330,
            "afterDiscountCents": 14670,
            "floorUnitCents": 10000,
            "floorApplied": false,
            "finalCents": 14670
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 18000,
          "bookCents": 18000,
          "tierCents": 18000,
          "bundleCents": 18000,
          "discountCents": 14670,
          "floorCents": 14670,
          "finalCents": 14670
        },
        "approval": {
          "required": true,
          "role": "DEAL_DESK",
          "status": "PENDING",
          "reason": "DISCOUNT_BAND"
        }
      }
    },
    {
      "id": "G24",
      "name": "Twenty-five percent is the deal desk ceiling",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 25,
        "lines": [
          {
            "sku": "CL-MAT-07",
            "quantity": 2
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 25,
        "lines": [
          {
            "sku": "CL-MAT-07",
            "name": "Felt Desk Mat",
            "quantity": 2,
            "listUnitCents": 4600,
            "bookUnitCents": 4600,
            "tierPercent": 0,
            "tierUnitCents": 4600,
            "bundleDiscountCents": 0,
            "afterBundleCents": 9200,
            "discountCents": 2300,
            "afterDiscountCents": 6900,
            "floorUnitCents": 2500,
            "floorApplied": false,
            "finalCents": 6900
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 9200,
          "bookCents": 9200,
          "tierCents": 9200,
          "bundleCents": 9200,
          "discountCents": 6900,
          "floorCents": 6900,
          "finalCents": 6900
        },
        "approval": {
          "required": true,
          "role": "DEAL_DESK",
          "status": "PENDING",
          "reason": "DISCOUNT_BAND"
        }
      }
    },
    {
      "id": "G25",
      "name": "Thirty percent routes to VP Sales",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 30,
        "lines": [
          {
            "sku": "CL-SHELF-08",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 30,
        "lines": [
          {
            "sku": "CL-SHELF-08",
            "name": "Wall Shelf Pair",
            "quantity": 1,
            "listUnitCents": 14000,
            "bookUnitCents": 14000,
            "tierPercent": 0,
            "tierUnitCents": 14000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 14000,
            "discountCents": 4200,
            "afterDiscountCents": 9800,
            "floorUnitCents": 8000,
            "floorApplied": false,
            "finalCents": 9800
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 14000,
          "bookCents": 14000,
          "tierCents": 14000,
          "bundleCents": 14000,
          "discountCents": 9800,
          "floorCents": 9800,
          "finalCents": 9800
        },
        "approval": {
          "required": true,
          "role": "VP_SALES",
          "status": "PENDING",
          "reason": "DISCOUNT_BAND"
        }
      }
    },
    {
      "id": "G26",
      "name": "Thirty-five percent is the VP ceiling",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 35,
        "lines": [
          {
            "sku": "CL-SVC-10",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 35,
        "lines": [
          {
            "sku": "CL-SVC-10",
            "name": "Onsite Setup",
            "quantity": 1,
            "listUnitCents": 25000,
            "bookUnitCents": 25000,
            "tierPercent": 0,
            "tierUnitCents": 25000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 25000,
            "discountCents": 8750,
            "afterDiscountCents": 16250,
            "floorUnitCents": 14000,
            "floorApplied": false,
            "finalCents": 16250
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 25000,
          "bookCents": 25000,
          "tierCents": 25000,
          "bundleCents": 25000,
          "discountCents": 16250,
          "floorCents": 16250,
          "finalCents": 16250
        },
        "approval": {
          "required": true,
          "role": "VP_SALES",
          "status": "PENDING",
          "reason": "DISCOUNT_BAND"
        }
      }
    },
    {
      "id": "G27",
      "name": "Discount above thirty-five percent is blocked",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 40,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 40,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 1,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 0,
            "tierUnitCents": 89000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 89000,
            "discountCents": 35600,
            "afterDiscountCents": 53400,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 53400
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 89000,
          "bookCents": 89000,
          "tierCents": 89000,
          "bundleCents": 89000,
          "discountCents": 53400,
          "floorCents": 53400,
          "finalCents": 53400
        },
        "approval": {
          "required": true,
          "role": "FINANCE",
          "status": "BLOCKED",
          "reason": "DISCOUNT_ABOVE_CEILING"
        }
      }
    },
    {
      "id": "G28",
      "name": "Cable discount clamps to floor and escalates to Finance",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 35,
        "lines": [
          {
            "sku": "CL-CABLE-06",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 35,
        "lines": [
          {
            "sku": "CL-CABLE-06",
            "name": "Braided Cable 2m",
            "quantity": 1,
            "listUnitCents": 2800,
            "bookUnitCents": 2800,
            "tierPercent": 0,
            "tierUnitCents": 2800,
            "bundleDiscountCents": 0,
            "afterBundleCents": 2800,
            "discountCents": 980,
            "afterDiscountCents": 1820,
            "floorUnitCents": 1900,
            "floorApplied": true,
            "finalCents": 1900
          }
        ],
        "appliedBundles": [],
        "waterfall": {
          "listCents": 2800,
          "bookCents": 2800,
          "tierCents": 2800,
          "bundleCents": 2800,
          "discountCents": 1820,
          "floorCents": 1900,
          "finalCents": 1900
        },
        "approval": {
          "required": true,
          "role": "FINANCE",
          "status": "PENDING",
          "reason": "FLOOR_CLAMP"
        }
      }
    },
    {
      "id": "G29",
      "name": "Enterprise Dual Display plus manager discount",
      "input": {
        "priceBook": "ENTERPRISE",
        "requestedDiscountPercent": 12,
        "lines": [
          {
            "sku": "CL-MON-04",
            "quantity": 2
          },
          {
            "sku": "CL-DOCK-05",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "ENTERPRISE",
        "requestedDiscountPercent": 12,
        "lines": [
          {
            "sku": "CL-MON-04",
            "name": "27-inch Studio Monitor",
            "quantity": 2,
            "listUnitCents": 31000,
            "bookUnitCents": 25420,
            "tierPercent": 0,
            "tierUnitCents": 25420,
            "bundleDiscountCents": 5084,
            "afterBundleCents": 45756,
            "discountCents": 5491,
            "afterDiscountCents": 40265,
            "floorUnitCents": 18000,
            "floorApplied": false,
            "finalCents": 40265
          },
          {
            "sku": "CL-DOCK-05",
            "name": "USB-C Dock",
            "quantity": 1,
            "listUnitCents": 18000,
            "bookUnitCents": 14760,
            "tierPercent": 0,
            "tierUnitCents": 14760,
            "bundleDiscountCents": 1476,
            "afterBundleCents": 13284,
            "discountCents": 1594,
            "afterDiscountCents": 11690,
            "floorUnitCents": 10000,
            "floorApplied": false,
            "finalCents": 11690
          }
        ],
        "appliedBundles": [
          {
            "id": "DUAL_DISPLAY",
            "name": "Dual Display",
            "instances": 1,
            "discountCents": 6560
          }
        ],
        "waterfall": {
          "listCents": 80000,
          "bookCents": 65600,
          "tierCents": 65600,
          "bundleCents": 59040,
          "discountCents": 51955,
          "floorCents": 51955,
          "finalCents": 51955
        },
        "approval": {
          "required": true,
          "role": "SALES_MANAGER",
          "status": "PENDING",
          "reason": "DISCOUNT_BAND"
        }
      }
    },
    {
      "id": "G30",
      "name": "Mixed cart with independent volume tiers",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 3
          },
          {
            "sku": "CL-CABLE-06",
            "quantity": 10
          },
          {
            "sku": "CL-SVC-10",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 3,
            "listUnitCents": 89000,
            "bookUnitCents": 89000,
            "tierPercent": 4,
            "tierUnitCents": 85440,
            "bundleDiscountCents": 0,
            "afterBundleCents": 256320,
            "discountCents": 0,
            "afterDiscountCents": 256320,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 256320
          },
          {
            "sku": "CL-CABLE-06",
            "name": "Braided Cable 2m",
            "quantity": 10,
            "listUnitCents": 2800,
            "bookUnitCents": 2800,
            "tierPercent": 6,
            "tierUnitCents": 2632,
            "bundleDiscountCents": 2527,
            "afterBundleCents": 23793,
            "discountCents": 0,
            "afterDiscountCents": 23793,
            "floorUnitCents": 1900,
            "floorApplied": false,
            "finalCents": 23793
          },
          {
            "sku": "CL-SVC-10",
            "name": "Onsite Setup",
            "quantity": 1,
            "listUnitCents": 25000,
            "bookUnitCents": 25000,
            "tierPercent": 0,
            "tierUnitCents": 25000,
            "bundleDiscountCents": 0,
            "afterBundleCents": 25000,
            "discountCents": 0,
            "afterDiscountCents": 25000,
            "floorUnitCents": 14000,
            "floorApplied": false,
            "finalCents": 25000
          }
        ],
        "appliedBundles": [
          {
            "id": "CABLE_FOURPACK",
            "name": "Cable Four-Pack",
            "instances": 2,
            "discountCents": 2527
          }
        ],
        "waterfall": {
          "listCents": 320000,
          "bookCents": 320000,
          "tierCents": 307640,
          "bundleCents": 305113,
          "discountCents": 305113,
          "floorCents": 305113,
          "finalCents": 305113
        },
        "approval": {
          "required": false,
          "role": "NONE",
          "status": "APPROVED",
          "reason": "NO_DISCRETIONARY_DISCOUNT"
        }
      }
    },
    {
      "id": "G31",
      "name": "Empty cart is rejected",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": []
      },
      "expected": {
        "ok": false,
        "errorCode": "EMPTY_CART",
        "message": "Add at least one catalog line."
      }
    },
    {
      "id": "G32",
      "name": "Unknown SKU is rejected",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-UNKNOWN",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": false,
        "errorCode": "UNKNOWN_SKU",
        "message": "Unknown SKU: CL-UNKNOWN"
      }
    },
    {
      "id": "G33",
      "name": "Unknown price book is rejected",
      "input": {
        "priceBook": "WHOLESALE",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": false,
        "errorCode": "UNKNOWN_PRICE_BOOK",
        "message": "Unknown price book: WHOLESALE"
      }
    },
    {
      "id": "G34",
      "name": "Zero quantity is rejected",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": 0,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 0
          }
        ]
      },
      "expected": {
        "ok": false,
        "errorCode": "INVALID_QUANTITY",
        "message": "Quantity for CL-DESK-01 must be an integer from 1 to 9999."
      }
    },
    {
      "id": "G35",
      "name": "Negative discount is rejected",
      "input": {
        "priceBook": "STANDARD",
        "requestedDiscountPercent": -1,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 1
          }
        ]
      },
      "expected": {
        "ok": false,
        "errorCode": "INVALID_DISCOUNT",
        "message": "Requested discount must be between 0 and 100."
      }
    },
    {
      "id": "G36",
      "name": "Partner starter bundle with rep discount",
      "input": {
        "priceBook": "PARTNER",
        "requestedDiscountPercent": 8,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "quantity": 2
          },
          {
            "sku": "CL-CHAIR-02",
            "quantity": 2
          },
          {
            "sku": "CL-LAMP-03",
            "quantity": 2
          },
          {
            "sku": "CL-CABLE-06",
            "quantity": 4
          }
        ]
      },
      "expected": {
        "ok": true,
        "catalogVersion": "2026.1",
        "currency": "USD",
        "priceBook": "PARTNER",
        "requestedDiscountPercent": 8,
        "lines": [
          {
            "sku": "CL-DESK-01",
            "name": "Oak Standing Desk",
            "quantity": 2,
            "listUnitCents": 89000,
            "bookUnitCents": 78320,
            "tierPercent": 0,
            "tierUnitCents": 78320,
            "bundleDiscountCents": 12531,
            "afterBundleCents": 144109,
            "discountCents": 11529,
            "afterDiscountCents": 132580,
            "floorUnitCents": 52000,
            "floorApplied": false,
            "finalCents": 132580
          },
          {
            "sku": "CL-CHAIR-02",
            "name": "Mesh Task Chair",
            "quantity": 2,
            "listUnitCents": 42000,
            "bookUnitCents": 36960,
            "tierPercent": 0,
            "tierUnitCents": 36960,
            "bundleDiscountCents": 5914,
            "afterBundleCents": 68006,
            "discountCents": 5440,
            "afterDiscountCents": 62566,
            "floorUnitCents": 24000,
            "floorApplied": false,
            "finalCents": 62566
          },
          {
            "sku": "CL-LAMP-03",
            "name": "Arc Desk Lamp",
            "quantity": 2,
            "listUnitCents": 9500,
            "bookUnitCents": 8360,
            "tierPercent": 0,
            "tierUnitCents": 8360,
            "bundleDiscountCents": 1338,
            "afterBundleCents": 15382,
            "discountCents": 1231,
            "afterDiscountCents": 14151,
            "floorUnitCents": 5400,
            "floorApplied": false,
            "finalCents": 14151
          },
          {
            "sku": "CL-CABLE-06",
            "name": "Braided Cable 2m",
            "quantity": 4,
            "listUnitCents": 2800,
            "bookUnitCents": 2464,
            "tierPercent": 0,
            "tierUnitCents": 2464,
            "bundleDiscountCents": 1183,
            "afterBundleCents": 8673,
            "discountCents": 694,
            "afterDiscountCents": 7979,
            "floorUnitCents": 1900,
            "floorApplied": false,
            "finalCents": 7979
          }
        ],
        "appliedBundles": [
          {
            "id": "WORKSPACE_STARTER",
            "name": "Workspace Starter",
            "instances": 2,
            "discountCents": 19783
          },
          {
            "id": "CABLE_FOURPACK",
            "name": "Cable Four-Pack",
            "instances": 1,
            "discountCents": 1183
          }
        ],
        "waterfall": {
          "listCents": 292200,
          "bookCents": 257136,
          "tierCents": 257136,
          "bundleCents": 236170,
          "discountCents": 217276,
          "floorCents": 217276,
          "finalCents": 217276
        },
        "approval": {
          "required": false,
          "role": "SALES_REP",
          "status": "APPROVED",
          "reason": "WITHIN_REP_BAND"
        }
      }
    }
  ]
}
