package com.sobra.app.sobra_app

import android.content.Context
import android.content.pm.PackageManager
import com.facebook.FacebookSdk
import com.facebook.appevents.AppEventsLogger

/** Meta App Events is independent of AdMob mediation. Never initialize it before UMP. */
internal object MetaPrivacy {
    fun pause(context: Context) {
        // Stop automatic queue flushing before changing processing/identifier flags.
        AppEventsLogger.setFlushBehavior(AppEventsLogger.FlushBehavior.EXPLICIT_ONLY)
        FacebookSdk.setLimitEventAndDataUsage(context, true)
        FacebookSdk.setAdvertiserIDCollectionEnabled(false)
        FacebookSdk.setAutoLogAppEventsEnabled(false)
        if (FacebookSdk.isInitialized()) {
            // 0/0 lets Meta determine the state; never pretend every US user is Californian.
            FacebookSdk.setDataProcessingOptions(arrayOf("LDU"), 0, 0)
        }
    }

    @Suppress("DEPRECATION")
    fun sync(context: Context, canRequestAds: Boolean, usOptOut: Boolean?, gdprApplies: Int?) {
        val enabled = context.packageManager.getApplicationInfo(
            context.packageName, PackageManager.GET_META_DATA,
        ).metaData?.getBoolean("com.sobra.app.MetaMeasurementEnabled", false) == true
        if (!MetaPrivacyPolicy.mayMeasure(enabled, canRequestAds, usOptOut, gdprApplies)) {
            pause(context)
            return
        }
        if (!FacebookSdk.isInitialized()) {
            // The manifest removes FacebookInitProvider. These flags also override
            // any cached true flags left by an older app version before SDK startup.
            pause(context)
            FacebookSdk.sdkInitialize(context.applicationContext)
        }
        FacebookSdk.setDataProcessingOptions(emptyArray())
        FacebookSdk.setLimitEventAndDataUsage(context, false)
        FacebookSdk.setAdvertiserIDCollectionEnabled(true)
        FacebookSdk.setAutoInitEnabled(true)
        FacebookSdk.setAutoLogAppEventsEnabled(true)
        AppEventsLogger.setFlushBehavior(AppEventsLogger.FlushBehavior.AUTO)
    }
}
