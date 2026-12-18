package com.foodrecord.stats;

import com.foodrecord.food.Food;
import com.foodrecord.food.FoodRepository;
import com.foodrecord.record.FoodRecord;
import com.foodrecord.record.FoodRecordRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class StatsService {

    private static final BigDecimal CALORIES_PER_CARB = BigDecimal.valueOf(4);
    private static final BigDecimal CALORIES_PER_PROTEIN = BigDecimal.valueOf(4);
    private static final BigDecimal CALORIES_PER_FAT = BigDecimal.valueOf(9);

    private final FoodRecordRepository recordRepository;
    private final FoodRepository foodRepository;

    public StatsService(FoodRecordRepository recordRepository, FoodRepository foodRepository) {
        this.recordRepository = recordRepository;
        this.foodRepository = foodRepository;
    }

    /**
     * 按日期汇总当前用户每日摄入热量。
     * 每条记录视为一份饮食，热量由饮食的碳水/蛋白质/脂肪按 4/4/9 千卡每克换算。
     */
    public List<DailyCaloriesResponse> dailyCalories(Long userId, LocalDate startDate, LocalDate endDate) {
        if (startDate.isAfter(endDate)) {
            throw new IllegalArgumentException("开始日期不能晚于结束日期");
        }
        if (ChronoUnit.DAYS.between(startDate, endDate) >= 366) {
            throw new IllegalArgumentException("日期范围不能超过366天");
        }

        List<FoodRecord> records = recordRepository.findByUserIdAndRecordDateBetween(
                userId, startDate, endDate
        );
        Set<Long> foodIds = records.stream()
                .map(FoodRecord::getFoodId)
                .collect(Collectors.toSet());
        Map<Long, Food> foods = foodRepository.findAllByIdsAndUserId(foodIds, userId).stream()
                .collect(Collectors.toMap(Food::getId, food -> food));

        Map<LocalDate, BigDecimal> totals = new HashMap<>();
        for (FoodRecord record : records) {
            Food food = foods.get(record.getFoodId());
            if (food == null) {
                continue;
            }
            BigDecimal calories = food.getCarbs().multiply(CALORIES_PER_CARB)
                    .add(food.getProtein().multiply(CALORIES_PER_PROTEIN))
                    .add(food.getFat().multiply(CALORIES_PER_FAT));
            totals.merge(record.getRecordDate(), calories, BigDecimal::add);
        }

        List<DailyCaloriesResponse> result = new ArrayList<>();
        LocalDate cursor = startDate;
        while (!cursor.isAfter(endDate)) {
            BigDecimal total = totals.getOrDefault(cursor, BigDecimal.ZERO)
                    .setScale(1, RoundingMode.HALF_UP);
            result.add(new DailyCaloriesResponse(cursor.toString(), total));
            cursor = cursor.plusDays(1);
        }
        return result;
    }
}
