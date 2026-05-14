import 'package:flutter/material.dart';

import '../models/payment_history.dart';

/// Entrées de démo pour la liste de paiements (dates/heures fictives).
List<PaymentHistoryEntry> demoPaymentHistory() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  return [
    PaymentHistoryEntry(
      id: 'ph1',
      recordedAt: today.add(const Duration(hours: 19, minutes: 41)),
      line1: 'LOYER — OCTOBRE 2025',
      line2: 'Virement — Résidence Les Acacias',
      amount: 850,
      status: PaymentUiStatus.enCours,
      icon: Icons.account_balance_rounded,
      unread: true,
      invoiceId: 'i1',
    ),
    PaymentHistoryEntry(
      id: 'ph2',
      recordedAt: today.add(const Duration(hours: 14, minutes: 5)),
      line1: 'CHARGES COMMUNES — T3',
      line2: 'Carte bancaire — Résidence Les Acacias',
      amount: 65,
      status: PaymentUiStatus.enAttente,
      icon: Icons.credit_card_rounded,
      unread: true,
      invoiceId: 'i2',
    ),
    PaymentHistoryEntry(
      id: 'ph3',
      recordedAt: today.add(const Duration(hours: 9, minutes: 12)),
      line1: 'STUDIO MONT-AMBA — LOYER',
      line2: 'Mobile money — Septembre',
      amount: 320,
      status: PaymentUiStatus.paye,
      icon: Icons.smartphone_rounded,
      invoiceId: 'i3',
    ),
    PaymentHistoryEntry(
      id: 'ph4',
      recordedAt: today
          .subtract(const Duration(days: 1))
          .add(const Duration(hours: 16, minutes: 30)),
      line1: 'LOYER — AOÛT 2025 (RETARD)',
      line2: 'Virement — Studio Mont-Amba',
      amount: 320,
      status: PaymentUiStatus.enRetard,
      icon: Icons.warning_amber_rounded,
      unread: true,
    ),
    PaymentHistoryEntry(
      id: 'ph5',
      recordedAt: today
          .subtract(const Duration(days: 1))
          .add(const Duration(hours: 11, minutes: 0)),
      line1: 'RÉPARATION FUITE',
      line2: 'Prélèvement — Résidence Les Acacias',
      amount: 140,
      status: PaymentUiStatus.paye,
      icon: Icons.plumbing_rounded,
      invoiceId: 'i4',
    ),
    PaymentHistoryEntry(
      id: 'ph6',
      recordedAt: today
          .subtract(const Duration(days: 3))
          .add(const Duration(hours: 8, minutes: 20)),
      line1: 'ASSURANCE PNO — ANNUEL',
      line2: 'Prélèvement — Tous biens',
      amount: 210,
      status: PaymentUiStatus.enAttente,
      icon: Icons.shield_outlined,
    ),
  ];
}
