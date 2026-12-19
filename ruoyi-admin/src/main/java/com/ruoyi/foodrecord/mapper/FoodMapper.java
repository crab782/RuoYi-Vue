package com.ruoyi.foodrecord.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.foodrecord.domain.Food;

public interface FoodMapper
{
    List<Food> selectFoodList(@Param("userId") Long userId, @Param("keyword") String keyword, @Param("type") String type);

    Food selectFoodById(@Param("userId") Long userId, @Param("id") Long id);

    int insertFood(Food food);

    int updateFood(Food food);
}
