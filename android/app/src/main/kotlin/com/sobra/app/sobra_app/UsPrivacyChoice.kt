package com.sobra.app.sobra_app

import com.iab.gpp.encoder.GppModel
import com.iab.gpp.encoder.field.*
import com.iab.gpp.encoder.section.AbstractUsSection
import com.iab.gpp.encoder.section.EncodableSection
import com.iab.gpp.encoder.section.UspV1

/** null means no applicable US section; malformed/unknown choices must not grant consent. */
internal object UsPrivacyChoice {
    // GPP 4 uses separate enum keys for each section (even for identically named fields).
    internal val fields: Map<Int, List<FieldKey>> = mapOf(
        7 to UsNatField.entries, 8 to UsCaField.entries, 9 to UsVaField.entries,
        10 to UsCoField.entries, 11 to UsUtField.entries, 12 to UsCtField.entries,
        13 to UsFlField.entries, 14 to UsMtField.entries, 15 to UsOrField.entries,
        16 to UsTxField.entries, 17 to UsDeField.entries, 18 to UsIaField.entries,
        19 to UsNeField.entries, 20 to UsNhField.entries, 21 to UsNjField.entries,
        22 to UsTnField.entries, 23 to UsMnField.entries, 24 to UsMdField.entries,
        25 to UsInField.entries, 26 to UsKyField.entries, 27 to UsRiField.entries,
    )
    fun optedOut(gpp: String?, applicableSections: String?): Boolean? {
        if (applicableSections.isNullOrBlank()) {
            require(gpp.isNullOrBlank()) { "GPP is missing its applicable section IDs" }
            return null
        }
        val ids = applicableSections.split(',').map {
            requireNotNull(it.trim().toIntOrNull()) { "Invalid GPP section ID" }
        }.distinct()
        if (ids == listOf(-1)) return null
        require(ids.all { it > 0 }) { "Invalid GPP applicable sections" }
        // TCF EU/Canada are handled by the mediation SDKs; never turn them into US consent.
        val usIds = ids.filter { it != 2 && it != 5 }
        if (usIds.isEmpty()) return null
        require(!gpp.isNullOrBlank()) { "US privacy choice is missing" }
        val model = GppModel(gpp)
        val choices = usIds.map { id ->
            val section = requireNotNull(model.getSection(id)) { "Missing GPP section" }
            when (section) {
                is UspV1 -> when (section.optOutSale) {
                    'Y' -> true
                    'N' -> false
                    else -> error("US privacy sale choice is unavailable")
                }
                is AbstractUsSection<*> -> readUsSection(section)
                else -> error("Unsupported applicable GPP section")
            }
        }
        // One refusal overrides permissions in any other applicable US section.
        return choices.any { it }
    }

    private fun readUsSection(section: EncodableSection<*>): Boolean {
        val keys = requireNotNull(fields[section.id]) { "Unsupported US privacy section" }
        fun value(name: String): Any? {
            val key = keys.firstOrNull { it.type.name == name } ?: return null
            return if (section.hasField(key)) section.getFieldValue(key) else null
        }
        if (value("Gpc") == true) return true
        val choices = listOf(
            "SaleOptOut", "SharingOptOut", "TargetedAdvertisingOptOut",
        ).mapNotNull { value(it) as? Int }
        require(choices.isNotEmpty() && choices.all { it in 0..2 }) {
            "Unsupported US privacy choices"
        }
        if (1 in choices) return true
        // UMP initially writes all zeros before the user makes a US choice.
        // Use restricted ads in that state, rather than inventing permission or
        // blocking every ad. An explicit not-opted-out value (2) can enable use.
        return 2 !in choices
    }
}
