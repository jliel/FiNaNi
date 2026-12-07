import "package:intl/intl.dart";

String formatCents(int cents) {
  final pesos = cents / 100;
  final formatter = NumberFormat.currency(
    locale: "es_MX",
    symbol: "\$",
    decimalDigits: 2,
  );
  return formatter.format(pesos);
}

int? parseAmountToCents(String input) {
  final trimedInput = input.trim();
  if (trimedInput.isEmpty) {
    return null;
  }
  final sanitizedInput = trimedInput.replaceAll(",", "").replaceAll("\$", "");
  final parsedInput = double.tryParse(sanitizedInput);
  if (parsedInput == null) {
    return null;
  }
  final amount = (parsedInput * 100).round();
  return amount;
}
