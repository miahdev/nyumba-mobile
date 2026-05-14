import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key, this.propertyName});

  final String? propertyName;

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  final _details = TextEditingController();
  String _type = 'maintenance';

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Déclarer à l’entreprise')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Signalez un problème (maintenance, litige, facturation…) à l’équipe Nyumba ou à votre gestionnaire.',
            style: TextStyle(color: AppColors.subtitle, height: 1.45),
          ),
          if (widget.propertyName != null) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.apartment_rounded,
                  color: AppColors.brand,
                ),
                title: const Text('Bien concerné'),
                subtitle: Text(widget.propertyName!),
              ),
            ),
          ],
          const SizedBox(height: 20),
          const Text(
            'Type de demande',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                [
                  ('maintenance', 'Maintenance / réparation'),
                  ('billing', 'Facturation / loyer'),
                  ('tenant', 'Litige locataire'),
                  ('meters', 'Compteurs / relevés'),
                  ('other', 'Autre'),
                ].map((e) {
                  final selected = _type == e.$1;
                  return ChoiceChip(
                    label: Text(e.$2),
                    selected: selected,
                    onSelected: (_) => setState(() => _type = e.$1),
                    selectedColor: AppColors.purpleLight,
                    labelStyle: TextStyle(
                      color: selected ? AppColors.brand : AppColors.title,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 13,
                    ),
                    side: BorderSide(
                      color: selected ? AppColors.brand : AppColors.border,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  );
                }).toList(),
          ),
          const SizedBox(height: 12),
          const Text('Détails', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            controller: _details,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText:
                  'Décrivez le problème, dates, photos possibles plus tard…',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              if (_details.text.trim().length < 8) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Merci d’ajouter un peu plus de détails.'),
                  ),
                );
                return;
              }
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Envoyé (démo) — brancher tickets / e-mail API',
                  ),
                ),
              );
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.send_rounded),
            label: const Text('Envoyer à l’entreprise'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.brand,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
