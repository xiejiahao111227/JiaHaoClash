import 'dart:async';
import 'dart:convert';

import 'package:fl_clash/common/boot_record.dart';
import 'package:fl_clash/common/constant.dart';
import 'package:fl_clash/common/future.dart';
import 'package:fl_clash/common/print.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class Preferences {
  static Preferences? _instance;
  var _store = ResolveOnce(_open);
  String? _dismissedUpdateTag;

  Preferences._internal();

  static Future<SharedPreferences?> _open() async {
    try {
      final opened = await SharedPreferences.getInstance();
      final tag = opened.getString(dismissedUpdateTagKey);
      Preferences._instance?._dismissedUpdateTag = tag == null || tag.isEmpty
          ? null
          : tag;
      return opened;
    } catch (_) {
      return null;
    }
  }

  @visibleForTesting
  Future<void> rebind() async {
    _dismissedUpdateTag = null;
    _store = ResolveOnce(_open);
    await _store.value;
  }

  /// The release the person asked not to be reminded of again.
  String? get dismissedUpdateTag => _dismissedUpdateTag;

  factory Preferences() {
    _instance ??= Preferences._internal();
    return _instance!;
  }

  /// The settings as an app from before the host kept them left them. Only
  /// `services/host` reads them, and they stay for a return to that app.
  static const _hostedKeys = [
    'config',
    'clash_config',
    'host_credential',
    'version',
    'upgradeVersion',
  ];

  /// Null where they cannot be read, which is not the same as none.
  Future<Map<String, Object?>?> hosted() async {
    final preferences = await _store.value;
    if (preferences == null) return null;
    return {for (final key in _hostedKeys) key: ?preferences.get(key)};
  }

  Future<void> clearHosted() async {
    final preferences = await _store.value;
    for (final key in _hostedKeys) {
      if (await preferences?.remove(key) != true) {
        throw StateError('$key could not be cleared');
      }
    }
  }

  Future<BootRecord?> getBootRecord() async {
    try {
      final sharedPreferencesIns = await _store.value;
      final raw = sharedPreferencesIns?.getString(bootRecordKey);
      if (raw == null) {
        return null;
      }
      return BootRecord.fromJson(json.decode(raw));
    } catch (e) {
      commonPrint.log(
        'getBootRecord error ${e.toString()}',
        logLevel: LogLevel.warning,
      );
      return null;
    }
  }

  Future<void> saveBootRecord(BootRecord record) async {
    final sharedPreferencesIns = await _store.value;
    await sharedPreferencesIns?.setString(bootRecordKey, json.encode(record));
  }

  Future<String?> getDismissedUpdateTag() async {
    try {
      final sharedPreferencesIns = await _store.value;
      final tag = sharedPreferencesIns?.getString(dismissedUpdateTagKey);
      return _dismissedUpdateTag = tag == null || tag.isEmpty ? null : tag;
    } catch (e) {
      commonPrint.log(
        'getDismissedUpdateTag error ${e.toString()}',
        logLevel: LogLevel.warning,
      );
      return null;
    }
  }

  Future<void> setDismissedUpdateTag(String tag) async {
    _dismissedUpdateTag = tag;
    final sharedPreferencesIns = await _store.value;
    await sharedPreferencesIns?.setString(dismissedUpdateTagKey, tag);
  }

  /// Also clears a store that cannot be read.
  Future<void> clearPreferences() async {
    _dismissedUpdateTag = null;
    final opened = await _store.value;
    final clear =
        opened?.clear ?? SharedPreferencesStorePlatform.instance.clear;
    if (!await clear()) {
      throw StateError('The settings could not be cleared');
    }
  }
}

final preferences = Preferences();
