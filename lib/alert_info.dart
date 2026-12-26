import 'package:alert_info/src/utils/alerte_helper.dart';
import 'package:alert_info/src/widgets/alerte_info_widget.dart';
import 'package:material_ui/material_ui.dart';

enum MessagePosition { top, bottom }

enum TypeInfo { warning, error, success, info }

OverlayEntry? _currentEntry;

void _removeCurrentEntry() {
  _currentEntry
    ?..remove()
    ..dispose();
  _currentEntry = null;
}

class AlertInfo {
  ///represents a handle to the location of a widget in the widget tree
  final BuildContext context;

  ///The text to be displayed
  final String text;

  ///The position of the alert info `Top` or `Bottom`
  ///
  ///By default is [MessagePosition.top]
  ///
  ///to display the alert info at the bottom
  ///use [MessagePosition.bottom]
  final MessagePosition position;

  ///The padding from top or bottom
  ///
  ///by default `padding = 30`
  final double padding;

  ///The duration in seconds of the alert info
  ///
  ///by default `duration = 3` seconds
  final int duration;

  ///Optional : background color
  ///
  ///by default the `inverseSurface` color of the app theme
  final Color? backgroundColor;

  ///Optional : text color
  ///
  ///by default the `onInverseSurface` color of the app theme
  ///
  final Color? textColor;

  ///Optional : icon color
  ///
  ///by default depends on [TypeInfo] and [ThemeMode]
  ///
  /// - `info` : ThemeMode is dark `green` else `greenAccent`
  /// - `success` : ThemeMode is dark `green` else `greenAccent`
  /// - `warning` : ThemeMode is dark `orange` else `orangeAccent`
  /// - `error` : ThemeMode is dark `red` else `redAccent`
  final Color? iconColor;

  /// Optional : action color
  ///
  /// by default the `inversePrimary` color of the app theme
  final Color? actionColor;

  /// Optional : text of the action button, not displayed when null
  final String? action;

  /// Optional callback that is called when the [action] is clicked.
  final VoidCallback? actionCallback;

  /// Optional : icon to display
  ///
  /// by default depends on [TypeInfo]
  final IconData? icon;

  /// Optional : [TypeInfo] `warning`, `error`, `success`, `info`
  ///
  /// by default `TypeInfo.info`
  ///
  /// Change the icon and its color
  final TypeInfo typeInfo;

  ///Display an animated Alert info
  ///
  ///Require the context and the text to be displayed
  ///
  ///There are four types of alert `warning`, `error`, `success`, `info`
  ///
  /// ```dart
  /// AlertInfo.show(
  ///   context: context,
  ///   text: 'Alert info demo',
  /// );
  /// ```
  ///
  /// [typeInfo] : to change the type of the alert by default `TypeInfo.info`
  ///
  /// - [TypeInfo.info] : [icon]=`Icons.error_outline`, [iconColor]=`green`
  /// - [TypeInfo.warning] : [icon]=`Icons.warning_amber_rounded`, [iconColor]=`orange`
  /// - [TypeInfo.success] : [icon]=`Icons.check_circle_outline`, [iconColor]=`green`
  /// - [TypeInfo.error] : [icon]=`Icons.help_outline`, [iconColor]=`red`
  ///
  /// [position] : the position of the alert by default `MessagePosition.top`
  AlertInfo.show({
    required this.context,
    required this.text,
    this.position = MessagePosition.top,
    this.padding = 30.0,
    this.duration = 3,
    this.typeInfo = TypeInfo.info,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
    this.actionColor,
    this.action,
    this.actionCallback,
    this.icon,
  }) {
    _buildAlertInfo();
  }

  void _buildAlertInfo() {
    AlerteHelper alerteHelper = AlerteHelper(
      context: context,
      text: text,
      position: position,
      padding: padding,
      duration: duration,
      action: action,
      actionCallback: actionCallback,
      backgroundColor: backgroundColor,
      textColor: textColor,
      iconColor: iconColor,
      actionColor: actionColor,
      typeInfo: typeInfo,
      icon: icon,
    );

    final OverlayState overlay = Overlay.of(context);
    late final OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) {
        return AlerteInfoWidget(
          alerteHelper: alerteHelper,
          onDismissed: () {
            if (_currentEntry == overlayEntry) {
              _removeCurrentEntry();
            }
          },
        );
      },
    );
    _removeCurrentEntry();
    overlay.insert(overlayEntry);
    _currentEntry = overlayEntry;
  }
}
