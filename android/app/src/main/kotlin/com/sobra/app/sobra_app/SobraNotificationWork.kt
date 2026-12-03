package com.sobra.app.sobra_app

import android.content.BroadcastReceiver
import android.content.Context
import android.os.SystemClock
import android.util.Log
import java.util.concurrent.Executors

/** Short, ordered notification work, isolated from both UI and advertising SDKs. */
internal object SobraNotificationWork {
    private val executor = Executors.newSingleThreadExecutor { task ->
        Thread(task, "sobra-notifications")
    }

    fun execute(work: () -> Unit) = executor.execute(work)
}

/** Keep the process alive until disk reads and notification/alarm IPC finish. */
internal fun BroadcastReceiver.runNotificationWork(
    context: Context,
    action: String?,
    work: (Context) -> Unit,
) {
    val app = context.applicationContext
    val pending = goAsync()
    val started = SystemClock.elapsedRealtime()
    try {
        SobraNotificationWork.execute {
            try {
                work(app)
            } catch (error: Exception) {
                Log.w("SobraNotifications", "Notification broadcast failed: $action", error)
            } finally {
                pending.finish()
                Log.d("SobraNotifications", "$action completed in ${SystemClock.elapsedRealtime() - started} ms")
            }
        }
    } catch (error: RuntimeException) {
        pending.finish()
        Log.w("SobraNotifications", "Could not queue notification broadcast", error)
    }
}
