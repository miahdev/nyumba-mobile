import 'package:flutter/material.dart';

import '../../data/demo_catalog.dart';
import '../../models/invoice.dart';
import '../../theme/app_theme.dart';
import '../finance/payments_list_screen.dart';
import '../finance/payment_summary_screen.dart';
import '../properties/properties_list_screen.dart';
import '../properties/property_detail_screen.dart';
import '../support/complaint_screen.dart';

const String kAcaciasFeaturedImage =
    'lib/media/3d-modern-lounge-interior.jpg';

/// Photo derrière le bandeau bleu (métrique paiements).
const String kHomeHeaderBackgroundImage =
    'lib/media/joyful-black-young-girlfriends-hugging-couch-home.jpg';

const String kLoyersChargesCardImage =
    'lib/media/young-girl-reading-paperwork-containing-economic-graphs-studio-background.jpg';

const String kBiensAlertesCardImage =
    'lib/media/cozy-house-concept-with-wooden-toy-house.jpg';

/// Échelle UI pour petits téléphones (ex. iPhone 11 / 12).
class _HomeScale {
  const _HomeScale._({
    required this.headerHeight,
    required this.sheetOverlap,
    required this.metricFontSize,
    required this.subtitleFontSize,
    required this.sectionGap,
    required this.headerHorizontalPad,
    required this.headerTopPad,
    required this.gridPaddingH,
    required this.gridPaddingTop,
    required this.gridPaddingBottom,
    required this.gridMainSpacing,
    required this.gridCrossSpacing,
    required this.gridAspectRatio,
    required this.quickIconSize,
    required this.quickLabelSize,
    required this.quickBarVerticalPad,
    required this.pillAvatarRadius,
    required this.pillNameFontSize,
    required this.pillBellIconSize,
    required this.bottomScrollExtra,
    required this.tightHeader,
    required this.denseTiles,
    required this.cornerRadius,
  });

  factory _HomeScale.of(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;
    final top = mq.padding.top;
    final bottom = mq.padding.bottom;

    final phone = w <= 430 && h <= 920;
    final narrow = w < 400;

    final frac = narrow ? 0.32 : (phone ? 0.345 : 0.37);
    final headerMin = narrow ? 218.0 : 242.0;
    final headerMax = phone ? (narrow ? 282.0 : 300.0) : 360.0;
    final headerHeight =
        (h * frac).clamp(headerMin, headerMax) + top * (narrow ? 0.04 : 0.085);

    return _HomeScale._(
      headerHeight: headerHeight,
      sheetOverlap: narrow ? 22.0 : 34.0,
      metricFontSize: narrow ? 26.0 : (phone ? 30.0 : 34.0),
      subtitleFontSize: narrow ? 12.5 : 14.5,
      sectionGap: narrow ? 10.0 : 18.0,
      headerHorizontalPad: narrow ? 10.0 : 16.0,
      headerTopPad: narrow ? 6.0 : 10.0,
      gridPaddingH: narrow ? 12.0 : 18.0,
      gridPaddingTop: narrow ? 14.0 : 22.0,
      gridPaddingBottom: narrow ? 10.0 : 12.0,
      gridMainSpacing: narrow ? 10.0 : 14.0,
      gridCrossSpacing: narrow ? 10.0 : 14.0,
      gridAspectRatio: narrow ? 0.78 : (phone ? 0.86 : 0.92),
      quickIconSize: narrow ? 22.0 : 26.0,
      quickLabelSize: narrow ? 9.8 : 11.5,
      quickBarVerticalPad: narrow ? 8.0 : 14.0,
      pillAvatarRadius: narrow ? 18.0 : 22.0,
      pillNameFontSize: narrow ? 17.0 : 20.0,
      pillBellIconSize: narrow ? 22.0 : 26.0,
      bottomScrollExtra: 72.0 + bottom + (narrow ? 4.0 : 0.0),
      tightHeader: phone,
      denseTiles: narrow,
      cornerRadius: narrow ? 22.0 : 28.0,
    );
  }

  final double headerHeight;
  final double sheetOverlap;
  final double metricFontSize;
  final double subtitleFontSize;
  final double sectionGap;
  final double headerHorizontalPad;
  final double headerTopPad;
  final double gridPaddingH;
  final double gridPaddingTop;
  final double gridPaddingBottom;
  final double gridMainSpacing;
  final double gridCrossSpacing;
  final double gridAspectRatio;
  final double quickIconSize;
  final double quickLabelSize;
  final double quickBarVerticalPad;
  final double pillAvatarRadius;
  final double pillNameFontSize;
  final double pillBellIconSize;
  final double bottomScrollExtra;
  final bool tightHeader;
  final bool denseTiles;
  final double cornerRadius;
}

