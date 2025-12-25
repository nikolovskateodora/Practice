import 'package:flutter/material.dart';
import '../models/civil_bond_prospect.dart';
import '../services/prospect_api.dart';
import 'prospect_details_screen.dart';

class ProspectListScreen extends StatefulWidget {
  const ProspectListScreen({super.key});

  @override
  State<ProspectListScreen> createState() => _ProspectListScreenState();
}

class _ProspectListScreenState extends State<ProspectListScreen> {
  final ProspectApi api = ProspectApi();
  late Future<List<CivilBondProspect>> prospectsFuture;

  @override
  void initState() {
    super.initState();
    prospectsFuture = api.getProspects();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'OPEN_FOR_OFFERS':
        return Colors.green;
      case 'PUBLISHED':
        return Colors.blue;
      case 'PAYMENT_VALIDATION':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _statusText(String status) {
    switch (status) {
      case 'OPEN_FOR_OFFERS':
        return 'Отворено за понуди';
      case 'PUBLISHED':
        return 'Објавено';
      case 'PAYMENT_VALIDATION':
        return 'Валидација на уплати';
      case 'CLOSED':
        return 'Затворено';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Граѓански обврзници'),
      ),
      body: FutureBuilder<List<CivilBondProspect>>(
        future: prospectsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Грешка при вчитување'));
          }

          final prospects = snapshot.data!;

          return ListView.builder(
            itemCount: prospects.length,
            itemBuilder: (context, index) {
              final p = prospects[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProspectDetailsScreen(prospect: p),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Име + статус
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              p.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Chip(
                              label: Text(
                                _statusText(p.status),
                                style: const TextStyle(color: Colors.white),
                              ),
                              backgroundColor: _statusColor(p.status),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Text('Аукција: ${p.auctionCode}'),
                        Text('ISIN: ${p.isin}'),

                        const SizedBox(height: 6),

                        Text('Износ: ${p.offeredAmountTotal} МКД'),
                        Text('Камата: ${p.couponInterestRate}%'),
                        Text('Период: ${p.maturityDueDate} години'),
                        Text('Датум на аукција: ${p.auctionDate}'),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
