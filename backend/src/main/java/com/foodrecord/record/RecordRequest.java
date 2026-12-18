package com.foodrecord.record;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Digits;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;

import java.math.BigDecimal;

public record RecordRequest(
        @NotBlank(message = "请选择日期")
        @Pattern(regexp = "\\d{4}-\\d{2}-\\d{2}", message = "日期格式应为 YYYY-MM-DD")
        String date,

        @NotBlank(message = "请选择时段")
        String period,

        @NotBlank(message = "请选择饮食")
        String foodId,

        @NotNull(message = "请输入金额")
        @DecimalMin(value = "0", message = "金额不能小于0")
        @Digits(integer = 8, fraction = 2, message = "金额最多8位整数、2位小数")
        BigDecimal amount
) {
}
