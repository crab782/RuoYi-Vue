package com.foodrecord.auth;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

public record AuthRequest(
        @NotBlank(message = "请输入账号")
        @Size(min = 3, max = 30, message = "账号长度应为3-30个字符")
        @Pattern(regexp = "^\\S+$", message = "账号不能包含空格")
        String username,

        @NotBlank(message = "请输入密码")
        @Size(min = 6, max = 64, message = "密码长度应为6-64个字符")
        String password
) {
}
