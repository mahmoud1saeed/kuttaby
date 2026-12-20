import 'package:flutter/material.dart';

class SplashBrandView extends StatelessWidget {
  const SplashBrandView({
    super.key,
    required this.iconFade,
    required this.iconScale,
    required this.titleFade,
    required this.titleSlide,
    required this.dividerScale,
    required this.subtitleFade,
    required this.subtitleSlide,
  });

  static const Color _bgTop = Color(0xFF0F766E);
  static const Color _bgBottom = Color(0xFF115E59);
  static const Color _gold = Color(0xFFE5C17A);

  final Animation<double> iconFade;
  final Animation<double> iconScale;
  final Animation<double> titleFade;
  final Animation<Offset> titleSlide;
  final Animation<double> dividerScale;
  final Animation<double> subtitleFade;
  final Animation<Offset> subtitleSlide;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_bgTop, _bgBottom],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeTransition(
              opacity: iconFade,
              child: ScaleTransition(
                scale: iconScale,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: _gold.withValues(alpha: 0.35),
                      width: 1.5,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 28,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(27),
                    child: Image.asset(
                      'assets/icon/app_icon.jpg',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: titleFade,
              child: SlideTransition(
                position: titleSlide,
                child: const Text(
                  'دار الفاروق',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: _gold,
                    height: 1.25,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            AnimatedBuilder(
              animation: dividerScale,
              builder: (_, _) => Transform.scale(
                scaleX: dividerScale.value,
                child: Container(
                  width: 132,
                  height: 1.5,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _gold.withValues(alpha: 0.0),
                        _gold,
                        _gold.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FadeTransition(
              opacity: subtitleFade,
              child: SlideTransition(
                position: subtitleSlide,
                child: Text(
                  'لتحفيظ القرآن الكريم',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.85),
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
