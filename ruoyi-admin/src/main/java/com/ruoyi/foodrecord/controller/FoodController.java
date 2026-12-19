package com.ruoyi.foodrecord.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.foodrecord.domain.Food;
import com.ruoyi.foodrecord.service.FoodService;

/**
 * 饮食信息
 */
@RestController
@RequestMapping("/foodrecord/food")
public class FoodController extends BaseController
{
    @Autowired
    private FoodService foodService;

    @PreAuthorize("@ss.hasPermi('foodrecord:food:list')")
    @GetMapping("/list")
    public AjaxResult list(@RequestParam(required = false) String keyword, @RequestParam(required = false) String type)
    {
        return success(foodService.selectFoodList(getUserId(), keyword, type));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:food:query')")
    @GetMapping("/{id}")
    public AjaxResult getInfo(@PathVariable Long id)
    {
        return success(foodService.selectFoodById(getUserId(), id));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:food:add')")
    @Log(title = "饮食信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody Food food)
    {
        return success(foodService.insertFood(food, getUserId(), getUsername()));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:food:edit')")
    @Log(title = "饮食信息", businessType = BusinessType.UPDATE)
    @PutMapping("/{id}")
    public AjaxResult edit(@PathVariable Long id, @Validated @RequestBody Food food)
    {
        return success(foodService.updateFood(id, food, getUserId(), getUsername()));
    }
}
