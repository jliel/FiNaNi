import "package:flutter_test/flutter_test.dart";
import "package:finani/models/credit_card.dart";

void main() {
  group("CreditCard", () {
    test("creates a CreditCard instance with valid data", () {
      final card = CreditCard(
        id: "1",
        alias: "My Card",
        bankName: "My Bank",
        brand: CardBrand.visa,
        last4: "1234",
        holderName: "John Doe",
        expiry: "12/25",
        limitCents: 10000,
        cutoffDay: 5,
        dueDay: 15,
        colorValue: 0xFF0000,
      );

      expect(card.id, "1");
      expect(card.alias, "My Card");
      expect(card.bankName, "My Bank");
      expect(card.brand, CardBrand.visa);
      expect(card.last4, "1234");
      expect(card.holderName, "John Doe");
      expect(card.expiry, "12/25");
      expect(card.limitCents, 10000);
      expect(card.cutoffDay, 5);
      expect(card.dueDay, 15);
      expect(card.colorValue, 0xFF0000);
    });

    test("throws an error for invalid last 4 digits", () {
      expect(
        () => CreditCard(
          id: "1",
          alias: "My Card",
          bankName: "My Bank",
          brand: CardBrand.visa,
          last4: "123", // Invalid last 4 digits
          holderName: "John Doe",
          expiry: "12/25",
          limitCents: 10000,
          cutoffDay: 5,
          dueDay: 15,
          colorValue: 0xFF0000,
        ),
        throwsArgumentError,
      );
    });

    test("throws an error for invalid cutoff day", () {
      expect(
        () => CreditCard(
          id: "1",
          alias: "My Card",
          bankName: "My Bank",
          brand: CardBrand.visa,
          last4: "1234",
          holderName: "John Doe",
          expiry: "12/25",
          limitCents: 10000,
          cutoffDay: 30, // Invalid cutoff day
          dueDay: 15,
          colorValue: 0xFF0000,
        ),
        throwsArgumentError,
      );
    });

    test("throws an error for invalid due day", () {
      expect(
        () => CreditCard(
          id: "1",
          alias: "My Card",
          bankName: "My Bank",
          brand: CardBrand.visa,
          last4: "1234",
          holderName: "John Doe",
          expiry: "12/25",
          limitCents: 10000,
          cutoffDay: 5,
          dueDay: 30, // Invalid due day
          colorValue: 0xFF0000,
        ),
        throwsArgumentError,
      );
    });

    test("throws an error for negative limit in cents", () {
      expect(
        () => CreditCard(
          id: "1",
          alias: "My Card",
          bankName: "My Bank",
          brand: CardBrand.visa,
          last4: "1234",
          holderName: "John Doe",
          expiry: "12/25",
          limitCents: -10000, // Negative limit
          cutoffDay: 5,
          dueDay: 15,
          colorValue: 0xFF0000,
        ),
        throwsArgumentError,
      );
    });

    test("serializes and deserializes to/from JSON", () {
      final card = CreditCard(
        id: "1",
        alias: "My Card",
        bankName: "My Bank",
        brand: CardBrand.visa,
        last4: "1234",
        holderName: "John Doe",
        expiry: "12/25",
        limitCents: 10000,
        cutoffDay: 5,
        dueDay: 15,
        colorValue: 0xFF0000,
      );

      final json = card.toJson();
      final deserializedCard = CreditCard.fromJson(json);

      expect(deserializedCard.id, card.id);
      expect(deserializedCard.alias, card.alias);
      expect(deserializedCard.bankName, card.bankName);
      expect(deserializedCard.brand, card.brand);
      expect(deserializedCard.last4, card.last4);
      expect(deserializedCard.holderName, card.holderName);
      expect(deserializedCard.expiry, card.expiry);
      expect(deserializedCard.limitCents, card.limitCents);
      expect(deserializedCard.cutoffDay, card.cutoffDay);
      expect(deserializedCard.dueDay, card.dueDay);
      expect(deserializedCard.colorValue, card.colorValue);
    });
  });
}
