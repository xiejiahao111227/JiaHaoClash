import 'package:fl_clash/common/constant.dart';
import 'package:fl_clash/common/theme_tokens.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/providers/config.dart';
import 'package:fl_clash/providers/database.dart';
import 'package:fl_clash/providers/state.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/theme.dart';
import 'package:fl_clash/views/theme_preview.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';

import '../helpers/test_app.dart';
import '../helpers/test_profiles.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      overrides: [profilesProvider.overrideWith(TestProfiles.new)],
    );
    globalState.container = container;
    container.read(viewSizeProvider.notifier).value = const Size(1400, 2400);
  });

  tearDown(() => container.dispose());

  Future<void> pumpThemeView(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(child: ThemeView()),
      ),
    );
    await tester.pumpAndSettle();
  }

  ThemeProps readTheme() => container.read(themeSettingProvider);

  group('theme skin', () {
    testWidgets('defaults to Apple Liquid Glass and switches skins', (
      tester,
    ) async {
      await pumpThemeView(tester);
      final group = find.ancestor(
        of: find.text('Appearance style'),
        matching: find.byType(PreviewChoiceGroup<ThemeSkin>),
      );
      Finder choice(String label) =>
          find.descendant(of: group, matching: find.text(label)).last;
      final appleScheme = container.read(
        genColorSchemeProvider(Brightness.light),
      );

      expect(readTheme().skin, ThemeSkin.appleLiquidGlass);
      expect(readTheme().liquidGlass, LiquidGlassMode.standard);

      await tester.tap(choice('HyperOS'));
      await tester.pumpAndSettle();

      final hyperOs = readTheme();
      final hyperOsTokens = AppThemeTokens.of(ThemeSkin.hyperOs);
      expect(hyperOs.skin, ThemeSkin.hyperOs);
      expect(hyperOs.primaryColor, hyperOsTokens.primaryColor);
      expect(hyperOs.primaryColors, hyperOsTokens.primaryColors);
      expect(hyperOs.colorStyle, hyperOsTokens.colorStyle);
      expect(hyperOs.liquidGlass, LiquidGlassMode.none);
      expect(
        container.read(genColorSchemeProvider(Brightness.light)),
        isNot(appleScheme),
      );

      await tester.tap(choice('Apple Liquid Glass'));
      await tester.pumpAndSettle();

      expect(readTheme().skin, ThemeSkin.appleLiquidGlass);
      expect(readTheme().liquidGlass, LiquidGlassMode.standard);
      expect(readTheme().primaryColor, defaultPrimaryColor);
      expect(
        container.read(genColorSchemeProvider(Brightness.light)),
        appleScheme,
      );
    });

    testWidgets('reset restores the colors of the selected skin', (
      tester,
    ) async {
      await pumpThemeView(tester);
      await tester.tap(find.text('HyperOS').last);
      await tester.pumpAndSettle();

      container
          .read(themeSettingProvider.notifier)
          .update(
            (state) => state.copyWith(
              primaryColor: 0xFF112233,
              colorStyle: ColorStyle.soft,
            ),
          );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Reset'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset'));
      await tester.pumpAndSettle();

      final tokens = AppThemeTokens.of(ThemeSkin.hyperOs);
      expect(readTheme().skin, ThemeSkin.hyperOs);
      expect(readTheme().primaryColor, tokens.primaryColor);
      expect(readTheme().primaryColors, tokens.primaryColors);
      expect(readTheme().colorStyle, tokens.colorStyle);
    });
  });
}
