import 'package:flutter/services.dart';

class UsageNativeSource {
  static const MethodChannel _channel = MethodChannel('com.dumbphone.app/usage_stats');

  Future<bool> hasPermission() async {
    try {
      final bool result = await _channel.invokeMethod('hasPermission');
      return result;
    } on PlatformException catch (_) {
      return false;
    }
  }

  Future<void> requestPermission() async {
    await _channel.invokeMethod('requestPermission');
  }

  Future<Map<String, int>> getDailyUsage() async {
    try {
      final Map<Object?, Object?> result = await _channel.invokeMethod('getDailyUsage');
      // Convert Map<Object?, Object?> to Map<String, int>
      return result.map((key, value) {
        return MapEntry(key.toString(), (value as int));
      });
    } on PlatformException catch (e) {
      if (e.code == 'PERMISSION_DENIED') {
        throw Exception('Usage access permission not granted');
      }
      return {};
    }
  }
}
