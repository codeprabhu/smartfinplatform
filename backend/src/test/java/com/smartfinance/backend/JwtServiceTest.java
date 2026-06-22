package com.smartfinance.backend;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.Test;

import com.smartfinance.backend.security.JwtService;

class JwtServiceTest {

    private final JwtService jwtService =
            new JwtService(
                    "ReplaceThisWithAVeryLongSecretKeyAtLeast32CharactersLong",
                    900000
            );

    @Test
    void shouldGenerateAndValidateToken() {

        String token =
                jwtService.generateToken(
                        1L,
                        "test@example.com"
                );

        System.out.println("TOKEN:");
        System.out.println(token);

        assertNotNull(token);

        System.out.println("EMAIL:");
        System.out.println(
                jwtService.extractEmail(token)
        );

        System.out.println("USER ID:");
        System.out.println(
                jwtService.extractUserId(token)
        );

        assertEquals(
                "test@example.com",
                jwtService.extractEmail(token)
        );

        assertEquals(
                1L,
                jwtService.extractUserId(token)
        );

        assertFalse(
                jwtService.isTokenExpired(token)
        );

        System.out.println("VALID:");
        System.out.println(
                jwtService.isTokenValid(
                        token,
                        "test@example.com"
                )
        );

        assertTrue(
                jwtService.isTokenValid(
                        token,
                        "test@example.com"
                )
        );
    }

    @Test
    void shouldDetectExpiredToken() throws Exception {

        JwtService shortLivedJwt =
                new JwtService(
                        "ReplaceThisWithAVeryLongSecretKeyAtLeast32CharactersLong",
                        1000
                );

        String token =
                shortLivedJwt.generateToken(
                        1L,
                        "test@example.com"
                );

        Thread.sleep(2000);

        System.out.println("EXPIRED:");
        System.out.println(
                shortLivedJwt.isTokenExpired(token)
        );

        assertTrue(
                shortLivedJwt.isTokenExpired(token)
        );
    }
}