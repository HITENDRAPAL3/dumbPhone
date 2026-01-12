package com.dumbphone.dumb_phone_app

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.Calendar

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.dumbphone.app/usage_stats"
    private lateinit var usageStatsHelper: UsageStatsHelper

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        usageStatsHelper = UsageStatsHelper(this)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "hasPermission" -> {
                    result.success(usageStatsHelper.hasPermission())
                }
                "requestPermission" -> {
                    usageStatsHelper.requestPermission()
                    result.success(true)
                }
                "getDailyUsage" -> {
                    if (!usageStatsHelper.hasPermission()) {
                        result.error("PERMISSION_DENIED", "Usage access not granted", null)
                        return@setMethodCallHandler
                    }

                    // Get start and end of today
                    val calendar = Calendar.getInstance()
                    val endTime = calendar.timeInMillis
                    
                    calendar.set(Calendar.HOUR_OF_DAY, 0)
                    calendar.set(Calendar.MINUTE, 0)
                    calendar.set(Calendar.SECOND, 0)
                    calendar.set(Calendar.MILLISECOND, 0)
                    val startTime = calendar.timeInMillis

                    val stats = usageStatsHelper.getUsageStats(startTime, endTime)
                    result.success(stats)
                }
                "startMonitoringService" -> {
                    startForegroundMonitoringService()
                    result.success(true)
                }
                "stopMonitoringService" -> {
                    stopForegroundMonitoringService()
                    result.success(true)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun startForegroundMonitoringService() {
        val intent = android.content.Intent(this, UsageMonitoringService::class.java)
        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.O) {
            startForegroundService(intent)
        } else {
            startService(intent)
        }
    }

    private fun stopForegroundMonitoringService() {
        val intent = android.content.Intent(this, UsageMonitoringService::class.java)
        stopService(intent)
    }
}

