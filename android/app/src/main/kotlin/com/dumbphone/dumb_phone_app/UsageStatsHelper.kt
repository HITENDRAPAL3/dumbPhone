package com.dumbphone.dumb_phone_app

import android.app.AppOpsManager
import android.app.usage.UsageStats
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.os.Process
import android.provider.Settings
import java.util.Calendar

class UsageStatsHelper(private val context: Context) {

    fun hasPermission(): Boolean {
        val appOps = context.getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
        val mode = appOps.checkOpNoThrow(
            AppOpsManager.OPSTR_GET_USAGE_STATS,
            Process.myUid(),
            context.packageName
        )
        return mode == AppOpsManager.MODE_ALLOWED
    }

    fun requestPermission() {
        val intent = Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS)
        intent.flags = Intent.FLAG_ACTIVITY_NEW_TASK
        context.startActivity(intent)
    }

    fun getUsageStats(startTime: Long, endTime: Long): Map<String, Long> {
        val usageStatsManager = context.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
        
        // Query usage stats for the given interval
        // We use INTERVAL_DAILY for better daily aggregation, but querying by range is more flexible
        val usageStatsList = usageStatsManager.queryUsageStats(
            UsageStatsManager.INTERVAL_DAILY,
            startTime,
            endTime
        )

        val usageMap = mutableMapOf<String, Long>()

        if (usageStatsList != null) {
            for (stats in usageStatsList) {
                // Determine usage time
                // For API 29+ (Android 10), TotalTimeVisible is more accurate than TotalTimeInForeground
                // However, TotalTimeInForeground is the standard backward compatible one.
                // We'll stick to getTotalTimeInForeground for simplicity unless we need visible time.
                var existingTime = usageMap[stats.packageName] ?: 0L
                usageMap[stats.packageName] = existingTime + stats.totalTimeInForeground
            }
        }
        
        return usageMap
    }
}
