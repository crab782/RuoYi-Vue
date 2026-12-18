package com.foodrecord.food;

import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter
public class FoodTypeConverter implements AttributeConverter<FoodType, String> {

    @Override
    public String convertToDatabaseColumn(FoodType attribute) {
        return attribute == null ? null : attribute.getValue();
    }

    @Override
    public FoodType convertToEntityAttribute(String dbData) {
        return dbData == null ? null : FoodType.fromValue(dbData);
    }
}
