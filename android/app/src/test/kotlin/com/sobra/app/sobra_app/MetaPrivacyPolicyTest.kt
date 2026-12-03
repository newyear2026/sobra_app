package com.sobra.app.sobra_app

import org.junit.Assert.*
import org.junit.Test

class MetaPrivacyPolicyTest {
    @Test fun usRefusalNeverEnablesMeasurement() {
        for (gdpr in listOf(null, 0, 1)) {
            assertFalse(MetaPrivacyPolicy.mayMeasure(true, true, true, gdpr))
        }
    }

    @Test fun knownUsNonRefusalCanEnableMeasurement() {
        assertTrue(MetaPrivacyPolicy.mayMeasure(true, true, false, null))
        assertTrue(MetaPrivacyPolicy.mayMeasure(true, true, false, 0))
    }

    @Test fun euConsentIsNotInventedFromPermissionToRequestAds() {
        for (us in listOf(null, false, true)) {
            assertFalse(MetaPrivacyPolicy.mayMeasure(true, true, us, 1))
        }
    }

    @Test fun unknownRegionsStayOffButKnownNonGdprCanRun() {
        assertFalse(MetaPrivacyPolicy.mayMeasure(true, true, null, null))
        assertTrue(MetaPrivacyPolicy.mayMeasure(true, true, null, 0))
    }

    @Test fun debugAndUmpDisallowAlwaysKeepMeasurementOff() {
        assertFalse(MetaPrivacyPolicy.mayMeasure(false, true, false, 0))
        assertFalse(MetaPrivacyPolicy.mayMeasure(true, false, false, 0))
    }

    @Test fun invalidRegionalSignalDoesNotEnableMeasurement() {
        assertFalse(MetaPrivacyPolicy.mayMeasure(true, true, false, 2))
        assertFalse(MetaPrivacyPolicy.mayMeasure(true, true, null, -1))
    }
}
