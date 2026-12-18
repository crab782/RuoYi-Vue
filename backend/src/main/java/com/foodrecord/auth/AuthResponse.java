package com.foodrecord.auth;

public record AuthResponse(String token, UserResponse user) {
}
