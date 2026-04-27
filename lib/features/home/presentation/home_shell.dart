import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/features/home/presentation/dashboard_page.dart';
import 'package:apk_money_tracker_insan/features/home/presentation/entry_page.dart';
import 'package:apk_money_tracker_insan/features/home/presentation/journal_page.dart';
import 'package:apk_money_tracker_insan/features/home/presentation/profile_page.dart';
import 'package:apk_money_tracker_insan/features/home/presentation/statistics_page.dart';

class HomeShell extends ConsumerWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
    final screens = const [
      DashboardPage(),
      EntryPage(),
      JournalPage(),
      StatisticsPage(),
      ProfilePage(),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: appState.currentIndex, children: screens),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: NavigationBar(
            selectedIndex: appState.currentIndex,
            height: 78,
            onDestinationSelected: (index) =>
                ref.read(appStateProvider.notifier).setCurrentIndex(index),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_rounded),
                label: strings.home,
              ),
              NavigationDestination(
                icon: const Icon(Icons.add_circle_rounded),
                label: strings.transactions,
              ),
              NavigationDestination(
                icon: const Icon(Icons.receipt_long_rounded),
                label: strings.journal,
              ),
              NavigationDestination(
                icon: const Icon(Icons.bar_chart_rounded),
                label: strings.statistics,
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_rounded),
                label: strings.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
