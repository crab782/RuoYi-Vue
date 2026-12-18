-- 饮食记录项目数据库结构
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS `foodrecord`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE `foodrecord`;

-- ---------------------------------------------------------------------------
-- 用户表：登录/注册使用，密码使用 BCrypt 加密后存储
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `app_user` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` VARCHAR(30) NOT NULL COMMENT '账号',
  `password` VARCHAR(100) NOT NULL COMMENT 'BCrypt 加密后的密码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_app_user_username` (`username`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = '用户表';

-- ---------------------------------------------------------------------------
-- 饮食表：按 user_id 隔离，每个用户只能看到自己的饮食
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `food` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` BIGINT UNSIGNED NOT NULL COMMENT '所属用户ID',
  `name` VARCHAR(50) NOT NULL COMMENT '饮食名称',
  `food_type` ENUM('takeout', 'cooking') NOT NULL COMMENT '类型：takeout=外卖，cooking=做饭',
  `price` DECIMAL(10, 2) NOT NULL DEFAULT 0.00 COMMENT '价格（元）',
  `carbs` DECIMAL(8, 1) NOT NULL DEFAULT 0.0 COMMENT '碳水（克）',
  `fat` DECIMAL(8, 1) NOT NULL DEFAULT 0.0 COMMENT '脂肪（克）',
  `protein` DECIMAL(8, 1) NOT NULL DEFAULT 0.0 COMMENT '蛋白质（克）',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_food_user_id` (`user_id`),
  KEY `idx_food_user_name` (`user_id`, `name`),
  KEY `idx_food_type` (`food_type`),
  CONSTRAINT `fk_food_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_food_price` CHECK (`price` >= 0),
  CONSTRAINT `chk_food_carbs` CHECK (`carbs` >= 0),
  CONSTRAINT `chk_food_fat` CHECK (`fat` >= 0),
  CONSTRAINT `chk_food_protein` CHECK (`protein` >= 0)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = '饮食表';

-- ---------------------------------------------------------------------------
-- 饮食记录表：按 user_id 隔离
-- 注意：同一用户同一饮食在同一日期、同一时段允许存在多条记录（不建唯一索引）
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `food_record` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` BIGINT UNSIGNED NOT NULL COMMENT '所属用户ID',
  `food_id` BIGINT UNSIGNED NOT NULL COMMENT '饮食ID',
  `food_name` VARCHAR(50) NOT NULL COMMENT '饮食名称快照',
  `amount` DECIMAL(10, 2) NOT NULL DEFAULT 0.00 COMMENT '金额（元）',
  `record_date` DATE NOT NULL COMMENT '记录日期',
  `meal_period` ENUM('breakfast', 'lunch', 'dinner', 'lateNight') NOT NULL COMMENT '时段：breakfast=早餐，lunch=午餐，dinner=晚餐，lateNight=夜宵',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_record_user_id` (`user_id`),
  KEY `idx_record_user_date` (`user_id`, `record_date`),
  KEY `idx_record_food_id` (`food_id`),
  KEY `idx_record_date_period` (`record_date`, `meal_period`),
  KEY `idx_record_food_date_period` (`food_id`, `record_date`, `meal_period`),
  CONSTRAINT `fk_record_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_food_record_food` FOREIGN KEY (`food_id`) REFERENCES `food` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_record_amount` CHECK (`amount` >= 0)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = '饮食记录表';
