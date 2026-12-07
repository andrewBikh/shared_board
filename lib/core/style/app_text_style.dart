import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_color.dart';

class AppTextStyle {
  const AppTextStyle();

  /// google fonts
  static const String _fontName = 'Manrope';

  /// 24 section titles, card number
  static const double _fontSizeTitle = 24;

  /// 20 Menu
  static const double _fontSizeMedium = 20;

  /// 16 default font size for text, buttons and stuff
  static const double _fontSizeRegular = 16;

  /// 11 Card body
  static const double _fontSizeSmall = 11;

  static const double _fontLineSpacing = 1.0;

  static const FontWeight _fontWeightRegular = FontWeight(400);
  static const FontWeight _fontWeightThin = FontWeight(300);
  static const FontWeight _fontWeightSemiBold = FontWeight(600);
  static const FontWeight _fontWeightBold = FontWeight(800);
  static const FontWeight _fontWeightExtraBold = FontWeight(900);

  static const TextStyle title = TextStyle(
    fontFamily: _fontName,
    fontSize: _fontSizeTitle,
    fontWeight: _fontWeightRegular,
    color: AppColor.text,
  );

  static const TextStyle titleBold = TextStyle(
    fontFamily: _fontName,
    fontSize: _fontSizeTitle,
    fontWeight: _fontWeightExtraBold,
    color: AppColor.textSecondary,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: _fontName,
    fontSize: _fontSizeMedium,
    fontWeight: _fontWeightRegular,
    color: AppColor.text,
  );

  static const TextStyle body = TextStyle(
    fontFamily: _fontName,
    fontSize: _fontSizeRegular,
    fontWeight: _fontWeightRegular,
    color: AppColor.textSecondary,
  );

  static const TextStyle bodyBold = TextStyle(
    fontFamily: _fontName,
    fontSize: _fontSizeRegular,
    fontWeight: _fontWeightBold,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _fontName,
    fontSize: _fontSizeSmall,
    fontWeight: _fontWeightRegular,
    color: AppColor.textSecondary,
  );
}
