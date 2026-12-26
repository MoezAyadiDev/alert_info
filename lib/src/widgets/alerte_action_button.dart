import 'package:alert_info/src/utils/alerte_helper.dart';
import 'package:material_ui/material_ui.dart';

class AlerteActionButton extends StatelessWidget {
  final AlerteHelper alerteHelper;

  const AlerteActionButton({super.key, required this.alerteHelper});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 120, maxHeight: 45),
      child: Theme(
        data: ThemeData(
          brightness: alerteHelper.isThemeDark
              ? Brightness.light
              : Brightness.dark,
        ),
        child: TextButton(
          style: TextButton.styleFrom(
            foregroundColor: alerteHelper.actionColor,
          ),
          onPressed: () => alerteHelper.actionCallback?.call(),
          child: Text(alerteHelper.action!, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
