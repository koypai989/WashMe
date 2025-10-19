package com.springboot.repository;

import com.springboot.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {
    boolean existsByEmail(String email);
    User findByEmail(String email);
    List<User> findByRoomNumber(String roomNumber);
    User findByUserId(int userId);
    List<User> findByRoomNumberAndDormId(String roomNumber, String dormId);
    
    List<User> findByFullNameContainingIgnoreCaseOrderByFullNameAsc(String keyword);
} 
