import 'dart:async';

import 'package:alert_info/src/utils/alerte_helper.dart';
import 'package:alert_info/src/widgets/alerte_info_animated.dart';
import 'package:alert_info/src/utils/holder_widget.dart';
import 'package:material_ui/material_ui.dart';

class AlerteInfoWidget extends StatefulWidget {
  final VoidCallback onDismissed;
  final AlerteHelper alerteHelper;

  const AlerteInfoWidget({
    super.key,
    required this.onDismissed,
    required this.alerteHelper,
  });

  @override
  State<AlerteInfoWidget> createState() => _AlerteInfoWidgetState();
}

class _AlerteInfoWidgetState extends State<AlerteInfoWidget>
    with TickerProviderStateMixin {
  final GlobalKey _globalKey = GlobalKey();
  final GlobalKey _textKey = GlobalKey();
  bool isInnited = false;
  late double finalHeight;
  late double finalWidth;
  late double textWidth;
  late double textHeight;
  Timer? _timer;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    )..addStatusListener(_onStatusChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _timer = Timer(
        Duration(seconds: widget.alerteHelper.duration),
        _controller.reverse,
      );
    } else if (status == AnimationStatus.dismissed) {
      widget.onDismissed();
    }
  }

  void _measure() {
    if (!mounted) return;
    setState(() {
      finalHeight = _globalKey.currentContext!.size!.height;
      finalWidth = _globalKey.currentContext!.size!.width;
      textWidth = _textKey.currentContext!.size!.width;
      textHeight = _textKey.currentContext!.size!.height;
      isInnited = true;
    });
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (!isInnited)
          Positioned(
            top: -widget.alerteHelper.maxWidth,
            child: HolderWidget(
              globalKey: _globalKey,
              textKey: _textKey,
              alerteHelper: widget.alerteHelper,
            ),
          ),
        if (isInnited)
          AlerteInfoAnimated(
            alerteHelper: widget.alerteHelper,
            controller: _controller.view,
            finalWidth: finalWidth,
            finalHeight: finalHeight,
            textWidth: textWidth,
            textHeight: textHeight,
            onDismissed: widget.onDismissed,
          ),
      ],
    );
  }
}
