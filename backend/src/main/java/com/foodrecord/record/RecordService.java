package com.foodrecord.record;

import com.foodrecord.common.NotFoundException;
import com.foodrecord.food.Food;
import com.foodrecord.food.FoodRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class RecordService {

    private static final Comparator<FoodRecord> RECORD_ORDER = Comparator
            .comparing(FoodRecord::getRecordDate)
            .reversed()
            .thenComparingInt(record -> record.getMealPeriod().ordinal());

    private final FoodRecordRepository recordRepository;
    private final FoodRepository foodRepository;

    public RecordService(FoodRecordRepository recordRepository, FoodRepository foodRepository) {
        this.recordRepository = recordRepository;
        this.foodRepository = foodRepository;
    }

    public List<RecordResponse> list(Long userId) {
        return recordRepository.findByUserId(userId).stream()
                .sorted(RECORD_ORDER)
                .map(RecordResponse::from)
                .toList();
    }

    public RecordResponse get(Long userId, Long id) {
        return RecordResponse.from(getEntity(userId, id));
    }

    @Transactional
    public RecordResponse create(Long userId, RecordRequest request) {
        Long foodId = parseId(request.foodId());
        Food food = getFood(userId, foodId);
        FoodRecord record = new FoodRecord(
                userId,
                food.getId(),
                food.getName(),
                request.amount(),
                parseDate(request.date()),
                MealPeriod.fromValue(request.period())
        );
        return RecordResponse.from(recordRepository.save(record));
    }

    @Transactional
    public List<RecordResponse> createBatch(Long userId, List<RecordRequest> requests) {
        if (requests == null || requests.isEmpty()) {
            throw new IllegalArgumentException("请至少选择一条记录");
        }

        Set<Long> foodIds = requests.stream()
                .map(request -> parseId(request.foodId()))
                .collect(Collectors.toSet());
        Map<Long, Food> foods = foodRepository.findAllByIdsAndUserId(foodIds, userId).stream()
                .collect(Collectors.toMap(Food::getId, Function.identity()));

        List<FoodRecord> records = new ArrayList<>(requests.size());
        for (RecordRequest request : requests) {
            Long foodId = parseId(request.foodId());
            Food food = foods.get(foodId);
            if (food == null) {
                throw new NotFoundException("饮食不存在");
            }
            records.add(new FoodRecord(
                    userId,
                    food.getId(),
                    food.getName(),
                    request.amount(),
                    parseDate(request.date()),
                    MealPeriod.fromValue(request.period())
            ));
        }

        return recordRepository.saveAll(records).stream()
                .map(RecordResponse::from)
                .toList();
    }

    @Transactional
    public RecordResponse update(Long userId, Long id, RecordRequest request) {
        FoodRecord record = getEntity(userId, id);
        Long foodId = parseId(request.foodId());
        Food food = getFood(userId, foodId);

        record.setFoodId(food.getId());
        record.setFoodName(food.getName());
        record.setAmount(request.amount());
        record.setRecordDate(parseDate(request.date()));
        record.setMealPeriod(MealPeriod.fromValue(request.period()));

        return RecordResponse.from(recordRepository.save(record));
    }

    private FoodRecord getEntity(Long userId, Long id) {
        return recordRepository.findByIdAndUserId(id, userId)
                .orElseThrow(() -> new NotFoundException("饮食记录不存在"));
    }

    private Food getFood(Long userId, Long foodId) {
        return foodRepository.findByIdAndUserId(foodId, userId)
                .orElseThrow(() -> new NotFoundException("饮食不存在"));
    }

    private Long parseId(String foodId) {
        try {
            return Long.valueOf(foodId);
        } catch (NumberFormatException ex) {
            throw new IllegalArgumentException("饮食ID格式不正确");
        }
    }

    private LocalDate parseDate(String date) {
        try {
            return LocalDate.parse(date);
        } catch (DateTimeParseException ex) {
            throw new IllegalArgumentException("日期格式不正确");
        }
    }
}
