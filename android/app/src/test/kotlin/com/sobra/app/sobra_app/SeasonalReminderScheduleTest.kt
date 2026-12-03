package com.sobra.app.sobra_app

import org.junit.Assert.*
import org.junit.Test
import java.time.LocalDateTime
import java.time.ZoneId

class SeasonalReminderScheduleTest {
    @Test fun delayedChristmasReminderNeverEscapesItsLastDay() {
        for (zone in listOf("America/Mexico_City", "Asia/Seoul", "Europe/Berlin")) {
            fun at(value: String) = LocalDateTime.parse(value).atZone(ZoneId.of(zone))
            val scheduled = at("2026-12-31T10:00").toInstant().toEpochMilli()
            assertFalse(SeasonalReminderSchedule.isDue(at("2026-12-31T09:59"), scheduled))
            assertTrue(SeasonalReminderSchedule.isDue(at("2026-12-31T10:00"), scheduled))
            assertTrue(SeasonalReminderSchedule.isDue(at("2026-12-31T23:59:59"), scheduled))
            assertFalse(SeasonalReminderSchedule.isDue(at("2027-01-01T00:00"), scheduled))
            assertFalse(SeasonalReminderSchedule.isDue(at("2027-01-02T10:00"), scheduled))
            assertFalse(SeasonalReminderSchedule.isDue(at("2026-12-31T10:00"), 0))
        }
    }
}
