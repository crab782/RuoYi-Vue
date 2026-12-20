package com.ruoyi.foodrecord.service;

import java.util.List;
import java.util.Set;
import java.util.UUID;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.common.exception.ServiceException;
import com.ruoyi.foodrecord.domain.FoodField;
import com.ruoyi.foodrecord.mapper.FoodFieldMapper;

/**
 * 饮食列表自定义字段 服务层
 */
@Service
public class FoodFieldService
{
    private static final Set<String> FIELD_TYPES = Set.of("text", "textarea", "number", "date", "select");

    @Autowired
    private FoodFieldMapper fieldMapper;

    public List<FoodField> selectFieldList(Long userId, String status)
    {
        return fieldMapper.selectFieldList(userId, status);
    }

    public FoodField insertField(FoodField field, Long userId, String username)
    {
        validateField(field);
        field.setUserId(userId);
        String fieldKey = field.getFieldKey() == null ? "" : field.getFieldKey().trim();
        if (fieldKey.isEmpty())
        {
            fieldKey = generateFieldKey(userId);
        }
        else if (fieldMapper.selectFieldByKey(userId, fieldKey) != null)
        {
            throw new ServiceException("字段标识已存在");
        }
        field.setFieldKey(fieldKey);
        if (field.getStatus() == null || field.getStatus().isBlank())
        {
            field.setStatus("0");
        }
        if (field.getSortOrder() == null)
        {
            field.setSortOrder(0);
        }
        if (field.getRequired() == null)
        {
            field.setRequired(Boolean.FALSE);
        }
        field.setCreateBy(username);
        fieldMapper.insertField(field);
        return field;
    }

    public FoodField updateField(Long id, FoodField field, Long userId, String username)
    {
        FoodField existing = fieldMapper.selectFieldById(userId, id);
        if (existing == null)
        {
            throw new ServiceException("自定义字段不存在");
        }
        validateField(field);
        existing.setFieldName(field.getFieldName().trim());
        existing.setFieldType(field.getFieldType());
        existing.setRequired(Boolean.TRUE.equals(field.getRequired()));
        existing.setOptions(normalizeOptions(field));
        if (field.getSortOrder() != null)
        {
            existing.setSortOrder(field.getSortOrder());
        }
        if (field.getStatus() != null && !field.getStatus().isBlank())
        {
            existing.setStatus(field.getStatus());
        }
        existing.setUpdateBy(username);
        if (fieldMapper.updateField(existing) <= 0)
        {
            throw new ServiceException("修改自定义字段失败");
        }
        return existing;
    }

    public FoodField changeStatus(Long id, String status, Long userId, String username)
    {
        if (!"0".equals(status) && !"1".equals(status))
        {
            throw new ServiceException("状态不正确");
        }
        FoodField existing = fieldMapper.selectFieldById(userId, id);
        if (existing == null)
        {
            throw new ServiceException("自定义字段不存在");
        }
        existing.setStatus(status);
        existing.setUpdateBy(username);
        if (fieldMapper.updateField(existing) <= 0)
        {
            throw new ServiceException("修改字段状态失败");
        }
        return existing;
    }

    public int deleteField(Long id, Long userId)
    {
        FoodField existing = fieldMapper.selectFieldById(userId, id);
        if (existing == null)
        {
            throw new ServiceException("自定义字段不存在");
        }
        return fieldMapper.deleteField(userId, id);
    }

    private void validateField(FoodField field)
    {
        if (field == null)
        {
            throw new ServiceException("参数不能为空");
        }
        if (field.getFieldName() == null || field.getFieldName().trim().isEmpty())
        {
            throw new ServiceException("字段名称不能为空");
        }
        if (field.getFieldType() == null || !FIELD_TYPES.contains(field.getFieldType()))
        {
            throw new ServiceException("字段类型不正确");
        }
        if ("select".equals(field.getFieldType()) && normalizeOptions(field).isEmpty())
        {
            throw new ServiceException("下拉选择字段至少需要一个选项");
        }
    }

    private String normalizeOptions(FoodField field)
    {
        if (!"select".equals(field.getFieldType()))
        {
            return "";
        }
        String options = field.getOptions() == null ? "" : field.getOptions().trim();
        return options;
    }

    private String generateFieldKey(Long userId)
    {
        for (int i = 0; i < 10; i++)
        {
            String key = "f_" + UUID.randomUUID().toString().replace("-", "").substring(0, 10);
            if (fieldMapper.selectFieldByKey(userId, key) == null)
            {
                return key;
            }
        }
        return "f_" + System.currentTimeMillis();
    }
}
