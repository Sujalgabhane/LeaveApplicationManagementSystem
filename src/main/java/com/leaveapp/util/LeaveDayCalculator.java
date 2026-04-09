package com.leaveapp.util;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Date;

public final class LeaveDayCalculator {

    private LeaveDayCalculator() {
    }

    public static int inclusiveDays(Date start, Date end) {
        LocalDate s = start.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        LocalDate e = end.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        if (e.isBefore(s)) {
            return 0;
        }
        return (int) (e.toEpochDay() - s.toEpochDay()) + 1;
    }
}
