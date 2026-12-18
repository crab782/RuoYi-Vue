package com.foodrecord.food;

import com.foodrecord.auth.JwtAuthInterceptor;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestAttribute;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/foods")
public class FoodController {

    private final FoodService foodService;

    public FoodController(FoodService foodService) {
        this.foodService = foodService;
    }

    @GetMapping
    public List<FoodResponse> list(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @RequestParam(name = "keyword", required = false) String keyword,
            @RequestParam(name = "type", required = false) String type
    ) {
        FoodType foodType = type == null || type.isBlank() ? null : FoodType.fromValue(type.trim());
        return foodService.list(userId, keyword, foodType);
    }

    @GetMapping("/{id}")
    public FoodResponse get(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @PathVariable("id") Long id
    ) {
        return foodService.get(userId, id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public FoodResponse create(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @Valid @RequestBody FoodRequest request
    ) {
        return foodService.create(userId, request);
    }

    @PutMapping("/{id}")
    public FoodResponse update(
            @RequestAttribute(JwtAuthInterceptor.USER_ID_ATTRIBUTE) Long userId,
            @PathVariable("id") Long id,
            @Valid @RequestBody FoodRequest request
    ) {
        return foodService.update(userId, id, request);
    }
}
