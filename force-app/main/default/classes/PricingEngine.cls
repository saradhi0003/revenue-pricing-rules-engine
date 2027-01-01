public with sharing class PricingEngine {
    private static final Integer MAX_QTY = 9999;

    public static Map<String, Object> priceQuote(String catalogJson, Map<String, Object> input) {
        Map<String, Object> catalog = (Map<String, Object>) JSON.deserializeUntyped(catalogJson);
        Map<String, Object> invalid = validateInput(catalog, input);
        if (invalid != null) {
            return invalid;
        }

        Map<String, Map<String, Object>> products = indexProducts(catalog);
        Map<String, Object> book = findPriceBook(catalog, (String) input.get('priceBook'));
        Decimal requestedDiscount = toDecimal(input.get('requestedDiscountPercent'));
        List<Object> rawLines = (List<Object>) input.get('lines');

        List<Map<String, Object>> working = new List<Map<String, Object>>();
        Map<String, Integer> remaining = new Map<String, Integer>();
        Map<String, Map<String, Object>> lineBySku = new Map<String, Map<String, Object>>();

        for (Object rawLine : rawLines) {
            Map<String, Object> lineInput = (Map<String, Object>) rawLine;
            String sku = (String) lineInput.get('sku');
            Integer quantity = toInteger(lineInput.get('quantity'));
            Map<String, Object> product = products.get(sku);
            Long listUnit = toLong(product.get('listCents'));
            Long bookUnit = applyPercentOff(listUnit, toDecimal(book.get('adjustmentPercent')));
            Decimal tierPercent = findTierPercent(catalog, (String) product.get('family'), quantity);
            Long tierUnit = applyPercentOff(bookUnit, tierPercent);

            Map<String, Object> line = new Map<String, Object>{
                'sku' => sku,
                'name' => (String) product.get('name'),
                'quantity' => quantity,
                'listUnitCents' => listUnit,
                'bookUnitCents' => bookUnit,
                'tierPercent' => tierPercent,
                'tierUnitCents' => tierUnit,
                'floorUnitCents' => toLong(product.get('floorCents')),
                'bundleDiscountCents' => 0L
            };
            working.add(line);
            remaining.put(sku, quantity);
            lineBySku.put(sku, line);
        }

        List<Map<String, Object>> appliedBundles = new List<Map<String, Object>>();
        for (Map<String, Object> bundle : sortedBundles(catalog)) {
            List<Object> components = (List<Object>) bundle.get('components');
            Integer instances = null;
            for (Object rawComponent : components) {
                Map<String, Object> component = (Map<String, Object>) rawComponent;
                String sku = (String) component.get('sku');
                Integer need = toInteger(component.get('quantity'));
                Integer available = remaining.containsKey(sku) ? remaining.get(sku) : 0;
                Integer fit = need == 0 ? 0 : available / need;
                instances = instances == null ? fit : Math.min(instances, fit);
            }
            if (instances == null || instances <= 0) {
                continue;
            }

            Long bundleDiscountCents = 0;
            for (Object rawComponent : components) {
                Map<String, Object> component = (Map<String, Object>) rawComponent;
                String sku = (String) component.get('sku');
                Integer units = instances * toInteger(component.get('quantity'));
                remaining.put(sku, remaining.get(sku) - units);
                Map<String, Object> line = lineBySku.get(sku);
                if (line == null) {
                    continue;
                }
                Long participating = units * toLong(line.get('tierUnitCents'));
                Long off = percentOfCents(participating, toDecimal(bundle.get('discountPercent')));
                line.put('bundleDiscountCents', toLong(line.get('bundleDiscountCents')) + off);
                bundleDiscountCents += off;
            }

            appliedBundles.add(new Map<String, Object>{
                'id' => (String) bundle.get('id'),
                'name' => (String) bundle.get('name'),
                'instances' => instances,
                'discountCents' => bundleDiscountCents
            });
        }

        List<Map<String, Object>> lines = new List<Map<String, Object>>();
        Long listCents = 0;
        Long bookCents = 0;
        Long tierCents = 0;
        Long bundleCents = 0;
        Long discountCentsTotal = 0;
        Long finalCents = 0;
        Boolean floorAppliedAny = false;

        for (Map<String, Object> line : working) {
            Integer quantity = toInteger(line.get('quantity'));
            Long tierExtended = toLong(line.get('tierUnitCents')) * quantity;
            Long afterBundle = tierExtended - toLong(line.get('bundleDiscountCents'));
            Long discountCents = percentOfCents(afterBundle, requestedDiscount);
            Long afterDiscount = afterBundle - discountCents;
            Long floorExtended = toLong(line.get('floorUnitCents')) * quantity;
            Boolean floorApplied = afterDiscount < floorExtended;
            Long lineFinal = floorApplied ? floorExtended : afterDiscount;
            floorAppliedAny = floorAppliedAny || floorApplied;

            Map<String, Object> resultLine = new Map<String, Object>{
                'sku' => line.get('sku'),
                'name' => line.get('name'),
                'quantity' => quantity,
                'listUnitCents' => line.get('listUnitCents'),
                'bookUnitCents' => line.get('bookUnitCents'),
                'tierPercent' => line.get('tierPercent'),
                'tierUnitCents' => line.get('tierUnitCents'),
                'bundleDiscountCents' => line.get('bundleDiscountCents'),
                'afterBundleCents' => afterBundle,
                'discountCents' => discountCents,
                'afterDiscountCents' => afterDiscount,
                'floorUnitCents' => line.get('floorUnitCents'),
                'floorApplied' => floorApplied,
                'finalCents' => lineFinal
            };
            lines.add(resultLine);

            listCents += toLong(line.get('listUnitCents')) * quantity;
            bookCents += toLong(line.get('bookUnitCents')) * quantity;
            tierCents += tierExtended;
            bundleCents += afterBundle;
            discountCentsTotal += afterDiscount;
            finalCents += lineFinal;
        }

        return new Map<String, Object>{
            'ok' => true,
            'catalogVersion' => (String) catalog.get('catalogVersion'),
            'currency' => (String) catalog.get('currency'),
            'priceBook' => (String) input.get('priceBook'),
            'requestedDiscountPercent' => requestedDiscount,
            'lines' => lines,
            'appliedBundles' => appliedBundles,
            'waterfall' => new Map<String, Object>{
                'listCents' => listCents,
                'bookCents' => bookCents,
                'tierCents' => tierCents,
                'bundleCents' => bundleCents,
                'discountCents' => discountCentsTotal,
                'floorCents' => finalCents,
                'finalCents' => finalCents
            },
            'approval' => routeApproval(catalog, requestedDiscount, floorAppliedAny)
        };
    }

    public static Long percentOfCents(Long cents, Decimal percent) {
        if (cents == 0 || percent == 0) {
            return 0;
        }
        Long hundredths = (percent * 100).setScale(0, RoundingMode.HALF_UP).longValue();
        Long numerator = cents * hundredths;
        return (numerator + 5000) / 10000;
    }

    public static Long applyPercentOff(Long cents, Decimal percent) {
        return cents - percentOfCents(cents, percent);
    }

    private static Map<String, Object> validateInput(Map<String, Object> catalog, Map<String, Object> input) {
        if (input == null) {
            return fail('INVALID_INPUT', 'Quote input is required.');
        }
        String priceBook = (String) input.get('priceBook');
        if (findPriceBook(catalog, priceBook) == null) {
            return fail('UNKNOWN_PRICE_BOOK', 'Unknown price book: ' + priceBook);
        }
        List<Object> lines = (List<Object>) input.get('lines');
        if (lines == null || lines.isEmpty()) {
            return fail('EMPTY_CART', 'Add at least one catalog line.');
        }
        if (input.get('requestedDiscountPercent') == null) {
            return fail('INVALID_DISCOUNT', 'Requested discount must be a number.');
        }
        Decimal discount = toDecimal(input.get('requestedDiscountPercent'));
        if (discount < 0 || discount > 100) {
            return fail('INVALID_DISCOUNT', 'Requested discount must be between 0 and 100.');
        }
        if (!hasAtMostTwoDecimals(discount)) {
            return fail('INVALID_DISCOUNT', 'Requested discount may have at most two decimal places.');
        }

        Map<String, Map<String, Object>> products = indexProducts(catalog);
        Set<String> seen = new Set<String>();
        for (Object rawLine : lines) {
            Map<String, Object> line = (Map<String, Object>) rawLine;
            String sku = (String) line.get('sku');
            if (String.isBlank(sku)) {
                return fail('INVALID_LINE', 'Each line needs a SKU.');
            }
            if (seen.contains(sku)) {
                return fail('DUPLICATE_SKU', 'SKU ' + sku + ' appears more than once.');
            }
            seen.add(sku);
            if (!products.containsKey(sku)) {
                return fail('UNKNOWN_SKU', 'Unknown SKU: ' + sku);
            }
            Integer quantity = toInteger(line.get('quantity'));
            if (quantity == null || quantity < 1 || quantity > MAX_QTY) {
                return fail('INVALID_QUANTITY', 'Quantity for ' + sku + ' must be an integer from 1 to ' + MAX_QTY + '.');
            }
        }
        return null;
    }

    private static Map<String, Object> routeApproval(
        Map<String, Object> catalog,
        Decimal requestedDiscount,
        Boolean floorApplied
    ) {
        List<Map<String, Object>> bands = sortedBands(catalog);
        Map<String, Object> band;
        for (Map<String, Object> candidate : bands) {
            if (requestedDiscount <= toDecimal(candidate.get('maxDiscountPercent'))) {
                band = candidate;
                break;
            }
        }
        if (band == null && !bands.isEmpty()) {
            band = bands[bands.size() - 1];
        }
        if (band == null) {
            return new Map<String, Object>{
                'required' => true,
                'role' => 'FINANCE',
                'status' => 'BLOCKED',
                'reason' => 'NO_APPROVAL_BAND'
            };
        }
        if ((String) band.get('status') == 'BLOCKED') {
            return new Map<String, Object>{
                'required' => true,
                'role' => 'FINANCE',
                'status' => 'BLOCKED',
                'reason' => 'DISCOUNT_ABOVE_CEILING'
            };
        }
        if (floorApplied) {
            return new Map<String, Object>{
                'required' => true,
                'role' => 'FINANCE',
                'status' => 'PENDING',
                'reason' => 'FLOOR_CLAMP'
            };
        }
        if (requestedDiscount == 0) {
            return new Map<String, Object>{
                'required' => false,
                'role' => 'NONE',
                'status' => 'APPROVED',
                'reason' => 'NO_DISCRETIONARY_DISCOUNT'
            };
        }
        Boolean required = (Boolean) band.get('required');
        if (!required) {
            return new Map<String, Object>{
                'required' => false,
                'role' => (String) band.get('role'),
                'status' => 'APPROVED',
                'reason' => 'WITHIN_REP_BAND'
            };
        }
        return new Map<String, Object>{
            'required' => true,
            'role' => (String) band.get('role'),
            'status' => (String) band.get('status'),
            'reason' => 'DISCOUNT_BAND'
        };
    }

    private static Map<String, Map<String, Object>> indexProducts(Map<String, Object> catalog) {
        Map<String, Map<String, Object>> products = new Map<String, Map<String, Object>>();
        for (Object raw : (List<Object>) catalog.get('products')) {
            Map<String, Object> product = (Map<String, Object>) raw;
            products.put((String) product.get('sku'), product);
        }
        return products;
    }

    private static Map<String, Object> findPriceBook(Map<String, Object> catalog, String priceBookId) {
        if (String.isBlank(priceBookId)) {
            return null;
        }
        for (Object raw : (List<Object>) catalog.get('priceBooks')) {
            Map<String, Object> book = (Map<String, Object>) raw;
            if (priceBookId.equals((String) book.get('id'))) {
                return book;
            }
        }
        return null;
    }

    private static Decimal findTierPercent(Map<String, Object> catalog, String family, Integer quantity) {
        for (Object raw : (List<Object>) catalog.get('volumeTiers')) {
            Map<String, Object> tier = (Map<String, Object>) raw;
            if (family.equals((String) tier.get('family'))
                && quantity >= toInteger(tier.get('minQty'))
                && quantity <= toInteger(tier.get('maxQty'))) {
                return toDecimal(tier.get('discountPercent'));
            }
        }
        return 0;
    }

    private static List<Map<String, Object>> sortedBundles(Map<String, Object> catalog) {
        List<BundleSort> rows = new List<BundleSort>();
        for (Object raw : (List<Object>) catalog.get('bundles')) {
            rows.add(new BundleSort((Map<String, Object>) raw));
        }
        rows.sort();
        List<Map<String, Object>> bundles = new List<Map<String, Object>>();
        for (BundleSort row : rows) {
            bundles.add(row.bundle);
        }
        return bundles;
    }

    private static List<Map<String, Object>> sortedBands(Map<String, Object> catalog) {
        List<BandSort> rows = new List<BandSort>();
        for (Object raw : (List<Object>) catalog.get('approvalBands')) {
            rows.add(new BandSort((Map<String, Object>) raw));
        }
        rows.sort();
        List<Map<String, Object>> bands = new List<Map<String, Object>>();
        for (BandSort row : rows) {
            bands.add(row.band);
        }
        return bands;
    }

    private static Boolean hasAtMostTwoDecimals(Decimal value) {
        Decimal scaled = value * 100;
        return scaled == scaled.setScale(0, RoundingMode.HALF_UP);
    }

    private static Map<String, Object> fail(String errorCode, String message) {
        return new Map<String, Object>{
            'ok' => false,
            'errorCode' => errorCode,
            'message' => message
        };
    }

    private static Decimal toDecimal(Object value) {
        if (value == null) {
            return null;
        }
        if (value instanceof Decimal) {
            return (Decimal) value;
        }
        if (value instanceof Integer) {
            return Decimal.valueOf((Integer) value);
        }
        if (value instanceof Long) {
            return Decimal.valueOf((Long) value);
        }
        return Decimal.valueOf(String.valueOf(value));
    }

    private static Integer toInteger(Object value) {
        if (value == null) {
            return null;
        }
        if (value instanceof Integer) {
            return (Integer) value;
        }
        if (value instanceof Long) {
            return Integer.valueOf(String.valueOf(value));
        }
        if (value instanceof Decimal) {
            return ((Decimal) value).intValue();
        }
        return Integer.valueOf(String.valueOf(value));
    }

    private static Long toLong(Object value) {
        if (value == null) {
            return 0;
        }
        if (value instanceof Long) {
            return (Long) value;
        }
        if (value instanceof Integer) {
            return Long.valueOf(String.valueOf(value));
        }
        if (value instanceof Decimal) {
            return ((Decimal) value).longValue();
        }
        return Long.valueOf(String.valueOf(value));
    }

    private class BundleSort implements Comparable {
        public Map<String, Object> bundle;
        public BundleSort(Map<String, Object> bundle) {
            this.bundle = bundle;
        }
        public Integer compareTo(Object other) {
            BundleSort that = (BundleSort) other;
            Integer left = toInteger(this.bundle.get('priority'));
            Integer right = toInteger(that.bundle.get('priority'));
            if (left == right) {
                return ((String) this.bundle.get('id')).compareTo((String) that.bundle.get('id'));
            }
            return left < right ? -1 : 1;
        }
    }

    private class BandSort implements Comparable {
        public Map<String, Object> band;
        public BandSort(Map<String, Object> band) {
            this.band = band;
        }
        public Integer compareTo(Object other) {
            BandSort that = (BandSort) other;
            Decimal left = toDecimal(this.band.get('maxDiscountPercent'));
            Decimal right = toDecimal(that.band.get('maxDiscountPercent'));
            if (left == right) {
                return 0;
            }
            return left < right ? -1 : 1;
        }
    }
}
