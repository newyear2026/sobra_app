package com.sobra.app.sobra_app

import com.iab.gpp.encoder.GppModel
import com.iab.gpp.encoder.field.UsNatField
import org.junit.Assert.*
import org.junit.Test

class UsPrivacyChoiceTest {
    private fun model(id: Int = 7, sale: Int = 2): GppModel = GppModel().also {
        it.setFieldValue(id, UsPrivacyChoice.fields.getValue(id).first { key ->
            key.type.name == "SaleOptOut"
        }, sale)
    }

    @Test fun noUsSectionsDoNotOverrideNetworkDefaults() {
        assertNull(UsPrivacyChoice.optedOut(null, null))
        assertNull(UsPrivacyChoice.optedOut(null, "-1"))
        assertNull(UsPrivacyChoice.optedOut(null, "2,5"))
    }

    @Test fun everySupportedStatePropagatesSaleRefusalAndPermission() {
        for (id in 7..27) {
            assertEquals("section $id opt out", true,
                UsPrivacyChoice.optedOut(model(id, 1).encode(), "$id"))
            assertEquals("section $id opt in", false,
                UsPrivacyChoice.optedOut(model(id, 2).encode(), "$id"))
        }
    }

    @Test fun sharingAndTargetedAdsRefusalsOverrideSalePermission() {
        for (field in listOf(UsNatField.SHARING_OPT_OUT, UsNatField.TARGETED_ADVERTISING_OPT_OUT)) {
            val gpp = model().also { it.setFieldValue(7, field, 1) }.encode()
            assertEquals(true, UsPrivacyChoice.optedOut(gpp, "7"))
        }
    }

    @Test fun globalPrivacyControlOverridesPermission() {
        val gpp = model().also { it.setFieldValue(7, UsNatField.GPC, true) }.encode()
        assertEquals(true, UsPrivacyChoice.optedOut(gpp, "7"))
    }

    @Test fun actualUmpInitialStringUsesRestrictedAdsUntilAChoiceIsKnown() {
        // Captured from UMP with DEBUG_GEOGRAPHY_REGULATED_US_STATE, no user identifiers.
        assertEquals(true, UsPrivacyChoice.optedOut("DBABL~BAAAAAAAAg", "7"))
        assertEquals(true, UsPrivacyChoice.optedOut(model(sale = 0).encode(), "7"))
    }

    @Test fun onlyApplicableSectionsAffectTheResult() {
        val m = model(7, 2).also {
            it.setFieldValue(8, com.iab.gpp.encoder.field.UsCaField.SALE_OPT_OUT, 1)
        }
        assertEquals(false, UsPrivacyChoice.optedOut(m.encode(), "7"))
        assertEquals(true, UsPrivacyChoice.optedOut(m.encode(), "7,8"))
        assertEquals(true, UsPrivacyChoice.optedOut(m.encode(), " 8, 7,8 "))
    }

    @Test fun legacyUspSectionUsesItsOwnYesNoEncoding() {
        // IAB's published example: section 2 (TCF) plus section 6 (US Privacy).
        val gpp = "DBACNYA~CPSG_8APSG_8ANwAAAENAwCAAAAAAAAAAAAAAAAAAAAA.QAAA.IAAA~1YNN"
        assertEquals(false, UsPrivacyChoice.optedOut(gpp, "6"))
        assertEquals(true, UsPrivacyChoice.optedOut(gpp.replace("1YNN", "1YYN"), "6"))
    }

    @Test fun invalidOrUndeclaredChoicesNeverBecomePermission() {
        val valid = model().encode()
        val cases = listOf(
            null to "7", "invalid" to "7", valid to null, valid to "7,x",
            valid to "-1,7", valid to "999", valid to "8",
            valid.take(3) to "7",
        )
        for ((gpp, sid) in cases) {
            assertThrows("gpp=$gpp sid=$sid", RuntimeException::class.java) {
                UsPrivacyChoice.optedOut(gpp, sid)
            }
        }
    }
}
