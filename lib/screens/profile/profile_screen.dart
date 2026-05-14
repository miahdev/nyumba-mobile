import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../../data/demo_catalog.dart';
import '../onboarding_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.purpleLight,
            child: Icon(Icons.person_rounded, size: 44, color: AppColors.brand),
          ),
          const SizedBox(height: 12),
          Text(
            '${DemoCatalog.ownerFirstName} Propriétaire',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.headlineLarge?.copyWith(fontSize: 20),
          ),
          const SizedBox(height: 4),
          const Text(
            'jean@exemple.cd',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.subtitle),
          ),
          const SizedBox(height: 28),
          ListTile(
            leading: const Icon(Icons.verified_user_outlined),
            title: const Text('Identité & documents'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_outlined),
            title: const Text('RIB & moyens de paiement'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.notifications_active_outlined),
            title: const Text('Alertes échéances'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(height: 32),
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: Color(0xFFB91C1C)),
            title: const Text(
              'Déconnexion',
              style: TextStyle(
                color: Color(0xFFB91C1C),
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute<void>(
                  builder: (_) => const OnboardingScreen(),
                ),
                (_) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
