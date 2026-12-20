import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import 'core/database/app_session_controller.dart';
import 'core/di/injection_container.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_theme_controller.dart';

class KuttabyApp extends StatefulWidget {
  const KuttabyApp({
    required this.sessionController,
    this.themeController,
    super.key,
  });

  final AppSessionController sessionController;
  final AppThemeController? themeController;

  @override
  State<KuttabyApp> createState() => _KuttabyAppState();
}

class _KuttabyAppState extends State<KuttabyApp> {
  late GoRouter _router;
  late final AppThemeController _themeController;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter();
    _themeController = widget.themeController ?? sl<AppThemeController>();
    widget.sessionController.addListener(_onSessionRestored);
  }

  void _onSessionRestored() {
    final oldRouter = _router;
    setState(() {
      _router = createAppRouter();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => oldRouter.dispose());
  }

  @override
  void dispose() {
    widget.sessionController.removeListener(_onSessionRestored);
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeController,
      builder: (context, themeMode, _) {
        return MaterialApp.router(
          key: ValueKey(widget.sessionController.value),
          title: 'كُتّابي',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: _router,
        );
      },
    );
  }
}
