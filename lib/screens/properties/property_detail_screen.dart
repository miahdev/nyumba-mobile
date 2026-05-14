import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/demo_catalog.dart';
import '../../models/invoice.dart';
import '../../models/property.dart';
import '../../theme/app_theme.dart';
import '../finance/payment_summary_screen.dart';
import '../support/complaint_screen.dart';

class PropertyDetailScreen extends StatelessWidget {
  const PropertyDetailScreen({super.key, required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    final relatedInvoices = DemoCatalog.invoices
        .where((e) => e.propertyId == property.id)
        .where((e) => e.status == InvoiceStatus.pending)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(property.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Adresse',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${property.addressLine}\n${property.city}',
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                  if (property.tenantName != null) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Locataire',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      property.tenantName!,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            ComplaintScreen(propertyName: property.name),
                      ),
                    );
                  },
                  icon: const Icon(Icons.report_problem_outlined, size: 20),
                  label: const Text('Plainte à l’entreprise'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.brand,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Compteurs & relevés',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontSize: 17),
          ),
          const SizedBox(height: 10),
          ...property.meters.map(
            (m) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text(
                  m.label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    SelectableText(
                      'N° compteur : ${m.meterNumber}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.title,
                      ),
                    ),
                    if (m.lastReading != null)
                      Text(
                        'Dernière lecture : ${m.lastReading}${m.unit.isNotEmpty ? ' ${m.unit}' : ''}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.subtitle,
                        ),
                      ),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.copy_rounded),
                  tooltip: 'Copier le numéro',
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: m.meterNumber));
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Copié : ${m.meterNumber}')),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Références & comptes',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontSize: 17),
          ),
          const SizedBox(height: 10),
          ...property.refs.map(
            (r) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                dense: true,
                title: Text(
                  r.label,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.subtitle,
                  ),
                ),
                subtitle: SelectableText(
                  r.value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.title,
                  ),
                ),
              ),
            ),
          ),
          if (relatedInvoices.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Factures en attente (ce bien)',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontSize: 17),
            ),
            const SizedBox(height: 10),
            ...relatedInvoices.map(
              (inv) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(
                    inv.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(inv.reference),
                  trailing: FilledButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => PaymentSummaryScreen(invoice: inv),
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.brand,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text('${inv.amount.toStringAsFixed(0)} €'),
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
