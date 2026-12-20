package com.ruoyi.foodrecord.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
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
import com.ruoyi.foodrecord.domain.FoodField;
import com.ruoyi.foodrecord.service.FoodFieldService;

/**
 * 饮食列表自定义字段
 */
@RestController
@RequestMapping("/foodrecord/field")
public class FoodFieldController extends BaseController
{
    @Autowired
    private FoodFieldService fieldService;

    @PreAuthorize("@ss.hasPermi('foodrecord:field:list')")
    @GetMapping("/list")
    public AjaxResult list(@RequestParam(required = false) String status)
    {
        return success(fieldService.selectFieldList(getUserId(), status));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:field:list')")
    @Log(title = "饮食自定义字段", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody FoodField field)
    {
        return success(fieldService.insertField(field, getUserId(), getUsername()));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:field:list')")
    @Log(title = "饮食自定义字段", businessType = BusinessType.UPDATE)
    @PutMapping("/{id}")
    public AjaxResult edit(@PathVariable Long id, @Validated @RequestBody FoodField field)
    {
        return success(fieldService.updateField(id, field, getUserId(), getUsername()));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:field:list')")
    @Log(title = "饮食自定义字段", businessType = BusinessType.UPDATE)
    @PutMapping("/{id}/status/{status}")
    public AjaxResult changeStatus(@PathVariable Long id, @PathVariable String status)
    {
        return success(fieldService.changeStatus(id, status, getUserId(), getUsername()));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:field:list')")
    @Log(title = "饮食自定义字段", businessType = BusinessType.DELETE)
    @DeleteMapping("/{id}")
    public AjaxResult remove(@PathVariable Long id)
    {
        return success(fieldService.deleteField(id, getUserId()));
    }
}
