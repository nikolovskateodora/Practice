import 'dart:async';
import '../models/civil_bond_prospect.dart';

class ProspectApi {

  /// 👉 GET /prospects
  /// Симулира REST API со 5 секунди delay
  Future<List<CivilBondProspect>> getProspects() async {
    await Future.delayed(const Duration(seconds: 5));

    final List<Map<String, dynamic>> json = [
      {
        "auctionCode": "DO2025/27-1227",
        "isin": "MKMINF20GCP4",
        "name": "Обврзница 01",
        "offeredAmountTotal": 100000000,
        "couponInterestRate": 4.5,
        "offerWindowStart": "2025-11-26",
        "offerWindowEnd": "2025-12-10",
        "auctionDate": "2025-12-12",
        "paymentDueDate": "2025-12-15",
        "maturityDueInYears": 2,
        "maturityDueDate": "2027-12-19",
        "nominalValue": 10000,
        "status": "OPEN_FOR_OFFERS"
      },
      {
        "auctionCode": "DO2026/30-0526",
        "isin": "MKMINF30ABC1",
        "name": "Обврзница 02",
        "offeredAmountTotal": 150000000,
        "couponInterestRate": 5.0,
        "offerWindowStart": "2026-04-01",
        "offerWindowEnd": "2026-04-15",
        "auctionDate": "2026-04-18",
        "paymentDueDate": "2026-04-22",
        "maturityDueInYears": 3,
        "maturityDueDate": "2029-04-18",
        "nominalValue": 10000,
        "status": "OPEN_FOR_OFFERS"
      },
      {
        "auctionCode": "DO2027/35-0927",
        "isin": "MKMINF35XYZ9",
        "name": "Обврзница 03",
        "offeredAmountTotal": 200000000,
        "couponInterestRate": 5.5,
        "offerWindowStart": "2027-08-10",
        "offerWindowEnd": "2027-08-25",
        "auctionDate": "2027-08-28",
        "paymentDueDate": "2027-09-01",
        "maturityDueInYears": 5,
        "maturityDueDate": "2032-08-28",
        "nominalValue": 10000,
        "status": "PUBLISHED"
      },
      {
        "auctionCode": "DO2028/40-0328",
        "isin": "MKMINF40LMN7",
        "name": "Обврзница 04",
        "offeredAmountTotal": 80000000,
        "couponInterestRate": 4.2,
        "offerWindowStart": "2028-02-01",
        "offerWindowEnd": "2028-02-14",
        "auctionDate": "2028-02-17",
        "paymentDueDate": "2028-02-20",
        "maturityDueInYears": 1,
        "maturityDueDate": "2029-02-17",
        "nominalValue": 10000,
        "status": "PUBLISHED"
      }
    ];

    return json
        .map((e) => CivilBondProspect.fromJson(e))
        .toList();
  }

  /// 👉 GET /prospects/{code}
  Future<Map<String, dynamic>> getProspectDetails(String auctionCode) async {
    await Future.delayed(const Duration(seconds: 3));

    return {
      "payments": [
        {
          "paymentId": "PAY-001",
          "paymentCode": "PC-123",
          "bankAccountNumber": "3000000000001",
          "amount": 30000,
          "linkedToOfferId": "OFF-001"
        }
      ],
      "allocations": [
        {
          "allocationId": "ALL-001",
          "offerId": "OFF-001",
          "prospectCode": auctionCode,
          "amount": 30000,
          "allocationStrategy": "FULL"
        }
      ]
    };
  }
}
