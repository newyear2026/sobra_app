package com.sobra.app.sobra_app

import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.view.View
import android.widget.FrameLayout
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.platform.app.InstrumentationRegistry
import org.json.JSONObject
import org.junit.After
import org.junit.Before
import org.junit.Test
import org.junit.Assert.*
import org.junit.runner.RunWith
import java.io.File
import java.time.Instant
import java.time.ZoneId
import java.time.ZonedDateTime

@RunWith(AndroidJUnit4::class)
class DailyReminderTest {
    private val context = ApplicationProvider.getApplicationContext<Context>()
    private val instrumentation = InstrumentationRegistry.getInstrumentation()
    private val prefs get() = context.getSharedPreferences("sobra_daily_reminder", Context.MODE_PRIVATE)
    private val manager get() = context.getSystemService(NotificationManager::class.java)
    private var before: Map<String, *> = emptyMap<String, Any>()

    private fun snapshot(character: String = "poodle", recorded: List<String> = emptyList()) = mapOf(
        "ready" to true, "characterId" to character, "characterDescription" to character,
        "recordedDays" to recorded,
        "iconAsset" to "assets/characters/$character/processing-12.webp",
        "iconSource" to listOf(2.0 / 12, 0.0, 1.0 / 12, 1.0),
        "title" to "오늘 하루는 어땠어?", "body" to "쓴 돈을 같이 정리해 볼까?",
        "encouragement" to "작은 기록 하나면 충분해", "record" to "오늘 기록하기", "later" to "나중에",
    )

    @Before fun setup() {
        before = prefs.all.toMap()
        prefs.edit().clear().putBoolean("enabled", true).commit()
        instrumentation.uiAutomation.grantRuntimePermission(context.packageName, android.Manifest.permission.POST_NOTIFICATIONS)
    }

    @After fun cleanup() {
        if (InstrumentationRegistry.getArguments().getString("keepPreview") == "true") return
        SobraDailyReminder.setEnabled(context, false)
        val edit = prefs.edit().clear()
        for ((key, value) in before) when (value) {
            is String -> edit.putString(key, value)
            is Boolean -> edit.putBoolean(key, value)
            is Long -> edit.putLong(key, value)
            is Int -> edit.putInt(key, value)
            is Set<*> -> edit.putStringSet(key, value.filterIsInstance<String>().toSet())
        }
        edit.commit()
        SobraDailyReminder.restore(context)
    }

    @Test fun scheduleRecordOptOutAndRestore() {
        SobraDailyReminder.update(context, snapshot())
        fun scheduled() = Instant.ofEpochMilli(prefs.getLong("scheduledAt", 0)).atZone(ZoneId.systemDefault())
        assertEquals(DailyReminderSchedule.time, scheduled().toLocalTime())
        assertTrue(scheduled().isAfter(ZonedDateTime.now()))
        val skipped = scheduled().toLocalDate()
        SobraDailyReminder.update(context, snapshot(recorded = listOf(skipped.toString())))
        assertTrue(scheduled().toLocalDate().isAfter(skipped))
        SobraDailyReminder.receive(context, Intent(Intent.ACTION_TIMEZONE_CHANGED))
        assertEquals(DailyReminderSchedule.time, scheduled().toLocalTime())
        SobraDailyReminder.setEnabled(context, false)
        assertFalse(prefs.contains("scheduledAt"))
        SobraDailyReminder.receive(context, Intent(Intent.ACTION_BOOT_COMPLETED))
        assertFalse(prefs.contains("scheduledAt"))
    }

    @Test fun fireOnceRecordCancelsAndDismissDoesNotDisableTomorrow() {
        SobraDailyReminder.update(context, snapshot())
        val at = prefs.getLong("scheduledAt", 0)
        val whenDue = Instant.ofEpochMilli(at).atZone(ZoneId.systemDefault())
        SobraDailyReminder.fire(context, at, whenDue)
        assertEquals(whenDue.toLocalDate().toString(), prefs.getString("deliveredDay", null))
        awaitNotification(true)
        val next = prefs.getLong("scheduledAt", 0)
        SobraDailyReminder.fire(context, at, whenDue)
        assertEquals(next, prefs.getLong("scheduledAt", 0))
        val notification = manager.activeNotifications.first { it.id == SobraDailyReminder.NOTIFICATION_ID }.notification
        notification.deleteIntent.send()
        assertTrue(SobraDailyReminder.isWanted(context))
        awaitNotification(false)
        SobraDailyReminder.post(context, JSONObject(snapshot()), false)
        awaitNotification(true)
        SobraDailyReminder.update(context, snapshot(recorded = listOf(ZonedDateTime.now().toLocalDate().toString())))
        awaitNotification(false)
    }

