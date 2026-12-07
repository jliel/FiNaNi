import "package:flutter_test/flutter_test.dart";
import "package:finani/core/money.dart";

void main() {
  group("formatCents", () {
    test("formats cents to pesos with currency symbol", () {
      expect(formatCents(12345), "\$123.45");
      expect(formatCents(0), "\$0.00");
      expect(formatCents(-500), "-\$5.00");
    });
  });

  group("parseAmountToCents", () {
    test("parses valid amount strings to cents", () {
      expect(parseAmountToCents("\$123.45"), 12345);
      expect(parseAmountToCents("  \$1,234.56  "), 123456);
      expect(parseAmountToCents("-\$5.00"), -500);
    });

    test("returns null for invalid or empty input", () {
      expect(parseAmountToCents(""), null);
      expect(parseAmountToCents("abc"), null);
      expect(parseAmountToCents("\$12.34abc"), null);
    });
  });
}
