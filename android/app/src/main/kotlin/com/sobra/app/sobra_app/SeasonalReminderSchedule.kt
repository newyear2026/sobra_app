package com.sobra.app.sobra_app

import java.time.Instant
import java.time.ZonedDateTime

internal object SeasonalReminderSchedule {
    /** Idle alarms may arrive late, but an expired gift must never be advertised. */
    fun isDue(now: ZonedDateTime, at: Long): Boolean {
        if (at <= 0 || now.toInstant().toEpochMilli() < at) return false
        return Instant.ofEpochMilli(at).atZone(now.zone).toLocalDate() == now.toLocalDate()
    }
}
