package com.foodrecord.record;

public enum MealPeriod {
    BREAKFAST("breakfast"),
    LUNCH("lunch"),
    DINNER("dinner"),
    LATE_NIGHT("lateNight");

    private final String value;

    MealPeriod(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }

    public static MealPeriod fromValue(String value) {
        if (value == null) {
            throw new IllegalArgumentException("时段不能为空");
        }
        for (MealPeriod period : values()) {
            if (period.value.equals(value)) {
                return period;
            }
        }
        throw new IllegalArgumentException("不支持的时段：" + value);
    }
}
