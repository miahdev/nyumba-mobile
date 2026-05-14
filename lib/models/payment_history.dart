import 'package:flutter/material.dart';

/// Statut affiché sur une ligne de paiement (style maquette).
enum PaymentUiStatus { enAttente, enCours, paye, enRetard }

class PaymentHistoryEntry {
  const PaymentHistoryEntry({
    required this.id,
    required this.recordedAt,
    required this.line1,
    required this.line2,
    required this.amount,
    required this.status,
    required this.icon,
    this.unread = false,
    this.invoiceId,
  });

  final String id;
  final DateTime recordedAt;
  final String line1;
  final String line2;
  final double amount;
  final PaymentUiStatus status;
  final IconData icon;
  final bool unread;

  /// Si renseigné, ouvre l’écran de paiement lié à [DemoCatalog.invoices].
  final String? invoiceId;
}
