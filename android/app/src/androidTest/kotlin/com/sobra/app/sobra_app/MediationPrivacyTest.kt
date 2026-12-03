package com.sobra.app.sobra_app

import android.content.Context
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import com.iab.gpp.encoder.GppModel
import com.iab.gpp.encoder.field.UsNatField
import com.unity3d.ads.UnityAds
import com.vungle.ads.VunglePrivacySettings
import org.junit.Assert.*
import org.junit.Test
import org.junit.runner.RunWith

/** Uses real installed SDKs, isolated preferences, and no ad requests. */
@RunWith(AndroidJUnit4::class)
class MediationPrivacyTest {
    private val context = ApplicationProvider.getApplicationContext<Context>()
    private val prefs get() = context.getSharedPreferences("mediation_privacy_test", Context.MODE_PRIVATE)

    private fun store(optedOut: Boolean) {
        val gpp = GppModel().also {
            it.setFieldValue(7, UsNatField.SALE_OPT_OUT, if (optedOut) 1 else 2)
        }.encode()
        assertTrue(prefs.edit().putString("IABGPP_HDR_GppString", gpp)
            .putString("IABGPP_GppSID", "7").commit())
    }

    private fun assertNetworks(optedOut: Boolean) {
        assertEquals(optedOut, UnityAds.userOptOut)
        assertEquals(if (optedOut) "opted_out" else "opted_in", VunglePrivacySettings.getCCPAStatus())
    }

    @Test fun allowThenRefuseThenReadPersistedChoiceThenAllow() {
        try {
            for (optedOut in listOf(false, true, true, false)) {
                store(optedOut)
                assertEquals(optedOut, MediationPrivacy.sync(prefs))
                assertNetworks(optedOut)
            }
            // Simulate a new SDK session and read the already-persisted refusal again.
            store(true)
            UnityAds.userOptOut = false
            VunglePrivacySettings.setCCPAStatus(true)
            assertEquals(true, MediationPrivacy.sync(prefs))
            assertNetworks(true)
        } finally {
            prefs.edit().clear().commit()
        }
    }

    @Test fun malformedChoiceRestrictsBothSdksAndReportsFailure() {
        try {
            store(false)
            MediationPrivacy.sync(prefs)
            prefs.edit().putString("IABGPP_HDR_GppString", "invalid").commit()
            assertThrows(RuntimeException::class.java) { MediationPrivacy.sync(prefs) }
            assertNetworks(true)
        } finally {
            prefs.edit().clear().commit()
        }
    }

    @Test fun nonUsChoiceDoesNotWriteAnInventedPermission() {
        try {
            store(true)
            MediationPrivacy.sync(prefs)
            prefs.edit().clear().putString("IABGPP_GppSID", "-1").commit()
            assertNull(MediationPrivacy.sync(prefs))
            assertNetworks(true)
        } finally {
            prefs.edit().clear().commit()
        }
    }
}