/// Accueil type tableau de bord : bandeau bleu, pilule profil, actions rapides, grille 2×2.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onOpenProfile});

  final VoidCallback? onOpenProfile;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

abstract final class _DashColors {
  static const Color headerBlue = Color(0xFF2E4494);
  static const Color headerBlueDeep = Color(0xFF243A7A);
  static const Color pinkBlob = Color(0xFFFF9EC7);
  static const Color pinkBlob2 = Color(0xFFFFB8D9);
  static const Color actionBlue = Color(0xFF2563EB);
  static const Color cardPink = Color(0xFFFFE4EC);
  static const Color cardOrange = Color(0xFFFFEDD5);
  static const Color cardPurple = Color(0xFFE9E5FF);
  static const Color cardGreen = Color(0xFFD8F5E4);
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final sc = _HomeScale.of(context);
    final top = MediaQuery.paddingOf(context).top;

    final pending = DemoCatalog.invoices
        .where((e) => e.status == InvoiceStatus.pending)
        .toList();
    final pendingTotal =
        pending.fold<double>(0, (a, b) => a + b.amount);
    final nProps = DemoCatalog.properties.length;

    final headerBody = Padding(
      padding: EdgeInsets.fromLTRB(
        sc.headerHorizontalPad,
        sc.headerTopPad,
        sc.headerHorizontalPad,
        8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          _StatusPill(
            displayName: 'bbo',
            avatarRadius: sc.pillAvatarRadius,
            nameFontSize: sc.pillNameFontSize,
            bellIconSize: sc.pillBellIconSize,
            onAvatarTap: () => widget.onOpenProfile?.call(),
            onNotificationsTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications : à brancher'),
                ),
              );
            },
          ),
          SizedBox(height: sc.sectionGap),
          Text(
            pending.isEmpty
                ? 'À jour'
                : '${pendingTotal.toStringAsFixed(0)} €',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: sc.metricFontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              height: 1.05,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
          SizedBox(height: sc.sectionGap > 14 ? 8 : 6),
          Text(
            pending.isEmpty
                ? 'Aucune échéance en attente'
                : '${pending.length} paiement${pending.length > 1 ? 's' : ''} à régler ce mois-ci',
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.92),
              fontSize: sc.subtitleFontSize,
              fontWeight: FontWeight.w500,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
          ),
          SizedBox(height: sc.sectionGap),
          _QuickActionsBar(
            iconSize: sc.quickIconSize,
            labelFontSize: sc.quickLabelSize,
            verticalPadding: sc.quickBarVerticalPad,
            onBiens: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const PaymentsListScreen(),
              ),
            ),
            onPaiements: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const PaymentsListScreen(),
              ),
            ),
            onMonToit: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Mon toit : à brancher'),
                ),
              );
            },
          ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F7),
      body: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: sc.headerHeight,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    kHomeHeaderBackgroundImage,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.15),
                    filterQuality: FilterQuality.high,
                    gaplessPlayback: true,
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          _DashColors.headerBlue.withValues(alpha: 0.38),
                          _DashColors.headerBlueDeep.withValues(alpha: 0.58),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: -60,
                  right: -50,
                  child: IgnorePointer(
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _DashColors.pinkBlob.withValues(alpha: 0.38),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 90,
                  left: -70,
                  child: IgnorePointer(
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _DashColors.pinkBlob2.withValues(alpha: 0.32),
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: sc.tightHeader
                      ? SizedBox(
                          height: (sc.headerHeight - top).clamp(120.0, sc.headerHeight),
                          width: double.infinity,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.topCenter,
                            child: headerBody,
                          ),
                        )
                      : headerBody,
                ),
              ],
            ),
          ),
          Positioned(
            top: sc.headerHeight - sc.sheetOverlap,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(sc.cornerRadius),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(sc.cornerRadius),
                ),
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        sc.gridPaddingH,
                        sc.gridPaddingTop,
                        sc.gridPaddingH,
                        sc.gridPaddingBottom,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: sc.gridMainSpacing,
                          crossAxisSpacing: sc.gridCrossSpacing,
                          childAspectRatio: sc.gridAspectRatio,
                        ),
                        delegate: SliverChildListDelegate([
                          _FeatureTile(
                            bg: _DashColors.cardPink,
                            accent: const Color(0xFFDC2626),
                            icon: Icons.maps_home_work_rounded,
                            headerImageAsset: kBiensAlertesCardImage,
                            headerImageAlignment: Alignment.center,
                            dense: sc.denseTiles,
                            title: 'Biens & alertes',
                            stat1: '$nProps bien${nProps > 1 ? 's' : ''}',
                            stat2: pending.isEmpty
                                ? 'Rien à signaler'
                                : '${pending.length} en attente',
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const PropertiesListScreen(),
                              ),
                            ),
                          ),
                          _FeatureTile(
                            bg: _DashColors.cardOrange,
                            accent: const Color(0xFFEA580C),
                            icon: Icons.account_balance_wallet_rounded,
                            headerImageAsset: kLoyersChargesCardImage,
                            dense: sc.denseTiles,
                            title: 'Loyers & charges',
                            stat1: '${DemoCatalog.invoices.length} factures',
                            stat2: 'Voir paiements',
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const PaymentsListScreen(),
                              ),
                            ),
                          ),
                          _FeatureTile(
                            bg: _DashColors.cardPurple,
                            accent: _DashColors.actionBlue,
                            icon: Icons.location_on_outlined,
                            dense: sc.denseTiles,
                            title: 'Mes logements',
                            stat1: '$nProps adresse${nProps > 1 ? 's' : ''}',
                            stat2: 'Carte & détails',
                            onTap: () {
                              final p = DemoCatalog.propertyById('p1');
                              if (p != null) {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        PropertyDetailScreen(property: p),
                                  ),
                                );
                              }
                            },
                          ),
                          _FeatureTile(
                            bg: _DashColors.cardGreen,
                            accent: const Color(0xFF16A34A),
                            icon: Icons.verified_user_outlined,
                            dense: sc.denseTiles,
                            title: 'Sécurité & dossier',
                            stat1: 'Plaintes & preuves',
                            stat2: '8 actions possibles',
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const ComplaintScreen(),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ),
                    if (pending.isNotEmpty)
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          sc.gridPaddingH,
                          8,
                          sc.gridPaddingH,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            'Prochaines échéances',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.title,
                                ),
                          ),
                        ),
                      ),
                    if (pending.isNotEmpty)
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, i) {
                            final inv = pending[i];
                            return Padding(
                              padding: EdgeInsets.fromLTRB(
                                sc.gridPaddingH,
                                10,
                                sc.gridPaddingH,
                                0,
                              ),
                              child: _PendingInvoiceRow(
                                invoice: inv,
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        PaymentSummaryScreen(invoice: inv),
                                  ),
                                ),
                              ),
                            );
                          },
                          childCount: pending.length.clamp(0, 3),
                        ),
                      ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          sc.gridPaddingH,
                          20,
                          sc.gridPaddingH,
                          sc.bottomScrollExtra,
                        ),
                        child: Material(
                          borderRadius: BorderRadius.circular(18),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {
                              final p = DemoCatalog.propertyById('p1');
                              if (p == null) return;
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      PropertyDetailScreen(property: p),
                                ),
                              );
                            },
                            child: Ink(
                              height: sc.denseTiles ? 108 : 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                image: const DecorationImage(
                                  image: AssetImage(kAcaciasFeaturedImage),
                                  fit: BoxFit.cover,
                                  alignment: Alignment.center,
                                ),
                              ),
                              child: Container(
                                alignment: Alignment.bottomLeft,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.55),
                                    ],
                                  ),
                                ),
                                child: Text(
                                  'Résidence Les Acacias',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: sc.denseTiles ? 14.5 : 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.displayName,
    required this.avatarRadius,
    required this.nameFontSize,
    required this.bellIconSize,
    required this.onAvatarTap,
    required this.onNotificationsTap,
  });

  final String displayName;
  final double avatarRadius;
  final double nameFontSize;
  final double bellIconSize;
  final VoidCallback onAvatarTap;
  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final initial = displayName.trim().isNotEmpty
        ? displayName.trim()[0].toUpperCase()
        : '?';

    return Material(
      elevation: 6,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(999),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onAvatarTap,
                customBorder: const CircleBorder(),
                child: CircleAvatar(
                  radius: avatarRadius,
                  backgroundColor: AppColors.purpleLight,
                  child: Text(
                    initial,
                    style: TextStyle(
                      fontSize: avatarRadius * 0.82,
                      fontWeight: FontWeight.w800,
                      color: AppColors.brand,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: nameFontSize,
                  color: AppColors.title,
                  letterSpacing: 0.2,
                ),
              ),
            ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onNotificationsTap,
                customBorder: const CircleBorder(),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        Icons.notifications_outlined,
                        color: Colors.grey.shade800,
                        size: bellIconSize,
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: bellIconSize * 0.31,
                          height: bellIconSize * 0.31,
                          decoration: const BoxDecoration(
                            color: Color(0xFF2563EB),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionsBar extends StatelessWidget {
  const _QuickActionsBar({
    required this.iconSize,
    required this.labelFontSize,
    required this.verticalPadding,
    required this.onBiens,
    required this.onPaiements,
    required this.onMonToit,
  });

  final double iconSize;
  final double labelFontSize;
  final double verticalPadding;
  final VoidCallback onBiens;
  final VoidCallback onPaiements;
  final VoidCallback onMonToit;

  @override
  Widget build(BuildContext context) {
    Widget cell(IconData icon, String label, VoidCallback onTap) {
      return Expanded(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: _DashColors.actionBlue, size: iconSize),
                SizedBox(height: iconSize > 24 ? 8 : 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: labelFontSize,
                    fontWeight: FontWeight.w700,
                    color: AppColors.title,
                    height: 1.12,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Material(
      elevation: 5,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(18),
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: verticalPadding),
        child: Row(
          children: [
            cell(Icons.payments_rounded, 'Payer mes factures', onBiens),
            Container(
              width: 1,
              height: iconSize + 18,
              color: const Color(0xFFE5E7EB),
            ),
            cell(
              Icons.account_balance_wallet_rounded,
              'Paiements',
              onPaiements,
            ),
            Container(
              width: 1,
              height: iconSize + 18,
              color: const Color(0xFFE5E7EB),
            ),
            cell(Icons.roofing_rounded, 'Mon toit', onMonToit),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.bg,
    required this.accent,
    required this.icon,
    required this.title,
    required this.stat1,
    required this.stat2,
    required this.onTap,
    this.headerImageAsset,
    this.headerImageAlignment,
    this.dense = false,
  });

  final Color bg;
  final Color accent;
  final IconData icon;
  final String? headerImageAsset;
  final Alignment? headerImageAlignment;
  final bool dense;
  final String title;
  final String stat1;
  final String stat2;
  final VoidCallback onTap;

  double get _titleSize => dense ? 13.5 : 15;
  double get _stat1Size => dense ? 11 : 12;
  double get _stat2Size => dense ? 10.5 : 11.5;
  EdgeInsets get _textPadding =>
      dense ? const EdgeInsets.fromLTRB(10, 8, 10, 10) : const EdgeInsets.fromLTRB(12, 10, 12, 12);
  EdgeInsets get _iconPadding =>
      dense ? const EdgeInsets.fromLTRB(12, 12, 12, 10) : const EdgeInsets.fromLTRB(14, 14, 14, 12);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: headerImageAsset != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 5,
                    child: Image.asset(
                      headerImageAsset!,
                      fit: BoxFit.cover,
                      alignment:
                          headerImageAlignment ?? const Alignment(0.2, -0.15),
                      filterQuality: FilterQuality.high,
                      errorBuilder: (_, __, ___) => ColoredBox(
                        color: bg,
                        child: Icon(icon, color: accent, size: dense ? 34 : 40),
                      ),
                    ),
                  ),
                  Padding(
                    padding: _textPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: _titleSize,
                            height: 1.2,
                            color: AppColors.title,
                          ),
                        ),
                        SizedBox(height: dense ? 4 : 6),
                        Text(
                          stat1,
                          style: TextStyle(
                            fontSize: _stat1Size,
                            fontWeight: FontWeight.w700,
                            color: accent.withValues(alpha: 0.95),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          stat2,
                          style: TextStyle(
                            fontSize: _stat2Size,
                            fontWeight: FontWeight.w600,
                            color: accent.withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Padding(
                padding: _iconPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, color: accent, size: dense ? 24 : 28),
                    const Spacer(),
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: _titleSize,
                        height: 1.2,
                        color: AppColors.title,
                      ),
                    ),
                    SizedBox(height: dense ? 6 : 8),
                    Text(
                      stat1,
                      style: TextStyle(
                        fontSize: _stat1Size,
                        fontWeight: FontWeight.w700,
                        color: accent.withValues(alpha: 0.95),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      stat2,
                      style: TextStyle(
                        fontSize: _stat2Size,
                        fontWeight: FontWeight.w600,
                        color: accent.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _PendingInvoiceRow extends StatelessWidget {
  const _PendingInvoiceRow({required this.invoice, required this.onTap});

  final DemoInvoice invoice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF9FAFB),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      invoice.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      invoice.propertyName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.subtitle,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${invoice.amount.toStringAsFixed(0)} €',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: AppColors.brand,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
