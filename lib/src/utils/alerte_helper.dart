import 'dart:math';

import 'package:alert_info/alert_info.dart';
import 'package:alert_info/src/utils/host_theme.dart';
import 'package:material_ui/material_ui.dart';

class AlerteHelper {
  final String text;
  final MessagePosition position;
  final double padding;
  final int duration;
  final String? action;
  final VoidCallback? actionCallback;
  final TypeInfo typeInfo;
  late IconData icon;
  late ColorScheme scheme;

  late Color _backgroundColor;
  late Color _textColor;
  late Color _iconColor;
  late Color _actionColor;
  late double maxWidth;
  late bool isThemeDark;
  late double maxHeight;
  late TextStyle textStyle;

  AlerteHelper({
    required BuildContext context,
    required this.text,
    required this.position,
    required this.padding,
    required this.duration,
    required this.action,
    required this.actionCallback,
    required this.typeInfo,
    IconData? icon,
    required Color? backgroundColor,
    required Color? textColor,
    required Color? iconColor,
    required Color? actionColor,
  }) {
    final size = MediaQuery.of(context).size;
    maxWidth = size.width;
    maxHeight = size.height;
    final HostTheme theme = HostTheme.of(context);
    isThemeDark = theme.brightness == Brightness.dark;
    scheme = ColorScheme.fromSeed(
      seedColor: theme.primaryColor,
      brightness: isThemeDark ? Brightness.light : Brightness.dark,
    );
    _backgroundColor = backgroundColor ?? scheme.surface;
    _textColor = textColor ?? scheme.onSurface;
    textStyle = (theme.textStyle ?? const TextStyle()).copyWith(
      color: _textColor,
    );
    _iconColor = iconColor ?? _getIconColor();
    _actionColor = actionColor ?? scheme.primary;
    this.icon = icon ?? _getIcon();
  }

  Color get backgroundColor => _backgroundColor;
  Color get textColor => _textColor;
  Color get iconColor => _iconColor;
  Color get actionColor => _actionColor;

  IconData _getIcon() {
    switch (typeInfo) {
      case TypeInfo.info:
        return Icons.error_outline;
      case TypeInfo.warning:
        return Icons.warning_amber_rounded;
      case TypeInfo.success:
        return Icons.check_circle_outline;
      case TypeInfo.error:
        return Icons.help_outline;
    }
  }

  Color _getIconColor() {
    switch (typeInfo) {
      case TypeInfo.info:
        return (isThemeDark ? Colors.green : Colors.greenAccent);
      case TypeInfo.warning:
        return (isThemeDark ? Colors.orange : Colors.orangeAccent);
      case TypeInfo.success:
        return (isThemeDark ? Colors.green : Colors.greenAccent);
      case TypeInfo.error:
        return (isThemeDark ? Colors.red : Colors.redAccent);
    }
  }

  /// The largest width of the alert, keeping a margin on narrow screens.
  double get maxAlertWidth => max(100, min(400, maxWidth - 20));

  bool get isTop => position == MessagePosition.top;
}
