class CivilBondProspect {
  final String auctionCode;
  final String isin;
  final String name;
  final double offeredAmountTotal;
  final double couponInterestRate;
  final String offerWindowStart;
  final String offerWindowEnd;
  final String auctionDate;
  final String maturityDueDate;
  final int maturityDueInYears;
  final double nominalValue;
  final String status; // 👈 ДОДАДЕНО

  CivilBondProspect({
    required this.auctionCode,
    required this.isin,
    required this.name,
    required this.offeredAmountTotal,
    required this.couponInterestRate,
    required this.offerWindowStart,
    required this.offerWindowEnd,
    required this.auctionDate,
    required this.maturityDueDate,
    required this.maturityDueInYears,
    required this.nominalValue,
    required this.status,
  });

  factory CivilBondProspect.fromJson(Map<String, dynamic> json) {
    return CivilBondProspect(
      auctionCode: json['auctionCode'],
      isin: json['isin'],
      name: json['name'],
      offeredAmountTotal: json['offeredAmountTotal'].toDouble(),
      couponInterestRate: json['couponInterestRate'].toDouble(),
      offerWindowStart: json['offerWindowStart'],
      offerWindowEnd: json['offerWindowEnd'],
      auctionDate: json['auctionDate'],
      maturityDueDate: json['maturityDueDate'],
      maturityDueInYears: json['maturityDueInYears'],
      nominalValue: json['nominalValue'].toDouble(),
      status: json['status'] ?? 'UNKNOWN', // 👈 fix
    );
  }
}
