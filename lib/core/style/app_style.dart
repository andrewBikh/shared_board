import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_color.dart';
import 'app_text_style.dart';

export 'app_text_style.dart';
export 'app_color.dart';

/// Contains All themes for the app
class AppStyle {


  static final theme = ThemeData(
    primaryColor: AppColor.accent,
    textTheme: textTheme,
    hoverColor: AppColor.highlight,
    buttonTheme: flatButtonTheme,
    scaffoldBackgroundColor: AppColor.background,
  );

  static ButtonThemeData flatButtonTheme = ButtonThemeData(
    buttonColor: AppColor.textSecondary,
    disabledColor: AppColor.textDisabled,
  );

  static final ButtonThemeData iconButtonTheme = flatButtonTheme
    .copyWith(buttonColor: AppColor.text);

  static final _clearbuttonWidgetStateFromMap = WidgetStateColor.fromMap(
        <WidgetStatesConstraint, Color>{
          WidgetState.focused: AppColor.error,
          WidgetState.hovered: AppColor.error,
          WidgetState.any: AppColor.textSecondary,
        }
  );

  static final buttonStyle = ButtonStyle(
    foregroundColor: _clearbuttonWidgetStateFromMap,
    backgroundColor: WidgetStateProperty.all(AppColor.background),
    surfaceTintColor: WidgetStateProperty.all(null),
    iconColor: _clearbuttonWidgetStateFromMap,
  );

  static final ButtonStyle buttonStyl = TextButton.styleFrom(
    backgroundColor: null,
      textStyle: AppTextStyle.body,
      disabledForegroundColor: AppColor.textDisabled,
    ).copyWith(
      foregroundColor: _clearbuttonWidgetStateFromMap,
      backgroundColor: WidgetStateProperty.all(null),
      surfaceTintColor: WidgetStateProperty.all(null),
      iconColor: _clearbuttonWidgetStateFromMap,
    );

  static TextTheme get textTheme => 
    TextTheme(
      bodyMedium: AppTextStyle.body,
      bodySmall: AppTextStyle.bodySmall,
      titleMedium: AppTextStyle.title,
  );
}


