class ProspectAllocation {
  final String allocationId;
  final String offerId;
  final String prospectCode;
  final double amount;
  final String allocationStrategy;

  ProspectAllocation({
    required this.allocationId,
    required this.offerId,
    required this.prospectCode,
    required this.amount,
    required this.allocationStrategy,
  });

  factory ProspectAllocation.fromJson(Map<String, dynamic> json) {
    return ProspectAllocation(
      allocationId: json['allocationId'],
      offerId: json['offerId'],
      prospectCode: json['prospectCode'],
      amount: json['amount'].toDouble(),
      allocationStrategy: json['allocationStrategy'],
    );
  }
}
