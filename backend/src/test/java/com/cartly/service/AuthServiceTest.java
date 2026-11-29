package com.cartly.service;

import com.cartly.config.JwtUtils;
import com.cartly.dto.AuthDtos;
import com.cartly.entity.User;
import com.cartly.entity.UserRole;
import com.cartly.entity.UserStatus;
import com.cartly.exception.BadRequestException;
import com.cartly.exception.ForbiddenException;
import com.cartly.exception.UnauthorizedException;
import com.cartly.repository.UserRepository;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

/** Unit tests for registration, login and profile-photo logic in {@link AuthService}. */
@ExtendWith(MockitoExtension.class)
class AuthServiceTest {

    @Mock private UserRepository userRepository;
    @Mock private PasswordEncoder passwordEncoder;
    @Mock private JwtUtils jwtUtils;
    @Mock private ActivityLogService activityLogService;

    @InjectMocks private AuthService authService;

    private User user(UserStatus status) {
        User u = new User("buyer@test.com", "hash", "Test Buyer", UserRole.BUYER, status);
        u.setId(1L);
        return u;
    }

    @Test
    @DisplayName("Register: new buyer is saved and tokens are returned")
    void registerSuccess() {
        when(userRepository.existsByEmail("new@test.com")).thenReturn(false);
        when(passwordEncoder.encode("secret1")).thenReturn("hashed");
        when(userRepository.save(any(User.class))).thenAnswer(inv -> {
            User saved = inv.getArgument(0);
            saved.setId(5L);
            return saved;
        });
        when(jwtUtils.generateAccessToken(any(User.class))).thenReturn("access");
        when(jwtUtils.generateRefreshToken(any(User.class))).thenReturn("refresh");

        AuthDtos.AuthResponse res = authService.register(
                new AuthDtos.RegisterRequest(" New@Test.com ", "secret1", " New User ", UserRole.BUYER), "127.0.0.1");

        assertEquals("access", res.accessToken());
        assertEquals("new@test.com", res.user().email());
        assertEquals("New User", res.user().fullName());
        verify(userRepository).save(any(User.class));
    }

    @Test
    @DisplayName("Register: duplicate email is rejected")
    void registerDuplicateEmail() {
        when(userRepository.existsByEmail("dup@test.com")).thenReturn(true);

        assertThrows(BadRequestException.class, () -> authService.register(
                new AuthDtos.RegisterRequest("dup@test.com", "secret1", "Dup", UserRole.BUYER), "ip"));
        verify(userRepository, never()).save(any());
    }

    @Test
    @DisplayName("Register: ADMIN role cannot be self-registered")
    void registerAdminForbidden() {
        when(userRepository.existsByEmail("admin@test.com")).thenReturn(false);

        assertThrows(ForbiddenException.class, () -> authService.register(
                new AuthDtos.RegisterRequest("admin@test.com", "secret1", "Admin", UserRole.ADMIN), "ip"));
    }

    @Test
    @DisplayName("Login: correct password returns tokens")
    void loginSuccess() {
        User u = user(UserStatus.ACTIVE);
        when(userRepository.findByEmail("buyer@test.com")).thenReturn(Optional.of(u));
        when(passwordEncoder.matches("secret1", "hash")).thenReturn(true);
        when(jwtUtils.generateAccessToken(u)).thenReturn("access");
        when(jwtUtils.generateRefreshToken(u)).thenReturn("refresh");

        AuthDtos.AuthResponse res = authService.login(new AuthDtos.LoginRequest("Buyer@Test.com", "secret1"), "ip");

        assertEquals("access", res.accessToken());
        assertEquals(UserRole.BUYER, res.user().role());
    }

    @Test
    @DisplayName("Login: wrong password is rejected")
    void loginWrongPassword() {
        when(userRepository.findByEmail("buyer@test.com")).thenReturn(Optional.of(user(UserStatus.ACTIVE)));
        when(passwordEncoder.matches("bad", "hash")).thenReturn(false);

        assertThrows(UnauthorizedException.class,
                () -> authService.login(new AuthDtos.LoginRequest("buyer@test.com", "bad"), "ip"));
    }

    @Test
    @DisplayName("Login: unknown email is rejected")
    void loginUnknownEmail() {
        when(userRepository.findByEmail("none@test.com")).thenReturn(Optional.empty());

        assertThrows(UnauthorizedException.class,
                () -> authService.login(new AuthDtos.LoginRequest("none@test.com", "x"), "ip"));
    }

    @Test
    @DisplayName("Login: suspended account is blocked")
    void loginSuspended() {
        when(userRepository.findByEmail("buyer@test.com")).thenReturn(Optional.of(user(UserStatus.SUSPENDED)));
        when(passwordEncoder.matches("secret1", "hash")).thenReturn(true);

        assertThrows(ForbiddenException.class,
                () -> authService.login(new AuthDtos.LoginRequest("buyer@test.com", "secret1"), "ip"));
    }

    @Test
    @DisplayName("Profile photo: valid https URL is saved")
    void profilePhotoSaved() {
        User u = user(UserStatus.ACTIVE);
        when(userRepository.findById(1L)).thenReturn(Optional.of(u));
        when(userRepository.save(any(User.class))).thenAnswer(inv -> inv.getArgument(0));

        AuthDtos.UserDto dto = authService.updateProfilePhoto(u, "https://example.com/me.jpg");

        assertEquals("https://example.com/me.jpg", dto.avatarUrl());
    }

    @Test
    @DisplayName("Profile photo: invalid value is rejected, blank clears the photo")
    void profilePhotoValidation() {
        User u = user(UserStatus.ACTIVE);
        assertThrows(IllegalArgumentException.class, () -> authService.updateProfilePhoto(u, "javascript:alert(1)"));

        when(userRepository.findById(1L)).thenReturn(Optional.of(u));
        when(userRepository.save(any(User.class))).thenAnswer(inv -> inv.getArgument(0));
        assertNull(authService.updateProfilePhoto(u, "  ").avatarUrl());
    }
}
