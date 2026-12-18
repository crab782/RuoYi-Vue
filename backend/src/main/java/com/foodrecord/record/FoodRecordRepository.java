package com.foodrecord.record;

import org.springframework.data.jpa.repository.JpaRepository;

public interface FoodRecordRepository extends JpaRepository<FoodRecord, Long> {
}
