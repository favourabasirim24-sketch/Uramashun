import 'package:flutter/services.dart';

class DisableBatteryOptimization {
  static const _ch = MethodChannel('uramashun/battery');

  static Future<bool?> get isBatteryOptimizationDisabled async =>
      await _ch.invokeMethod<bool>('isIgnoring');

  static Future<bool?> showDisableBatteryOptimizationSettings() async =>
      await _ch.invokeMethod<bool>('request');
}
