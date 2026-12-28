import 'package:fl_clash/common/constant.dart';
import 'package:fl_clash/common/theme_tokens.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';

void main() {
  group('AppThemeTokens', () {
    test(
      'the Apple preset keeps the existing palette and enables ultra glass',
      () {
        final tokens = AppThemeTokens.of(ThemeSkin.appleLiquidGlass);

        expect(tokens.primaryColor, defaultPrimaryColor);
        expect(tokens.primaryColors, defaultPrimaryColors);
        expect(tokens.colorStyle, ColorStyle.vivid);
        expect(tokens.liquidGlass, LiquidGlassMode.ultra);
        expect(tokens.cornerScale, 1);
        expect(tokens.cornerSmoothing, 0.6);
      },
    );

    test('the HyperOS preset has its own palette and restrained effects', () {
      final tokens = AppThemeTokens.of(ThemeSkin.hyperOs);

      expect(tokens.primaryColor, 0xFF3482FF);
      expect(tokens.primaryColors, contains(tokens.primaryColor));
      expect(tokens.colorStyle, ColorStyle.tinted);
      expect(tokens.liquidGlass, LiquidGlassMode.none);
      expect(tokens.cornerScale, lessThan(1));
      expect(tokens.cornerSmoothing, 0.6);
    });

    test(
      'applying a skin resets its visual tokens and keeps other settings',
      () {
        for (final skin in ThemeSkin.values) {
          final tokens = AppThemeTokens.of(skin);
          final props = const ThemeProps(
            themeMode: ThemeMode.dark,
            pureBlack: true,
            fontFamily: 'Beta Serif',
          ).applySkin(skin);

          expect(props.skin, skin);
          expect(props.primaryColor, tokens.primaryColor);
          expect(props.primaryColors, tokens.primaryColors);
          expect(props.colorStyle, tokens.colorStyle);
          expect(props.liquidGlass, tokens.liquidGlass);
          expect(props.themeMode, ThemeMode.dark);
          expect(props.pureBlack, isTrue);
          expect(props.fontFamily, 'Beta Serif');
        }
      },
    );
  });
}
