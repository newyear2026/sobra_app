package com.sobra.app.sobra_app

import java.time.Instant
import java.time.LocalDate
import java.time.LocalTime
import java.time.ZonedDateTime

/** Calendar days, not 24-hour durations: keep 20:30 through DST/travel. */
internal object DailyReminderSchedule {
    val time: LocalTime = LocalTime.of(20, 30)

    fun next(now: ZonedDateTime, recorded: Set<String>, delivered: String?): Long {
        var day = now.toLocalDate()
        while (true) {
            val at = day.atTime(time).atZone(now.zone)
            if (at.isAfter(now) && day.toString() !in recorded && day.toString() != delivered) {
                return at.toInstant().toEpochMilli()
            }
            day = day.plusDays(1)
        }
    }

    fun isDue(now: ZonedDateTime, at: Long, recorded: Set<String>, delivered: String?): Boolean {
        if (at <= 0 || now.toInstant().toEpochMilli() < at) return false
        val day = Instant.ofEpochMilli(at).atZone(now.zone).toLocalDate()
        return day == now.toLocalDate() && !now.toLocalTime().isBefore(time) &&
            day.toString() !in recorded && day.toString() != delivered
    }

    fun validDays(days: Iterable<String>): Set<String> = days.filter {
        runCatching { LocalDate.parse(it).toString() == it }.getOrDefault(false)
    }.toSet()
}
