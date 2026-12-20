import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../widgets/splash_brand_view.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconFade;
  late final Animation<double> _iconScale;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _dividerScale;
  late final Animation<double> _subtitleFade;
  late final Animation<Offset> _subtitleSlide;

  Animation<double> _fade(double start, double end) => CurvedAnimation(
    parent: _controller,
    curve: Interval(start, end, curve: Curves.easeOut),
  );

  Animation<Offset> _slide(double start, double end, double dy) =>
      Tween<Offset>(begin: Offset(0, dy), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _iconFade = _fade(0.0, 0.45);
    _iconScale = Tween<double>(begin: 0.78, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
      ),
    );
    _titleFade = _fade(0.28, 0.72);
    _titleSlide = _slide(0.28, 0.72, 0.35);
    _dividerScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 0.82, curve: Curves.easeOutCubic),
    );
    _subtitleFade = _fade(0.55, 0.9);
    _subtitleSlide = _slide(0.55, 0.9, 0.3);
    _controller.addStatusListener(_onAnimationStatus);
    _controller.forward();
  }

  void _onAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      context.go(AppRoutes.dashboardPath);
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_onAnimationStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F766E),
      body: SplashBrandView(
        iconFade: _iconFade,
        iconScale: _iconScale,
        titleFade: _titleFade,
        titleSlide: _titleSlide,
        dividerScale: _dividerScale,
        subtitleFade: _subtitleFade,
        subtitleSlide: _subtitleSlide,
      ),
    );
  }
}
