class ProspectPayment {
  final String paymentId;
  final String paymentCode;
  final String bankAccountNumber;
  final double amount;
  final String? linkedToOfferId;

  ProspectPayment({
    required this.paymentId,
    required this.paymentCode,
    required this.bankAccountNumber,
    required this.amount,
    this.linkedToOfferId,
  });

  factory ProspectPayment.fromJson(Map<String, dynamic> json) {
    return ProspectPayment(
      paymentId: json['paymentId'],
      paymentCode: json['paymentCode'],
      bankAccountNumber: json['bankAccountNumber'],
      amount: json['amount'].toDouble(),
      linkedToOfferId: json['linkedToOfferId'],
    );
  }
}