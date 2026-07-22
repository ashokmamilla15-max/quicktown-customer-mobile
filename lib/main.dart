import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme/app_theme.dart';

// Phase 1 scaffold only: boots a MaterialApp with the three launch
// locales wired up and a placeholder home screen. Real navigation
// (go_router), state management (riverpod), and API integration are
// added starting Phase 3 (auth) / Phase 6 (catalog/home).
void main() {
  runApp(const QuickTownApp());
}

class QuickTownApp extends StatelessWidget {
  const QuickTownApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickTown',
      theme: AppTheme.light,
      supportedLocales: const [
        Locale('en'),
        Locale('te'),
        Locale('hi'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        // AppLocalizations.delegate — enabled once `flutter gen-l10n`
        // has been run locally (requires the Flutter SDK, which this
        // scaffolding environment does not have).
      ],
      home: const _ScaffoldPlaceholder(),
    );
  }
}

/// Temporary placeholder home screen — replaced by the real home
/// screen (search, categories, banners, recommendations) in Phase 6.
class _ScaffoldPlaceholder extends StatelessWidget {
  const _ScaffoldPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('QuickTown — Phase 1 scaffold. No features implemented yet.'),
      ),
    );
  }
}
