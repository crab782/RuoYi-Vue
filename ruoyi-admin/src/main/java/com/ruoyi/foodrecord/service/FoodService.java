package com.ruoyi.foodrecord.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.common.exception.ServiceException;
import com.ruoyi.foodrecord.domain.Food;
import com.ruoyi.foodrecord.mapper.FoodMapper;

/**
 * 饮食信息 服务层
 */
@Service
public class FoodService
{
    @Autowired
    private FoodMapper foodMapper;

    public List<Food> selectFoodList(Long userId, String keyword, String type)
    {
        return foodMapper.selectFoodList(userId, keyword == null ? null : keyword.trim(), type);
    }

    public Food selectFoodById(Long userId, Long id)
    {
        Food food = foodMapper.selectFoodById(userId, id);
        if (food == null)
        {
            throw new ServiceException("饮食记录不存在");
        }
        return food;
    }

    public Food insertFood(Food food, Long userId, String username)
    {
        food.setUserId(userId);
        food.setCreateBy(username);
        food.setName(food.getName().trim());
        food.setCalories(calculateCalories(food));
        food.setCustomData(normalizeCustomData(food.getCustomData()));
        foodMapper.insertFood(food);
        return food;
    }

    public Food updateFood(Long id, Food food, Long userId, String username)
    {
        selectFoodById(userId, id);
        food.setId(id);
        food.setUserId(userId);
        food.setUpdateBy(username);
        food.setName(food.getName().trim());
        food.setCalories(calculateCalories(food));
        food.setCustomData(normalizeCustomData(food.getCustomData()));
        if (foodMapper.updateFood(food) <= 0)
        {
            throw new ServiceException("修改饮食失败");
        }
        return food;
    }

    /**
     * 按碳水 4 kcal/g、脂肪 9 kcal/g、蛋白质 4 kcal/g 估算热量（千卡）
     */
    private String normalizeCustomData(String customData)
    {
        if (customData == null || customData.trim().isEmpty())
        {
            return "{}";
        }
        return customData.trim();
    }

    private BigDecimal calculateCalories(Food food)
    {
        BigDecimal carbs = food.getCarbs() == null ? BigDecimal.ZERO : food.getCarbs();
        BigDecimal fat = food.getFat() == null ? BigDecimal.ZERO : food.getFat();
        BigDecimal protein = food.getProtein() == null ? BigDecimal.ZERO : food.getProtein();
        return carbs.multiply(BigDecimal.valueOf(4))
                .add(fat.multiply(BigDecimal.valueOf(9)))
                .add(protein.multiply(BigDecimal.valueOf(4)))
                .setScale(1, RoundingMode.HALF_UP);
    }
}
