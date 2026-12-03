package com.sobra.app.sobra_app

/** UMP permission to request an ad is not consent for Meta measurement in the EEA. */
internal object MetaPrivacyPolicy {
    fun mayMeasure(enabled: Boolean, canRequestAds: Boolean, usOptOut: Boolean?, gdprApplies: Int?): Boolean {
        if (!enabled || !canRequestAds || gdprApplies == 1 || usOptOut == true) return false
        if (gdprApplies != null && gdprApplies != 0) return false
        // A known US non-refusal, or an explicitly non-GDPR response outside US.
        // Missing/unknown regional signals keep Meta off.
        return usOptOut == false || gdprApplies == 0
    }
}
