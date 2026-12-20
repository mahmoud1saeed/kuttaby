import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import 'core/database/app_session_controller.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class KuttabyApp extends StatefulWidget {
  const KuttabyApp({required this.sessionController, super.key});

  final AppSessionController sessionController;

  @override
  State<KuttabyApp> createState() => _KuttabyAppState();
}

class _KuttabyAppState extends State<KuttabyApp> {
  late GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter();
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
    return MaterialApp.router(
      key: ValueKey(widget.sessionController.value),
      title: 'كُتّابي',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: _router,
    );
  }
}
