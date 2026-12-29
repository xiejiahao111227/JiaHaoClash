// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedState _$SharedStateFromJson(Map<String, dynamic> json) => _SharedState(
  vpnOptions: json['vpnOptions'] == null
      ? null
      : VpnOptions.fromJson(json['vpnOptions'] as Map<String, dynamic>),
  stopTip: json['stopTip'] as String,
  startTip: json['startTip'] as String,
  currentProfileName: json['currentProfileName'] as String,
  stopText: json['stopText'] as String,
  onlyStatisticsProxy: json['onlyStatisticsProxy'] as bool,
  showStopAction: json['showStopAction'] as bool? ?? true,
  liveUpdates: json['liveUpdates'] as bool? ?? true,
  exitCountryCode: json['exitCountryCode'] as String? ?? '',
  exitIp: json['exitIp'] as String? ?? '',
  exitNodeName: json['exitNodeName'] as String? ?? '',
  mitm: json['mitm'] as bool? ?? false,
  externalController: json['externalController'] as String? ?? '',
  externalControllerCors: json['externalControllerCors'] as bool? ?? false,
);

Map<String, dynamic> _$SharedStateToJson(_SharedState instance) =>
    <String, dynamic>{
      'vpnOptions': instance.vpnOptions,
      'stopTip': instance.stopTip,
      'startTip': instance.startTip,
      'currentProfileName': instance.currentProfileName,
      'stopText': instance.stopText,
      'onlyStatisticsProxy': instance.onlyStatisticsProxy,
      'showStopAction': instance.showStopAction,
      'liveUpdates': instance.liveUpdates,
      'exitCountryCode': instance.exitCountryCode,
      'exitIp': instance.exitIp,
      'exitNodeName': instance.exitNodeName,
      'mitm': instance.mitm,
      'externalController': instance.externalController,
      'externalControllerCors': instance.externalControllerCors,
    };
