import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
    final summary = buildSummary(appState.transactions);
    final recentTransactions = appState.transactions.take(4).toList();
    final currentDateLabel = formatLongDateLabel(
      DateTime.now(),
      languageCode: strings.languageCode,
    );

    return AppCanvas(
      title: strings.dashboardTitle,
      subtitle: currentDateLabel,
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BalanceHeroCard(summary: summary),
          const SizedBox(height: 20),
          const PromoCarousel(),
          const SizedBox(height: 24),
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthSectionLabel(strings.dashboardAccessLabel),
                const SizedBox(height: 14),
                QuickActionCard(
                  title: strings.dashboardAddTransactionTitle,
                  subtitle: strings.dashboardAddTransactionSubtitle,
                  icon: Icons.south_west_rounded,
                  color: const Color(0xFFA2CFCB),
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(1),
                ),
                const SizedBox(height: 14),
                QuickActionCard(
                  title: strings.dashboardOpenStatisticsTitle,
                  subtitle: strings.dashboardOpenStatisticsSubtitle,
                  icon: Icons.bar_chart_rounded,
                  color: const Color(0xFFFFDBD0),
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionTitle(
            title: strings.dashboardRecent,
            actionLabel: strings.dashboardOpenJournal,
            onTap: () => ref.read(appStateProvider.notifier).setCurrentIndex(2),
          ),
          const SizedBox(height: 12),
          if (recentTransactions.isEmpty)
            SectionPanel(
              padding: const EdgeInsets.all(20),
              child: Text(strings.dashboardEmptyState),
            ),
          ...recentTransactions.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TransactionTile(
                entry: entry,
                onEdit: () async {
                  final updatedEntry = await showTransactionEditorSheet(
                    context: context,
                    entry: entry,
                  );

                  if (updatedEntry != null && context.mounted) {
                    ref
                        .read(appStateProvider.notifier)
                        .updateTransaction(updatedEntry);
                  }
                },
                onDelete: () {
                  ref
                      .read(appStateProvider.notifier)
                      .deleteTransaction(entry.id);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PromoCarousel extends StatefulWidget {
  const PromoCarousel({super.key});

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final PageController _controller = PageController(viewportFraction: 0.92);
  int _currentIndex = 0;
  Timer? _autoScrollTimer;
  static const _items = [
    (icon: Icons.flash_on_rounded, color: Color(0xFFFFDCCF)),
    (icon: Icons.query_stats_rounded, color: Color(0xFFCFEFE9)),
    (icon: Icons.tune_rounded, color: Color(0xFFE7F0FF)),
  ];

  @override
  void initState() {
    super.initState();
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_controller.hasClients) {
        return;
      }
      final nextPage = (_currentIndex + 1) % _items.length;
      _controller.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 520),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Column(
      children: [
        SizedBox(
          height: 164,
          child: PageView.builder(
            controller: _controller,
            itemCount: _items.length,
            onPageChanged: (value) {
              setState(() {
                _currentIndex = value;
              });
            },
            itemBuilder: (context, index) {
              final item = _items[index];
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final page =
                        _controller.hasClients &&
                            _controller.position.hasContentDimensions
                        ? (_controller.page ?? _currentIndex.toDouble())
                        : _currentIndex.toDouble();
                    final distance = (page - index).abs().clamp(0.0, 1.0);
                    final scale = 1 - (distance * 0.04);
                    final opacity = 1 - (distance * 0.16);
                    return Transform.scale(
                      scale: scale,
                      child: Opacity(opacity: opacity, child: child),
                    );
                  },
                  child: Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: item.color,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: item.color.withValues(alpha: 0.34),
                              blurRadius: 28,
                              offset: const Offset(0, 18),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    strings.promoTitle(index),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(strings.promoSubtitle(index)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            _PromoIconBadge(
                              icon: item.icon,
                              color: item.color,
                              active: index == _currentIndex,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 16,
                        right: 24,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: 0.92,
                            end: index == _currentIndex ? 1.06 : 0.96,
                          ),
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeOut,
                          builder: (context, value, child) {
                            return Transform.scale(scale: value, child: child);
                          },
                          child: Container(
                            width: 74,
                            height: 74,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_items.length, (index) {
            final active = index == _currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              width: active ? 26 : 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: active
                    ? const Color(0xFF004D40)
                    : const Color(0xFFB7C6C0),
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _PromoIconBadge extends StatelessWidget {
  const _PromoIconBadge({
    required this.icon,
    required this.color,
    required this.active,
  });

  final IconData icon;
  final Color color;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      width: active ? 62 : 56,
      height: active ? 62 : 56,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: active ? 0.36 : 0.18),
            blurRadius: active ? 18 : 10,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.94, end: active ? 1 : 0.96),
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
        builder: (context, value, child) {
          return Transform.scale(scale: value, child: child);
        },
        child: Icon(icon, color: const Color(0xFF1B1C1A)),
      ),
    );
  }
}

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.58),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: const Color(0xFF1B1C1A)),
            ),
            const SizedBox(height: 18),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}
