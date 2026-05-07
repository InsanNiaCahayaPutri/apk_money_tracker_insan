import 'dart:async';

import 'package:flutter/material.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({required this.onFinished, super.key});

  final VoidCallback onFinished;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _contentFade;
  late final Animation<double> _logoFloat;
  late final Animation<double> _ringPulse;
  late final Animation<double> _glowShift;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _logoScale = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.28, curve: Curves.easeOut),
      ),
    );
    _contentFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.16, 0.5, curve: Curves.easeOut),
      ),
    );
    _logoFloat = Tween<double>(begin: -6, end: 8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _ringPulse = Tween<double>(begin: 0.88, end: 1.12).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _glowShift = Tween<double>(begin: -14, end: 14).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _timer = Timer(const Duration(milliseconds: 2600), widget.onFinished);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00342B), Color(0xFF0C5F52), Color(0xFFBEEBE7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 74,
              right: -24,
              child: _SplashGlow(
                animation: _controller,
                size: 152,
                color: Colors.white.withValues(alpha: 0.08),
                blur: 26,
              ),
            ),
            Positioned(
              top: 186,
              left: -38,
              child: _SplashGlow(
                animation: _controller,
                size: 118,
                color: AppColors.coralSoft.withValues(alpha: 0.12),
                blur: 24,
                reverse: true,
              ),
            ),
            Positioned(
              bottom: 156,
              right: 12,
              child: _SplashGlow(
                animation: _controller,
                size: 128,
                color: AppColors.mint.withValues(alpha: 0.1),
                blur: 22,
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 36, 28, 40),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Transform.translate(
                              offset: Offset(_glowShift.value * 0.2, 0),
                              child: Container(
                                width: 208,
                                height: 208,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.white.withValues(alpha: 0.12),
                                      Colors.white.withValues(alpha: 0.03),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Transform.scale(
                              scale: _ringPulse.value,
                              child: Container(
                                width: 184,
                                height: 184,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withValues(alpha: 0.05),
                                ),
                              ),
                            ),
                            Transform.scale(
                              scale: _ringPulse.value * 0.9,
                              child: Container(
                                width: 156,
                                height: 156,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.16),
                                  ),
                                ),
                              ),
                            ),
                            Transform.translate(
                              offset: Offset(0, _logoFloat.value),
                              child: FadeTransition(
                                opacity: _logoFade,
                                child: ScaleTransition(
                                  scale: _logoScale,
                                  child: Container(
                                    width: 132,
                                    height: 132,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(36),
                                      border: Border.all(
                                        color: Colors.white.withValues(alpha: 0.16),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.12),
                                          blurRadius: 26,
                                          offset: const Offset(0, 16),
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(28),
                                        child: Image.asset(
                                          'assets/images/app_logo.png',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 26),
                        FadeTransition(
                          opacity: _contentFade,
                          child: Text(
                            'SanMoney Tracker',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.displayMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -1.2,
                                ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        FadeTransition(
                          opacity: _contentFade,
                          child: Text(
                            context.strings.isEnglish
                                ? 'Personal money tracker for daily records and cleaner spending control.'
                                : 'Pencatat keuangan pribadi untuk transaksi harian dan kontrol pengeluaran yang lebih rapi.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.white.withValues(alpha: 0.86),
                              height: 1.55,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Spacer(),
                        FadeTransition(
                          opacity: _contentFade,
                          child: Column(
                            children: [
                              SizedBox(
                                width: 34,
                                height: 34,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CircularProgressIndicator(
                                      strokeWidth: 2.4,
                                      value: (_controller.value + 0.1) % 1,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                            AppColors.coralSoft,
                                          ),
                                      backgroundColor: Colors.white.withValues(
                                        alpha: 0.18,
                                      ),
                                    ),
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                context.strings.splashLoading,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SplashGlow extends StatelessWidget {
  const _SplashGlow({
    required this.animation,
    required this.size,
    required this.color,
    required this.blur,
    this.reverse = false,
  });

  final Animation<double> animation;
  final double size;
  final Color color;
  final double blur;
  final bool reverse;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final value = reverse ? 1 - animation.value : animation.value;
        final shift = (value - 0.5) * 12;
        return Transform.translate(
          offset: Offset(0, shift),
          child: child,
        );
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color,
              color.withValues(alpha: color.a * 0.45),
              Colors.transparent,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: color,
              blurRadius: blur,
              spreadRadius: 2,
            ),
          ],
        ),
      ),
    );
  }
}
