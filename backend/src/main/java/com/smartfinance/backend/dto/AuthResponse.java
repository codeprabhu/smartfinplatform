package com.smartfinance.backend.dto;

import java.time.Instant;

/**
 * DTO for authentication responses (login & register success).
 * Branch: feature/auth-dtos
 */
public class AuthResponse {

    private String accessToken;
    private String refreshToken;
    private String tokenType = "Bearer";
    private long expiresIn;           // seconds until access token expiry
    private Instant issuedAt;
    private UserProfileResponse user;

    // Constructors
    public AuthResponse() {}

    public AuthResponse(String accessToken, String refreshToken, long expiresIn,
                        Instant issuedAt, UserProfileResponse user) {
        this.accessToken = accessToken;
        this.refreshToken = refreshToken;
        this.expiresIn = expiresIn;
        this.issuedAt = issuedAt;
        this.user = user;
    }

    // Static factory for convenience
    public static AuthResponse of(String accessToken, String refreshToken,
                                   long expiresIn, UserProfileResponse user) {
        return new AuthResponse(accessToken, refreshToken, expiresIn, Instant.now(), user);
    }

    // Getters and Setters
    public String getAccessToken() { return accessToken; }
    public void setAccessToken(String accessToken) { this.accessToken = accessToken; }

    public String getRefreshToken() { return refreshToken; }
    public void setRefreshToken(String refreshToken) { this.refreshToken = refreshToken; }

    public String getTokenType() { return tokenType; }
    public void setTokenType(String tokenType) { this.tokenType = tokenType; }

    public long getExpiresIn() { return expiresIn; }
    public void setExpiresIn(long expiresIn) { this.expiresIn = expiresIn; }

    public Instant getIssuedAt() { return issuedAt; }
    public void setIssuedAt(Instant issuedAt) { this.issuedAt = issuedAt; }

    public UserProfileResponse getUser() { return user; }
    public void setUser(UserProfileResponse user) { this.user = user; }

    @Override
    public String toString() {
        return "AuthResponse{" +
                "tokenType='" + tokenType + '\'' +
                ", expiresIn=" + expiresIn +
                ", issuedAt=" + issuedAt +
                ", user=" + user +
                '}';
    }
}
