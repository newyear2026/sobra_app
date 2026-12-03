package com.sobra.app.sobra_app

import android.content.Context
import android.content.SharedPreferences
import android.preference.PreferenceManager
import com.unity3d.ads.UnityAds
import com.vungle.ads.VunglePrivacySettings

/** Applies the UMP choice before ad initialization/loading and after privacy-option changes. */
internal object MediationPrivacy {
    const val CHANNEL = "com.sobra.app/mediation_privacy"

    @Suppress("DEPRECATION")
    fun sync(context: Context, canRequestAds: Boolean): Boolean? {
        val preferences = PreferenceManager.getDefaultSharedPreferences(context.applicationContext)
        return try {
            val choice = sync(preferences)
            val gdpr = preferences.all["IABTCF_gdprApplies"]
            MetaPrivacy.sync(context, canRequestAds, choice, when (gdpr) {
                is Number -> gdpr.toInt()
                is String -> gdpr.toIntOrNull()
                else -> null
            })
            choice
        } catch (error: RuntimeException) {
            MetaPrivacy.pause(context)
            throw error
        }
    }

    fun sync(preferences: SharedPreferences): Boolean? {
        val choice = try {
            UsPrivacyChoice.optedOut(
                preferences.getString("IABGPP_HDR_GppString", null),
                preferences.getString("IABGPP_GppSID", null),
            )
        } catch (error: RuntimeException) {
            // Keep the SDKs restrictive as well as closing the Dart ad-request gate.
            apply(true)
            throw error
        }
        if (choice != null) apply(choice)
        return choice
    }

    private fun apply(optedOut: Boolean) {
        // Unity 4.18+ exposes an opt-OUT API; Liftoff's API takes opt-IN.
        UnityAds.userOptOut = optedOut
        VunglePrivacySettings.setCCPAStatus(!optedOut)
    }
}
