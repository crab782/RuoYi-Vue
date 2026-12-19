-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: ry-vue
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `QRTZ_BLOB_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_BLOB_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_BLOB_TRIGGERS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_BLOB_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Blob类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_BLOB_TRIGGERS`
--

LOCK TABLES `QRTZ_BLOB_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_BLOB_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_BLOB_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_CALENDARS`
--

DROP TABLE IF EXISTS `QRTZ_CALENDARS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_CALENDARS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`,`calendar_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='日历信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_CALENDARS`
--

LOCK TABLES `QRTZ_CALENDARS` WRITE;
/*!40000 ALTER TABLE `QRTZ_CALENDARS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_CALENDARS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_CRON_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_CRON_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_CRON_TRIGGERS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_CRON_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Cron类型的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_CRON_TRIGGERS`
--

LOCK TABLES `QRTZ_CRON_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_CRON_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_CRON_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_FIRED_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_FIRED_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_FIRED_TRIGGERS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`,`entry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='已触发的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_FIRED_TRIGGERS`
--

LOCK TABLES `QRTZ_FIRED_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_FIRED_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_FIRED_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_JOB_DETAILS`
--

DROP TABLE IF EXISTS `QRTZ_JOB_DETAILS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_JOB_DETAILS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`job_name`,`job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='任务详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_JOB_DETAILS`
--

LOCK TABLES `QRTZ_JOB_DETAILS` WRITE;
/*!40000 ALTER TABLE `QRTZ_JOB_DETAILS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_JOB_DETAILS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_LOCKS`
--

DROP TABLE IF EXISTS `QRTZ_LOCKS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_LOCKS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`,`lock_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='存储的悲观锁信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_LOCKS`
--

LOCK TABLES `QRTZ_LOCKS` WRITE;
/*!40000 ALTER TABLE `QRTZ_LOCKS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_LOCKS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_PAUSED_TRIGGER_GRPS`
--

DROP TABLE IF EXISTS `QRTZ_PAUSED_TRIGGER_GRPS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_PAUSED_TRIGGER_GRPS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='暂停的触发器表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_PAUSED_TRIGGER_GRPS`
--

LOCK TABLES `QRTZ_PAUSED_TRIGGER_GRPS` WRITE;
/*!40000 ALTER TABLE `QRTZ_PAUSED_TRIGGER_GRPS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_PAUSED_TRIGGER_GRPS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_SCHEDULER_STATE`
--

DROP TABLE IF EXISTS `QRTZ_SCHEDULER_STATE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_SCHEDULER_STATE` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`,`instance_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='调度器状态表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_SCHEDULER_STATE`
--

LOCK TABLES `QRTZ_SCHEDULER_STATE` WRITE;
/*!40000 ALTER TABLE `QRTZ_SCHEDULER_STATE` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_SCHEDULER_STATE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_SIMPLE_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_SIMPLE_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_SIMPLE_TRIGGERS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_SIMPLE_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='简单触发器的信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_SIMPLE_TRIGGERS`
--

LOCK TABLES `QRTZ_SIMPLE_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_SIMPLE_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_SIMPLE_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_SIMPROP_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_SIMPROP_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_SIMPROP_TRIGGERS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_SIMPROP_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='同步机制的行锁表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_SIMPROP_TRIGGERS`
--

LOCK TABLES `QRTZ_SIMPROP_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_SIMPROP_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_SIMPROP_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_TRIGGERS` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  KEY `sched_name` (`sched_name`,`job_name`,`job_group`),
  CONSTRAINT `QRTZ_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `QRTZ_JOB_DETAILS` (`sched_name`, `job_name`, `job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='触发器详细信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_TRIGGERS`
--

LOCK TABLES `QRTZ_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `foodrecord_food`
--

DROP TABLE IF EXISTS `foodrecord_food`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `foodrecord_food` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID（sys_user.user_id）',
  `name` varchar(50) NOT NULL COMMENT '饮食名称',
  `type` varchar(20) NOT NULL COMMENT '类型：takeout=外卖，cooking=做饭',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '价格（元）',
  `carbs` decimal(8,1) NOT NULL DEFAULT '0.0' COMMENT '碳水（克）',
  `fat` decimal(8,1) NOT NULL DEFAULT '0.0' COMMENT '脂肪（克）',
  `protein` decimal(8,1) NOT NULL DEFAULT '0.0' COMMENT '蛋白质（克）',
  `calories` decimal(8,1) NOT NULL DEFAULT '0.0' COMMENT '热量（千卡）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_foodrecord_food_user` (`user_id`),
  KEY `idx_foodrecord_food_user_name` (`user_id`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='饮食记录-饮食表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `foodrecord_food`
--

LOCK TABLES `foodrecord_food` WRITE;
/*!40000 ALTER TABLE `foodrecord_food` DISABLE KEYS */;
INSERT INTO `foodrecord_food` VALUES (1,1,'1','takeout',1.00,1.0,1.0,1.0,17.0,'admin','2026-12-19 02:36:26','admin','2026-12-19 06:02:53'),(2,1,'5','cooking',5.00,5.0,5.0,5.0,85.0,'admin','2026-12-19 04:21:23','admin','2026-12-19 06:02:46');
/*!40000 ALTER TABLE `foodrecord_food` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `foodrecord_record`
--

DROP TABLE IF EXISTS `foodrecord_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `foodrecord_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID（sys_user.user_id）',
  `food_id` bigint NOT NULL COMMENT '饮食ID',
  `food_name` varchar(50) NOT NULL COMMENT '饮食名称快照',
  `amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '金额（元）',
  `record_date` date NOT NULL COMMENT '记录日期',
  `meal_period` varchar(20) NOT NULL COMMENT '时段：breakfast/lunch/dinner/lateNight',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_foodrecord_record_user_date` (`user_id`,`record_date`),
  KEY `idx_foodrecord_record_food` (`food_id`),
  KEY `idx_foodrecord_record_user_food` (`user_id`,`food_id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='饮食记录-记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `foodrecord_record`
--

LOCK TABLES `foodrecord_record` WRITE;
/*!40000 ALTER TABLE `foodrecord_record` DISABLE KEYS */;
INSERT INTO `foodrecord_record` VALUES (1,1,1,'1',1.00,'2026-11-01','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(2,1,1,'1',1.00,'2026-11-02','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(3,1,1,'1',1.00,'2026-11-03','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(4,1,1,'1',1.00,'2026-11-04','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(5,1,1,'1',1.00,'2026-11-05','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(6,1,1,'1',1.00,'2026-11-06','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(7,1,1,'1',1.00,'2026-11-07','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(8,1,1,'1',1.00,'2026-11-08','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(9,1,1,'1',1.00,'2026-11-09','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(10,1,1,'1',1.00,'2026-11-10','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(11,1,1,'1',1.00,'2026-11-11','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(12,1,1,'1',1.00,'2026-11-12','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(13,1,1,'1',1.00,'2026-11-13','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(14,1,1,'1',1.00,'2026-11-14','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(15,1,1,'1',1.00,'2026-11-15','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(16,1,1,'1',1.00,'2026-11-16','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(17,1,1,'1',1.00,'2026-11-17','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(18,1,1,'1',1.00,'2026-11-18','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(19,1,1,'1',1.00,'2026-11-19','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(20,1,1,'1',1.00,'2026-11-20','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(21,1,1,'1',1.00,'2026-11-21','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(22,1,1,'1',1.00,'2026-11-22','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(23,1,1,'1',1.00,'2026-11-23','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(24,1,1,'1',1.00,'2026-11-24','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(25,1,1,'1',1.00,'2026-11-25','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(26,1,1,'1',1.00,'2026-11-26','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(27,1,1,'1',1.00,'2026-11-27','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(28,1,1,'1',1.00,'2026-11-28','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(29,1,1,'1',1.00,'2026-11-29','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(30,1,1,'1',1.00,'2026-11-30','lunch','admin','2026-12-19 03:55:38','','2026-12-19 03:55:38'),(31,1,1,'1',1.00,'2026-12-01','breakfast','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(32,1,1,'1',1.00,'2026-12-02','breakfast','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(33,1,1,'1',1.00,'2026-12-03','lunch','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(34,1,1,'1',1.00,'2026-12-04','lunch','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(35,1,1,'1',1.00,'2026-12-05','lunch','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(36,1,1,'1',1.00,'2026-12-06','lunch','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(37,1,1,'1',1.00,'2026-12-06','dinner','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(38,1,1,'1',1.00,'2026-12-07','dinner','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(39,1,1,'1',1.00,'2026-12-08','dinner','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(40,1,1,'1',1.00,'2026-12-09','dinner','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(41,1,1,'1',1.00,'2026-12-09','lateNight','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(42,1,1,'1',1.00,'2026-12-10','lateNight','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(43,1,1,'1',1.00,'2026-12-11','lateNight','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(44,1,1,'1',1.00,'2026-12-12','lateNight','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(45,1,1,'1',1.00,'2026-12-12','dinner','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(46,1,1,'1',1.00,'2026-12-13','dinner','admin','2026-12-19 04:20:23','','2026-12-19 04:20:23'),(47,1,2,'5',5.00,'2026-09-03','lateNight','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23'),(48,1,2,'5',5.00,'2026-09-04','lateNight','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23'),(49,1,2,'5',5.00,'2026-09-05','dinner','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23'),(50,1,2,'5',5.00,'2026-09-06','dinner','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23'),(51,1,2,'5',5.00,'2026-09-07','dinner','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23'),(52,1,2,'5',5.00,'2026-09-08','dinner','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23'),(53,1,2,'5',5.00,'2026-09-09','lunch','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23'),(54,1,2,'5',5.00,'2026-09-10','lunch','admin','2026-12-19 04:21:23','','2026-12-19 04:21:23');
/*!40000 ALTER TABLE `foodrecord_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_table`
--

DROP TABLE IF EXISTS `gen_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) COLLATE utf8mb4_general_ci DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能作者',
  `form_col_num` int DEFAULT '1' COMMENT '表单布局（单列 双列 三列）',
  `gen_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table`
--

LOCK TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_table_column`
--

DROP TABLE IF EXISTS `gen_table_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表字段';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table_column`
--

LOCK TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_config`
--

DROP TABLE IF EXISTS `sys_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_config` (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='参数配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_config`
--

LOCK TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;
INSERT INTO `sys_config` VALUES (1,'主框架页-默认皮肤样式名称','sys.index.skinName','skin-blue','Y','admin','2026-12-19 01:53:22','',NULL,'蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'),(2,'用户管理-账号初始密码','sys.user.initPassword','123456','Y','admin','2026-12-19 01:53:22','',NULL,'初始化密码 123456'),(3,'主框架页-侧边栏主题','sys.index.sideTheme','theme-dark','Y','admin','2026-12-19 01:53:22','',NULL,'深色主题theme-dark，浅色主题theme-light'),(4,'账号自助-验证码开关','sys.account.captchaEnabled','false','Y','admin','2026-12-19 01:53:22','',NULL,'是否开启验证码功能（true开启，false关闭）'),(5,'账号自助-是否开启用户注册功能','sys.account.registerUser','false','Y','admin','2026-12-19 01:53:22','',NULL,'是否开启注册用户功能（true开启，false关闭）'),(6,'用户登录-黑名单列表','sys.login.blackIPList','','Y','admin','2026-12-19 01:53:22','',NULL,'设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）'),(7,'用户管理-初始密码修改策略','sys.account.initPasswordModify','1','Y','admin','2026-12-19 01:53:22','',NULL,'0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框'),(8,'用户管理-账号密码更新周期','sys.account.passwordValidateDays','0','Y','admin','2026-12-19 01:53:22','',NULL,'密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框'),(9,'用户管理-密码字符范围','sys.account.chrtype','0','Y','admin','2026-12-19 01:53:22','',NULL,'默认任意字符范围，0任意（密码可以输入任意字符），1数字（密码只能为0-9数字），2英文字母（密码只能为a-z和A-Z字母），3字母和数字（密码必须包含字母，数字）,4字母数字和特殊字符（目前支持的特殊字符包括：~!@#$%^&*()-=_+）');
/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dept`
--

DROP TABLE IF EXISTS `sys_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `leader` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='部门表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dept`
--

LOCK TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;
INSERT INTO `sys_dept` VALUES (100,0,'0','若依科技',0,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(101,100,'0,100','深圳总公司',1,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(102,100,'0,100','长沙分公司',2,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(103,101,'0,100,101','研发部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(104,101,'0,100,101','市场部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(105,101,'0,100,101','测试部门',3,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(106,101,'0,100,101','财务部门',4,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(107,101,'0,100,101','运维部门',5,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(108,102,'0,100,102','市场部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL),(109,102,'0,100,102','财务部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2026-12-19 01:53:22','',NULL);
/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict_data`
--

DROP TABLE IF EXISTS `sys_dict_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_data` (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`),
  UNIQUE KEY `uk_dict_type_value` (`dict_type`,`dict_value`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典数据表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_data`
--

LOCK TABLES `sys_dict_data` WRITE;
/*!40000 ALTER TABLE `sys_dict_data` DISABLE KEYS */;
INSERT INTO `sys_dict_data` VALUES (1,1,'男','0','sys_user_sex','','','Y','0','admin','2026-12-19 01:53:22','',NULL,'性别男'),(2,2,'女','1','sys_user_sex','','','N','0','admin','2026-12-19 01:53:22','',NULL,'性别女'),(3,3,'未知','2','sys_user_sex','','','N','0','admin','2026-12-19 01:53:22','',NULL,'性别未知'),(4,1,'显示','0','sys_show_hide','','primary','Y','0','admin','2026-12-19 01:53:22','',NULL,'显示菜单'),(5,2,'隐藏','1','sys_show_hide','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'隐藏菜单'),(6,1,'正常','0','sys_normal_disable','','primary','Y','0','admin','2026-12-19 01:53:22','',NULL,'正常状态'),(7,2,'停用','1','sys_normal_disable','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'停用状态'),(8,1,'正常','0','sys_job_status','','primary','Y','0','admin','2026-12-19 01:53:22','',NULL,'正常状态'),(9,2,'暂停','1','sys_job_status','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'停用状态'),(10,1,'默认','DEFAULT','sys_job_group','','','Y','0','admin','2026-12-19 01:53:22','',NULL,'默认分组'),(11,2,'系统','SYSTEM','sys_job_group','','','N','0','admin','2026-12-19 01:53:22','',NULL,'系统分组'),(12,1,'是','Y','sys_yes_no','','primary','Y','0','admin','2026-12-19 01:53:22','',NULL,'系统默认是'),(13,2,'否','N','sys_yes_no','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'系统默认否'),(14,1,'通知','1','sys_notice_type','','warning','Y','0','admin','2026-12-19 01:53:22','',NULL,'通知'),(15,2,'公告','2','sys_notice_type','','success','N','0','admin','2026-12-19 01:53:22','',NULL,'公告'),(16,1,'正常','0','sys_notice_status','','primary','Y','0','admin','2026-12-19 01:53:22','',NULL,'正常状态'),(17,2,'关闭','1','sys_notice_status','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'关闭状态'),(18,99,'其他','0','sys_oper_type','','info','N','0','admin','2026-12-19 01:53:22','',NULL,'其他操作'),(19,1,'新增','1','sys_oper_type','','info','N','0','admin','2026-12-19 01:53:22','',NULL,'新增操作'),(20,2,'修改','2','sys_oper_type','','info','N','0','admin','2026-12-19 01:53:22','',NULL,'修改操作'),(21,3,'删除','3','sys_oper_type','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'删除操作'),(22,4,'授权','4','sys_oper_type','','primary','N','0','admin','2026-12-19 01:53:22','',NULL,'授权操作'),(23,5,'导出','5','sys_oper_type','','warning','N','0','admin','2026-12-19 01:53:22','',NULL,'导出操作'),(24,6,'导入','6','sys_oper_type','','warning','N','0','admin','2026-12-19 01:53:22','',NULL,'导入操作'),(25,7,'强退','7','sys_oper_type','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'强退操作'),(26,8,'生成代码','8','sys_oper_type','','warning','N','0','admin','2026-12-19 01:53:22','',NULL,'生成操作'),(27,9,'清空数据','9','sys_oper_type','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'清空操作'),(28,1,'成功','0','sys_common_status','','primary','N','0','admin','2026-12-19 01:53:22','',NULL,'正常状态'),(29,2,'失败','1','sys_common_status','','danger','N','0','admin','2026-12-19 01:53:22','',NULL,'停用状态');
/*!40000 ALTER TABLE `sys_dict_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict_type`
--

DROP TABLE IF EXISTS `sys_dict_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_type` (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`),
  UNIQUE KEY `dict_type` (`dict_type`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_type`
--

LOCK TABLES `sys_dict_type` WRITE;
/*!40000 ALTER TABLE `sys_dict_type` DISABLE KEYS */;
INSERT INTO `sys_dict_type` VALUES (1,'用户性别','sys_user_sex','0','admin','2026-12-19 01:53:22','',NULL,'用户性别列表'),(2,'菜单状态','sys_show_hide','0','admin','2026-12-19 01:53:22','',NULL,'菜单状态列表'),(3,'系统开关','sys_normal_disable','0','admin','2026-12-19 01:53:22','',NULL,'系统开关列表'),(4,'任务状态','sys_job_status','0','admin','2026-12-19 01:53:22','',NULL,'任务状态列表'),(5,'任务分组','sys_job_group','0','admin','2026-12-19 01:53:22','',NULL,'任务分组列表'),(6,'系统是否','sys_yes_no','0','admin','2026-12-19 01:53:22','',NULL,'系统是否列表'),(7,'通知类型','sys_notice_type','0','admin','2026-12-19 01:53:22','',NULL,'通知类型列表'),(8,'通知状态','sys_notice_status','0','admin','2026-12-19 01:53:22','',NULL,'通知状态列表'),(9,'操作类型','sys_oper_type','0','admin','2026-12-19 01:53:22','',NULL,'操作类型列表'),(10,'系统状态','sys_common_status','0','admin','2026-12-19 01:53:22','',NULL,'登录状态列表');
/*!40000 ALTER TABLE `sys_dict_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_job`
--

DROP TABLE IF EXISTS `sys_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job` (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) COLLATE utf8mb4_general_ci DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务调度表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job`
--

LOCK TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;
INSERT INTO `sys_job` VALUES (1,'系统默认（无参）','DEFAULT','ryTask.ryNoParams','0/10 * * * * ?','3','1','1','admin','2026-12-19 01:53:22','',NULL,''),(2,'系统默认（有参）','DEFAULT','ryTask.ryParams(\'ry\')','0/15 * * * * ?','3','1','1','admin','2026-12-19 01:53:22','',NULL,''),(3,'系统默认（多参）','DEFAULT','ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)','0/20 * * * * ?','3','1','1','admin','2026-12-19 01:53:22','',NULL,'');
/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_job_log`
--

DROP TABLE IF EXISTS `sys_job_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job_log` (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日志信息',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '异常信息',
  `start_time` datetime DEFAULT NULL COMMENT '执行开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '执行结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务调度日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job_log`
--

LOCK TABLES `sys_job_log` WRITE;
/*!40000 ALTER TABLE `sys_job_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_job_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_logininfor`
--

DROP TABLE IF EXISTS `sys_logininfor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_logininfor` (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作系统',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`),
  KEY `idx_sys_logininfor_s` (`status`),
  KEY `idx_sys_logininfor_lt` (`login_time`)
) ENGINE=InnoDB AUTO_INCREMENT=131 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统访问记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_logininfor`
--

LOCK TABLES `sys_logininfor` WRITE;
/*!40000 ALTER TABLE `sys_logininfor` DISABLE KEYS */;
INSERT INTO `sys_logininfor` VALUES (100,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 01:53:28'),(101,'admin','127.0.0.1','内网IP','Edge 159','Windows >=10','0','登录成功','2026-12-19 01:56:03'),(102,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:00:15'),(103,'admin','127.0.0.1','内网IP','Edge 159','Windows >=10','0','登录成功','2026-12-19 02:03:44'),(104,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:08:13'),(105,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','退出成功','2026-12-19 02:08:14'),(106,'admin','127.0.0.1','内网IP','Hacker','Hacker','1','验证码错误','2026-12-19 02:08:44'),(107,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:16:45'),(108,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:17:26'),(109,'ry','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:17:26'),(110,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:17:47'),(111,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:26:34'),(112,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:26:34'),(113,'admin','127.0.0.1','内网IP','Edge 159','Windows >=10','0','退出成功','2026-12-19 02:28:26'),(114,'admin','127.0.0.1','内网IP','Edge 159','Windows >=10','0','登录成功','2026-12-19 02:28:28'),(115,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 02:33:15'),(116,'admin','127.0.0.1','内网IP','Chrome 159','Windows10','0','登录成功','2026-12-19 03:35:30'),(117,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 03:53:05'),(118,'admin','127.0.0.1','内网IP','Edge 159','Windows >=10','0','登录成功','2026-12-19 03:55:14'),(119,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 05:22:38'),(120,'admin','127.0.0.1','内网IP','Edge 159','Windows >=10','0','登录成功','2026-12-19 05:34:49'),(121,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 05:39:47'),(122,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 06:00:49'),(123,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:05:41'),(124,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:06:07'),(125,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:09:05'),(126,'ry','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:09:05'),(127,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:09:09'),(128,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:10:47'),(129,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:10:51'),(130,'admin','127.0.0.1','内网IP','Hacker','Hacker','0','登录成功','2026-12-19 07:10:58');
/*!40000 ALTER TABLE `sys_logininfor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `path` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由名称',
  `is_frame` int DEFAULT '1' COMMENT '是否为外链（0是 1否）',
  `is_cache` int DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2014 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单权限表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` VALUES (1,'系统管理',0,1,'system',NULL,'','',1,0,'M','1','0','','system','admin','2026-12-19 01:53:22','',NULL,'系统管理目录'),(2,'系统监控',0,2,'monitor',NULL,'','',1,0,'M','1','0','','monitor','admin','2026-12-19 01:53:22','',NULL,'系统监控目录'),(3,'系统工具',0,3,'tool',NULL,'','',1,0,'M','1','0','','tool','admin','2026-12-19 01:53:22','',NULL,'系统工具目录'),(4,'若依官网',0,4,'http://ruoyi.vip',NULL,'','',0,0,'M','1','0','','guide','admin','2026-12-19 01:53:22','',NULL,'若依官网地址'),(100,'用户管理',1,1,'user','system/user/index','','',1,0,'C','0','0','system:user:list','user','admin','2026-12-19 01:53:22','',NULL,'用户管理菜单'),(101,'角色管理',1,2,'role','system/role/index','','',1,0,'C','0','0','system:role:list','peoples','admin','2026-12-19 01:53:22','',NULL,'角色管理菜单'),(102,'菜单管理',1,3,'menu','system/menu/index','','',1,0,'C','0','0','system:menu:list','tree-table','admin','2026-12-19 01:53:22','',NULL,'菜单管理菜单'),(103,'部门管理',1,4,'dept','system/dept/index','','',1,0,'C','0','0','system:dept:list','tree','admin','2026-12-19 01:53:22','',NULL,'部门管理菜单'),(104,'岗位管理',1,5,'post','system/post/index','','',1,0,'C','0','0','system:post:list','post','admin','2026-12-19 01:53:22','',NULL,'岗位管理菜单'),(105,'字典管理',1,6,'dict','system/dict/index','','',1,0,'C','0','0','system:dict:list','dict','admin','2026-12-19 01:53:22','',NULL,'字典管理菜单'),(106,'参数设置',1,7,'config','system/config/index','','',1,0,'C','0','0','system:config:list','edit','admin','2026-12-19 01:53:22','',NULL,'参数设置菜单'),(107,'通知公告',1,8,'notice','system/notice/index','','',1,0,'C','0','0','system:notice:list','message','admin','2026-12-19 01:53:22','',NULL,'通知公告菜单'),(108,'日志管理',1,9,'log','','','',1,0,'M','0','0','','log','admin','2026-12-19 01:53:22','',NULL,'日志管理菜单'),(109,'在线用户',2,1,'online','monitor/online/index','','',1,0,'C','0','0','monitor:online:list','online','admin','2026-12-19 01:53:22','',NULL,'在线用户菜单'),(110,'定时任务',2,2,'job','monitor/job/index','','',1,0,'C','0','0','monitor:job:list','job','admin','2026-12-19 01:53:22','',NULL,'定时任务菜单'),(111,'数据监控',2,3,'druid','monitor/druid/index','','',1,0,'C','0','0','monitor:druid:list','druid','admin','2026-12-19 01:53:22','',NULL,'数据监控菜单'),(112,'服务监控',2,4,'server','monitor/server/index','','',1,0,'C','0','0','monitor:server:list','server','admin','2026-12-19 01:53:22','',NULL,'服务监控菜单'),(113,'缓存监控',2,5,'cache','monitor/cache/index','','',1,0,'C','0','0','monitor:cache:list','redis','admin','2026-12-19 01:53:22','',NULL,'缓存监控菜单'),(114,'缓存列表',2,6,'cacheList','monitor/cache/list','','',1,0,'C','0','0','monitor:cache:list','redis-list','admin','2026-12-19 01:53:22','',NULL,'缓存列表菜单'),(115,'表单构建',3,1,'build','tool/build/index','','',1,0,'C','0','0','tool:build:list','build','admin','2026-12-19 01:53:22','',NULL,'表单构建菜单'),(116,'代码生成',3,2,'gen','tool/gen/index','','',1,0,'C','0','0','tool:gen:list','code','admin','2026-12-19 01:53:22','',NULL,'代码生成菜单'),(117,'系统接口',3,3,'swagger','tool/swagger/index','','',1,0,'C','0','0','tool:swagger:list','swagger','admin','2026-12-19 01:53:22','',NULL,'系统接口菜单'),(500,'操作日志',108,1,'operlog','monitor/operlog/index','','',1,0,'C','0','0','monitor:operlog:list','form','admin','2026-12-19 01:53:22','',NULL,'操作日志菜单'),(501,'登录日志',108,2,'logininfor','monitor/logininfor/index','','',1,0,'C','0','0','monitor:logininfor:list','logininfor','admin','2026-12-19 01:53:22','',NULL,'登录日志菜单'),(1000,'用户查询',100,1,'','','','',1,0,'F','0','0','system:user:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1001,'用户新增',100,2,'','','','',1,0,'F','0','0','system:user:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1002,'用户修改',100,3,'','','','',1,0,'F','0','0','system:user:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1003,'用户删除',100,4,'','','','',1,0,'F','0','0','system:user:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1004,'用户导出',100,5,'','','','',1,0,'F','0','0','system:user:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1005,'用户导入',100,6,'','','','',1,0,'F','0','0','system:user:import','#','admin','2026-12-19 01:53:22','',NULL,''),(1006,'重置密码',100,7,'','','','',1,0,'F','0','0','system:user:resetPwd','#','admin','2026-12-19 01:53:22','',NULL,''),(1007,'角色查询',101,1,'','','','',1,0,'F','0','0','system:role:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1008,'角色新增',101,2,'','','','',1,0,'F','0','0','system:role:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1009,'角色修改',101,3,'','','','',1,0,'F','0','0','system:role:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1010,'角色删除',101,4,'','','','',1,0,'F','0','0','system:role:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1011,'角色导出',101,5,'','','','',1,0,'F','0','0','system:role:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1012,'菜单查询',102,1,'','','','',1,0,'F','0','0','system:menu:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1013,'菜单新增',102,2,'','','','',1,0,'F','0','0','system:menu:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1014,'菜单修改',102,3,'','','','',1,0,'F','0','0','system:menu:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1015,'菜单删除',102,4,'','','','',1,0,'F','0','0','system:menu:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1016,'部门查询',103,1,'','','','',1,0,'F','0','0','system:dept:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1017,'部门新增',103,2,'','','','',1,0,'F','0','0','system:dept:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1018,'部门修改',103,3,'','','','',1,0,'F','0','0','system:dept:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1019,'部门删除',103,4,'','','','',1,0,'F','0','0','system:dept:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1020,'岗位查询',104,1,'','','','',1,0,'F','0','0','system:post:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1021,'岗位新增',104,2,'','','','',1,0,'F','0','0','system:post:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1022,'岗位修改',104,3,'','','','',1,0,'F','0','0','system:post:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1023,'岗位删除',104,4,'','','','',1,0,'F','0','0','system:post:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1024,'岗位导出',104,5,'','','','',1,0,'F','0','0','system:post:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1025,'字典查询',105,1,'#','','','',1,0,'F','0','0','system:dict:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1026,'字典新增',105,2,'#','','','',1,0,'F','0','0','system:dict:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1027,'字典修改',105,3,'#','','','',1,0,'F','0','0','system:dict:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1028,'字典删除',105,4,'#','','','',1,0,'F','0','0','system:dict:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1029,'字典导出',105,5,'#','','','',1,0,'F','0','0','system:dict:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1030,'参数查询',106,1,'#','','','',1,0,'F','0','0','system:config:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1031,'参数新增',106,2,'#','','','',1,0,'F','0','0','system:config:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1032,'参数修改',106,3,'#','','','',1,0,'F','0','0','system:config:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1033,'参数删除',106,4,'#','','','',1,0,'F','0','0','system:config:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1034,'参数导出',106,5,'#','','','',1,0,'F','0','0','system:config:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1035,'公告查询',107,1,'#','','','',1,0,'F','0','0','system:notice:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1036,'公告新增',107,2,'#','','','',1,0,'F','0','0','system:notice:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1037,'公告修改',107,3,'#','','','',1,0,'F','0','0','system:notice:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1038,'公告删除',107,4,'#','','','',1,0,'F','0','0','system:notice:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1039,'操作查询',500,1,'#','','','',1,0,'F','0','0','monitor:operlog:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1040,'操作删除',500,2,'#','','','',1,0,'F','0','0','monitor:operlog:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1041,'日志导出',500,3,'#','','','',1,0,'F','0','0','monitor:operlog:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1042,'登录查询',501,1,'#','','','',1,0,'F','0','0','monitor:logininfor:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1043,'登录删除',501,2,'#','','','',1,0,'F','0','0','monitor:logininfor:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1044,'日志导出',501,3,'#','','','',1,0,'F','0','0','monitor:logininfor:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1045,'账户解锁',501,4,'#','','','',1,0,'F','0','0','monitor:logininfor:unlock','#','admin','2026-12-19 01:53:22','',NULL,''),(1046,'在线查询',109,1,'#','','','',1,0,'F','0','0','monitor:online:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1047,'批量强退',109,2,'#','','','',1,0,'F','0','0','monitor:online:batchLogout','#','admin','2026-12-19 01:53:22','',NULL,''),(1048,'单条强退',109,3,'#','','','',1,0,'F','0','0','monitor:online:forceLogout','#','admin','2026-12-19 01:53:22','',NULL,''),(1049,'任务查询',110,1,'#','','','',1,0,'F','0','0','monitor:job:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1050,'任务新增',110,2,'#','','','',1,0,'F','0','0','monitor:job:add','#','admin','2026-12-19 01:53:22','',NULL,''),(1051,'任务修改',110,3,'#','','','',1,0,'F','0','0','monitor:job:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1052,'任务删除',110,4,'#','','','',1,0,'F','0','0','monitor:job:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1053,'状态修改',110,5,'#','','','',1,0,'F','0','0','monitor:job:changeStatus','#','admin','2026-12-19 01:53:22','',NULL,''),(1054,'任务导出',110,6,'#','','','',1,0,'F','0','0','monitor:job:export','#','admin','2026-12-19 01:53:22','',NULL,''),(1055,'生成查询',116,1,'#','','','',1,0,'F','0','0','tool:gen:query','#','admin','2026-12-19 01:53:22','',NULL,''),(1056,'生成修改',116,2,'#','','','',1,0,'F','0','0','tool:gen:edit','#','admin','2026-12-19 01:53:22','',NULL,''),(1057,'生成删除',116,3,'#','','','',1,0,'F','0','0','tool:gen:remove','#','admin','2026-12-19 01:53:22','',NULL,''),(1058,'导入代码',116,4,'#','','','',1,0,'F','0','0','tool:gen:import','#','admin','2026-12-19 01:53:22','',NULL,''),(1059,'预览代码',116,5,'#','','','',1,0,'F','0','0','tool:gen:preview','#','admin','2026-12-19 01:53:22','',NULL,''),(1060,'生成代码',116,6,'#','','','',1,0,'F','0','0','tool:gen:code','#','admin','2026-12-19 01:53:22','',NULL,''),(2000,'饮食记录',0,5,'foodrecord',NULL,'','FoodRecord',1,0,'M','0','0','','date','admin','2026-12-19 01:53:23','',NULL,'饮食记录目录'),(2001,'仪表盘',2000,1,'dashboard','foodrecord/DashboardView','','FoodDashboard',1,0,'C','0','0','foodrecord:dashboard:list','dashboard','admin','2026-12-19 01:53:23','',NULL,'饮食记录仪表盘'),(2002,'饮食列表',2000,2,'foods','foodrecord/FoodListView','','FoodList',1,0,'C','0','0','foodrecord:food:list','list','admin','2026-12-19 01:53:23','',NULL,'饮食列表菜单'),(2003,'饮食记录',2000,3,'records','foodrecord/RecordListView','','RecordList',1,0,'C','0','0','foodrecord:record:list','date','admin','2026-12-19 01:53:23','',NULL,'饮食记录菜单'),(2004,'新增饮食',2000,4,'foods/new','foodrecord/FoodFormView','','FoodCreate',1,0,'C','1','0','foodrecord:food:add','#','admin','2026-12-19 01:53:23','',NULL,'新增饮食'),(2005,'修改饮食',2000,5,'foods/:id/edit','foodrecord/FoodFormView','','FoodEdit',1,0,'C','1','0','foodrecord:food:edit','#','admin','2026-12-19 01:53:23','',NULL,'修改饮食'),(2006,'饮食详情',2000,6,'foods/:id','foodrecord/FoodDetailView','','FoodDetail',1,0,'C','1','0','foodrecord:food:query','#','admin','2026-12-19 01:53:23','',NULL,'饮食详情'),(2007,'新增饮食记录',2000,7,'records/new','foodrecord/RecordFormView','','RecordCreate',1,0,'C','1','0','foodrecord:record:add','#','admin','2026-12-19 01:53:23','',NULL,'新增饮食记录'),(2008,'修改饮食记录',2000,8,'records/:id/edit','foodrecord/RecordFormView','','RecordEdit',1,0,'C','1','0','foodrecord:record:edit','#','admin','2026-12-19 01:53:23','',NULL,'修改饮食记录'),(2009,'饮食记录详情',2000,9,'records/:id','foodrecord/RecordDetailView','','RecordDetail',1,0,'C','1','0','foodrecord:record:query','#','admin','2026-12-19 01:53:23','',NULL,'饮食记录详情'),(2010,'快速记录',2000,4,'records/quick','foodrecord/RecordQuickView','','RecordQuick',1,0,'C','0','0','foodrecord:record:add','time','admin','2026-12-19 01:53:23','',NULL,'快速记录'),(2011,'饮食回顾',2000,5,'review','foodrecord/ReviewView','','FoodReview',1,0,'C','0','0','foodrecord:record:list','date-range','admin','2026-12-19 03:52:19','',NULL,'饮食回顾菜单'),(2012,'饮食回顾详情',2000,6,'review/:date','foodrecord/ReviewDayView','','FoodReviewDay',1,0,'C','1','0','foodrecord:record:list','#','admin','2026-12-19 05:39:10','',NULL,'饮食回顾当日详情'),(2013,'个人中心',2000,7,'profile','system/user/profile/index','','FoodProfile',1,0,'C','1','0','','user','admin','2026-12-19 07:06:03','',NULL,'个人中心（资料与修改密码）');
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_notice`
--

DROP TABLE IF EXISTS `sys_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice` (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob COMMENT '公告内容',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='通知公告表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_notice`
--

LOCK TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;
INSERT INTO `sys_notice` VALUES (1,'温馨提醒：2018-07-01 若依新版本发布啦','2',_binary '新版本内容','0','admin','2026-12-19 01:53:22','',NULL,'管理员'),(2,'维护通知：2018-07-01 若依系统凌晨维护','1',_binary '维护内容','0','admin','2026-12-19 01:53:22','',NULL,'管理员'),(3,'若依开源框架介绍','1',_binary '<p><span style=\"color: rgb(230, 0, 0);\">项目介绍</span></p><p><font color=\"#333333\">RuoYi开源项目是为企业用户定制的后台脚手架框架，为企业打造的一站式解决方案，降低企业开发成本，提升开发效率。主要包括用户管理、角色管理、部门管理、菜单管理、参数管理、字典管理、</font><span style=\"color: rgb(51, 51, 51);\">岗位管理</span><span style=\"color: rgb(51, 51, 51);\">、定时任务</span><span style=\"color: rgb(51, 51, 51);\">、</span><span style=\"color: rgb(51, 51, 51);\">服务监控、登录日志、操作日志、代码生成等功能。其中，还支持多数据源、数据权限、国际化、Redis缓存、Docker部署、滑动验证码、第三方认证登录、分布式事务、</span><font color=\"#333333\">分布式文件存储</font><span style=\"color: rgb(51, 51, 51);\">、分库分表处理等技术特点。</span></p><p><img src=\"https://foruda.gitee.com/images/1773931848342439032/a4d22313_1815095.png\" style=\"width: 64px;\"><br></p><p><span style=\"color: rgb(230, 0, 0);\">官网及演示</span></p><p><span style=\"color: rgb(51, 51, 51);\">若依官网地址：&nbsp;</span><a href=\"http://ruoyi.vip\" target=\"_blank\">http://ruoyi.vip</a><a href=\"http://ruoyi.vip\" target=\"_blank\"></a></p><p><span style=\"color: rgb(51, 51, 51);\">若依文档地址：&nbsp;</span><a href=\"http://doc.ruoyi.vip\" target=\"_blank\">http://doc.ruoyi.vip</a><br></p><p><span style=\"color: rgb(51, 51, 51);\">演示地址【不分离版】：&nbsp;</span><a href=\"http://demo.ruoyi.vip\" target=\"_blank\">http://demo.ruoyi.vip</a></p><p><span style=\"color: rgb(51, 51, 51);\">演示地址【分离版本】：&nbsp;</span><a href=\"http://vue.ruoyi.vip\" target=\"_blank\">http://vue.ruoyi.vip</a></p><p><span style=\"color: rgb(51, 51, 51);\">演示地址【微服务版】：&nbsp;</span><a href=\"http://cloud.ruoyi.vip\" target=\"_blank\">http://cloud.ruoyi.vip</a></p><p><span style=\"color: rgb(51, 51, 51);\">演示地址【移动端版】：&nbsp;</span><a href=\"http://h5.ruoyi.vip\" target=\"_blank\">http://h5.ruoyi.vip</a></p><p><br style=\"color: rgb(48, 49, 51); font-family: &quot;Helvetica Neue&quot;, Helvetica, Arial, sans-serif; font-size: 12px;\"></p>','0','admin','2026-12-19 01:53:22','',NULL,'管理员');
/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_notice_read`
--

DROP TABLE IF EXISTS `sys_notice_read`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice_read` (
  `read_id` bigint NOT NULL AUTO_INCREMENT COMMENT '已读主键',
  `notice_id` int NOT NULL COMMENT '公告id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `read_time` datetime NOT NULL COMMENT '阅读时间',
  PRIMARY KEY (`read_id`),
  UNIQUE KEY `uk_user_notice` (`user_id`,`notice_id`) COMMENT '同一用户同一公告只记录一次'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='公告已读记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_notice_read`
--

LOCK TABLES `sys_notice_read` WRITE;
/*!40000 ALTER TABLE `sys_notice_read` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_notice_read` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_oper_log`
--

DROP TABLE IF EXISTS `sys_oper_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_oper_log` (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '模块标题',
  `business_type` int DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求方式',
  `operator_type` int DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '返回参数',
  `status` int DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint DEFAULT '0' COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`),
  KEY `idx_sys_oper_log_bt` (`business_type`),
  KEY `idx_sys_oper_log_s` (`status`),
  KEY `idx_sys_oper_log_ot` (`oper_time`)
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='操作日志记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_oper_log`
--

LOCK TABLES `sys_oper_log` WRITE;
/*!40000 ALTER TABLE `sys_oper_log` DISABLE KEYS */;
INSERT INTO `sys_oper_log` VALUES (100,'饮食信息',1,'com.ruoyi.foodrecord.controller.FoodController.add()','POST',1,'admin','研发部门','/foodrecord/food','127.0.0.1','内网IP','{\"carbs\":30.2,\"fat\":8.1,\"id\":1,\"name\":\"测试餐\",\"price\":18.5,\"protein\":12.3,\"type\":\"takeout\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"carbs\":30.2,\"fat\":8.1,\"id\":1,\"name\":\"测试餐\",\"price\":18.5,\"protein\":12.3,\"type\":\"takeout\"}}',0,NULL,'2026-12-19 02:16:45',55),(101,'饮食信息',2,'com.ruoyi.foodrecord.controller.FoodController.edit()','PUT',1,'admin','研发部门','/foodrecord/food/1','127.0.0.1','内网IP','1 {\"carbs\":31,\"fat\":8,\"id\":1,\"name\":\"测试餐改\",\"price\":20,\"protein\":13,\"type\":\"cooking\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"carbs\":31,\"fat\":8,\"id\":1,\"name\":\"测试餐改\",\"price\":20,\"protein\":13,\"type\":\"cooking\"}}',0,NULL,'2026-12-19 02:16:45',13),(102,'饮食记录',1,'com.ruoyi.foodrecord.controller.FoodRecordController.add()','POST',1,'admin','研发部门','/foodrecord/record','127.0.0.1','内网IP','{\"amount\":20,\"date\":\"2026-12-19\",\"foodId\":1,\"foodName\":\"测试餐改\",\"period\":\"lunch\"} ',NULL,1,'\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\n### The error may exist in URL [jar:nested:/home/user/RuoYi-Vue/ruoyi-admin/target/ruoyi-admin.jar/!BOOT-INF/classes/!/mapper/foodrecord/FoodRecordMapper.xml]\n### The error may involve com.ruoyi.foodrecord.mapper.FoodRecordMapper.insertRecord-Inline\n### The error occurred while setting parameters\n### SQL: insert into foodrecord_record (user_id, food_id, food_name, amount, record_date, meal_period, create_by)         values (?, ?, ?, ?, ?, ?, ?)\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\n; Column \'user_id\' cannot be null','2026-12-19 02:16:46',183),(103,'饮食信息',1,'com.ruoyi.foodrecord.controller.FoodController.add()','POST',1,'admin','研发部门','/foodrecord/food','127.0.0.1','内网IP','{\"carbs\":30.2,\"fat\":8.1,\"id\":1,\"name\":\"测试餐\",\"price\":18.5,\"protein\":12.3,\"type\":\"takeout\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"carbs\":30.2,\"fat\":8.1,\"id\":1,\"name\":\"测试餐\",\"price\":18.5,\"protein\":12.3,\"type\":\"takeout\"}}',0,NULL,'2026-12-19 02:17:26',42),(104,'饮食信息',2,'com.ruoyi.foodrecord.controller.FoodController.edit()','PUT',1,'admin','研发部门','/foodrecord/food/1','127.0.0.1','内网IP','1 {\"carbs\":31,\"fat\":8,\"id\":1,\"name\":\"测试餐改\",\"price\":20,\"protein\":13,\"type\":\"cooking\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"carbs\":31,\"fat\":8,\"id\":1,\"name\":\"测试餐改\",\"price\":20,\"protein\":13,\"type\":\"cooking\"}}',0,NULL,'2026-12-19 02:17:26',12),(105,'饮食记录',1,'com.ruoyi.foodrecord.controller.FoodRecordController.add()','POST',1,'admin','研发部门','/foodrecord/record','127.0.0.1','内网IP','{\"amount\":20,\"date\":\"2026-12-19\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":1,\"period\":\"lunch\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amount\":20,\"date\":\"2026-12-19\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":1,\"period\":\"lunch\"}}',0,NULL,'2026-12-19 02:17:26',32),(106,'饮食记录',1,'com.ruoyi.foodrecord.controller.FoodRecordController.addBatch()','POST',1,'admin','研发部门','/foodrecord/record/batch','127.0.0.1','内网IP','[{\"amount\":5,\"date\":\"2026-12-18\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":2,\"period\":\"dinner\"},{\"amount\":6,\"date\":\"2026-12-19\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":3,\"period\":\"breakfast\"}] ','{\"msg\":\"操作成功\",\"code\":200,\"data\":[{\"amount\":5,\"date\":\"2026-12-18\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":2,\"period\":\"dinner\"},{\"amount\":6,\"date\":\"2026-12-19\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":3,\"period\":\"breakfast\"}]}',0,NULL,'2026-12-19 02:17:26',21),(107,'饮食记录',2,'com.ruoyi.foodrecord.controller.FoodRecordController.edit()','PUT',1,'admin','研发部门','/foodrecord/record/1','127.0.0.1','内网IP','1 {\"amount\":22,\"date\":\"2026-12-19\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":1,\"period\":\"lateNight\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amount\":22,\"date\":\"2026-12-19\",\"foodId\":1,\"foodName\":\"测试餐改\",\"id\":1,\"period\":\"lateNight\"}}',0,NULL,'2026-12-19 02:17:26',15),(108,'饮食信息',1,'com.ruoyi.foodrecord.controller.FoodController.add()','POST',1,'admin','研发部门','/foodrecord/food','127.0.0.1','内网IP','{\"carbs\":1,\"fat\":1,\"id\":1,\"name\":\"1\",\"price\":1,\"protein\":1,\"type\":\"takeout\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"carbs\":1,\"fat\":1,\"id\":1,\"name\":\"1\",\"price\":1,\"protein\":1,\"type\":\"takeout\"}}',0,NULL,'2026-12-19 02:36:26',36),(109,'饮食记录',1,'com.ruoyi.foodrecord.controller.FoodRecordController.addBatch()','POST',1,'admin','研发部门','/foodrecord/record/batch','127.0.0.1','内网IP','[{\"amount\":1,\"date\":\"2026-11-01\",\"foodId\":1,\"foodName\":\"1\",\"id\":1,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-02\",\"foodId\":1,\"foodName\":\"1\",\"id\":2,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-03\",\"foodId\":1,\"foodName\":\"1\",\"id\":3,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-04\",\"foodId\":1,\"foodName\":\"1\",\"id\":4,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-05\",\"foodId\":1,\"foodName\":\"1\",\"id\":5,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-06\",\"foodId\":1,\"foodName\":\"1\",\"id\":6,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-07\",\"foodId\":1,\"foodName\":\"1\",\"id\":7,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-08\",\"foodId\":1,\"foodName\":\"1\",\"id\":8,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-09\",\"foodId\":1,\"foodName\":\"1\",\"id\":9,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-10\",\"foodId\":1,\"foodName\":\"1\",\"id\":10,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-11\",\"foodId\":1,\"foodName\":\"1\",\"id\":11,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-12\",\"foodId\":1,\"foodName\":\"1\",\"id\":12,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-13\",\"foodId\":1,\"foodName\":\"1\",\"id\":13,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-14\",\"foodId\":1,\"foodName\":\"1\",\"id\":14,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-15\",\"foodId\":1,\"foodName\":\"1\",\"id\":15,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-16\",\"foodId\":1,\"foodName\":\"1\",\"id\":16,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-17\",\"foodId\":1,\"foodName\":\"1\",\"id\":17,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-18\",\"foodId\":1,\"foodName\":\"1\",\"id\":18,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-19\",\"foodId\":1,\"foodName\":\"1\",\"id\":19,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-20\",\"foodId\":1,\"foodName\":\"1\",\"id\":20,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-21\",\"foodId\":1,\"foodName\":\"1\",\"id\":21,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-22\",\"foodId\":1,\"foodName\":\"1\",\"id\":22,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-23\",\"foodId\":1,\"foodName\":\"1\",\"id\":23,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-24\",\"foodId\":1,\"foodName\":\"1\",\"id\":24,\"period\":\"','{\"msg\":\"操作成功\",\"code\":200,\"data\":[{\"amount\":1,\"date\":\"2026-11-01\",\"foodId\":1,\"foodName\":\"1\",\"id\":1,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-02\",\"foodId\":1,\"foodName\":\"1\",\"id\":2,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-03\",\"foodId\":1,\"foodName\":\"1\",\"id\":3,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-04\",\"foodId\":1,\"foodName\":\"1\",\"id\":4,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-05\",\"foodId\":1,\"foodName\":\"1\",\"id\":5,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-06\",\"foodId\":1,\"foodName\":\"1\",\"id\":6,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-07\",\"foodId\":1,\"foodName\":\"1\",\"id\":7,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-08\",\"foodId\":1,\"foodName\":\"1\",\"id\":8,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-09\",\"foodId\":1,\"foodName\":\"1\",\"id\":9,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-10\",\"foodId\":1,\"foodName\":\"1\",\"id\":10,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-11\",\"foodId\":1,\"foodName\":\"1\",\"id\":11,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-12\",\"foodId\":1,\"foodName\":\"1\",\"id\":12,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-13\",\"foodId\":1,\"foodName\":\"1\",\"id\":13,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-14\",\"foodId\":1,\"foodName\":\"1\",\"id\":14,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-15\",\"foodId\":1,\"foodName\":\"1\",\"id\":15,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-16\",\"foodId\":1,\"foodName\":\"1\",\"id\":16,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-17\",\"foodId\":1,\"foodName\":\"1\",\"id\":17,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-18\",\"foodId\":1,\"foodName\":\"1\",\"id\":18,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-19\",\"foodId\":1,\"foodName\":\"1\",\"id\":19,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-20\",\"foodId\":1,\"foodName\":\"1\",\"id\":20,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-21\",\"foodId\":1,\"foodName\":\"1\",\"id\":21,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-22\",\"foodId\":1,\"foodName\":\"1\",\"id\":22,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-23\",\"foodId\":1,\"foodName\":\"1\",\"id\":23,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-11-24\",\"foodId\":1,\"',0,NULL,'2026-12-19 03:55:38',239),(110,'饮食记录',1,'com.ruoyi.foodrecord.controller.FoodRecordController.addBatch()','POST',1,'admin','研发部门','/foodrecord/record/batch','127.0.0.1','内网IP','[{\"amount\":1,\"date\":\"2026-12-01\",\"foodId\":1,\"foodName\":\"1\",\"id\":31,\"period\":\"breakfast\"},{\"amount\":1,\"date\":\"2026-12-02\",\"foodId\":1,\"foodName\":\"1\",\"id\":32,\"period\":\"breakfast\"},{\"amount\":1,\"date\":\"2026-12-03\",\"foodId\":1,\"foodName\":\"1\",\"id\":33,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-04\",\"foodId\":1,\"foodName\":\"1\",\"id\":34,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-05\",\"foodId\":1,\"foodName\":\"1\",\"id\":35,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-06\",\"foodId\":1,\"foodName\":\"1\",\"id\":36,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-06\",\"foodId\":1,\"foodName\":\"1\",\"id\":37,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-07\",\"foodId\":1,\"foodName\":\"1\",\"id\":38,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-08\",\"foodId\":1,\"foodName\":\"1\",\"id\":39,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-09\",\"foodId\":1,\"foodName\":\"1\",\"id\":40,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-09\",\"foodId\":1,\"foodName\":\"1\",\"id\":41,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-10\",\"foodId\":1,\"foodName\":\"1\",\"id\":42,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-11\",\"foodId\":1,\"foodName\":\"1\",\"id\":43,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-12\",\"foodId\":1,\"foodName\":\"1\",\"id\":44,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-12\",\"foodId\":1,\"foodName\":\"1\",\"id\":45,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-13\",\"foodId\":1,\"foodName\":\"1\",\"id\":46,\"period\":\"dinner\"}] ','{\"msg\":\"操作成功\",\"code\":200,\"data\":[{\"amount\":1,\"date\":\"2026-12-01\",\"foodId\":1,\"foodName\":\"1\",\"id\":31,\"period\":\"breakfast\"},{\"amount\":1,\"date\":\"2026-12-02\",\"foodId\":1,\"foodName\":\"1\",\"id\":32,\"period\":\"breakfast\"},{\"amount\":1,\"date\":\"2026-12-03\",\"foodId\":1,\"foodName\":\"1\",\"id\":33,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-04\",\"foodId\":1,\"foodName\":\"1\",\"id\":34,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-05\",\"foodId\":1,\"foodName\":\"1\",\"id\":35,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-06\",\"foodId\":1,\"foodName\":\"1\",\"id\":36,\"period\":\"lunch\"},{\"amount\":1,\"date\":\"2026-12-06\",\"foodId\":1,\"foodName\":\"1\",\"id\":37,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-07\",\"foodId\":1,\"foodName\":\"1\",\"id\":38,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-08\",\"foodId\":1,\"foodName\":\"1\",\"id\":39,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-09\",\"foodId\":1,\"foodName\":\"1\",\"id\":40,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-09\",\"foodId\":1,\"foodName\":\"1\",\"id\":41,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-10\",\"foodId\":1,\"foodName\":\"1\",\"id\":42,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-11\",\"foodId\":1,\"foodName\":\"1\",\"id\":43,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-12\",\"foodId\":1,\"foodName\":\"1\",\"id\":44,\"period\":\"lateNight\"},{\"amount\":1,\"date\":\"2026-12-12\",\"foodId\":1,\"foodName\":\"1\",\"id\":45,\"period\":\"dinner\"},{\"amount\":1,\"date\":\"2026-12-13\",\"foodId\":1,\"foodName\":\"1\",\"id\":46,\"period\":\"dinner\"}]}',0,NULL,'2026-12-19 04:20:23',155),(111,'饮食信息',1,'com.ruoyi.foodrecord.controller.FoodController.add()','POST',1,'admin','研发部门','/foodrecord/food','127.0.0.1','内网IP','{\"carbs\":5,\"fat\":5,\"id\":2,\"name\":\"5\",\"price\":5,\"protein\":5,\"type\":\"cooking\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"carbs\":5,\"fat\":5,\"id\":2,\"name\":\"5\",\"price\":5,\"protein\":5,\"type\":\"cooking\"}}',0,NULL,'2026-12-19 04:21:23',40),(112,'饮食记录',1,'com.ruoyi.foodrecord.controller.FoodRecordController.addBatch()','POST',1,'admin','研发部门','/foodrecord/record/batch','127.0.0.1','内网IP','[{\"amount\":5,\"date\":\"2026-09-03\",\"foodId\":2,\"foodName\":\"5\",\"id\":47,\"period\":\"lateNight\"},{\"amount\":5,\"date\":\"2026-09-04\",\"foodId\":2,\"foodName\":\"5\",\"id\":48,\"period\":\"lateNight\"},{\"amount\":5,\"date\":\"2026-09-05\",\"foodId\":2,\"foodName\":\"5\",\"id\":49,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-06\",\"foodId\":2,\"foodName\":\"5\",\"id\":50,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-07\",\"foodId\":2,\"foodName\":\"5\",\"id\":51,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-08\",\"foodId\":2,\"foodName\":\"5\",\"id\":52,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-09\",\"foodId\":2,\"foodName\":\"5\",\"id\":53,\"period\":\"lunch\"},{\"amount\":5,\"date\":\"2026-09-10\",\"foodId\":2,\"foodName\":\"5\",\"id\":54,\"period\":\"lunch\"}] ','{\"msg\":\"操作成功\",\"code\":200,\"data\":[{\"amount\":5,\"date\":\"2026-09-03\",\"foodId\":2,\"foodName\":\"5\",\"id\":47,\"period\":\"lateNight\"},{\"amount\":5,\"date\":\"2026-09-04\",\"foodId\":2,\"foodName\":\"5\",\"id\":48,\"period\":\"lateNight\"},{\"amount\":5,\"date\":\"2026-09-05\",\"foodId\":2,\"foodName\":\"5\",\"id\":49,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-06\",\"foodId\":2,\"foodName\":\"5\",\"id\":50,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-07\",\"foodId\":2,\"foodName\":\"5\",\"id\":51,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-08\",\"foodId\":2,\"foodName\":\"5\",\"id\":52,\"period\":\"dinner\"},{\"amount\":5,\"date\":\"2026-09-09\",\"foodId\":2,\"foodName\":\"5\",\"id\":53,\"period\":\"lunch\"},{\"amount\":5,\"date\":\"2026-09-10\",\"foodId\":2,\"foodName\":\"5\",\"id\":54,\"period\":\"lunch\"}]}',0,NULL,'2026-12-19 04:21:23',53),(113,'饮食信息',2,'com.ruoyi.foodrecord.controller.FoodController.edit()','PUT',1,'admin','研发部门','/foodrecord/food/2','127.0.0.1','内网IP','2 {\"calories\":85.0,\"carbs\":5,\"fat\":5,\"id\":2,\"name\":\"5\",\"price\":5,\"protein\":5,\"type\":\"cooking\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"calories\":85.0,\"carbs\":5,\"fat\":5,\"id\":2,\"name\":\"5\",\"price\":5,\"protein\":5,\"type\":\"cooking\"}}',0,NULL,'2026-12-19 06:00:49',62),(114,'饮食信息',2,'com.ruoyi.foodrecord.controller.FoodController.edit()','PUT',1,'admin','研发部门','/foodrecord/food/2','127.0.0.1','内网IP','2 {\"calories\":85.0,\"carbs\":5,\"fat\":5,\"id\":2,\"name\":\"5\",\"price\":5,\"protein\":5,\"type\":\"cooking\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"calories\":85.0,\"carbs\":5,\"fat\":5,\"id\":2,\"name\":\"5\",\"price\":5,\"protein\":5,\"type\":\"cooking\"}}',0,NULL,'2026-12-19 06:02:46',14),(115,'饮食信息',2,'com.ruoyi.foodrecord.controller.FoodController.edit()','PUT',1,'admin','研发部门','/foodrecord/food/1','127.0.0.1','内网IP','1 {\"calories\":17.0,\"carbs\":1,\"fat\":1,\"id\":1,\"name\":\"1\",\"price\":1,\"protein\":1,\"type\":\"takeout\"} ','{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"calories\":17.0,\"carbs\":1,\"fat\":1,\"id\":1,\"name\":\"1\",\"price\":1,\"protein\":1,\"type\":\"takeout\"}}',0,NULL,'2026-12-19 06:02:53',17);
/*!40000 ALTER TABLE `sys_oper_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_post`
--

DROP TABLE IF EXISTS `sys_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='岗位信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_post`
--

LOCK TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;
INSERT INTO `sys_post` VALUES (1,'ceo','董事长',1,'0','admin','2026-12-19 01:53:22','',NULL,''),(2,'se','项目经理',2,'0','admin','2026-12-19 01:53:22','',NULL,''),(3,'hr','人力资源',3,'0','admin','2026-12-19 01:53:22','',NULL,''),(4,'user','普通员工',4,'0','admin','2026-12-19 01:53:22','',NULL,'');
/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role`
--

DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限 5：仅本人数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role`
--

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role` VALUES (1,'超级管理员','admin',1,'1',1,1,'0','0','admin','2026-12-19 01:53:22','',NULL,'超级管理员'),(2,'普通角色','common',2,'2',1,1,'0','0','admin','2026-12-19 01:53:22','',NULL,'普通角色');
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_dept`
--

DROP TABLE IF EXISTS `sys_role_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和部门关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_dept`
--

LOCK TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;
INSERT INTO `sys_role_dept` VALUES (2,100),(2,101),(2,105);
/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_menu`
--

DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和菜单关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_menu`
--

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu` VALUES (2,1),(2,2),(2,3),(2,4),(2,100),(2,101),(2,102),(2,103),(2,104),(2,105),(2,106),(2,107),(2,108),(2,109),(2,110),(2,111),(2,112),(2,113),(2,114),(2,115),(2,116),(2,117),(2,500),(2,501),(2,1000),(2,1001),(2,1002),(2,1003),(2,1004),(2,1005),(2,1006),(2,1007),(2,1008),(2,1009),(2,1010),(2,1011),(2,1012),(2,1013),(2,1014),(2,1015),(2,1016),(2,1017),(2,1018),(2,1019),(2,1020),(2,1021),(2,1022),(2,1023),(2,1024),(2,1025),(2,1026),(2,1027),(2,1028),(2,1029),(2,1030),(2,1031),(2,1032),(2,1033),(2,1034),(2,1035),(2,1036),(2,1037),(2,1038),(2,1039),(2,1040),(2,1041),(2,1042),(2,1043),(2,1044),(2,1045),(2,1046),(2,1047),(2,1048),(2,1049),(2,1050),(2,1051),(2,1052),(2,1053),(2,1054),(2,1055),(2,1056),(2,1057),(2,1058),(2,1059),(2,1060),(2,2000),(2,2001),(2,2002),(2,2003),(2,2004),(2,2005),(2,2006),(2,2007),(2,2008),(2,2009),(2,2010),(2,2011),(2,2012),(2,2013);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) COLLATE utf8mb4_general_ci DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '密码',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,103,'admin','若依','00','ry@163.com','15888888888','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-12-19 15:10:58','2026-12-19 01:53:22','admin','2026-12-19 01:53:22','',NULL,'管理员'),(2,105,'ry','若依','00','ry@qq.com','15666666666','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-12-19 15:09:05','2026-12-19 01:53:22','admin','2026-12-19 01:53:22','',NULL,'测试员');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_post`
--

DROP TABLE IF EXISTS `sys_user_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户与岗位关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_post`
--

LOCK TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;
INSERT INTO `sys_user_post` VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_role`
--

DROP TABLE IF EXISTS `sys_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户和角色关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_role`
--

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;
INSERT INTO `sys_user_role` VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-19 17:39:35
