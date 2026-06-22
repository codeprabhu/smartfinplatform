package com.smartfinance.backend.service;

import com.smartfinance.backend.security.JwtService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.smartfinance.backend.dto.RegisterRequest;
import com.smartfinance.backend.model.User;
import com.smartfinance.backend.repository.UserRepository;
import com.smartfinance.backend.dto.LoginRequest;
import com.smartfinance.backend.dto.LoginResponse;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthService(UserRepository userRepository,
                       BCryptPasswordEncoder passwordEncoder, JwtService jwtService) {

        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    public String register(RegisterRequest request) {

        if (request.getName() == null || request.getName().isEmpty()
                || request.getEmail() == null || request.getEmail().isEmpty()
                || request.getPassword() == null || request.getPassword().isEmpty()) {

            return "All fields are required";
        }

        if (userRepository.findByEmail(request.getEmail()).isPresent()) {
            return "Email already exists";
        }

        User user = new User();

        user.setName(request.getName());
        user.setEmail(request.getEmail());

        String encryptedPassword =
                passwordEncoder.encode(request.getPassword());

        user.setPassword(encryptedPassword);

        userRepository.save(user);

        return "User registered successfully";
    }

    public LoginResponse login(LoginRequest request) {

        System.out.println("Login request received");

        User user = userRepository
                .findByEmail(request.getEmail())
                .orElse(null);

        System.out.println("User found: " + (user != null));

        if (user == null) {
            throw new RuntimeException("Invalid credentials");
        }

        boolean passwordMatches =
                passwordEncoder.matches(
                        request.getPassword(),
                        user.getPassword());

        System.out.println("Password matches: " + passwordMatches);

        if (!passwordMatches) {
            throw new RuntimeException("Invalid credentials");
        }

        System.out.println("Generating JWT");

        String token =
                jwtService.generateToken(
                        user.getId(),
                        user.getEmail());

        System.out.println("JWT generated");

        return new LoginResponse(
                token,
                user.getId(),
                user.getName(),
                user.getEmail()
        );
    }
}