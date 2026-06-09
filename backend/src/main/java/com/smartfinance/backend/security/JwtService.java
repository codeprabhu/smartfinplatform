package com.smartfinance.backend.security;

import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

import javax.crypto.SecretKey;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

@Service
public class JwtService {

    private final SecretKey signingKey;
    private final long expiration;

    public JwtService(
            @Value("${jwt.secret}") String secret,
            @Value("${jwt.expiration}") long expiration) {

        this.signingKey =
                Keys.hmacShaKeyFor(
                        secret.getBytes(StandardCharsets.UTF_8));

        this.expiration = expiration;
    }

    public String generateToken(Long userId, String email) {

        Map<String, Object> claims = new HashMap<>();

        claims.put("userId", userId);
        claims.put("email", email);

        Date now = new Date();
        Date expiry = new Date(now.getTime() + expiration);

        return Jwts.builder()
                .claims(claims)
                .subject(email)
                .issuedAt(now)
                .expiration(expiry)
                .signWith(signingKey)
                .compact();
    }

    public String extractEmail(String token) {
        return extractAllClaims(token).getSubject();
    }

    public Long extractUserId(String token) {

        Object userId =
                extractAllClaims(token).get("userId");

        if (userId instanceof Integer integerId) {
            return integerId.longValue();
        }

        return (Long) userId;
    }

    public Date extractExpiration(String token) {

    try {

        return extractAllClaims(token)
                .getExpiration();

    } catch (ExpiredJwtException e) {

        return e.getClaims()
                .getExpiration();
    }
}

    public boolean isTokenExpired(String token) {

    try {

        return extractExpiration(token)
                .before(new Date());

    } catch (ExpiredJwtException e) {

        return true;
    }
}

    public boolean isTokenValid(
            String token,
            String expectedEmail) {

        try {

            String email = extractEmail(token);

            return email.equals(expectedEmail)
                    && !isTokenExpired(token);

        } catch (JwtException | IllegalArgumentException e) {

            return false;
        }
    }

    private Claims extractAllClaims(String token) {

        return Jwts.parser()
                .verifyWith(signingKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }
}