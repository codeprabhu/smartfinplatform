package com.smartfinance.backend;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import com.smartfinance.backend.model.User;
import com.smartfinance.backend.repository.UserRepository;

@SpringBootTest
class UserRepositoryTest {

    @Autowired
    private UserRepository userRepository;

    @Test
    void shouldFindUserByEmail() {

        String email =
                "test"
                + System.currentTimeMillis()
                + "@example.com";

        User user = new User();

        user.setName("Shrivaths");
        user.setEmail(email);
        user.setPassword("test123");

        userRepository.save(user);

        System.out.println("SAVED USER EMAIL:");
        System.out.println(email);

        Optional<User> found =
                userRepository.findByEmail(email);

        assertTrue(found.isPresent());

        System.out.println("FOUND USER EMAIL:");
        System.out.println(found.get().getEmail());

        assertEquals(
                email,
                found.get().getEmail()
        );
    }
}