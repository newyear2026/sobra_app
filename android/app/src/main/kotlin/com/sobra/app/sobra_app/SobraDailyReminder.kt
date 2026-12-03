package com.sobra.app.sobra_app

import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Build
import android.widget.RemoteViews
import org.json.JSONObject
import java.time.ZonedDateTime
import kotlin.math.roundToInt

/** One local 20:30 reminder, independent of Flutter and the silent shortcut. */
object SobraDailyReminder {
    const val CHANNEL_ID = "sobra_daily_record"
    const val NOTIFICATION_ID = 260923
    private const val PREFERENCES = "sobra_daily_reminder"
    private const val ACTION_FIRE = "com.sobra.app.DAILY_REMINDER"
    private const val ACTION_DISMISS = "com.sobra.app.DAILY_REMINDER_DISMISS"
    private const val KEY_AT = "scheduledAt"

    fun isWanted(context: Context): Boolean = preferences(context).getBoolean("enabled", true)

    fun isEnabled(context: Context): Boolean = isWanted(context) && canNotify(context)

    fun setEnabled(context: Context, enabled: Boolean): Boolean {
        // A permission denial isn't an opt-out: granting it later in system
        // settings should restore the already requested daily reminder.
        preferences(context).edit().putBoolean("enabled", enabled).apply()
        restore(context)
        return isEnabled(context)
    }

    fun update(context: Context, snapshot: Map<*, *>) {
        val plan = JSONObject()
        for (key in listOf("characterId", "characterDescription", "iconAsset", "title", "body",
            "encouragement", "record", "later")) {
            plan.put(key, snapshot[key] as? String ?: "")
        }
        plan.put("ready", snapshot["ready"] == true)
        plan.put("iconSource", org.json.JSONArray(snapshot["iconSource"] as? List<*> ?: emptyList<Any>()))
        val recorded = DailyReminderSchedule.validDays(
            (snapshot["recordedDays"] as? List<*>)?.filterIsInstance<String>() ?: emptyList(),
        )
        preferences(context).edit()
            .putString("plan", plan.toString())
            .putStringSet("recordedDays", recorded)
            .apply()
        val now = ZonedDateTime.now()
        if (!plan.optBoolean("ready") || !isWanted(context) || now.toLocalDate().toString() in recorded) {
            dismiss(context)
        } else if (manager(context).activeNotifications.any { it.id == NOTIFICATION_ID }) {
            // Character/language changes also update a visible reminder silently.
            if (preferences(context).getString("deliveredDay", null) == now.toLocalDate().toString()) {
                if (canNotify(context)) post(context, plan, alert = false)
            } else {
                dismiss(context)
            }
        }
        arm(context, preserveDue = true)
    }

    /** Restore calendar time after boot, update, manual clock changes or travel. */
    fun restore(context: Context) {
        if (!isEnabled(context)) dismiss(context)
        arm(context, preserveDue = false)
    }

    internal fun fire(context: Context, expectedAt: Long, now: ZonedDateTime = ZonedDateTime.now()) {
        val preferences = preferences(context)
        // Ignore a broadcast from an alarm replaced by a record, opt-out, or
        // timezone change. A late broadcast must never become tomorrow's nudge.
        if (expectedAt != preferences.getLong(KEY_AT, 0L)) return
        val plan = saved(context)
        try {
            if (plan?.optBoolean("ready") == true && isEnabled(context) &&
                DailyReminderSchedule.isDue(now, expectedAt, recorded(context),
                    preferences.getString("deliveredDay", null))) {
                post(context, plan, alert = true)
                preferences.edit().putString("deliveredDay", now.toLocalDate().toString()).apply()
            }
        } finally {
            arm(context, preserveDue = false)
        }
    }

    fun dismiss(context: Context) = manager(context).cancel(NOTIFICATION_ID)

