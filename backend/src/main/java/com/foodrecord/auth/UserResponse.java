package com.foodrecord.auth;

import com.foodrecord.user.AppUser;

public record UserResponse(String id, String username) {

    public static UserResponse from(AppUser user) {
        return new UserResponse(String.valueOf(user.getId()), user.getUsername());
    }
}
