enum CardBrand { visa, mastercard, amex, other }

class CreditCard {
  final String id;
  final String alias;
  final String bankName;
  final CardBrand brand;
  final String last4;
  final String holderName;
  final String expiry;
  final int limitCents;
  final int cutoffDay;
  final int dueDay;
  final int colorValue;
  final bool isArchived;

  CreditCard({
    required this.id,
    required this.alias,
    required this.bankName,
    required this.brand,
    required this.last4,
    required this.holderName,
    required this.expiry,
    required this.limitCents,
    required this.cutoffDay,
    required this.dueDay,
    required this.colorValue,
    this.isArchived = false,
  }) {
    if (!RegExp(r'^\d{4}$').hasMatch(last4)) {
      throw ArgumentError('Last 4 digits must be a 4-digit string');
    }
    if ((cutoffDay < 1 || cutoffDay > 28) || (dueDay < 1 || dueDay > 28)) {
      throw ArgumentError('Cutoff day and due day must be between 1 and 28');
    }
    if (limitCents < 0) {
      throw ArgumentError('Limit in cents must be a non-negative integer');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'alias': alias,
      'bankName': bankName,
      'brand': brand.name,
      'last4': last4,
      'holderName': holderName,
      'expiry': expiry,
      'limitCents': limitCents,
      'cutoffDay': cutoffDay,
      'dueDay': dueDay,
      'colorValue': colorValue,
      'isArchived': isArchived,
    };
  }

  factory CreditCard.fromJson(Map<String, dynamic> json) {
    return CreditCard(
      id: json['id'],
      alias: json['alias'] as String,
      bankName: json['bankName'] as String,
      brand: CardBrand.values.byName(json['brand'] as String),
      last4: json['last4'] as String,
      holderName: json['holderName'] as String,
      expiry: json['expiry'] as String,
      limitCents: json['limitCents'] as int,
      cutoffDay: json['cutoffDay'] as int,
      dueDay: json['dueDay'] as int,
      colorValue: json['colorValue'] as int,
      isArchived: json['isArchived'] ?? false,
    );
  }
}
