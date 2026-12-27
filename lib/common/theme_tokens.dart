import 'package:fl_clash/common/constant.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:flutter/foundation.dart';
import 'package:prism_ui/prism_ui.dart';

@immutable
class AppThemeTokens {
  const AppThemeTokens({
    required this.skin,
    required this.primaryColor,
    required this.primaryColors,
    required this.colorStyle,
    required this.liquidGlass,
    required this.cornerScale,
    required this.cornerSmoothing,
  });

  final ThemeSkin skin;
  final int primaryColor;
  final List<int> primaryColors;
  final ColorStyle colorStyle;
  final LiquidGlassMode liquidGlass;
  final double cornerScale;
  final double cornerSmoothing;

  static const appleLiquidGlass = AppThemeTokens(
    skin: ThemeSkin.appleLiquidGlass,
    primaryColor: defaultPrimaryColor,
    primaryColors: defaultPrimaryColors,
    colorStyle: ColorStyle.vivid,
    liquidGlass: LiquidGlassMode.standard,
    cornerScale: 1,
    cornerSmoothing: 0.6,
  );

  static const hyperOs = AppThemeTokens(
    skin: ThemeSkin.hyperOs,
    primaryColor: 0xFF3482FF,
    primaryColors: [
      0xFF3482FF,
      0xFF00A8E8,
      0xFF12B886,
      0xFFFF8A00,
      0xFFFFC300,
      0xFFE5484D,
      0xFF8E8E93,
    ],
    colorStyle: ColorStyle.tinted,
    liquidGlass: LiquidGlassMode.none,
    cornerScale: 0.75,
    cornerSmoothing: 0.6,
  );

  static AppThemeTokens of(ThemeSkin skin) => switch (skin) {
    ThemeSkin.appleLiquidGlass => appleLiquidGlass,
    ThemeSkin.hyperOs => hyperOs,
  };
}
