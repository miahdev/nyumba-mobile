import 'package:flutter/material.dart';

import '../../data/demo_catalog.dart';
import '../../data/payment_history_demo.dart';
import '../../models/invoice.dart';
import '../../models/payment_history.dart';
import '../../theme/app_theme.dart';
import 'payment_summary_screen.dart';

/// Liste de paiements : recherche, filtres, groupes par date.
class PaymentsListScreen extends StatefulWidget {
  const PaymentsListScreen({super.key});

  @override
  State<PaymentsListScreen> createState() => _PaymentsListScreenState();
}

class _PaymentsListScreenState extends State<PaymentsListScreen> {
  final _search = TextEditingController();
  Set<PaymentUiStatus> _statusFilter = PaymentUiStatus.values.toSet();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<PaymentHistoryEntry> get _all => demoPaymentHistory();

  int get _actionBadgeCount =>
      _all.where((e) => e.status != PaymentUiStatus.paye).length;

  bool get _filterIsActive =>
      _statusFilter.length < PaymentUiStatus.values.length;

  List<PaymentHistoryEntry> get _filtered {
    final q = _search.text.trim().toLowerCase();
    return _all.where((e) {
      if (!_statusFilter.contains(e.status)) return false;
      if (q.isEmpty) return true;
      return e.line1.toLowerCase().contains(q) ||
          e.line2.toLowerCase().contains(q);
    }).toList()..sort((a, b) => b.recordedAt.compareTo(a.recordedAt));
  }

  Map<DateTime, List<PaymentHistoryEntry>> _groupByDay(
    List<PaymentHistoryEntry> items,
  ) {
    final map = <DateTime, List<PaymentHistoryEntry>>{};
    for (final e in items) {
      final d = DateTime(
        e.recordedAt.year,
        e.recordedAt.month,
        e.recordedAt.day,
      );
      map.putIfAbsent(d, () => []).add(e);
    }
    for (final k in map.keys) {
      map[k]!.sort((a, b) => b.recordedAt.compareTo(a.recordedAt));
    }
    return map;
  }

  void _openFilters() {
    var temp = Set<PaymentUiStatus>.from(_statusFilter);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModal) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Filtrer par statut',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: PaymentUiStatus.values.map((s) {
                      final on = temp.contains(s);
                      return FilterChip(
                        label: Text(_statusLabel(s)),
                        selected: on,
                        onSelected: (v) {
                          setModal(() {
                            if (v) {
                              temp.add(s);
                            } else {
                              temp.remove(s);
                            }
                            if (temp.isEmpty) {
                              temp = PaymentUiStatus.values.toSet();
                            }
                          });
                        },
                        selectedColor: AppColors.purpleLight,
                        checkmarkColor: AppColors.brand,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      setState(() => _statusFilter = Set.from(temp));
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.brand,
                    ),
                    child: const Text('Appliquer'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _onRowTap(PaymentHistoryEntry e) {
    if (e.invoiceId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aucune facture liée pour ce paiement.')),
      );
      return;
    }
    final inv = DemoCatalog.invoiceById(e.invoiceId!);
    if (inv == null) return;
    if (inv.status == InvoiceStatus.paid || e.status == PaymentUiStatus.paye) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ce paiement est déjà soldé.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PaymentSummaryScreen(invoice: inv),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    final groups = _groupByDay(filtered);
    final sortedDays = groups.keys.toList()..sort((a, b) => b.compareTo(a));

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('Liste des paiements'),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _search,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Rechercher',
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.subtitle,
                      ),
                      filled: true,
                      fillColor: AppColors.background,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton.filledTonal(
                      onPressed: _openFilters,
                      icon: const Icon(Icons.tune_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.purpleLight,
                        foregroundColor: AppColors.brand,
                      ),
                    ),
                    if (_filterIsActive || _actionBadgeCount > 0)
                      Positioned(
                        right: 2,
                        top: 2,
                        child: IgnorePointer(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 2,
                            ),
                            decoration: const BoxDecoration(
                              color: Color(0xFFEF4444),
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 18,
                              minHeight: 18,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              _filterIsActive
                                  ? '!'
                                  : '${_actionBadgeCount > 9 ? '9+' : _actionBadgeCount}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'Aucun paiement ne correspond.',
                      style: TextStyle(color: AppColors.subtitle),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: _listItemCount(sortedDays, groups),
                    itemBuilder: (context, index) {
                      return _buildListItem(index, sortedDays, groups);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  int _listItemCount(
    List<DateTime> days,
    Map<DateTime, List<PaymentHistoryEntry>> groups,
  ) {
    var n = 0;
    for (final d in days) {
      n += 1 + groups[d]!.length;
    }
    return n;
  }

  Widget _buildListItem(
    int index,
    List<DateTime> days,
    Map<DateTime, List<PaymentHistoryEntry>> groups,
  ) {
    var idx = index;
    for (final d in days) {
      if (idx == 0) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(8, 12, 8, 6),
          child: Text(
            _dateHeaderFr(d),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: AppColors.title,
            ),
          ),
        );
      }
      idx--;
      final entries = groups[d]!;
      if (idx < entries.length) {
        final e = entries[idx];
        return _PaymentRowTile(entry: e, onTap: () => _onRowTap(e));
      }
      idx -= entries.length;
    }
    return const SizedBox.shrink();
  }
}

