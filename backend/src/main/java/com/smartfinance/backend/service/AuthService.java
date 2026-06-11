package com.smartfinance.backend.service;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.smartfinance.backend.dto.RegisterRequest;
import com.smartfinance.backend.model.User;
import com.smartfinance.backend.repository.UserRepository;
import com.smartfinance.backend.security.JwtService;
import com.smartfinance.backend.dto.LoginRequest;
import com.smartfinance.backend.dto.LoginResponse;
import com.smartfinance.backend.security.JwtService;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder passwordEncoder;

    public AuthService(UserRepository userRepository,
                       BCryptPasswordEncoder passwordEncoder) {

        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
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
}