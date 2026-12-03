package com.sobra.app.sobra_app

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var startupSplash: StartupSplash? = null
    private var exitNativeAds: ExitNativeAdFactory? = null
    private var widgetChannel: MethodChannel? = null
    private var pendingQuickEntryResult: MethodChannel.Result? = null
    private var pendingReminderPermission: MethodChannel.Result? = null
    private var pendingDailyReminderPermission: MethodChannel.Result? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            startupSplash = StartupSplash(this).also { it.install() }
        }
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, MediationPrivacy.CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "pauseMetaPrivacy") {
                    try {
                        MetaPrivacy.pause(this)
                        result.success(null)
                    } catch (_: RuntimeException) {
                        result.error("META_PRIVACY_UNAVAILABLE", "Meta measurement could not be paused", null)
                    }
                } else if (call.method != "syncUsPrivacy") {
                    result.notImplemented()
                } else {
                    try {
                        result.success(MediationPrivacy.sync(this, call.argument<Boolean>("canRequestAds") == true))
                    } catch (_: RuntimeException) {
                        // Do not log raw consent strings or device identifiers.
                        result.error("US_PRIVACY_UNAVAILABLE", "US privacy choice could not be applied", null)
                    }
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.sobra.app/startup")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "read" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                            startupSplash?.read(result) ?: result.success(null)
                        } else {
                            result.success(null)
                        }
                    }
                    "release" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                            startupSplash?.release()
                        }
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        exitNativeAds = ExitNativeAdFactory(this, flutterEngine)
        widgetChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            WIDGET_CHANNEL,
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "updateWidgets" -> {
                        val arguments = call.arguments as? Map<*, *>
                        if (arguments == null) {
                            result.error("INVALID_PAYLOAD", "Widget data is missing.", null)
                        } else {
                            saveWidgetData(arguments)
                            SobraWidgetUpdater.updateAll(this)
                            result.success(null)
                        }
                    }
                    "getPendingDestination" -> result.success(takePendingDestination())
                    else -> result.notImplemented()
                }
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            QUICK_ENTRY_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getQuickEntryEnabled" -> notificationResult(result) {
                    SobraQuickEntryNotification.isEnabled(applicationContext)
                }
                "needsQuickEntryPermission" -> result.success(
                    SobraQuickEntryNotification.needsRuntimePermission(this),
                )
                "setQuickEntryEnabled" -> {
                    val enabled = call.arguments as? Boolean
                    if (enabled == null) {
                        result.error("INVALID_VALUE", "Enabled must be a boolean.", null)
                    } else if (
                        enabled &&
                        Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
                        SobraQuickEntryNotification.needsRuntimePermission(this)
                    ) {
                        if (notificationPermissionPending()) {
                            result.error(
                                "PERMISSION_PENDING",
                                "Notification permission is already being requested.",
                                null,
                            )
                        } else {
                            pendingQuickEntryResult = result
                            requestPermissions(
                                arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                                QUICK_ENTRY_PERMISSION_REQUEST,
                            )
                        }
                    } else {
                        notificationResult(result) {
                            SobraQuickEntryNotification.setEnabled(applicationContext, enabled)
                        }
                    }
                }
                "updateQuickEntryCopy" -> {
                    val arguments = call.arguments as? Map<*, *>
                    if (arguments == null) {
                        result.error("INVALID_PAYLOAD", "Quick-entry copy is missing.", null)
                    } else {
                        notificationResult(result) {
                            SobraQuickEntryNotification.updateCopy(applicationContext, arguments)
                            null
                        }
                    }
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            FIXED_REMINDERS_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "schedule" -> {
                    val plan = call.arguments as? List<*>
                    if (plan == null) {
                        result.error("INVALID_PAYLOAD", "Reminder plan is missing.", null)
                    } else {
                        notificationResult(result) {
                            SobraFixedReminders.schedule(applicationContext, plan)
                            null
                        }
                    }
                }
                "requestPermission" -> when {
                    !SobraFixedReminders.needsRuntimePermission(this) ->
                        notificationResult(result) {
                            SobraFixedReminders.canNotify(applicationContext)
                        }
                    notificationPermissionPending() -> result.error(
                        "PERMISSION_PENDING",
                        "Notification permission is already being requested.",
                        null,
                    )
                    else -> {
                        pendingReminderPermission = result
                        requestPermissions(
                            arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                            FIXED_REMINDER_PERMISSION_REQUEST,
                        )
                    }
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SEASONAL_REMINDER_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "schedule" -> {
                    val plan = call.arguments as? Map<*, *>
                    if (plan == null) {
                        result.error("INVALID_PAYLOAD", "Reminder plan is missing.", null)
                    } else {
                        notificationResult(result) {
                            SobraSeasonalReminder.schedule(applicationContext, plan)
                            null
                        }
                    }
                }
                "cancel" -> {
                    notificationResult(result) {
                        SobraSeasonalReminder.cancel(applicationContext)
                        null
                    }
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, DAILY_REMINDER_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isEnabled" -> notificationResult(result) { SobraDailyReminder.isEnabled(applicationContext) }
                    "isWanted" -> notificationResult(result) { SobraDailyReminder.isWanted(applicationContext) }
                    "update" -> {
                        val snapshot = call.arguments as? Map<*, *>
                        if (snapshot == null) {
                            result.error("INVALID_PAYLOAD", "Daily reminder data is missing.", null)
                        } else {
                            notificationResult(result) {
                                SobraDailyReminder.update(applicationContext, snapshot)
                                null
                            }
                        }
                    }
                    "setEnabled" -> {
                        val enabled = call.arguments as? Boolean
                        when {
                            enabled == null -> result.error("INVALID_VALUE", "Enabled must be a boolean.", null)
                            enabled && SobraQuickEntryNotification.needsRuntimePermission(this) -> {
                                if (notificationPermissionPending()) {
                                    result.error("PERMISSION_PENDING", "Notification permission is already being requested.", null)
                                } else {
                                    pendingDailyReminderPermission = result
                                    requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), DAILY_REMINDER_PERMISSION_REQUEST)
                                }
                            }
                            else -> notificationResult(result) {
                                SobraDailyReminder.setEnabled(applicationContext, enabled)
                            }
                        }
                    }
                    else -> result.notImplemented()
                }
            }
        notificationResult(null) {
            SobraQuickEntryNotification.restore(applicationContext)
            null
        }
    }

    private fun notificationPermissionPending(): Boolean = pendingQuickEntryResult != null ||
        pendingReminderPermission != null || pendingDailyReminderPermission != null

    // Use the same queue as boot/update broadcasts so a stale restore cannot
    // overwrite a newer schedule or resurrect a notification just disabled.
    private fun notificationResult(result: MethodChannel.Result?, work: () -> Any?) {
        SobraNotificationWork.execute {
            try {
                val value = work()
                runOnUiThread { result?.success(value) }
            } catch (error: Exception) {
                android.util.Log.w("SobraNotifications", "Notification operation failed", error)
                runOnUiThread {
                    result?.error("NOTIFICATION_FAILED", "Notification operation failed.", null)
                }
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            startupSplash?.close()
        }
        startupSplash = null
        exitNativeAds?.close(flutterEngine)
        exitNativeAds = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val destination = takePendingDestination() ?: return
        widgetChannel?.invokeMethod("openDestination", destination)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == DAILY_REMINDER_PERMISSION_REQUEST) {
            val result = pendingDailyReminderPermission
            pendingDailyReminderPermission = null
            notificationResult(result) { SobraDailyReminder.setEnabled(applicationContext, true) }
            return
        }
        if (requestCode == FIXED_REMINDER_PERMISSION_REQUEST) {
            val result = pendingReminderPermission
            pendingReminderPermission = null
            notificationResult(result) { SobraFixedReminders.canNotify(applicationContext) }
            return
        }
        if (requestCode != QUICK_ENTRY_PERMISSION_REQUEST) return
        val granted = grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED
        val result = pendingQuickEntryResult
        pendingQuickEntryResult = null
        notificationResult(result) {
            granted && SobraQuickEntryNotification.setEnabled(applicationContext, true)
        }
    }

    private fun saveWidgetData(arguments: Map<*, *>) {
        fun number(key: String): Long = (arguments[key] as? Number)?.toLong() ?: 0L
        fun text(key: String): String = arguments[key] as? String ?: ""

        getSharedPreferences(SobraWidgetUpdater.PREFERENCES, MODE_PRIVATE)
            .edit()
            .putBoolean("hasData", arguments["hasData"] as? Boolean ?: false)
            .putBoolean("hasBudget", arguments["hasBudget"] as? Boolean ?: true)
            .putLong("todayRemainingCentavos", number("todayRemainingCentavos"))
            .putString("todayRemainingText", text("todayRemainingText"))
            .putString("noAmountText", text("noAmountText"))
            .putString("currencyCode", text("currencyCode"))
            .putString("currencyLabel", text("currencyLabel"))
            .putBoolean("overCycleBudget", arguments["overCycleBudget"] as? Boolean ?: false)
            .putInt("daysRemaining", number("daysRemaining").toInt())
            .putLong("totalBudgetCentavos", number("totalBudgetCentavos"))
            .putLong("totalSpentCentavos", number("totalSpentCentavos"))
            .putInt("progressSegments", number("progressSegments").toInt())
            .putBoolean("reducedMotion", arguments["reducedMotion"] as? Boolean ?: false)
            .putString("characterId", text("characterId"))
            .putString("costumeId", text("costumeId"))
            .putString("characterDescription", text("characterDescription"))
            .putInt("movementCount", number("movementCount").toInt())
            .putString("movement1Title", text("movement1Title"))
            .putLong("movement1AmountCentavos", number("movement1AmountCentavos"))
            .putString("movement1Kind", text("movement1Kind"))
            .putString("movement2Title", text("movement2Title"))
            .putLong("movement2AmountCentavos", number("movement2AmountCentavos"))
            .putString("movement2Kind", text("movement2Kind"))
            .putString("todayLeftText", text("todayLeftText"))
            .putString("todayLeftShortText", text("todayLeftShortText"))
            .putString("cycleBalanceText", text("cycleBalanceText"))
            .putString("cycleBalanceShortText", text("cycleBalanceShortText"))
            .putString("cycleProgressText", text("cycleProgressText"))
            .putString("openAppText", text("openAppText"))
            .putString("registerExpenseText", text("registerExpenseText"))
            .putString("daysRemainingText", text("daysRemainingText"))
            .apply()
    }

    private fun takePendingDestination(): String? {
        val destination = intent?.getStringExtra(EXTRA_DESTINATION)
        intent?.removeExtra(EXTRA_DESTINATION)
        return destination
    }

    companion object {
        const val EXTRA_DESTINATION = "sobra_destination"
        private const val WIDGET_CHANNEL = "com.sobra.app/widgets"
        private const val QUICK_ENTRY_CHANNEL = "com.sobra.app/quick_entry"
        private const val QUICK_ENTRY_PERMISSION_REQUEST = 2609
        private const val FIXED_REMINDERS_CHANNEL = "com.sobra.app/fixed_reminders"
        private const val FIXED_REMINDER_PERMISSION_REQUEST = 2610
        private const val SEASONAL_REMINDER_CHANNEL = "com.sobra.app/seasonal_reminder"
        private const val DAILY_REMINDER_CHANNEL = "com.sobra.app/daily_reminder"
        private const val DAILY_REMINDER_PERMISSION_REQUEST = 2611
    }
}
