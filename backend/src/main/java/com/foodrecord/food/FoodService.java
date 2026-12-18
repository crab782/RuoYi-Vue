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

    public List<FoodResponse> list(String keyword, FoodType type) {
        String normalizedKeyword = keyword == null || keyword.isBlank() ? null : keyword.trim();
        return foodRepository.search(normalizedKeyword, type).stream()
                .map(FoodResponse::from)
                .toList();
    }

    public FoodResponse get(Long id) {
        return FoodResponse.from(getEntity(id));
    }

    @Transactional
    public FoodResponse create(FoodRequest request) {
        Food food = new Food(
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
    public FoodResponse update(Long id, FoodRequest request) {
        Food food = getEntity(id);
        food.setName(request.name().trim());
        food.setType(FoodType.fromValue(request.type()));
        food.setPrice(request.price());
        food.setCarbs(request.carbs());
        food.setFat(request.fat());
        food.setProtein(request.protein());
        return FoodResponse.from(foodRepository.save(food));
    }

    public Food getEntity(Long id) {
        return foodRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("饮食不存在"));
    }
}
