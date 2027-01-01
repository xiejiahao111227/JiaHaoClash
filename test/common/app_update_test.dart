import 'dart:convert';
import 'dart:ffi' show Abi;
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:fl_clash/common/app_update.dart';
import 'package:fl_clash/common/constant.dart';
import 'package:fl_clash/common/release_asset.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  String? nameOn(Abi abi, {required bool replaceable}) {
    final asset = selfUpdateAssetFor(abi, replaceable: replaceable);
    return asset == null ? null : updateAssetName('v0.9.4', asset);
  }

  group('selfUpdateAssetFor', () {
    test('names the one JiaHaoClash APK on every Android ABI', () {
      for (final abi in [Abi.androidArm64, Abi.androidArm, Abi.androidX64]) {
        expect(
          nameOn(abi, replaceable: false),
          'JiaHaoClash-0.9.4-arm64-release.apk',
        );
      }
    });

    test('names the Windows installer only for an installed build', () {
      expect(
        nameOn(Abi.windowsX64, replaceable: true),
        'JiaHaoClash-0.9.4-windows-amd64-setup.exe',
      );
      expect(
        nameOn(Abi.windowsArm64, replaceable: true),
        'JiaHaoClash-0.9.4-windows-arm64-setup.exe',
      );
      expect(nameOn(Abi.windowsX64, replaceable: false), isNull);
    });

    test('names the macOS dmg only for a bundle the updater can replace', () {
      expect(
        nameOn(Abi.macosArm64, replaceable: true),
        'FlClash-0.9.4-macos-arm64.dmg',
      );
      expect(
        nameOn(Abi.macosX64, replaceable: true),
        'FlClash-0.9.4-macos-amd64.dmg',
      );
      expect(nameOn(Abi.macosArm64, replaceable: false), isNull);
    });

    test('leaves Linux to the release page', () {
      for (final abi in [Abi.linuxX64, Abi.linuxArm64]) {
        expect(nameOn(abi, replaceable: true), isNull);
      }
    });
  });

  test('asks for the files a rebuild tag published', () {
    final asset = selfUpdateAssetFor(Abi.androidArm64, replaceable: false)!;

    expect(
      updateAssetName('v0.9.4-pre.1+2', asset),
      'JiaHaoClash-0.9.4-pre.1.2-arm64-release.apk',
    );
    expect(
      updateChecksumsName('v0.9.4-pre.1+2'),
      'JiaHaoClash-0.9.4-pre.1.2-SHA256SUMS.txt',
    );
  });

  test('points updates at the JiaHaoClash repository and release files', () {
    final asset = selfUpdateAssetFor(Abi.androidArm64, replaceable: false)!;
    expect(repository, 'xiejiahao111227/JiaHaoClash');
    expect(
      updateAssetName('v1.0.0-pre.1', asset),
      'JiaHaoClash-1.0.0-pre.1-arm64-release.apk',
    );
    expect(
      updateChecksumsName('v1.0.0-pre.1'),
      'JiaHaoClash-1.0.0-pre.1-SHA256SUMS.txt',
    );
    expect(
      releaseAssetUri(
        'v1.0.0-pre.1',
        updateAssetName('v1.0.0-pre.1', asset),
      ).toString(),
      'https://github.com/xiejiahao111227/JiaHaoClash/releases/download/'
      'v1.0.0-pre.1/JiaHaoClash-1.0.0-pre.1-arm64-release.apk',
    );
  });

  test('a tag carrying a path names no Android update file', () {
    final asset = selfUpdateAssetFor(Abi.androidArm64, replaceable: false)!;
    for (final tag in ['v1.0.0-a/../../b', 'v1.0.0/..', '../v1.0.0']) {
      expect(() => updateAssetName(tag, asset), throwsArgumentError);
      expect(() => updateChecksumsName(tag), throwsArgumentError);
    }
  });

  test('a test runner outside an app bundle has nothing to replace', () {
    expect(selfUpdateAsset, isNull);
  });

  group('releaseChecksum', () {
    const digest =
        'ff6a953c0f5c12e6bdc97b49428b565b64c4a62d85e50081823ba297407529b1';

    test('reads the entry sha256sum wrote for a file', () {
      final sums =
          '$digest  FlClash-0.9.5-android-arm64.apk\n'
          '${'0' * 64}  FlClash-0.9.5-windows-amd64-setup.exe\n';

      expect(releaseChecksum(sums, 'FlClash-0.9.5-android-arm64.apk'), digest);
    });

    test('accepts the binary marker, upper case and CRLF', () {
      final sums = '${digest.toUpperCase()} *FlClash.apk\r\n';

      expect(releaseChecksum(sums, 'FlClash.apk'), digest);
    });

    test('answers null for a file the listing does not name', () {
      expect(releaseChecksum('$digest  other.apk\n', 'FlClash.apk'), isNull);
      expect(releaseChecksum('not a listing', 'FlClash.apk'), isNull);
    });

    test('reads the JiaHaoClash checksum file entry', () {
      const name = 'JiaHaoClash-1.0.0-pre.1-arm64-release.apk';
      expect(releaseChecksum('$digest  $name\r\n', name), digest);
    });

    test('reads the Windows installer entry from the shared checksum file', () {
      const name = 'JiaHaoClash-1.0.10-windows-amd64-setup.exe';
      const sums =
          '$digest  JiaHaoClash-1.0.10-arm64-release.apk\r\n'
          '$digest  JiaHaoClash-1.0.10-windows-amd64-setup.exe\r\n';
      expect(releaseChecksum(sums, name), digest);
    });
  });

  test('fileSha256 hashes the file on disk', () async {
    final directory = await Directory.systemTemp.createTemp('app_update');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/package');
    await file.writeAsString('package');

    expect(
      await fileSha256(file.path),
      sha256.convert(utf8.encode('package')).toString(),
    );
  });

  test('windowsUpdateArguments installs silently on behalf of a pid', () {
    final arguments = windowsUpdateArguments(4242).split(' ');

    expect(arguments, containsAll(['/SILENT', '/SUPPRESSMSGBOXES']));
    expect(arguments, contains('/updatefrom=4242'));
  });
}
