package com.foodrecord.record;

import java.math.BigDecimal;

public record RecordResponse(
        String id,
        String foodId,
        String foodName,
        BigDecimal amount,
        String date,
        String period
) {

    public static RecordResponse from(FoodRecord record) {
        return new RecordResponse(
                String.valueOf(record.getId()),
                String.valueOf(record.getFoodId()),
                record.getFoodName(),
                record.getAmount(),
                record.getRecordDate().toString(),
                record.getMealPeriod().getValue()
        );
    }
}
