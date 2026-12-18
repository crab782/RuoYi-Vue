package com.foodrecord.food;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Digits;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;

public record FoodRequest(
        @NotBlank(message = "请输入饮食名称")
        @Size(max = 50, message = "饮食名称不能超过50个字符")
        String name,

        @NotBlank(message = "请选择饮食类型")
        String type,

        @NotNull(message = "请输入价格")
        @DecimalMin(value = "0", message = "价格不能小于0")
        @Digits(integer = 8, fraction = 2, message = "价格最多8位整数、2位小数")
        BigDecimal price,

        @NotNull(message = "请输入碳水含量")
        @DecimalMin(value = "0", message = "碳水含量不能小于0")
        @Digits(integer = 7, fraction = 1, message = "碳水含量最多7位整数、1位小数")
        BigDecimal carbs,

        @NotNull(message = "请输入脂肪含量")
        @DecimalMin(value = "0", message = "脂肪含量不能小于0")
        @Digits(integer = 7, fraction = 1, message = "脂肪含量最多7位整数、1位小数")
        BigDecimal fat,

        @NotNull(message = "请输入蛋白质含量")
        @DecimalMin(value = "0", message = "蛋白质含量不能小于0")
        @Digits(integer = 7, fraction = 1, message = "蛋白质含量最多7位整数、1位小数")
        BigDecimal protein
) {
}
