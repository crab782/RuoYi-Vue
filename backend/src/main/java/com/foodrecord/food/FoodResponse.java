package com.foodrecord.food;

import java.math.BigDecimal;

public record FoodResponse(
        String id,
        String name,
        String type,
        BigDecimal price,
        BigDecimal carbs,
        BigDecimal fat,
        BigDecimal protein
) {

    public static FoodResponse from(Food food) {
        return new FoodResponse(
                String.valueOf(food.getId()),
                food.getName(),
                food.getType().getValue(),
                food.getPrice(),
                food.getCarbs(),
                food.getFat(),
                food.getProtein()
        );
    }
}