class _PaymentRowTile extends StatelessWidget {
  const _PaymentRowTile({required this.entry, required this.onTap});

  final PaymentHistoryEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = TimeOfDay.fromDateTime(entry.recordedAt);
    final timeStr =
        '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.purpleLight.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.brand.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Icon(
                          entry.icon,
                          color: AppColors.brand,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              entry.line1,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              entry.line2,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.subtitle,
                                height: 1.25,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            timeStr,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.subtitle,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${entry.amount.toStringAsFixed(2).replaceAll('.', ',')} €',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                              color: AppColors.title,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _StatusPill(status: entry.status),
                        ],
                      ),
                    ],
                  ),
                ),
                if (entry.unread)
                  Positioned(
                    top: 8,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFEF4444),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final PaymentUiStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, fg, bg, border) = switch (status) {
      PaymentUiStatus.enCours => (
        'En cours',
        const Color(0xFF2563EB),
        const Color(0xFFEFF6FF),
        const Color(0xFF93C5FD),
      ),
      PaymentUiStatus.enAttente => (
        'En attente',
        const Color(0xFFB45309),
        const Color(0xFFFFF7ED),
        const Color(0xFFFDBA74),
      ),
      PaymentUiStatus.paye => (
        'Payé',
        const Color(0xFF15803D),
        const Color(0xFFF0FDF4),
        const Color(0xFF86EFAC),
      ),
      PaymentUiStatus.enRetard => (
        'En retard',
        const Color(0xFFB91C1C),
        const Color(0xFFFEF2F2),
        const Color(0xFFFECACA),
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status == PaymentUiStatus.paye) ...[
            Icon(Icons.check_rounded, size: 14, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

String _statusLabel(PaymentUiStatus s) => switch (s) {
  PaymentUiStatus.enCours => 'En cours',
  PaymentUiStatus.enAttente => 'En attente',
  PaymentUiStatus.paye => 'Payé',
  PaymentUiStatus.enRetard => 'En retard',
};

String _dateHeaderFr(DateTime day) {
  final now = DateTime.now();
  final d0 = DateTime(now.year, now.month, now.day);
  final dd = DateTime(day.year, day.month, day.day);
  final diff = d0.difference(dd).inDays;

  final wd =
      '${_capitalize(_weekdayFr(day))} ${day.day} ${_capitalize(_monthFr(day))} ${day.year}';
  if (diff == 0) {
    return 'Aujourd\'hui, $wd';
  }
  if (diff == 1) {
    return 'Hier, $wd';
  }
  return wd;
}

String _weekdayFr(DateTime d) {
  const n = [
    'lundi',
    'mardi',
    'mercredi',
    'jeudi',
    'vendredi',
    'samedi',
    'dimanche',
  ];
  return n[d.weekday - 1];
}

String _monthFr(DateTime d) {
  const m = [
    'janvier',
    'février',
    'mars',
    'avril',
    'mai',
    'juin',
    'juillet',
    'août',
    'septembre',
    'octobre',
    'novembre',
    'décembre',
  ];
  return m[d.month - 1];
}

String _capitalize(String s) {
  if (s.isEmpty) return s;
  return s[0].toUpperCase() + s.substring(1);
}
