package com.ruoyi.foodrecord.domain;

import java.math.BigDecimal;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import com.fasterxml.jackson.annotation.JsonIgnore;

/**
 * 饮食信息 foodrecord_food
 */
public class Food
{
    private Long id;

    @JsonIgnore
    private Long userId;

    @NotBlank(message = "饮食名称不能为空")
    @Size(max = 50, message = "饮食名称长度不能超过50个字符")
    private String name;

    @NotBlank(message = "饮食类型不能为空")
    @Pattern(regexp = "takeout|cooking", message = "饮食类型不正确")
    private String type;

    @NotNull(message = "价格不能为空")
    @DecimalMin(value = "0", message = "价格不能小于0")
    private BigDecimal price;

    @NotNull(message = "碳水不能为空")
    @DecimalMin(value = "0", message = "碳水不能小于0")
    private BigDecimal carbs;

    @NotNull(message = "脂肪不能为空")
    @DecimalMin(value = "0", message = "脂肪不能小于0")
    private BigDecimal fat;

    @NotNull(message = "蛋白质不能为空")
    @DecimalMin(value = "0", message = "蛋白质不能小于0")
    private BigDecimal protein;

    /** 热量（千卡），由碳水/脂肪/蛋白质自动计算 */
    private BigDecimal calories;

    /** 自定义字段值（JSON 字符串） */
    @Size(max = 20000, message = "自定义字段内容过长")
    private String customData;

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

    public String getName()
    {
        return name;
    }

    public void setName(String name)
    {
        this.name = name;
    }

    public String getType()
    {
        return type;
    }

    public void setType(String type)
    {
        this.type = type;
    }

    public BigDecimal getPrice()
    {
        return price;
    }

    public void setPrice(BigDecimal price)
    {
        this.price = price;
    }

    public BigDecimal getCarbs()
    {
        return carbs;
    }

    public void setCarbs(BigDecimal carbs)
    {
        this.carbs = carbs;
    }

    public BigDecimal getFat()
    {
        return fat;
    }

    public void setFat(BigDecimal fat)
    {
        this.fat = fat;
    }

    public BigDecimal getProtein()
    {
        return protein;
    }

    public void setProtein(BigDecimal protein)
    {
        this.protein = protein;
    }

    public BigDecimal getCalories()
    {
        return calories;
    }

    public void setCalories(BigDecimal calories)
    {
        this.calories = calories;
    }

    public String getCustomData()
    {
        return customData;
    }

    public void setCustomData(String customData)
    {
        this.customData = customData;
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
