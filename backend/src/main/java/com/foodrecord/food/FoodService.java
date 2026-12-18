package com.foodrecord.food;

import com.foodrecord.common.NotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class FoodService {

    private final FoodRepository foodRepository;

    public FoodService(FoodRepository foodRepository) {
        this.foodRepository = foodRepository;
    }

    public List<FoodResponse> list(Long userId, String keyword, FoodType type) {
        String normalizedKeyword = keyword == null || keyword.isBlank() ? null : keyword.trim();
        return foodRepository.search(userId, normalizedKeyword, type).stream()
                .map(FoodResponse::from)
                .toList();
    }

    public FoodResponse get(Long userId, Long id) {
        return FoodResponse.from(getEntity(userId, id));
    }

    @Transactional
    public FoodResponse create(Long userId, FoodRequest request) {
        Food food = new Food(
                userId,
                request.name().trim(),
                FoodType.fromValue(request.type()),
                request.price(),
                request.carbs(),
                request.fat(),
                request.protein()
        );
        return FoodResponse.from(foodRepository.save(food));
    }

    @Transactional
    public FoodResponse update(Long userId, Long id, FoodRequest request) {
        Food food = getEntity(userId, id);
        food.setName(request.name().trim());
        food.setType(FoodType.fromValue(request.type()));
        food.setPrice(request.price());
        food.setCarbs(request.carbs());
        food.setFat(request.fat());
        food.setProtein(request.protein());
        return FoodResponse.from(foodRepository.save(food));
    }

    public Food getEntity(Long userId, Long id) {
        return foodRepository.findByIdAndUserId(id, userId)
                .orElseThrow(() -> new NotFoundException("饮食不存在"));
    }
}
