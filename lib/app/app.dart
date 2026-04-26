import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
import 'package:apk_money_tracker_insan/features/auth/presentation/login_page.dart';
import 'package:apk_money_tracker_insan/features/auth/presentation/onboarding_page.dart';
import 'package:apk_money_tracker_insan/features/home/presentation/home_shell.dart';

class MoneyTrackerApp extends ConsumerWidget {
  const MoneyTrackerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.deepTeal,
          brightness: Brightness.light,
          surface: AppColors.paper,
        ).copyWith(
          primary: AppColors.deepTeal,
          onPrimary: Colors.white,
          secondary: AppColors.coral,
          tertiary: AppColors.mintStrong,
          surface: AppColors.paper,
          onSurface: AppColors.ink,
          outline: const Color(0xFFBFC9C4),
        );

    final baseTextTheme = ThemeData.light().textTheme;
    final textTheme = baseTextTheme.copyWith(
      displayLarge: baseTextTheme.displayLarge?.copyWith(
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
        letterSpacing: -1.4,
      ),
      displayMedium: baseTextTheme.displayMedium?.copyWith(
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
        letterSpacing: -1.2,
      ),
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(color: AppColors.ink),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(color: AppColors.ink),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Insan Money Tracker',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: AppColors.paper,
        textTheme: textTheme,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: AppColors.ink,
          titleTextStyle: textTheme.headlineMedium?.copyWith(fontSize: 28),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white.withValues(alpha: 0.92),
          indicatorColor: AppColors.mint.withValues(alpha: 0.92),
          labelTextStyle: WidgetStatePropertyAll(textTheme.labelMedium),
        ),
      ),
      home: const AppGate(),
    );
  }
}

class AppGate extends ConsumerWidget {
  const AppGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);

    if (!appState.hasCompletedOnboarding) {
      return const OnboardingPage();
    }

    if (!appState.isLoggedIn) {
      return const LoginPage();
    }

    return const HomeShell();
  }
}
