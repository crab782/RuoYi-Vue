package com.foodrecord.food;

public enum FoodType {
    TAKEOUT("takeout"),
    COOKING("cooking");

    private final String value;

    FoodType(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }

    public static FoodType fromValue(String value) {
        if (value == null) {
            throw new IllegalArgumentException("饮食类型不能为空");
        }
        for (FoodType type : values()) {
            if (type.value.equals(value)) {
                return type;
            }
        }
        throw new IllegalArgumentException("不支持的饮食类型：" + value);
    }
}
