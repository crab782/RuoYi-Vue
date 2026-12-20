package com.ruoyi.foodrecord.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.foodrecord.domain.FoodField;

public interface FoodFieldMapper
{
    List<FoodField> selectFieldList(@Param("userId") Long userId, @Param("status") String status);

    FoodField selectFieldById(@Param("userId") Long userId, @Param("id") Long id);

    FoodField selectFieldByKey(@Param("userId") Long userId, @Param("fieldKey") String fieldKey);

    int insertField(FoodField field);

    int updateField(FoodField field);

    int deleteField(@Param("userId") Long userId, @Param("id") Long id);
}
