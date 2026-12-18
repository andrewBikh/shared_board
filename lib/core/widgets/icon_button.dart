import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_style.dart';

class IconTextButton extends StatelessWidget {
  const new({super.key, this.icon, this.text, this.onPressed, this.hoverColor});

  final IconData? icon;
  final String? text;
  final VoidCallback? onPressed;
  final Color? hoverColor;

  @override
  Widget build(BuildContext context) {
    final widgetStateColorFromMap = WidgetStateColor.fromMap(
      <WidgetStatesConstraint, Color>{
        WidgetState.focused: hoverColor ?? AppColor.accent,
        WidgetState.hovered: hoverColor ?? AppColor.accent,
        WidgetState.any: AppColor.textSecondary,
      },
    );

    final buttonStyle = ButtonStyle(
      foregroundColor: widgetStateColorFromMap,
      backgroundColor: WidgetStateProperty.all(AppColor.background),
      surfaceTintColor: WidgetStateProperty.all(null),
      iconColor: widgetStateColorFromMap,
    );

    return TextButton(
      style: buttonStyle,
      onPressed: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Row(
          mainAxisAlignment: .center,
          spacing: 4,
          children: [
            if (icon != null) Icon(icon, size: 24),
            if (text != null) Text(text!),
          ],
        ),
      ),
    );
  }
}
