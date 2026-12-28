import 'dart:io';

import 'package:fl_clash/models/models.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/layout.dart';
import 'package:fl_clash/views/dashboard/widgets/profiles.dart';
import 'package:fl_clash/views/dashboard/widgets/update_available_pill.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/app_paths.dart';
import '../../helpers/host_scaffold.dart';
import '../../helpers/test_app.dart';
import '../../helpers/test_profiles.dart';

Future<void> _pumpCard(
  WidgetTester tester, {
  required Widget card,
  required double width,
  required Locale locale,
  double scale = 1.0,
}) async {
  final profile = Profile.custom(label: 'mine');
  final container = ProviderContainer(
    overrides: [
      profilesProvider.overrideWith(() => TestProfiles([profile])),
      viewSizeProvider.overrideWithBuild((_, _) => const Size(1200, 1000)),
      appUpdateReleaseProvider.overrideWithValue({'tag_name': 'v1.0.7'}),
    ],
  );
  globalState.container = container;
  container.listen(currentProfileIdProvider, (_, _) {});
  container.read(currentProfileIdProvider.notifier).value = profile.id;
  addTearDown(container.dispose);
  tester.view.physicalSize = const Size(1200, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: TestApp(
        locale: locale,
        child: HostScaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: width, child: card),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(() async {
    final home = Directory.systemTemp.createTempSync('update_pill_layout');
    addTearDown(() => home.deleteSync(recursive: true));
    await useAppPaths(home);
  });

  for (final (locale, scale) in [
    ('zh', 1.0),
    ('zh', 1.5),
    ('zh', 2.0),
    ('ru', 1.0),
    ('ru', 1.5),
    ('ru', 2.0),
    ('en', 2.0),
  ]) {
    testWidgets('pill fits the custom source label at $locale ${scale}x', (
      tester,
    ) async {
      await _pumpCard(
        tester,
        card: const ProfilesCard(),
        width: 288,
        locale: Locale(locale),
        scale: scale,
      );
      expect(find.byType(UpdateAvailablePill), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (density, width, height) in [
    (DashboardDensity.compact, 220.0, 152.0),
    (DashboardDensity.standard, 300.0, 176.0),
    (DashboardDensity.standard, 560.0, 176.0),
  ]) {
    testWidgets('pill fits the ${density.name} card at $width', (tester) async {
      await _pumpCard(
        tester,
        card: DashboardDensityScope(
          density: density,
          scale: 1,
          child: SizedBox(height: height, child: const ProfilesCard()),
        ),
        width: width,
        locale: const Locale('ru'),
      );
      expect(find.byType(UpdateAvailablePill), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
