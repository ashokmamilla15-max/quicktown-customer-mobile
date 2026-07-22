import 'package:flutter/material.dart';

/// Central theme definition. Real brand colors/typography arrive once
/// branding is finalized (flagged as an open item in the PRD) — using
/// a neutral placeholder seed color until then.
class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
        brightness: Brightness.light,
      );
}
