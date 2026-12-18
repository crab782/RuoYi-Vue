package com.foodrecord.record;

import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter
public class MealPeriodConverter implements AttributeConverter<MealPeriod, String> {

    @Override
    public String convertToDatabaseColumn(MealPeriod attribute) {
        return attribute == null ? null : attribute.getValue();
    }

    @Override
    public MealPeriod convertToEntityAttribute(String dbData) {
        return dbData == null ? null : MealPeriod.fromValue(dbData);
    }
}
