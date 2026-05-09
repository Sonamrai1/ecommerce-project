package com.ecommerce.shop.service;

import com.ecommerce.shop.exception.ResourceNotFoundException;
import com.ecommerce.shop.model.User;
import com.ecommerce.shop.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Transactional
public class UserService {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder passwordEncoder;

    public User register(String name, String email, String password) {
        if (userRepository.existsByEmail(email)) {
            throw new RuntimeException("Email already registered: " + email);
        }
        User user = User.builder()
                .name(name)
                .email(email)
                .password(passwordEncoder.encode(password))
                .role(User.Role.CUSTOMER)
                .build();
        return userRepository.save(user);
    }

    public User login(String email, String password) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Invalid email or password"));
        if (!passwordEncoder.matches(password, user.getPassword())) {
            throw new RuntimeException("Invalid email or password");
        }
        return user;
    }

    public User getById(Long id) {
        return userRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + id));
    }

    public User updateProfile(Long id, User updated) {
        User user = getById(id);
        if (updated.getName()    != null) user.setName(updated.getName());
        if (updated.getPhone()   != null) user.setPhone(updated.getPhone());
        if (updated.getAddress() != null) user.setAddress(updated.getAddress());
        if (updated.getCity()    != null) user.setCity(updated.getCity());
        if (updated.getPincode() != null) user.setPincode(updated.getPincode());
        return userRepository.save(user);
    }
}
