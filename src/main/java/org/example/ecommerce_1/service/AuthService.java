package org.example.ecommerce_1.service;

import org.example.ecommerce_1.dto.RegisterRequest;
import org.example.ecommerce_1.model.Role;
import org.example.ecommerce_1.model.User;
import org.example.ecommerce_1.repository.RoleRepository;
import org.example.ecommerce_1.repository.UserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    public AuthService(UserRepository userRepository, RoleRepository roleRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Transactional
    public String register(RegisterRequest request) {
        // 1. Kiểm tra email đã tồn tại chưa
        if (userRepository.existsByEmail(request.getEmail())) {
            throw new RuntimeException("Email đã tồn tại!");
        }

        // 2. Tạo User mới
        User user = new User();
        user.setEmail(request.getEmail());
        user.setPassword(passwordEncoder.encode(request.getPassword()));
        user.setFullName(request.getFullName());
        user.setStatus("ACTIVE");
        user.setCreatedAt(Instant.now());

        // 3. Gán Role mặc định (ROLE_USER)
        Role userRole = roleRepository.findByName("ROLE_USER")
                .orElseThrow(() -> new RuntimeException("Không tìm thấy quyền ROLE_USER"));
        
        // Lưu user trước để có ID (IDENTITY strategy)
        user = userRepository.save(user);
        
        // Sau đó add role
        user.addRole(userRole);
        
        // Save lại để lưu cả UserRole
        userRepository.save(user);

        return "Đăng ký thành công!";
    }
}
