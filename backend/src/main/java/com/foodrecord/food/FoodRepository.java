package com.foodrecord.food;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface FoodRepository extends JpaRepository<Food, Long> {

    @Query("""
            select f from Food f
            where (:keyword is null or lower(f.name) like lower(concat('%', :keyword, '%')))
              and (:type is null or f.type = :type)
            order by f.id desc
            """)
    List<Food> search(@Param("keyword") String keyword, @Param("type") FoodType type);
}
