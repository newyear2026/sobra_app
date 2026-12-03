package com.sobra.app.sobra_app

import android.graphics.Bitmap
import android.graphics.Canvas
import android.os.SystemClock
import android.util.Log
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.platform.app.InstrumentationRegistry
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith

/** Measures the Android launch artwork without Flutter or advertising startup. */
@RunWith(AndroidJUnit4::class)
class StartupArtworkTest {
    @Test fun measureColdDrawableInflationAndFirstDraw() {
        val instrumentation = InstrumentationRegistry.getInstrumentation()
        val context = instrumentation.targetContext
        instrumentation.runOnMainSync {
            for (name in listOf("startup_cat_motion", "startup_cat_00")) {
                val id = context.resources.getIdentifier(name, "drawable", context.packageName)
                if (id == 0) continue
                val started = SystemClock.elapsedRealtimeNanos()
                val drawable = requireNotNull(context.getDrawable(id))
                val loaded = SystemClock.elapsedRealtimeNanos()
                val bitmap = Bitmap.createBitmap(756, 756, Bitmap.Config.ARGB_8888)
                drawable.setBounds(0, 0, bitmap.width, bitmap.height)
                drawable.draw(Canvas(bitmap))
                val drawn = SystemClock.elapsedRealtimeNanos()
                Log.i("SobraStartupArt", "$name load_ms=${(loaded-started)/1000000.0} draw_ms=${(drawn-loaded)/1000000.0} type=${drawable.javaClass.simpleName}")
                assertTrue(bitmap.width > 0)
                bitmap.recycle()
            }
        }
    }
}
