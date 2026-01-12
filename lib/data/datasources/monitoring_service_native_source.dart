import 'package:flutter/services.dart';

class MonitoringServiceNativeSource {
  static const _channel = MethodChannel('com.dumbphone.app/usage_stats');

  Future<void> startMonitoringService() async {
    try {
      await _channel.invokeMethod('startMonitoringService');
    } catch (e) {
      print('Error starting monitoring service: $e');
    }
  }

  Future<void> stopMonitoringService() async {
    try {
      await _channel.invokeMethod('stopMonitoringService');
    } catch (e) {
      print('Error stopping monitoring service: $e');
    }
  }
}
