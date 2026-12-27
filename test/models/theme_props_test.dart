import 'dart:convert';

import 'package:fl_clash/common/constant.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';

void main() {
  test('defaults to Apple Liquid Glass with the existing palette', () {
    const props = ThemeProps();

    expect(props.skin, ThemeSkin.appleLiquidGlass);
    expect(props.primaryColor, null);
    expect(props.primaryColors, defaultPrimaryColors);
    expect(props.themeMode, ThemeMode.system);
    expect(props.colorStyle, ColorStyle.vivid);
    expect(props.liquidGlass, LiquidGlassMode.standard);
  });

  test('round-trips the selected skin and its visual properties', () {
    const props = ThemeProps(
      skin: ThemeSkin.hyperOs,
      primaryColor: 0xFF3482FF,
      primaryColors: [0xFF3482FF, 0xFF12B886],
      colorStyle: ColorStyle.tinted,
      liquidGlass: LiquidGlassMode.none,
    );
    final json = jsonDecode(jsonEncode(props.toJson())) as Map<String, Object?>;
    final restored = ThemeProps.fromJson(json);

    expect(json['skin'], 'hyperOs');
    expect(restored.skin, ThemeSkin.hyperOs);
    expect(restored.primaryColor, 0xFF3482FF);
    expect(restored.primaryColors, [0xFF3482FF, 0xFF12B886]);
    expect(restored.colorStyle, ColorStyle.tinted);
    expect(restored.liquidGlass, LiquidGlassMode.none);
  });

  test('old configs read as Apple and keep their explicit glass choice', () {
    final old = ThemeProps.fromJson({
      'primaryColor': defaultPrimaryColor,
      'liquidGlass': 'none',
    });
    final missingGlass = ThemeProps.fromJson({
      'primaryColor': defaultPrimaryColor,
    });

    expect(old.skin, ThemeSkin.appleLiquidGlass);
    expect(old.liquidGlass, LiquidGlassMode.none);
    expect(missingGlass.skin, ThemeSkin.appleLiquidGlass);
    expect(missingGlass.liquidGlass, LiquidGlassMode.standard);
    expect(ThemeProps.fromJson({'skin': 'hyperOs'}).skin, ThemeSkin.hyperOs);
  });
}