    private fun arm(context: Context, preserveDue: Boolean) {
        val alarms = context.getSystemService(AlarmManager::class.java) ?: return
        val preferences = preferences(context)
        val now = ZonedDateTime.now()
        val delivered = preferences.getString("deliveredDay", null)
        val recorded = recorded(context)
        if (!isEnabled(context) || saved(context)?.optBoolean("ready") != true) {
            alarms.cancel(alarmIntent(context, 0L))
            preferences.edit().remove(KEY_AT).apply()
            return
        }
        val previous = preferences.getLong(KEY_AT, 0L)
        // Don't postpone a pending 20:30 alarm just because Flutter synced at
        // 20:31, while Android was still batching the original delivery.
        val at = if (preserveDue && DailyReminderSchedule.isDue(now, previous, recorded, delivered)) {
            previous
        } else {
            DailyReminderSchedule.next(now, recorded, delivered)
        }
        if (preserveDue && previous == at) return
        alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, alarmIntent(context, at))
        preferences.edit().putLong(KEY_AT, at).apply()
    }

    internal fun post(context: Context, plan: JSONObject, alert: Boolean) {
        createChannel(context)
        val open = PendingIntent.getActivity(context, NOTIFICATION_ID,
            Intent(context, MainActivity::class.java).apply {
                putExtra(MainActivity.EXTRA_DESTINATION, "register")
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP
            }, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        val dismiss = PendingIntent.getBroadcast(context, NOTIFICATION_ID + 1,
            Intent(context, SobraDailyReminderReceiver::class.java).setAction(ACTION_DISMISS),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        val character = characterBitmap(context, plan)
        fun content(layout: Int, expanded: Boolean) = RemoteViews(context.packageName, layout).apply {
            setTextViewText(R.id.daily_title, plan.optString("title"))
            setOnClickPendingIntent(R.id.daily_root, open)
            character?.let { setImageViewBitmap(R.id.daily_character, it) }
            if (expanded) {
                setTextViewText(R.id.daily_body, plan.optString("body"))
                setTextViewText(R.id.daily_encouragement, plan.optString("encouragement"))
                setTextViewText(R.id.daily_record, plan.optString("record"))
                setTextViewText(R.id.daily_later, plan.optString("later"))
                setOnClickPendingIntent(R.id.daily_record, open)
                setOnClickPendingIntent(R.id.daily_later, dismiss)
            }
        }
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(context, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context)
        }
        builder.setSmallIcon(R.drawable.cat_peek_open)
            .addExtras(android.os.Bundle().apply { putString("sobra.characterId", plan.optString("characterId")) })
            .setContentTitle(plan.optString("title"))
            .setContentText(plan.optString("body"))
            .setContentIntent(open)
            .setDeleteIntent(dismiss)
            .setCategory(Notification.CATEGORY_REMINDER)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setColor(0xFF0E7A72.toInt())
            .setAutoCancel(true)
            .setOnlyAlertOnce(!alert)
            .setStyle(Notification.DecoratedCustomViewStyle())
            .setCustomContentView(content(R.layout.notification_daily_reminder_collapsed, false))
            .setCustomBigContentView(content(R.layout.notification_daily_reminder_expanded, true))
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val now = ZonedDateTime.now()
            builder.setTimeoutAfter(java.time.Duration.between(now,
                now.toLocalDate().plusDays(1).atStartOfDay(now.zone)).toMillis().coerceAtLeast(1L))
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O && alert) {
            @Suppress("DEPRECATION")
            builder.setDefaults(Notification.DEFAULT_ALL)
        }
        manager(context).notify(NOTIFICATION_ID, builder.build())
    }

    /** Decode the actual selected companion's poster frame, never generated art. */
    internal fun characterBitmap(context: Context, plan: JSONObject): Bitmap? = runCatching {
        val asset = plan.getString("iconAsset")
        require(asset.startsWith("assets/characters/") && !asset.contains(".."))
        val source = plan.getJSONArray("iconSource")
        val atlas = context.assets.open("flutter_assets/$asset").use(BitmapFactory::decodeStream)
            ?: return@runCatching null
        try {
            val x = (source.getDouble(0) * atlas.width).roundToInt()
            val y = (source.getDouble(1) * atlas.height).roundToInt()
            val width = (source.getDouble(2) * atlas.width).roundToInt()
            val height = (source.getDouble(3) * atlas.height).roundToInt()
            require(x >= 0 && y >= 0 && width > 0 && height > 0 &&
                x + width <= atlas.width && y + height <= atlas.height)
            val frame = Bitmap.createBitmap(atlas, x, y, width, height)
            // Sprite frames include animation headroom. Trim transparent space
            // so a small companion isn't lost next to the speech bubble.
            val pixels = IntArray(width * height)
            frame.getPixels(pixels, 0, width, 0, 0, width, height)
            var left = width; var top = height; var right = -1; var bottom = -1
            for (row in 0 until height) for (column in 0 until width) {
                if ((pixels[row * width + column] ushr 24) > 16) {
                    left = minOf(left, column); right = maxOf(right, column)
                    top = minOf(top, row); bottom = maxOf(bottom, row)
                }
            }
            require(right >= left && bottom >= top)
            val tight = Bitmap.createBitmap(frame, left, top, right - left + 1, bottom - top + 1)
            val scale = minOf(1f, 320f / maxOf(tight.width, tight.height))
            Bitmap.createScaledBitmap(tight, (tight.width * scale).roundToInt(),
                (tight.height * scale).roundToInt(), false).also {
                if (tight !== it && tight !== frame && tight !== atlas) tight.recycle()
                if (frame !== it && frame !== atlas) frame.recycle()
            }
        } finally {
            atlas.recycle()
        }
    }.getOrNull()

    private fun canNotify(context: Context): Boolean {
        createChannel(context)
        if (SobraQuickEntryNotification.needsRuntimePermission(context)) return false
        if (!manager(context).areNotificationsEnabled()) return false
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.O ||
            manager(context).getNotificationChannel(CHANNEL_ID)?.importance != NotificationManager.IMPORTANCE_NONE
    }

    private fun createChannel(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        manager(context).createNotificationChannel(NotificationChannel(CHANNEL_ID,
            context.getString(R.string.daily_reminder_channel_name), NotificationManager.IMPORTANCE_DEFAULT).apply {
            description = context.getString(R.string.daily_reminder_channel_description)
            enableVibration(true)
        })
    }

    private fun alarmIntent(context: Context, at: Long): PendingIntent = PendingIntent.getBroadcast(
        context, NOTIFICATION_ID,
        Intent(context, SobraDailyReminderReceiver::class.java).setAction(ACTION_FIRE).putExtra("at", at),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)

    private fun manager(context: Context) = context.getSystemService(NotificationManager::class.java)
    private fun preferences(context: Context) = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
    private fun recorded(context: Context): Set<String> = preferences(context).getStringSet("recordedDays", emptySet()) ?: emptySet()
    private fun saved(context: Context): JSONObject? = runCatching {
        preferences(context).getString("plan", null)?.let(::JSONObject)
    }.getOrNull()

    internal fun receive(context: Context, intent: Intent) {
        when (intent.action) {
            ACTION_FIRE -> fire(context, intent.getLongExtra("at", 0L))
            ACTION_DISMISS -> dismiss(context) // No repeat today; tomorrow stays scheduled.
            Intent.ACTION_BOOT_COMPLETED, Intent.ACTION_MY_PACKAGE_REPLACED,
            Intent.ACTION_TIME_CHANGED, Intent.ACTION_TIMEZONE_CHANGED -> restore(context)
        }
    }
}

class SobraDailyReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        runNotificationWork(context, intent.action) { SobraDailyReminder.receive(it, intent) }
    }
}
