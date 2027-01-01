@IsTest
private class PricingEngineTest {
    @IsTest
    static void goldenCasesMatchSharedFixtures() {
        String catalogJson = loadStaticResource('CedarlineCatalog');
        String goldenJson = loadStaticResource('PricingGoldenCases');
        Map<String, Object> golden = (Map<String, Object>) JSON.deserializeUntyped(goldenJson);
        List<Object> cases = (List<Object>) golden.get('cases');
        System.assert(cases.size() >= 25, 'Expected at least 25 golden cases, found ' + cases.size());

        Integer passed = 0;
        for (Object rawCase : cases) {
            Map<String, Object> testCase = (Map<String, Object>) rawCase;
            String caseId = (String) testCase.get('id');
            Map<String, Object> input = (Map<String, Object>) testCase.get('input');
            Map<String, Object> expected = (Map<String, Object>) testCase.get('expected');
            Map<String, Object> actual = PricingEngine.priceQuote(catalogJson, input);
            assertEquivalent(caseId, expected, actual);
            passed++;
        }
        System.assertEquals(cases.size(), passed, 'Every golden case should be compared.');
    }

    @IsTest
    static void halfUpRoundingMatchesReference() {
        System.assertEquals(1, PricingEngine.percentOfCents(1, 50));
        System.assertEquals(10, PricingEngine.percentOfCents(100, 10));
        System.assertEquals(10680, PricingEngine.percentOfCents(89000, 12));
        System.assertEquals(78320, PricingEngine.applyPercentOff(89000, 12));
    }

    private static String loadStaticResource(String name) {
        StaticResource resource = [
            SELECT Body
            FROM StaticResource
            WHERE Name = :name
            LIMIT 1
        ];
        return resource.Body.toString();
    }

    private static void assertEquivalent(String caseId, Object expected, Object actual) {
        if (expected == null || actual == null) {
            System.assertEquals(expected, actual, caseId + ' null mismatch');
            return;
        }
        if (expected instanceof Map<String, Object> && actual instanceof Map<String, Object>) {
            Map<String, Object> expectedMap = (Map<String, Object>) expected;
            Map<String, Object> actualMap = (Map<String, Object>) actual;
            for (String key : expectedMap.keySet()) {
                System.assert(actualMap.containsKey(key), caseId + ' missing key ' + key);
                assertEquivalent(caseId + '.' + key, expectedMap.get(key), actualMap.get(key));
            }
            return;
        }
        if (expected instanceof List<Object> && actual instanceof List<Object>) {
            List<Object> expectedList = (List<Object>) expected;
            List<Object> actualList = (List<Object>) actual;
            System.assertEquals(expectedList.size(), actualList.size(), caseId + ' list size');
            for (Integer i = 0; i < expectedList.size(); i++) {
                assertEquivalent(caseId + '[' + i + ']', expectedList[i], actualList[i]);
            }
            return;
        }
        if (isNumeric(expected) && isNumeric(actual)) {
            Decimal expectedNumber = toDecimal(expected);
            Decimal actualNumber = toDecimal(actual);
            System.assertEquals(expectedNumber, actualNumber, caseId + ' numeric mismatch');
            return;
        }
        System.assertEquals(String.valueOf(expected), String.valueOf(actual), caseId + ' value mismatch');
    }

    private static Boolean isNumeric(Object value) {
        return value instanceof Decimal
            || value instanceof Integer
            || value instanceof Long
            || value instanceof Double;
    }

    private static Decimal toDecimal(Object value) {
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
}
