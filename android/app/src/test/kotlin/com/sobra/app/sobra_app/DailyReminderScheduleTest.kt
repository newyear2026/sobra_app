package com.sobra.app.sobra_app

import org.junit.Assert.*
import org.junit.Test
import java.time.Instant
import java.time.ZoneId
import java.time.ZonedDateTime

class DailyReminderScheduleTest {
    private fun at(value: String, zone: String = "America/Mexico_City") =
        java.time.LocalDateTime.parse(value).atZone(ZoneId.of(zone))
    private fun next(now: ZonedDateTime, recorded: Set<String> = emptySet(), delivered: String? = null) =
        Instant.ofEpochMilli(DailyReminderSchedule.next(now, recorded, delivered)).atZone(now.zone)

    @Test fun beforeTimeSchedulesTodayAndAfterTimeSchedulesTomorrow() {
        assertEquals(at("2026-11-23T20:30"), next(at("2026-11-23T20:29")))
        assertEquals(at("2026-11-24T20:30"), next(at("2026-11-23T20:30")))
        assertEquals(at("2026-11-24T20:30"), next(at("2026-11-23T23:59")))
    }

    @Test fun recordedDaysAndAlreadyDeliveredDayAreSkipped() {
        val now = at("2026-11-23T19:00")
        assertEquals(at("2026-11-25T20:30"), next(now, setOf("2026-11-23", "2026-11-24")))
        assertEquals(at("2026-11-24T20:30"), next(now, delivered = "2026-11-23"))
    }

    @Test fun dueAlarmCanBeLateButNeverEarlyOrOnTheNextDay() {
        val scheduled = at("2026-11-23T20:30").toInstant().toEpochMilli()
        fun due(now: String, recorded: Set<String> = emptySet(), delivered: String? = null) =
            DailyReminderSchedule.isDue(at(now), scheduled, recorded, delivered)
        assertFalse(due("2026-11-23T20:29"))
        assertTrue(due("2026-11-23T20:30"))
        assertTrue(due("2026-11-23T21:15"))
        assertFalse(due("2026-11-24T20:30"))
        assertFalse(due("2026-11-23T20:30", setOf("2026-11-23")))
        assertFalse(due("2026-11-23T20:30", delivered = "2026-11-23"))
    }

    @Test fun daylightSavingAndTimezonesKeepLocal2030() {
        for (zone in listOf("America/New_York", "Europe/Berlin", "Asia/Seoul", "America/Mexico_City")) {
            for (day in listOf("2026-03-07", "2026-10-31", "2026-11-23")) {
                val now = at("${day}T21:00", zone)
                val result = next(now)
                assertEquals(now.toLocalDate().plusDays(1), result.toLocalDate())
                assertEquals(DailyReminderSchedule.time, result.toLocalTime())
            }
        }
    }
}