    @Test fun actualCharacterAssetsAndLocalizedLayoutsRender() {
        val characters = context.assets.list("flutter_assets/assets/characters")!!.toList()
        assertTrue(characters.containsAll(listOf("michi", "capybara", "poodle", "rabbit", "axolotl")))
        val output = File(context.getExternalFilesDir(null), "daily-reminder-qa").apply { mkdirs() }
        for (character in characters) {
            val files = context.assets.list("flutter_assets/assets/characters/$character") ?: continue
            val asset = files.firstOrNull { it.startsWith("processing-12") && it.endsWith(".webp") } ?: continue
            val plan = JSONObject(snapshot(character)).put("iconAsset", "assets/characters/$character/$asset")
            val bitmap = SobraDailyReminder.characterBitmap(context, plan)
            assertNotNull("Actual asset must decode: $character", bitmap)
            assertTrue(bitmap!!.width > 0 && bitmap.height > 0 && !bitmap.isRecycled)
            Thread.sleep(400) // Stay below Android's notification enqueue rate limit.
            SobraDailyReminder.post(context, plan, false)
            awaitCondition("Posted character must match $character") {
                manager.activeNotifications.any { it.id == SobraDailyReminder.NOTIFICATION_ID &&
                    it.notification.extras.getString("sobra.characterId") == character }
            }
            val notification = manager.activeNotifications.first { it.id == SobraDailyReminder.NOTIFICATION_ID }.notification
            assertNotNull(notification.contentIntent)
            instrumentation.runOnMainSync {
                val density = context.resources.displayMetrics.density
                val view = notification.bigContentView.apply(context, FrameLayout(context))
                view.measure(View.MeasureSpec.makeMeasureSpec((340 * density).toInt(), View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED))
                view.layout(0, 0, view.measuredWidth, view.measuredHeight)
                assertTrue("Expanded notification must fit Android: $character", view.measuredHeight <= 252 * density)
                val capture = Bitmap.createBitmap(view.measuredWidth, view.measuredHeight, Bitmap.Config.ARGB_8888)
                val canvas = android.graphics.Canvas(capture)
                canvas.drawColor(0xFFE9E7EF.toInt())
                view.draw(canvas)
                File(output, "$character.png").outputStream().use { capture.compress(Bitmap.CompressFormat.PNG, 100, it) }
                capture.recycle()
            }
        }
        // Leave one visible just long enough to capture the real system shade.
        Thread.sleep(400)
        SobraDailyReminder.post(context, JSONObject(snapshot("rabbit")), false)
        awaitCondition("Rabbit must be the visible companion") {
            manager.activeNotifications.any { it.id == SobraDailyReminder.NOTIFICATION_ID &&
                it.notification.extras.getString("sobra.characterId") == "rabbit" }
        }
        shell("input keyevent KEYCODE_HOME")
        Thread.sleep(1000)
        shell("cmd statusbar expand-notifications")
        Thread.sleep(1500)
        instrumentation.uiAutomation.takeScreenshot()?.let { capture ->
            File(output, "system-notification.png").outputStream().use { capture.compress(Bitmap.CompressFormat.PNG, 100, it) }
            capture.recycle()
        }
    }

    @Test fun localizedCopyFitsSmallNotifications() {
        val copies = org.json.JSONArray(instrumentation.context.assets.open("daily_reminder_locales.json")
            .bufferedReader().use { it.readText() })
        for (i in 0 until copies.length()) {
            val copy = copies.getJSONObject(i)
            val plan = JSONObject(snapshot()).apply {
                for (key in listOf("title", "body", "encouragement", "record", "later")) put(key, copy.getString(key))
                // Identify each asynchronous notification update unambiguously.
                put("characterId", copy.getString("locale"))
            }
            Thread.sleep(400)
            SobraDailyReminder.post(context, plan, false)
            awaitCondition("Localized copy ${copy.getString("locale")}") {
                manager.activeNotifications.any { it.notification.extras.getString("sobra.characterId") == copy.getString("locale") }
            }
            val notification = manager.activeNotifications.first { it.id == SobraDailyReminder.NOTIFICATION_ID }.notification
            instrumentation.runOnMainSync {
                val density = context.resources.displayMetrics.density
                val view = notification.bigContentView.apply(context, FrameLayout(context))
                view.measure(View.MeasureSpec.makeMeasureSpec((300 * density).toInt(), View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED))
                view.layout(0, 0, view.measuredWidth, view.measuredHeight)
                assertTrue("Height: ${copy.getString("locale")}", view.measuredHeight <= 252 * density)
                for (id in listOf(R.id.daily_title, R.id.daily_body, R.id.daily_encouragement, R.id.daily_record, R.id.daily_later)) {
                    val label = view.findViewById<android.widget.TextView>(id)
                    for (line in 0 until label.layout.lineCount) {
                        assertEquals("Clipped: ${copy.getString("locale")} / ${label.text}", 0, label.layout.getEllipsisCount(line))
                    }
                }
            }
        }
    }

    private fun shell(command: String) {
        android.os.ParcelFileDescriptor.AutoCloseInputStream(
            instrumentation.uiAutomation.executeShellCommand(command)).use { it.readBytes() }
    }

    private fun awaitNotification(present: Boolean) = awaitCondition("Notification present=$present") {
        manager.activeNotifications.any { it.id == SobraDailyReminder.NOTIFICATION_ID } == present
    }

    private fun awaitCondition(message: String, condition: () -> Boolean) {
        val deadline = System.nanoTime() + java.util.concurrent.TimeUnit.SECONDS.toNanos(5)
        while (!condition() && System.nanoTime() < deadline) Thread.sleep(50)
        assertTrue(message, condition())
    }
}
