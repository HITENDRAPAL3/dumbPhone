package com.dumbphone.dumb_phone_app

import android.accessibilityservice.AccessibilityService
import android.content.Context
import android.content.SharedPreferences
import android.view.accessibility.AccessibilityEvent
import android.widget.Toast

class AppBlockerService : AccessibilityService() {

    private val PREFS_NAME = "FlutterSharedPreferences"
    private val KEY_IS_DUMB_MODE_ACTIVE = "flutter.isDumbModeActive"
    private val KEY_TRACKED_APPS = "flutter.trackedApps" // Comma separated string

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event == null || event.eventType != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
            return
        }

        val packageName = event.packageName?.toString() ?: return
        
        // 1. Check if Dumb Mode is Active
        val prefs: SharedPreferences = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val isDumbMode = prefs.getBoolean(KEY_IS_DUMB_MODE_ACTIVE, false)

        if (!isDumbMode) return

        // 2. Check if App is Restricted
        // In Dumb Mode, we BLOCK specific apps (Blacklist approach) 
        // OR we ALLOW only specific apps (Whitelist approach).
        // Let's assume the Flutter side sends us a "Blacklist" of apps to block.
        
        // However, reading a complex list from Prefs string might be slow every time.
        // For MVP, let's just block the hardcoded list + read from prefs if we can.
        
        // Implementation:
        // We will look for a specific flag "isBlocked" logic.
        // Actually, let's do a strict WHITELIST approach for "Dumb Mode".
        // If it's NOT our launcher, phone, messages, camera, maps -> BLOCK.
        
        // BUT, the user requirement was "Selective Tracking" leading to "Total Block".
        // Let's stick to the architecture: "Effective Dumb Mode" blocks "Distracting Apps".
        // In Phase 3, we defined a 'TrackedAppConfig'. Ideally, we only block those.
        
        val trackedAppsString = prefs.getString(KEY_TRACKED_APPS, "") ?: ""
        val blockedPackages = trackedAppsString.split(",").toSet()
        
        // Also always block partial matches for safety if we want
        val isBlocked = blockedPackages.any { packageName.contains(it) } || 
                        isHardcodedBlocked(packageName)

        if (isBlocked) {
            // 3. Block Action
            performGlobalAction(GLOBAL_ACTION_HOME)
            Toast.makeText(this, "Dumb Mode Active: App Blocked", Toast.LENGTH_SHORT).show()
        }
    }

    private fun isHardcodedBlocked(pkg: String): Boolean {
        // Fallback for MVP testing without configuring the full list
        return pkg.contains("instagram") || 
               pkg.contains("tiktok") || 
               pkg.contains("youtube")
    }

    override fun onInterrupt() {
        // Required method
    }
}
