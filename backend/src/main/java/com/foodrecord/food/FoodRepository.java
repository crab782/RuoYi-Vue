package com.foodrecord.food;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface FoodRepository extends JpaRepository<Food, Long> {

    @Query("""
            select f from Food f
            where f.userId = :userId
              and (:keyword is null or lower(f.name) like lower(concat('%', :keyword, '%')))
              and (:type is null or f.type = :type)
            order by f.id desc
            """)
    List<Food> search(
            @Param("userId") Long userId,
            @Param("keyword") String keyword,
            @Param("type") FoodType type
    );

    Optional<Food> findByIdAndUserId(Long id, Long userId);

    @Query("select f from Food f where f.id in :ids and f.userId = :userId")
    List<Food> findAllByIdsAndUserId(@Param("ids") Collection<Long> ids, @Param("userId") Long userId);
}
