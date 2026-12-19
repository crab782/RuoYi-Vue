package com.ruoyi.foodrecord.service;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.common.exception.ServiceException;
import com.ruoyi.foodrecord.domain.Food;
import com.ruoyi.foodrecord.domain.FoodRecord;
import com.ruoyi.foodrecord.mapper.FoodMapper;
import com.ruoyi.foodrecord.mapper.FoodRecordMapper;

/**
 * 饮食记录 服务层
 */
@Service
public class FoodRecordService
{
    private static final Set<String> MEAL_PERIODS = Set.of("breakfast", "lunch", "dinner", "lateNight");

    @Autowired
    private FoodRecordMapper recordMapper;

    @Autowired
    private FoodMapper foodMapper;

    public List<FoodRecord> selectRecordList(Long userId)
    {
        return recordMapper.selectRecordList(userId);
    }

    public FoodRecord selectRecordById(Long userId, Long id)
    {
        FoodRecord record = recordMapper.selectRecordById(userId, id);
        if (record == null)
        {
            throw new ServiceException("饮食记录不存在");
        }
        return record;
    }

    @Transactional(rollbackFor = Exception.class)
    public FoodRecord insertRecord(FoodRecord record, Long userId, String username)
    {
        fillAndValidate(record, userId);
        record.setUserId(userId);
        record.setCreateBy(username);
        recordMapper.insertRecord(record);
        return record;
    }

    @Transactional(rollbackFor = Exception.class)
    public List<FoodRecord> insertRecords(List<FoodRecord> records, Long userId, String username)
    {
        if (records == null || records.isEmpty())
        {
            throw new ServiceException("请选择要添加的饮食记录");
        }
        List<FoodRecord> saved = new ArrayList<>(records.size());
        for (FoodRecord record : records)
        {
            saved.add(insertRecord(record, userId, username));
        }
        return saved;
    }

    public FoodRecord updateRecord(Long id, FoodRecord record, Long userId, String username)
    {
        selectRecordById(userId, id);
        fillAndValidate(record, userId);
        record.setId(id);
        record.setUserId(userId);
        record.setUpdateBy(username);
        if (recordMapper.updateRecord(record) <= 0)
        {
            throw new ServiceException("修改饮食记录失败");
        }
        return record;
    }

    private void fillAndValidate(FoodRecord record, Long userId)
    {
        if (record == null || record.getFoodId() == null)
        {
            throw new ServiceException("请选择饮食");
        }
        if (record.getAmount() == null || record.getAmount().compareTo(BigDecimal.ZERO) < 0)
        {
            throw new ServiceException("金额不能小于0");
        }
        if (record.getDate() == null || record.getDate().isBlank())
        {
            throw new ServiceException("日期不能为空");
        }
        try
        {
            LocalDate.parse(record.getDate());
        }
        catch (DateTimeParseException e)
        {
            throw new ServiceException("日期格式不正确");
        }
        if (record.getPeriod() == null || !MEAL_PERIODS.contains(record.getPeriod()))
        {
            throw new ServiceException("时段不正确");
        }

        Food food = foodMapper.selectFoodById(userId, record.getFoodId());
        if (food == null)
        {
            throw new ServiceException("饮食不存在或无权访问");
        }
        // 名称以服务端饮食数据为准，保存当时快照
        record.setFoodName(food.getName());
    }
}
