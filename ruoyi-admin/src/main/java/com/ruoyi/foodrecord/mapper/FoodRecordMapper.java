package com.ruoyi.foodrecord.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.foodrecord.domain.FoodRecord;

public interface FoodRecordMapper
{
    List<FoodRecord> selectRecordList(@Param("userId") Long userId);

    FoodRecord selectRecordById(@Param("userId") Long userId, @Param("id") Long id);

    int insertRecord(FoodRecord record);

    int updateRecord(FoodRecord record);
}
