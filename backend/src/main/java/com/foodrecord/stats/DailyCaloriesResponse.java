package com.foodrecord.stats;

import java.math.BigDecimal;

public record DailyCaloriesResponse(String date, BigDecimal calories) {
}
