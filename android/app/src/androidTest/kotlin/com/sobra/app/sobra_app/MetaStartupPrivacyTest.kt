package com.sobra.app.sobra_app

import android.content.pm.PackageManager
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import com.facebook.FacebookSdk
import com.facebook.appevents.AppEventsLogger
import com.facebook.internal.Utility
import org.junit.FixMethodOrder
import org.junit.runners.MethodSorters
import java.util.concurrent.Executor
import org.junit.Assert.*
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
@FixMethodOrder(MethodSorters.NAME_ASCENDING)
class MetaStartupPrivacyTest {
    private val context = ApplicationProvider.getApplicationContext<android.content.Context>()

    @Suppress("DEPRECATION")
    @Test fun a_mergedManifestPreventsSdkStartupAndAutomaticCollection() {
        val info = context.packageManager.getPackageInfo(
            context.packageName, PackageManager.GET_PROVIDERS,
        )
        assertFalse(info.providers.orEmpty().any { it.name == "com.facebook.internal.FacebookInitProvider" })
        val metadata = context.packageManager.getApplicationInfo(
            context.packageName, PackageManager.GET_META_DATA,
        ).metaData
        assertFalse(metadata.getBoolean("com.facebook.sdk.AutoInitEnabled", true))
        assertFalse(metadata.getBoolean("com.facebook.sdk.AutoLogAppEventsEnabled", true))
        assertFalse(metadata.getBoolean("com.facebook.sdk.AdvertiserIDCollectionEnabled", true))
        assertFalse(FacebookSdk.isInitialized())
    }

    @Test fun b_pauseDoesNotStartMetaOrAllowAutomaticFlushes() {
        MetaPrivacy.pause(context)
        assertFalse(FacebookSdk.isInitialized())
        assertFalse(FacebookSdk.getAutoLogAppEventsEnabled())
        assertFalse(FacebookSdk.getAdvertiserIDCollectionEnabled())
        assertEquals(AppEventsLogger.FlushBehavior.EXPLICIT_ONLY, AppEventsLogger.getFlushBehavior())
    }

    @Test fun c_refusalDoesNotInitializeTheRealSdk() {
        MetaPrivacy.sync(context, true, true, 0)
        assertFalse(FacebookSdk.isInitialized())
        assertFalse(FacebookSdk.getAdvertiserIDCollectionEnabled())
    }

    // Last: this test deliberately initializes process-wide SDK state.
    @Suppress("DEPRECATION")
    @Test fun z_refusalUpdatesTheInitializedSdkProcessingOptions() {
        val context = ApplicationProvider.getApplicationContext<android.content.Context>()
        // Exercise the real SDK setters/storage without sending test events or fetching config.
        FacebookSdk.setExecutor(Executor { })
        FacebookSdk.setApplicationId("123456789")
        FacebookSdk.setClientToken("instrumentation-test-only")
        MetaPrivacy.pause(context)
        FacebookSdk.sdkInitialize(context)
        assertTrue(FacebookSdk.isInitialized())
        FacebookSdk.setDataProcessingOptions(emptyArray())
        FacebookSdk.setLimitEventAndDataUsage(context, false)
        FacebookSdk.setAdvertiserIDCollectionEnabled(true)
        AppEventsLogger.setFlushBehavior(AppEventsLogger.FlushBehavior.AUTO)

        MetaPrivacy.pause(context)

        assertTrue(FacebookSdk.getLimitEventAndDataUsage(context))
        assertFalse(FacebookSdk.getAdvertiserIDCollectionEnabled())
        assertFalse(FacebookSdk.getAutoLogAppEventsEnabled())
        assertEquals(AppEventsLogger.FlushBehavior.EXPLICIT_ONLY, AppEventsLogger.getFlushBehavior())
        val options = requireNotNull(Utility.dataProcessingOptions)
        assertEquals("LDU", options.getJSONArray("data_processing_options").getString(0))
        assertEquals(0, options.getInt("data_processing_options_country"))
        assertEquals(0, options.getInt("data_processing_options_state"))
        assertTrue(Utility.isDataProcessingRestricted)
    }
}
