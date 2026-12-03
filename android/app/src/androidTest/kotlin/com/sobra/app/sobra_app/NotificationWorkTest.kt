package com.sobra.app.sobra_app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.os.Handler
import android.os.Looper
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import org.junit.Assert.*
import org.junit.Test
import org.junit.runner.RunWith
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean

@RunWith(AndroidJUnit4::class)
class NotificationWorkTest {
    private val context = ApplicationProvider.getApplicationContext<Context>()

    private fun checkBroadcast(throws: Boolean) {
        val action = "${context.packageName}.TEST_NOTIFICATION_WORK"
        val started = CountDownLatch(1)
        val release = CountDownLatch(1)
        val mainResponsive = CountDownLatch(1)
        val completed = CountDownLatch(1)
        val workerWasMain = AtomicBoolean(true)
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                runNotificationWork(context, intent.action) {
                    workerWasMain.set(Looper.myLooper() == Looper.getMainLooper())
                    started.countDown()
                    check(release.await(5, TimeUnit.SECONDS))
                    if (throws) throw IllegalStateException("Expected test failure")
                }
                Handler(Looper.getMainLooper()).post { mainResponsive.countDown() }
            }
        }
        val finished = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                completed.countDown()
            }
        }
        if (Build.VERSION.SDK_INT >= 33) {
            context.registerReceiver(receiver, IntentFilter(action), Context.RECEIVER_NOT_EXPORTED)
        } else {
            @Suppress("DEPRECATION")
            context.registerReceiver(receiver, IntentFilter(action))
        }
        try {
            context.sendOrderedBroadcast(Intent(action).setPackage(context.packageName), null,
                finished, null, 0, null, null)
            assertTrue("Worker must start", started.await(5, TimeUnit.SECONDS))
            assertTrue("Main thread must not wait for disk/IPC work", mainResponsive.await(2, TimeUnit.SECONDS))
            assertFalse(workerWasMain.get())
            assertEquals("Broadcast must stay alive until work finishes", 1L, completed.count)
            release.countDown()
            assertTrue("PendingResult must finish, including on failure", completed.await(5, TimeUnit.SECONDS))
        } finally {
            release.countDown()
            context.unregisterReceiver(receiver)
        }
    }

    @Test fun broadcastDoesNotBlockMainAndCompletesAfterWork() = checkBroadcast(false)
    @Test fun failedWorkStillCompletesBroadcast() = checkBroadcast(true)

    @Test fun restoreThenCancelKeepsSubmissionOrder() {
        val release = CountDownLatch(1)
        val completed = CountDownLatch(1)
        val enabled = AtomicBoolean(false)
        SobraNotificationWork.execute {
            check(release.await(5, TimeUnit.SECONDS))
            enabled.set(true)
        }
        SobraNotificationWork.execute { enabled.set(false) }
        SobraNotificationWork.execute { completed.countDown() }
        release.countDown()
        assertTrue(completed.await(5, TimeUnit.SECONDS))
        assertFalse("An earlier restore must not overtake cancellation", enabled.get())
    }
}
