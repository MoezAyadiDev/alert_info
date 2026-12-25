// The legacy libraries are only imported to read the theme of the apps that
// have not migrated to `material_ui` yet.
// ignore: deprecated_member_use
import 'package:flutter/cupertino.dart' as legacy_cupertino;
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:material_ui/material_ui.dart';

/// The values needed from the theme of the host app.
///
/// `package:material_ui` and `package:flutter/material.dart` declare distinct
/// `Theme` widgets, so the one that is the closest to the context is used.
class HostTheme {
  final Brightness brightness;
  final Color primaryColor;
  final TextStyle? textStyle;

  const HostTheme({
    required this.brightness,
    required this.primaryColor,
    required this.textStyle,
  });

  factory HostTheme.of(BuildContext context) {
    if (_isLegacy(context)) {
      final theme = legacy.Theme.of(context);
      return HostTheme(
        brightness: theme.brightness,
        primaryColor: theme.colorScheme.primary,
        textStyle: theme.textTheme.bodyMedium,
      );
    }
    final theme = Theme.of(context);
    return HostTheme(
      brightness: theme.brightness,
      primaryColor: theme.colorScheme.primary,
      textStyle: theme.textTheme.bodyMedium,
    );
  }

  static bool _isLegacy(BuildContext context) {
    bool isLegacy = false;
    context.visitAncestorElements((element) {
      final widget = element.widget;
      isLegacy =
          widget is legacy.Theme || widget is legacy_cupertino.CupertinoTheme;
      return !isLegacy && widget is! Theme;
    });
    return isLegacy;
  }
}
