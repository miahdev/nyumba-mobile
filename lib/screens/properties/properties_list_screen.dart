import 'package:flutter/material.dart';

import '../../data/demo_catalog.dart';
import '../../models/property.dart';
import '../../theme/app_theme.dart';
import 'property_detail_screen.dart';

class PropertiesListScreen extends StatelessWidget {
  const PropertiesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes biens')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: DemoCatalog.properties.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final p = DemoCatalog.properties[i];
          return _PropertyListTile(property: p);
        },
      ),
    );
  }
}

class _PropertyListTile extends StatelessWidget {
  const _PropertyListTile({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: HSLColor.fromAHSL(
            1,
            property.thumbnailHue,
            0.4,
            0.92,
          ).toColor(),
          child: Icon(
            Icons.apartment_rounded,
            color: HSLColor.fromAHSL(
              1,
              property.thumbnailHue,
              0.5,
              0.4,
            ).toColor(),
          ),
        ),
        title: Text(
          property.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${property.addressLine}\n${property.city}',
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.subtitle,
              height: 1.35,
            ),
          ),
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => PropertyDetailScreen(property: property),
            ),
          );
        },
      ),
    );
  }
}
