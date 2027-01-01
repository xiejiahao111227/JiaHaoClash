import 'package:fl_clash/host/app_update.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/widgets/update_available_pill.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/common_button.dart';

import '../helpers/host_scaffold.dart';
import '../helpers/test_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProviderContainer> pumpPill(WidgetTester tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    globalState.container = container;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const TestApp(
          locale: Locale('en'),
          child: HostScaffold(body: UpdateAvailablePill()),
        ),
      ),
    );
    await tester.pump();
    return container;
  }

  void markFound(ProviderContainer container, String tag) {
    container.read(appUpdateReleaseProvider.notifier).found = (
      tag: tag,
      notes: null,
    );
  }

  void markDownloading(ProviderContainer container, String tag) {
    container.read(appUpdatesProvider.notifier).state = AppUpdate(
      installable: true,
      failure: null,
      state: AppUpdateStateDownloading(tag: tag, received: 0),
    );
  }

  testWidgets('hides while no release has been found', (tester) async {
    final container = await pumpPill(tester);
    container.read(appUpdateStateProvider);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('shows the pill once a release has been found', (tester) async {
    final container = await pumpPill(tester);
    markFound(container, 'v1.2.0');
    await tester.pump();
    expect(find.byType(FilledButton), findsOneWidget);
  });

  testWidgets('yields to the live status while downloading', (tester) async {
    final container = await pumpPill(tester);
    markFound(container, 'v1.2.0');
    await tester.pump();
    expect(find.byType(FilledButton), findsOneWidget);
    markDownloading(container, 'v1.2.0');
    await tester.pump();
    expect(find.byType(FilledButton), findsNothing);
  });
}
