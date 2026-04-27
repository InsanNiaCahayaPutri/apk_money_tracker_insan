import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
import 'package:apk_money_tracker_insan/features/auth/presentation/initial_setup_page.dart';
import 'package:apk_money_tracker_insan/features/auth/presentation/login_page.dart';
import 'package:apk_money_tracker_insan/features/auth/presentation/onboarding_page.dart';
import 'package:apk_money_tracker_insan/features/auth/presentation/splash_screen.dart';
import 'package:apk_money_tracker_insan/features/home/presentation/home_shell.dart';

class MoneyTrackerApp extends ConsumerWidget {
  const MoneyTrackerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final isDark = appState.settings.darkModeEnabled;
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.deepTeal,
          brightness: isDark ? Brightness.dark : Brightness.light,
          surface: isDark ? const Color(0xFF111715) : AppColors.paper,
        ).copyWith(
          primary: AppColors.deepTeal,
          onPrimary: Colors.white,
          secondary: AppColors.coral,
          tertiary: AppColors.mintStrong,
          surface: isDark ? const Color(0xFF111715) : AppColors.paper,
          onSurface: isDark ? const Color(0xFFF3F1EE) : AppColors.ink,
          outline: const Color(0xFFBFC9C4),
        );

    final baseTextTheme = isDark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;
    final appTextColor = colorScheme.onSurface;
    final textTheme = baseTextTheme.copyWith(
      displayLarge: baseTextTheme.displayLarge?.copyWith(
        fontWeight: FontWeight.w800,
        color: appTextColor,
        letterSpacing: -1.4,
      ),
      displayMedium: baseTextTheme.displayMedium?.copyWith(
        fontWeight: FontWeight.w800,
        color: appTextColor,
        letterSpacing: -1.2,
      ),
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: appTextColor,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: appTextColor,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: appTextColor,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: appTextColor,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(color: appTextColor),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(color: appTextColor),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        color: appTextColor,
        fontWeight: FontWeight.w700,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Insan Money Tracker',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: isDark
            ? const Color(0xFF0B100F)
            : AppColors.paper,
        textTheme: textTheme,
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.deepTeal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: appTextColor,
            side: BorderSide(
              color: isDark ? const Color(0xFF29433D) : AppColors.mintStrong,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: isDark ? const Color(0xFF18201D) : AppColors.paperElevated,
          labelStyle: TextStyle(
            color: appTextColor.withValues(alpha: 0.72),
            fontWeight: FontWeight.w600,
          ),
          hintStyle: TextStyle(color: appTextColor.withValues(alpha: 0.48)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide(
              color: AppColors.deepTeal.withValues(alpha: 0.32),
              width: 1.2,
            ),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: isDark ? const Color(0xFFF3F1EE) : AppColors.ink,
          titleTextStyle: textTheme.headlineMedium?.copyWith(fontSize: 28),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: (isDark ? const Color(0xFF1A2320) : Colors.white)
              .withValues(alpha: 0.92),
          indicatorColor: (isDark ? AppColors.deepTeal : AppColors.mint)
              .withValues(alpha: 0.92),
          labelTextStyle: WidgetStatePropertyAll(textTheme.labelMedium),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.deepTeal;
            }
            return isDark ? const Color(0xFF1D2926) : AppColors.paperElevated;
          }),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
      home: const AppLaunchFlow(),
    );
  }
}

class AppLaunchFlow extends StatefulWidget {
  const AppLaunchFlow({super.key});

  @override
  State<AppLaunchFlow> createState() => _AppLaunchFlowState();
}

class _AppLaunchFlowState extends State<AppLaunchFlow> {
  bool _showSplash = true;

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      return SplashScreen(
        onFinished: () {
          if (!mounted) {
            return;
          }
          setState(() {
            _showSplash = false;
          });
        },
      );
    }

    return const AppGate();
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

    if (!appState.hasCompletedInitialSetup) {
      return const InitialSetupPage();
    }

    return const HomeShell();
  }
}
