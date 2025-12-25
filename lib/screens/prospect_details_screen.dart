import 'package:flutter/material.dart';
import '../models/civil_bond_prospect.dart';
import '../models/prospect_payment.dart';
import '../models/prospect_allocation.dart';
import '../services/prospect_api.dart';

class ProspectDetailsScreen extends StatefulWidget {
  final CivilBondProspect prospect;

  const ProspectDetailsScreen({super.key, required this.prospect});

  @override
  State<ProspectDetailsScreen> createState() => _ProspectDetailsScreenState();
}

class _ProspectDetailsScreenState extends State<ProspectDetailsScreen> {
  final ProspectApi api = ProspectApi();

  late Future<Map<String, dynamic>> detailsFuture;

  @override
  void initState() {
    super.initState();
    detailsFuture = api.getProspectDetails(widget.prospect.auctionCode);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.prospect;

    return Scaffold(
      appBar: AppBar(
        title: Text(p.name),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: detailsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Грешка при вчитување'));
          }

          final details = snapshot.data!;
          final payments = (details['payments'] as List)
              .map((e) => ProspectPayment.fromJson(e))
              .toList();
          final allocations = (details['allocations'] as List)
              .map((e) => ProspectAllocation.fromJson(e))
              .toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// CURRENT STATUS
                Text('Тековен статус', style: Theme.of(context).textTheme.titleLarge),
                Text('${p.status}'),
                const Divider(),

                /// BASIC INFO
                Text('Основни информации', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text('Име: ${p.name}'),
                Text('Аукција: ${p.auctionCode}'),
                Text('ISIN: ${p.isin}'),
                Text('Девизна клауза: Без девизна клаузула'),
                Text('Тип на тендер: Ограничен / со цена'),
                Text('Тип на пазарен субјект: Физичко лице'),
                const Divider(),

                /// FINANCIAL INFO
                Text('Финансиски информации', style: Theme.of(context).textTheme.titleLarge),
                Text('Износ во денари: ${p.offeredAmountTotal} МКД'),
                Text('Номинален износ: ${p.nominalValue} МКД'),
                Text('Купонска каматна стапка: ${p.couponInterestRate}%'),
                Text('Доставување во години: ${p.maturityDueInYears}'),
                Text('Датум на доставување: ${p.maturityDueDate}'),
                const Divider(),

                /// IMPORTANT DATES
                Text('Важни датуми', style: Theme.of(context).textTheme.titleLarge),
                Text('Почеток на прием на понуди: ${p.offerWindowStart}'),
                Text('Крај на прием на понуди: ${p.offerWindowEnd}'),
                Text('Датум на одржување на аукција: ${p.auctionDate}'),
                const Divider(),

                /// COUPONS
                Text('Купони', style: Theme.of(context).textTheme.titleLarge),
                ListTile(title: Text('Прв купон'), subtitle: Text('14.11.2024')),
                ListTile(title: Text('Втор купон'), subtitle: Text('14.11.2025')),
                const Divider(),

                /// PAYMENTS
                Text('Уплати', style: Theme.of(context).textTheme.titleLarge),
                ...payments.map((pay) => ListTile(
                  title: Text('Износ: ${pay.amount} МКД'),
                  subtitle: Text('Сметка: ${pay.bankAccountNumber}\nКод: ${pay.paymentCode}'),
                )),
                const Divider(),

                /// ALLOCATIONS
                Text('Алокации', style: Theme.of(context).textTheme.titleLarge),
                ...allocations.map((a) => ListTile(
                  title: Text('Износ: ${a.amount} МКД'),
                  subtitle: Text('Стратегија: ${a.allocationStrategy}\nOffer ID: ${a.offerId}'),
                )),
                const SizedBox(height: 24),

                /// CREATE NEW OFFER BUTTON
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: implement create new offer logic
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Креирај нова понуда кликнато!')),
                      );
                    },
                    child: const Text('Креирај нова понуда'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
