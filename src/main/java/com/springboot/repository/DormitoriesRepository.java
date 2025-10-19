package com.springboot.repository;

import java.lang.foreign.Linker.Option;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.springboot.model.Dormitories;

@Repository
public interface DormitoriesRepository extends JpaRepository<Dormitories, Integer> {
    
    Optional<Dormitories> findByDormId(Integer dormId);

    void deleteByDormId(Integer dormId);

}