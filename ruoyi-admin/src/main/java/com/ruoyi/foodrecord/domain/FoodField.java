package com.ruoyi.foodrecord.domain;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import com.fasterxml.jackson.annotation.JsonIgnore;

/**
 * 饮食列表自定义字段 foodrecord_food_field
 */
public class FoodField
{
    private Long id;

    @JsonIgnore
    private Long userId;

    /** 字段标识（同一用户内唯一，创建后不可修改） */
    @Size(max = 50, message = "字段标识长度不能超过50个字符")
    private String fieldKey;

    @NotBlank(message = "字段名称不能为空")
    @Size(max = 50, message = "字段名称长度不能超过50个字符")
    private String fieldName;

    /** 字段类型：text / textarea / number / date / select */
    @NotBlank(message = "字段类型不能为空")
    @Pattern(regexp = "text|textarea|number|date|select", message = "字段类型不正确")
    private String fieldType;

    /** 是否必填 */
    private Boolean required;

    /** 下拉选项，逗号分隔 */
    @Size(max = 1000, message = "选项内容过长")
    private String options;

    /** 排序，越小越靠前 */
    private Integer sortOrder;

    /** 状态：0 启用，1 关闭 */
    @Pattern(regexp = "0|1", message = "状态不正确")
    private String status;

    @JsonIgnore
    private String createBy;

    @JsonIgnore
    private String updateBy;

    public Long getId()
    {
        return id;
    }

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getUserId()
    {
        return userId;
    }

    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public String getFieldKey()
    {
        return fieldKey;
    }

    public void setFieldKey(String fieldKey)
    {
        this.fieldKey = fieldKey;
    }

    public String getFieldName()
    {
        return fieldName;
    }

    public void setFieldName(String fieldName)
    {
        this.fieldName = fieldName;
    }

    public String getFieldType()
    {
        return fieldType;
    }

    public void setFieldType(String fieldType)
    {
        this.fieldType = fieldType;
    }

    public Boolean getRequired()
    {
        return required;
    }

    public void setRequired(Boolean required)
    {
        this.required = required;
    }

    public String getOptions()
    {
        return options;
    }

    public void setOptions(String options)
    {
        this.options = options;
    }

    public Integer getSortOrder()
    {
        return sortOrder;
    }

    public void setSortOrder(Integer sortOrder)
    {
        this.sortOrder = sortOrder;
    }

    public String getStatus()
    {
        return status;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public String getCreateBy()
    {
        return createBy;
    }

    public void setCreateBy(String createBy)
    {
        this.createBy = createBy;
    }

    public String getUpdateBy()
    {
        return updateBy;
    }

    public void setUpdateBy(String updateBy)
    {
        this.updateBy = updateBy;
    }
}
