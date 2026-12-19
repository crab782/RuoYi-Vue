package com.ruoyi.foodrecord.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.foodrecord.domain.FoodRecord;
import com.ruoyi.foodrecord.service.FoodRecordService;

/**
 * 饮食记录
 */
@RestController
@RequestMapping("/foodrecord/record")
public class FoodRecordController extends BaseController
{
    @Autowired
    private FoodRecordService recordService;

    @PreAuthorize("@ss.hasPermi('foodrecord:record:list')")
    @GetMapping("/list")
    public AjaxResult list()
    {
        return success(recordService.selectRecordList(getUserId()));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:record:query')")
    @GetMapping("/{id}")
    public AjaxResult getInfo(@PathVariable Long id)
    {
        return success(recordService.selectRecordById(getUserId(), id));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:record:add')")
    @Log(title = "饮食记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody FoodRecord record)
    {
        return success(recordService.insertRecord(record, getUserId(), getUsername()));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:record:add')")
    @Log(title = "饮食记录", businessType = BusinessType.INSERT)
    @PostMapping("/batch")
    public AjaxResult addBatch(@RequestBody List<FoodRecord> records)
    {
        return success(recordService.insertRecords(records, getUserId(), getUsername()));
    }

    @PreAuthorize("@ss.hasPermi('foodrecord:record:edit')")
    @Log(title = "饮食记录", businessType = BusinessType.UPDATE)
    @PutMapping("/{id}")
    public AjaxResult edit(@PathVariable Long id, @Validated @RequestBody FoodRecord record)
    {
        return success(recordService.updateRecord(id, record, getUserId(), getUsername()));
    }
}
