package com.foodrecord.auth;

import com.foodrecord.common.ConflictException;
import com.foodrecord.common.UnauthorizedException;
import com.foodrecord.user.AppUser;
import com.foodrecord.user.AppUserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class AuthService {

    private final AppUserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthService(
            AppUserRepository userRepository,
            PasswordEncoder passwordEncoder,
            JwtService jwtService
    ) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    @Transactional
    public AuthResponse register(AuthRequest request) {
        String username = request.username().trim();
        if (userRepository.existsByUsername(username)) {
            throw new ConflictException("该账号已存在");
        }

        AppUser user = userRepository.save(
                new AppUser(username, passwordEncoder.encode(request.password()))
        );
        return new AuthResponse(jwtService.createToken(user), UserResponse.from(user));
    }

    public AuthResponse login(AuthRequest request) {
        AppUser user = userRepository.findByUsername(request.username().trim())
                .orElseThrow(() -> new UnauthorizedException("账号或密码错误"));

        if (!passwordEncoder.matches(request.password(), user.getPassword())) {
            throw new UnauthorizedException("账号或密码错误");
        }

        return new AuthResponse(jwtService.createToken(user), UserResponse.from(user));
    }

    public UserResponse currentUser(Long userId) {
        AppUser user = userRepository.findById(userId)
                .orElseThrow(() -> new UnauthorizedException("登录已失效，请重新登录"));
        return UserResponse.from(user);
    }
}
