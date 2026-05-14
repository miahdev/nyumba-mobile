import 'package:flutter/material.dart';

import '../../models/invoice.dart';
import '../../theme/app_theme.dart';

class PaymentSummaryScreen extends StatelessWidget {
  const PaymentSummaryScreen({super.key, required this.invoice});

  final DemoInvoice invoice;

  @override
  Widget build(BuildContext context) {
    const fees = 0.0;
    final total = invoice.amount + fees;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirmer le paiement')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Détail',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  const Divider(height: 24),
                  _row('Bien', invoice.propertyName),
                  _row('Libellé', invoice.title),
                  _row('Référence', invoice.reference),
                  _row(
                    'Échéance',
                    '${invoice.dueDate.day.toString().padLeft(2, '0')}/'
                        '${invoice.dueDate.month.toString().padLeft(2, '0')}/'
                        '${invoice.dueDate.year}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _amountRow('Montant', invoice.amount),
                  _amountRow('Frais de traitement', fees),
                  const Divider(height: 20),
                  _amountRow('Total', total, bold: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.credit_card_rounded,
                color: AppColors.brand,
              ),
              title: const Text('Carte enregistrée'),
              subtitle: const Text('Mastercard ···4576'),
              trailing: TextButton(
                onPressed: () {},
                child: const Text('Changer'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Coordonnées de facturation',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Jean Propriétaire',
                    style: TextStyle(color: AppColors.subtitle),
                  ),
                  Text(
                    '+243 XX XXX XXXX',
                    style: TextStyle(color: AppColors.subtitle),
                  ),
                  Text(
                    'jean@exemple.cd',
                    style: TextStyle(color: AppColors.subtitle),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Paiement simulé — brancher votre PSP (Stripe, etc.)',
                  ),
                ),
              );
              Navigator.of(context).pop();
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.brand,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Confirmer le paiement'),
          ),
        ],
      ),
    );
  }

  static Widget _row(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              k,
              style: const TextStyle(color: AppColors.subtitle, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(v, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  static Widget _amountRow(String k, double v, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            k,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
          Text(
            '${v.toStringAsFixed(2)} €',
            style: TextStyle(
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              fontSize: bold ? 18 : 15,
              color: AppColors.brand,
            ),
          ),
        ],
      ),
    );
  }
}
