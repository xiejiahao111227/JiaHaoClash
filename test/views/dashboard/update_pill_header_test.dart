import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/dashboard.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';

import '../../helpers/test_app.dart';
import '../../helpers/test_profiles.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      overrides: [
        profilesProvider.overrideWith(TestProfiles.new),
        appUpdateReleaseProvider.overrideWithValue({'tag_name': 'v1.0.9'}),
      ],
    );
    globalState.container = container;
  });

  tearDown(() => container.dispose());

  Future<void> pumpDashboard(WidgetTester tester) async {
    const size = Size(412, 1400);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    container.read(viewSizeProvider.notifier).value = size;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(
          locale: Locale('en'),
          child: DashboardView(platform: SupportPlatform.Android),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('shows the new-version pill beside the edit button', (
    tester,
  ) async {
    container.read(coreStatusProvider.notifier).value = CoreStatus.connected;
    await pumpDashboard(tester);

    expect(find.text('Update available'), findsOneWidget);
    final pill = find.ancestor(
      of: find.text('Update available'),
      matching: find.byType(FilledButton),
    );
    expect(pill, findsOneWidget);
    final edit = find.byTooltip('Edit');
    expect(edit, findsOneWidget);

    final pillRect = tester.getRect(pill);
    final editRect = tester.getRect(edit);
    expect(pillRect.center.dy, closeTo(editRect.center.dy, 4));
    expect(pillRect.center.dx, lessThan(editRect.center.dx));
    expect(pillRect.top, lessThan(100));
  });

  testWidgets('lets download progress take over while downloading', (
    tester,
  ) async {
    container.read(coreStatusProvider.notifier).value = CoreStatus.connected;
    await pumpDashboard(tester);
    expect(find.text('Update available'), findsOneWidget);

    container.read(appUpdateStateProvider.notifier).value =
        const UpdateDownloading('v1.0.9', received: 1, total: 4);
    await tester.pump();

    expect(find.text('Update available'), findsNothing);
    expect(find.text('25%'), findsOneWidget);
  });
}
