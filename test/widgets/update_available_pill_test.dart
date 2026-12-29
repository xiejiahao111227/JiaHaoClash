import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/widgets/update_available_pill.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:prism_ui/common_button.dart';

import '../helpers/host_scaffold.dart';
import '../helpers/preferences.dart';
import '../helpers/test_app.dart';

class _FeedAdapter implements HttpClientAdapter {
  _FeedAdapter(this.release);

  final Map<String, dynamic> release;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      jsonEncode(release),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<ProviderContainer> _pumpApp(
  WidgetTester tester, {
  Widget child = const SizedBox.shrink(),
}) async {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  globalState.container = container;
  container.listen(appSettingProvider, (_, _) {}, fireImmediately: true);
  container.read(viewSizeProvider.notifier).value = const Size(1200, 800);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: TestApp(
        locale: const Locale('en'),
        child: HostScaffold(body: child),
      ),
    ),
  );
  await tester.pump();
  return container;
}

Future<void> _dismiss(WidgetTester tester) async {
  await tester.tap(find.byType(TextButton).first);
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    globalState.packageInfo = PackageInfo(
      appName: 'FlClash',
      packageName: 'com.follow.clash',
      version: '1.0.6',
      buildNumber: '1',
    );
  });

  setUp(() async {
    await mockPreferences();
  });

  testWidgets(
    'shows the update pill beside the custom label and reopens prompt',
    (tester) async {
      const release = {
        'tag_name': 'v1.0.7',
        'body': '- Test update\n',
        'assets': <Object>[],
      };
      final adapter = request.dio.httpClientAdapter;
      request.dio.httpClientAdapter = _FeedAdapter(release);
      addTearDown(() => request.dio.httpClientAdapter = adapter);

      final container = await _pumpApp(
        tester,
        child: const UpdateAwareSourceLabel(text: '自定义', style: TextStyle()),
      );
      expect(find.text('自定义'), findsOneWidget);
      expect(find.text('Update available'), findsNothing);

      final shown = container
          .read(updateActionProvider.notifier)
          .checkUpdate(user: true);
      await tester.pumpAndSettle();
      expect(find.text('New version found'), findsOneWidget);
      expect(find.text('Update available'), findsOneWidget);
      await _dismiss(tester);
      await shown;

      expect(container.read(appUpdateReleaseProvider)?['tag_name'], 'v1.0.7');
      expect(find.text('Update available'), findsOneWidget);

      final reopened = container
          .read(updateActionProvider.notifier)
          .openAvailableUpdate();
      await tester.pumpAndSettle();
      expect(find.textContaining('v1.0.7'), findsOneWidget);
      await _dismiss(tester);
      await reopened;
      expect(container.read(appUpdateReleaseProvider)?['tag_name'], 'v1.0.7');
    },
  );

  testWidgets('clears the stored release and hides the pill when up to date', (
    tester,
  ) async {
    final adapter = request.dio.httpClientAdapter;
    addTearDown(() => request.dio.httpClientAdapter = adapter);
    final container = await _pumpApp(
      tester,
      child: const UpdateAwareSourceLabel(text: '自定义', style: TextStyle()),
    );
    request.dio.httpClientAdapter = _FeedAdapter({
      'tag_name': 'v1.0.7',
      'body': '- Test update\n',
      'assets': <Object>[],
    });
    final first = container
        .read(updateActionProvider.notifier)
        .checkUpdate(user: true);
    await tester.pumpAndSettle();
    await _dismiss(tester);
    await first;
    expect(find.text('Update available'), findsOneWidget);

    request.dio.httpClientAdapter = _FeedAdapter({
      'tag_name': 'v1.0.6',
      'body': '',
      'assets': <Object>[],
    });
    final second = container
        .read(updateActionProvider.notifier)
        .checkUpdate(user: true);
    await tester.pumpAndSettle();
    expect(find.text('The app is already up to date'), findsOneWidget);
    await _dismiss(tester);
    await second;

    expect(container.read(appUpdateReleaseProvider), isNull);
    expect(find.text('Update available'), findsNothing);
  });

  testWidgets(
    'silent auto check after restart keeps the pill without the popup',
    (tester) async {
      const release = {
        'tag_name': 'v1.0.7',
        'body': '- Test update\n',
        'assets': <Object>[],
      };
      final adapter = request.dio.httpClientAdapter;
      request.dio.httpClientAdapter = _FeedAdapter(release);
      addTearDown(() => request.dio.httpClientAdapter = adapter);
      const label = UpdateAwareSourceLabel(text: '自定义', style: TextStyle());

      final first = await _pumpApp(tester, child: label);
      final auto = first.read(updateActionProvider.notifier).checkUpdate();
      await tester.pumpAndSettle();
      expect(find.text('New version found'), findsOneWidget);
      expect(find.byType(UpdateAvailablePill), findsOneWidget);
      await _dismiss(tester);
      await auto;

      expect(first.read(appSettingProvider).autoCheckUpdate, isTrue);
      expect(await preferences.getDismissedUpdateTag(), 'v1.0.7');
      expect(find.byType(UpdateAvailablePill), findsOneWidget);

      final second = await _pumpApp(tester, child: label);
      expect(second, isNot(same(first)));
      expect(find.byType(UpdateAvailablePill), findsNothing);

      final resumed = second.read(updateActionProvider.notifier).checkUpdate();
      await tester.pumpAndSettle();
      await resumed;

      expect(find.text('New version found'), findsNothing);
      expect(second.read(appUpdateReleaseProvider)?['tag_name'], 'v1.0.7');
      expect(find.byType(UpdateAvailablePill), findsOneWidget);

      await tester.tap(find.byType(UpdateAvailablePill));
      await tester.pumpAndSettle();
      expect(find.text('New version found'), findsOneWidget);
      await _dismiss(tester);
    },
  );
}
