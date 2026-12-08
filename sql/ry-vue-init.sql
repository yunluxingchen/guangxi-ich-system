-- ============================================================
-- 广西非物质文化遗产资源管理系统 - 数据库初始化脚本
-- 数据库：ry-vue（与 application-druid.yml 中的默认库名一致）
-- 环境：MySQL 8.0+，字符集 utf8mb4
-- 用法：mysql -uroot -p < sql/ry-vue-init.sql
-- 说明：包含完整的表结构、菜单/角色权限与演示数据；
--       演示用的图片、音视频文件体积较大，未包含在仓库中。
-- ============================================================

CREATE DATABASE IF NOT EXISTS `ry-vue` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ry-vue`;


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
DROP TABLE IF EXISTS `gen_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???????',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????????',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '?????',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'crud' COMMENT '??????crud???? tree?????',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???????element-ui?? element-plus???',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '?????',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '?????',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '?????',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '?????',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??????',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '???????0zip??? 1??????',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '/' COMMENT '??????????????',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??????',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='???????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `gen_table_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??',
  `table_id` bigint DEFAULT NULL COMMENT '?????',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA??',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA???',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '?????1??',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '?????1??',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '?????1??',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????????1??',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???????1??',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???????1??',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???????1??',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'EQ' COMMENT '?????????????????????',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??????????????????????????????',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `sort` int DEFAULT NULL COMMENT '??',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;
/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_activity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_activity` (
  `activity_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `activity_no` varchar(50) NOT NULL COMMENT '????',
  `activity_name` varchar(200) NOT NULL COMMENT '????',
  `activity_type` varchar(50) DEFAULT NULL COMMENT '????',
  `activity_desc` text COMMENT '????',
  `cover_image` varchar(500) DEFAULT NULL COMMENT '????',
  `start_time` datetime NOT NULL COMMENT '????',
  `end_time` datetime NOT NULL COMMENT '????',
  `registration_start` datetime DEFAULT NULL COMMENT '??????',
  `registration_end` datetime DEFAULT NULL COMMENT '??????',
  `location` varchar(300) NOT NULL COMMENT '????',
  `region_code` varchar(20) DEFAULT NULL COMMENT '??????',
  `region_name` varchar(100) DEFAULT NULL COMMENT '??????',
  `max_participants` int DEFAULT '0' COMMENT '????',
  `current_participants` int DEFAULT '0' COMMENT '??????',
  `contact_name` varchar(100) DEFAULT NULL COMMENT '???',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '????',
  `organizer` varchar(200) DEFAULT NULL COMMENT '????',
  `co_organizer` varchar(200) DEFAULT NULL COMMENT '????',
  `current_status` varchar(20) DEFAULT '0' COMMENT '????',
  `is_public` tinyint(1) DEFAULT '1' COMMENT '????',
  `view_count` int DEFAULT '0' COMMENT '????',
  `create_by` varchar(64) DEFAULT NULL COMMENT '???ID',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) DEFAULT NULL COMMENT '???ID',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `status` char(1) DEFAULT '0' COMMENT '??',
  `del_flag` char(1) DEFAULT '0' COMMENT '????',
  `remark` varchar(500) DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`activity_id`),
  UNIQUE KEY `idx_activity_no` (`activity_no`),
  KEY `idx_region` (`region_code`),
  KEY `idx_status` (`current_status`),
  KEY `idx_time` (`start_time`,`end_time`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='???';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_activity` WRITE;
/*!40000 ALTER TABLE `ich_activity` DISABLE KEYS */;
INSERT INTO `ich_activity` VALUES (1,'ACT20240001','2024年广西壮族三月三非遗展演活动','1','壮族三月三是广西最重要的民族传统节日之一，本次活动将集中展示壮锦织造、铜鼓演奏、壮族歌圩等多项非遗技艺，邀请传承人现场展示互动。',NULL,'2026-04-10 04:26:04','2026-04-17 04:26:04','2026-04-03 04:26:04','2026-04-08 04:26:04','南宁市民族广场','450000','广西南宁',200,0,'???','0771-12345678','广西非遗管理中心',NULL,'4',1,8,'admin','2026-04-03 04:26:04',NULL,NULL,'0','2',NULL),(2,'HD202604082034','也一样','2',NULL,NULL,'2026-04-08 13:46:22','2026-04-16 00:00:00','2026-04-08 13:46:31','2026-04-16 00:00:00','广场','450300','广西南宁',20,1,'张三','122222222','桂林电子科技大学',NULL,'4',1,2,NULL,'2026-04-08 13:47:25',NULL,NULL,'0','2',NULL),(3,'HD202604091783','六堡茶生产技艺展示','1','非遗传承人制茶过程展示','/profile/upload/2026/04/09/六堡茶_20260409211628A001.jpg','2026-04-09 21:16:30','2026-04-23 00:00:00','2026-04-09 21:16:38','2026-04-23 00:00:00','广场','450300','广西南宁市博物馆',100,1,'李四','111111111111','广西南宁市博物馆',NULL,'4',1,3,NULL,'2026-04-09 21:17:42',NULL,'2026-04-09 21:17:59','0','0',NULL),(4,'HD202604100647','11111111','2','222222222222',NULL,'2026-04-12 00:00:00','2026-04-15 00:00:00','2026-04-10 01:46:21','2026-04-12 00:00:00','22222222','4500000','梧州',122,0,'王五','19788914533','梧州第一中学','梧州市政府','4',1,1,NULL,'2026-04-10 01:47:24',NULL,NULL,'0','2',NULL),(5,'HD202604134076','广西三月三非遗展示','1','广西三月三壮族非遗展示','/profile/upload/2026/04/13/三月三_20260413192201A001.jpg','2026-04-16 00:00:00','2026-04-18 00:00:00','2026-04-13 19:20:47','2026-04-15 00:00:00','南宁市博物馆','450000','广西南宁',100,0,'李四','18977779531','南宁市博物馆',NULL,'4',1,2,NULL,'2026-04-13 19:22:04',NULL,NULL,'0','0',NULL),(6,'HD202604136687','壮族织锦技艺展示活动','2','壮族织锦制作技艺展示','/profile/upload/2026/04/13/壮族织锦_20260413192241A002.jpg','2026-04-26 22:14:22','2026-04-29 00:00:00','2026-04-24 22:14:25','2026-04-25 00:00:00','广西大学','45000','广西南宁',200,1,'王五','19977856431','广西大学',NULL,'4',1,5,NULL,'2026-04-13 19:23:31',NULL,'2026-04-24 22:14:47','0','0',NULL);
/*!40000 ALTER TABLE `ich_activity` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_activity_signup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_activity_signup` (
  `signup_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `activity_id` bigint NOT NULL COMMENT '??ID',
  `activity_name` varchar(200) DEFAULT NULL COMMENT '????',
  `signup_name` varchar(100) NOT NULL COMMENT '?????',
  `signup_phone` varchar(20) NOT NULL COMMENT '?????',
  `signup_email` varchar(100) DEFAULT NULL COMMENT '?????',
  `id_card` varchar(18) DEFAULT NULL COMMENT '????',
  `gender` char(1) DEFAULT '0' COMMENT '??',
  `age` int DEFAULT NULL COMMENT '??',
  `user_id` bigint DEFAULT NULL COMMENT '????ID',
  `signup_count` int DEFAULT '1' COMMENT '????',
  `remark` varchar(500) DEFAULT NULL COMMENT '??',
  `status` char(1) DEFAULT '0' COMMENT '??',
  `check_in_time` datetime DEFAULT NULL COMMENT '????',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`signup_id`),
  KEY `idx_activity` (`activity_id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_activity_signup` WRITE;
/*!40000 ALTER TABLE `ich_activity_signup` DISABLE KEYS */;
INSERT INTO `ich_activity_signup` VALUES (1,3,'六堡茶生产技艺展示','111','19177979512',NULL,NULL,'0',NULL,1,1,NULL,'0',NULL,'2026-04-09 21:18:42',NULL),(2,2,'也一样','王维','18577974650',NULL,NULL,'0',NULL,1,1,NULL,'0',NULL,'2026-04-09 21:19:17',NULL),(3,6,'壮族织锦技艺展示活动','李四','19987750350',NULL,NULL,'0',NULL,1,1,NULL,'0',NULL,'2026-04-24 22:15:34',NULL);
/*!40000 ALTER TABLE `ich_activity_signup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_audit_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_audit_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `business_type` varchar(50) NOT NULL COMMENT '????',
  `business_id` bigint NOT NULL COMMENT '??ID',
  `business_name` varchar(200) DEFAULT NULL COMMENT '????',
  `from_status` varchar(20) DEFAULT NULL COMMENT '???',
  `to_status` varchar(20) NOT NULL COMMENT '????',
  `audit_opinion` text COMMENT '????',
  `audit_result` char(1) DEFAULT '1' COMMENT '?????1?? 0???',
  `audit_by` varchar(64) NOT NULL COMMENT '???ID',
  `audit_name` varchar(100) DEFAULT NULL COMMENT '?????',
  `audit_dept` varchar(100) DEFAULT NULL COMMENT '????',
  `audit_region` varchar(20) DEFAULT NULL COMMENT '???????',
  `audit_time` datetime DEFAULT NULL COMMENT '????',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`record_id`),
  KEY `idx_business` (`business_type`,`business_id`),
  KEY `idx_audit_by` (`audit_by`),
  KEY `idx_audit_time` (`audit_time`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_audit_record` WRITE;
/*!40000 ALTER TABLE `ich_audit_record` DISABLE KEYS */;
INSERT INTO `ich_audit_record` VALUES (1,'PROJECT',4,'柳州螺蛳粉制作技艺','0','1','提交审核','1','1','admin',NULL,NULL,'2026-04-07 02:54:32',NULL),(2,'PROJECT',4,'柳州螺蛳粉制作技艺','1','2',NULL,'1','1','admin',NULL,NULL,'2026-04-07 02:54:44',NULL),(3,'PROJECT',35,'鸡仔饼','0','1','提交审核','1','103','gxadmin',NULL,NULL,'2026-04-09 21:22:55',NULL),(4,'PROJECT',36,'宾阳炮龙','0','1','提交审核','1','103','gxadmin',NULL,NULL,'2026-04-10 01:45:01',NULL),(5,'PROJECT',36,'宾阳炮龙','1','-1','无','0','1','admin',NULL,NULL,'2026-04-10 01:47:44',NULL),(6,'PROJECT',35,'鸡仔饼','1','2',NULL,'1','1','admin',NULL,NULL,'2026-04-10 01:47:50',NULL),(7,'PROJECT',4,'柳州螺蛳粉制作技艺','2','3',NULL,'1','1','admin',NULL,NULL,'2026-04-10 01:48:00',NULL),(8,'PROJECT',4,'柳州螺蛳粉制作技艺','3','-1','无','0','1','admin',NULL,NULL,'2026-04-10 01:48:15',NULL),(9,'PROJECT',35,'鸡仔饼','2','3',NULL,'1','1','admin',NULL,NULL,'2026-04-10 01:48:25',NULL),(10,'PROJECT',39,'333333333','0','1','提交审核','1','103','gxadmin',NULL,NULL,'2026-04-10 20:19:34',NULL),(11,'PROJECT',38,'2222','0','1','提交审核','1','103','gxadmin',NULL,NULL,'2026-04-10 20:19:36',NULL),(12,'PROJECT',36,'宾阳炮龙','-1','1','提交审核','1','1','admin',NULL,NULL,'2026-04-22 05:53:30',NULL),(13,'PROJECT',4,'柳州螺蛳粉制作技艺','-1','1','提交审核','1','1','admin',NULL,NULL,'2026-04-22 05:53:37',NULL),(14,'PROJECT',37,'2222','0','1','提交审核','1','1','admin',NULL,NULL,'2026-04-22 05:54:09',NULL),(15,'PROJECT',39,'333333333','1','2',NULL,'1','1','admin',NULL,NULL,'2026-04-22 05:54:48',NULL),(16,'PROJECT',35,'鸡仔饼','3','4',NULL,'1','1','admin',NULL,NULL,'2026-04-22 05:55:05',NULL),(17,'PROJECT',4,'柳州螺蛳粉制作技艺','1','2',NULL,'1','1','admin',NULL,NULL,'2026-04-22 05:55:12',NULL),(18,'PROJECT',4,'柳州螺蛳粉制作技艺','2','3',NULL,'1','1','admin',NULL,NULL,'2026-04-22 05:55:20',NULL),(19,'PROJECT',4,'柳州螺蛳粉制作技艺','3','4',NULL,'1','1','admin',NULL,NULL,'2026-04-22 05:55:26',NULL),(20,'PROJECT',40,'22331','0','1','提交审核','1','1','admin',NULL,NULL,'2026-04-23 10:58:01',NULL),(21,'PROJECT',40,'22331','1','2',NULL,'1','1','admin',NULL,NULL,'2026-04-23 10:58:14',NULL),(22,'PROJECT',40,'22331','2','3',NULL,'1','1','admin',NULL,NULL,'2026-04-23 10:58:21',NULL),(23,'PROJECT',40,'22331','3','4',NULL,'1','1','admin',NULL,NULL,'2026-04-23 10:58:27',NULL),(24,'PROJECT',36,'宾阳炮龙','1','2',NULL,'1','100','ichadmin',NULL,NULL,'2026-04-24 15:12:42',NULL),(25,'PROJECT',36,'宾阳炮龙','2','3',NULL,'1','100','ichadmin',NULL,NULL,'2026-04-24 15:12:49',NULL),(26,'PROJECT',36,'宾阳炮龙','3','4',NULL,'1','100','ichadmin',NULL,NULL,'2026-04-24 15:12:53',NULL),(27,'PROJECT',37,'2222','1','2',NULL,'1','1','admin',NULL,NULL,'2026-04-25 09:17:38',NULL),(28,'PROJECT',37,'2222','2','3',NULL,'1','1','admin',NULL,NULL,'2026-04-25 09:17:48',NULL);
/*!40000 ALTER TABLE `ich_audit_record` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_comment` (
  `comment_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `project_id` bigint NOT NULL COMMENT '??ID',
  `parent_id` bigint DEFAULT '0' COMMENT '???ID',
  `ancestors` varchar(500) DEFAULT '' COMMENT '????',
  `content` text NOT NULL COMMENT '????',
  `comment_by` bigint NOT NULL COMMENT '???ID',
  `comment_name` varchar(100) DEFAULT NULL COMMENT '?????',
  `comment_avatar` varchar(500) DEFAULT NULL COMMENT '?????',
  `comment_type` char(1) DEFAULT '0' COMMENT '?????',
  `reply_to` bigint DEFAULT NULL COMMENT '????ID',
  `reply_name` varchar(100) DEFAULT NULL COMMENT '??????',
  `like_count` int DEFAULT '0' COMMENT '???',
  `is_top` tinyint(1) DEFAULT '0' COMMENT '????',
  `status` char(1) DEFAULT '0' COMMENT '??',
  `del_flag` char(1) DEFAULT '0' COMMENT '????',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`comment_id`),
  KEY `idx_project` (`project_id`),
  KEY `idx_parent` (`parent_id`),
  KEY `idx_user` (`comment_by`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='???';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_comment` WRITE;
/*!40000 ALTER TABLE `ich_comment` DISABLE KEYS */;
INSERT INTO `ich_comment` VALUES (5,4,0,'0','上次去柳州旅游专门体验了一次传统螺蛳粉制作，那个酸笋的味道真是一绝！非遗文化就该被更多人了解。',105,'小薇',NULL,'0',NULL,NULL,23,0,'0','0','2024-09-15 14:23:00',NULL),(6,4,0,'0','作为柳州人，从小吃螺蛳粉长大的。每次看到螺蛳粉被列为非遗都特别自豪，希望能一直传承下去！',106,'阿明',NULL,'0',NULL,NULL,45,0,'0','0','2024-11-08 09:15:00',NULL),(7,4,0,'0','之前只知道螺蛳粉好吃，没想到背后有这么深厚的文化底蕴。这个系统做得很好，让我学到了很多知识。',109,'小雪',NULL,'0',NULL,NULL,18,0,'0','0','2025-02-20 16:40:00',NULL),(8,4,0,'0','螺蛳粉的制作工艺确实复杂，酸笋、腐竹、花生每一样配料都有讲究。致敬传统手艺人！',112,'浩然',NULL,'0',NULL,NULL,31,0,'0','0','2025-06-12 11:05:00',NULL),(9,4,0,'0','带孩子了解传统美食文化，这个平台很不错，内容详实，图文并茂！',107,'莲花',NULL,'0',NULL,NULL,12,0,'0','0','2026-01-18 08:30:00',NULL),(10,20,0,'0','刘三姐的歌声是我童年最美好的记忆，小时候奶奶经常给我唱山歌。希望这份文化遗产能代代相传。',107,'莲花',NULL,'0',NULL,NULL,56,0,'0','0','2024-07-22 10:30:00',NULL),(11,20,0,'0','去年在阳朔看了《印象·刘三姐》实景演出，太震撼了！壮族山歌的魅力无法用语言形容。',108,'大勇',NULL,'0',NULL,NULL,38,0,'0','0','2024-12-05 15:20:00',NULL),(12,20,0,'0','作为一名音乐爱好者，壮族山歌独特的旋律和唱腔让我非常着迷。这种原生态的音乐形式太珍贵了。',110,'文博',NULL,'0',NULL,NULL,27,0,'0','0','2025-04-10 13:45:00',NULL),(13,20,0,'0','\"唱山歌嘞，这边唱来那边和\"，这首歌真的是经典中的经典！',111,'雨婷',NULL,'0',NULL,NULL,42,0,'0','0','2025-08-28 09:50:00',NULL),(14,21,0,'0','三月三歌圩太热闹了！今年有幸参加了武鸣的歌圩活动，感受到了壮族人民的热情和歌声的魅力。',105,'小薇',NULL,'0',NULL,NULL,34,0,'0','0','2024-08-18 11:20:00',NULL),(15,21,0,'0','壮族歌圩不仅是唱歌的节日，更是壮族文化的盛会。绣球、竹竿舞，每一项都精彩绝伦！',109,'小雪',NULL,'0',NULL,NULL,29,0,'0','0','2025-03-20 14:15:00',NULL),(16,21,0,'0','建议多组织一些线下的歌圩体验活动，让更多年轻人参与进来，把壮族文化传承下去。',112,'浩然',NULL,'0',NULL,NULL,15,0,'0','0','2025-11-05 16:30:00',NULL),(17,22,0,'0','壮锦的花纹真的太美了，每一个图案都有深刻的寓意。去靖西参观了壮锦工坊，被手工艺人的技艺震撼到了。',111,'雨婷',NULL,'0',NULL,NULL,41,0,'0','0','2024-10-12 09:40:00',NULL),(18,22,0,'0','买了一条壮锦围巾送给妈妈，她特别喜欢。希望壮锦能走向更大的市场，让更多人欣赏到这份美。',107,'莲花',NULL,'0',NULL,NULL,22,0,'0','0','2025-05-08 15:55:00',NULL),(19,22,0,'0','作为设计专业学生，壮族织锦的配色和纹样给了我很大启发。传统工艺蕴含着无穷的智慧！',110,'文博',NULL,'0',NULL,NULL,33,0,'0','0','2026-02-14 10:20:00',NULL),(20,23,0,'0','在三江听了一场侗族大歌，没有指挥、没有伴奏，几十人的合唱竟然如此和谐动听，真的太神奇了！',106,'阿明',NULL,'0',NULL,NULL,52,0,'0','0','2024-09-28 14:10:00',NULL),(21,23,0,'0','侗族大歌被列入人类非遗名录实至名归！这种多声部无指挥无伴奏的自然和声是音乐史上的奇迹。',108,'大勇',NULL,'0',NULL,NULL,47,0,'0','0','2025-01-22 11:35:00',NULL),(22,23,0,'0','希望更多的侗族年轻人能学习大歌，不要让这么珍贵的文化遗产失传。',109,'小雪',NULL,'0',NULL,NULL,19,0,'0','0','2025-07-15 08:45:00',NULL),(23,24,0,'0','坭兴陶的窑变效果太惊艳了，每一件都是独一无二的艺术品。在钦州买了一把坭兴陶茶壶，越用越喜欢。',112,'浩然',NULL,'0',NULL,NULL,36,0,'0','0','2024-11-15 13:25:00',NULL),(24,24,0,'0','带孩子去坭兴陶博物馆参观，亲手体验了制陶过程，孩子玩得特别开心，也学到了很多非遗知识。',105,'小薇',NULL,'0',NULL,NULL,28,0,'0','0','2025-04-20 10:50:00',NULL),(25,24,0,'0','坭兴陶与宜兴紫砂、建水紫陶、荣昌陶并称中国四大名陶，咱们广西的这份非遗太厉害了！',110,'文博',NULL,'0',NULL,NULL,21,0,'0','0','2025-12-08 15:15:00',NULL),(26,25,0,'0','在广西民族博物馆看到了各种铜鼓，每一面都工艺精湛。铜鼓不只是乐器，更是壮族文化的象征。',108,'大勇',NULL,'0',NULL,NULL,25,0,'0','0','2024-12-20 09:30:00',NULL),(27,25,0,'0','河池是铜鼓之乡，有幸听过铜鼓的声音，浑厚有力，仿佛能穿越千年。',111,'雨婷',NULL,'0',NULL,NULL,30,0,'0','0','2025-06-05 14:40:00',NULL),(28,25,0,'0','铜鼓文化节上看了精彩的铜鼓表演，那种震撼人心的节奏真的太棒了！',106,'阿明',NULL,'0',NULL,NULL,17,0,'0','0','2026-03-10 11:00:00',NULL),(29,26,0,'0','一根弦能弹出如此美妙的音乐，独弦琴真的是神奇的乐器！在东兴看过现场演奏，余音绕梁。',107,'莲花',NULL,'0',NULL,NULL,39,0,'0','0','2024-08-25 16:20:00',NULL),(30,26,0,'0','独弦琴的声音清澈悠远，像海浪一样温柔。京族文化真的很独特很美。',109,'小雪',NULL,'0',NULL,NULL,24,0,'0','0','2025-02-10 10:05:00',NULL),(31,26,0,'0','看了独弦琴的演奏视频，一根弦能发出这么多不同的音色，太不可思议了！',112,'浩然',NULL,'0',NULL,NULL,16,0,'0','0','2025-09-18 13:30:00',NULL),(32,27,0,'0','小时候跟爷爷看过彩调戏，现在想起来还是觉得很亲切。《王三打鸟》《刘三姐》都是经典剧目。',106,'阿明',NULL,'0',NULL,NULL,20,0,'0','0','2025-01-08 09:15:00',NULL),(33,27,0,'0','彩调的表演形式活泼生动，唱腔优美，很有广西特色。希望能有更多年轻演员加入传承的队伍。',110,'文博',NULL,'0',NULL,NULL,14,0,'0','0','2025-08-12 14:50:00',NULL),(34,27,0,'0','在桂林看了一场彩调表演，虽然听不太懂桂柳话，但演员的表演太精彩了，很有感染力！',105,'小薇',NULL,'0',NULL,NULL,11,0,'0','0','2026-02-22 11:40:00',NULL),(35,28,0,'0','程阳风雨桥太壮观了！不用一颗钉子就能建造出这么精美的建筑，侗族工匠的智慧令人叹服。',108,'大勇',NULL,'0',NULL,NULL,48,0,'0','0','2024-10-30 10:15:00',NULL),(36,28,0,'0','去三江侗寨住了两天，鼓楼、风雨桥、吊脚楼，每一栋建筑都是艺术品。侗族木构建筑值得全世界了解！',111,'雨婷',NULL,'0',NULL,NULL,35,0,'0','0','2025-05-25 15:30:00',NULL),(37,28,0,'0','作为建筑专业学生，侗族木构建筑的榫卯结构让我大开眼界。这种传统技艺需要好好保护和传承。',110,'文博',NULL,'0',NULL,NULL,26,0,'0','0','2025-12-15 09:20:00',NULL),(38,29,0,'0','六堡茶的陈香特别醇厚，喝过之后就忘不了了。去梧州参观了六堡茶制作的全过程，非常长知识。',112,'浩然',NULL,'0',NULL,NULL,32,0,'0','0','2024-09-10 13:40:00',NULL),(39,29,0,'0','六堡茶2022年入选联合国非遗名录，为广西骄傲！这茶越陈越香，是送礼佳品。',105,'小薇',NULL,'0',NULL,NULL,44,0,'0','0','2025-03-15 10:25:00',NULL),(40,29,0,'0','第一次喝六堡茶觉得味道很特别，喝了几次之后就上瘾了。现在每天都要泡一壶。',107,'莲花',NULL,'0',NULL,NULL,19,0,'0','0','2025-10-20 16:00:00',NULL),(41,29,0,'0','茶船古道的历史让六堡茶更有文化底蕴，推荐大家来梧州品六堡茶、看六堡茶博物馆！',109,'小雪',NULL,'0',NULL,NULL,27,0,'0','0','2026-03-05 08:55:00',NULL),(42,30,0,'0','布洛陀是壮族的创世神话，听壮族老人讲述布洛陀的故事，感觉特别神圣和庄严。',108,'大勇',NULL,'0',NULL,NULL,18,0,'0','0','2025-02-18 14:00:00',NULL),(43,30,0,'0','在田阳参加了布洛陀祭祀大典，场面宏大，让人深深感受到壮族人民对祖先的敬仰之情。',111,'雨婷',NULL,'0',NULL,NULL,23,0,'0','0','2025-09-08 11:15:00',NULL),(44,30,0,'0','布洛陀文化是壮族文化的根，希望能有更多人了解和关注壮族的创世史诗。',106,'阿明',NULL,'0',NULL,NULL,14,0,'0','0','2026-01-25 09:35:00',NULL),(45,31,0,'0','壮族三声部民歌的和声特别优美，三个声部交织在一起，营造出独特的音乐意境，太好听了！',109,'小雪',NULL,'0',NULL,NULL,29,0,'0','0','2024-11-22 10:45:00',NULL),(46,31,0,'0','在马山听到了正宗的壮族三声部民歌，那种天然的和谐感是其他音乐形式无法比拟的。',112,'浩然',NULL,'0',NULL,NULL,21,0,'0','0','2025-06-30 15:10:00',NULL),(47,31,0,'0','三声部民歌是壮族音乐的瑰宝，希望更多音乐人能来研究和推广这种独特的艺术形式。',107,'莲花',NULL,'0',NULL,NULL,16,0,'0','0','2026-02-08 13:20:00',NULL),(48,32,0,'0','蝴蝶歌的旋律像蝴蝶飞舞一样灵动优美，在富川听到了原汁原味的瑶族蝴蝶歌，太动听了！',110,'文博',NULL,'0',NULL,NULL,26,0,'0','0','2025-01-15 09:50:00',NULL),(49,32,0,'0','瑶族蝴蝶歌用二声部演唱，歌词内容多为爱情和生活，特别浪漫温馨。',105,'小薇',NULL,'0',NULL,NULL,20,0,'0','0','2025-07-20 14:25:00',NULL),(50,32,0,'0','希望能听到更多瑶族蝴蝶歌的演唱，这种音乐真的很治愈。',108,'大勇',NULL,'0',NULL,NULL,13,0,'0','0','2026-03-12 11:50:00',NULL),(51,33,0,'0','壮剧融合了壮族音乐、舞蹈和戏剧元素，是壮族文化的综合体现。希望有更多机会能看到壮剧演出。',111,'雨婷',NULL,'0',NULL,NULL,17,0,'0','0','2025-03-10 10:30:00',NULL),(52,33,0,'0','在百色看了一场壮剧，唱腔优美，服饰华丽，故事感人。壮剧值得更多人关注！',106,'阿明',NULL,'0',NULL,NULL,22,0,'0','0','2025-10-15 15:45:00',NULL),(53,33,0,'0','壮剧有300多年的历史了，是广西最具代表性的地方戏曲之一。请大家多多支持壮剧传承！',109,'小雪',NULL,'0',NULL,NULL,15,0,'0','0','2026-02-28 08:40:00',NULL),(54,34,0,'0','桂林米粉是我最爱的早餐！卤菜粉、汤粉、马肉米粉各有特色。每次去桂林必须吃个够！',106,'阿明',NULL,'0',NULL,NULL,51,0,'0','0','2024-08-12 08:30:00',NULL),(55,34,0,'0','正宗的桂林米粉讲究粉要滑、汤要鲜、卤水要香。传统制作技艺成为非遗太合适了！',108,'大勇',NULL,'0',NULL,NULL,37,0,'0','0','2025-02-05 12:15:00',NULL),(56,34,0,'0','在桂林尝了十几家米粉店，每家的味道都有特色。桂林米粉真的是百吃不厌的美食！',111,'雨婷',NULL,'0',NULL,NULL,28,0,'0','0','2025-08-18 09:00:00',NULL),(57,34,0,'0','看了桂林米粉的制作过程，原来从磨浆到蒸粉有这么多讲究。传统手艺人太不容易了，致敬！',107,'莲花',NULL,'0',NULL,NULL,19,0,'0','0','2026-01-10 14:35:00',NULL),(58,4,5,'0,5','同感！柳州的螺蛳粉和外地完全不一样，那个鲜味真的绝了！',108,'大勇',NULL,'0',NULL,NULL,8,0,'0','0','2024-09-16 09:00:00',NULL),(59,4,5,'0,5','是的呢，传统手工制作的螺蛳粉和工厂流水线做出来的味道差很多。',110,'文博',NULL,'0',NULL,NULL,5,0,'0','0','2024-09-17 11:30:00',NULL),(60,20,10,'0,10','我也是！奶奶唱的山歌是我最温暖的童年回忆。',109,'小雪',NULL,'0',NULL,NULL,12,0,'0','0','2024-07-23 14:20:00',NULL),(61,23,20,'0,20','对！侗族大歌最神奇的就是无指挥、无伴奏的多声部合唱，全靠默契配合。',111,'雨婷',NULL,'0',NULL,NULL,9,0,'0','0','2024-10-01 10:15:00',NULL),(62,23,20,'0,20','有机会一定要去三江现场听一次，录音和现场的感觉完全不同。',107,'莲花',NULL,'0',NULL,NULL,6,0,'0','0','2024-10-02 16:45:00',NULL),(63,29,39,'0,39','六堡茶是真的好喝，我家老人喝了几十年了，养生效果特别好。',111,'雨婷',NULL,'0',NULL,NULL,7,0,'0','0','2025-03-16 15:00:00',NULL),(64,34,54,'0,54','哈哈我也是！去桂林旅游别的不说，先吃三碗米粉再说。',112,'浩然',NULL,'0',NULL,NULL,10,0,'0','0','2024-08-13 10:45:00',NULL),(65,34,54,'0,54','推荐崇善米粉和日头火米粉，都是老字号，味道正宗！',105,'小薇',NULL,'0',NULL,NULL,6,0,'0','0','2024-08-14 08:20:00',NULL);
/*!40000 ALTER TABLE `ich_comment` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_inheritor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_inheritor` (
  `inheritor_id` bigint NOT NULL AUTO_INCREMENT COMMENT '???ID',
  `inheritor_no` varchar(50) NOT NULL COMMENT '?????',
  `inheritor_name` varchar(100) NOT NULL COMMENT '??',
  `gender` char(1) DEFAULT '0' COMMENT '???0? 1? 2???',
  `birth_date` date DEFAULT NULL COMMENT '????',
  `id_card` varchar(18) DEFAULT NULL COMMENT '????',
  `ethnic_group` varchar(50) DEFAULT NULL COMMENT '??',
  `education` varchar(50) DEFAULT NULL COMMENT '??',
  `project_id` bigint DEFAULT NULL COMMENT '????ID',
  `project_name` varchar(200) DEFAULT NULL COMMENT '??????',
  `inheritor_level` varchar(20) DEFAULT NULL COMMENT '?????',
  `batch_no` varchar(50) DEFAULT NULL COMMENT '???',
  `region_code` varchar(20) NOT NULL COMMENT '??????',
  `region_name` varchar(100) DEFAULT NULL COMMENT '??????',
  `address` varchar(300) DEFAULT NULL COMMENT '????',
  `phone` varchar(20) DEFAULT NULL COMMENT '????',
  `email` varchar(100) DEFAULT NULL COMMENT '????',
  `work_unit` varchar(200) DEFAULT NULL COMMENT '????',
  `inheritance_story` text COMMENT '????',
  `art_skills` text COMMENT '????',
  `honors` text COMMENT '????',
  `photo_url` varchar(500) DEFAULT NULL COMMENT '??URL',
  `current_status` varchar(20) DEFAULT '0' COMMENT '????',
  `submit_by` varchar(64) DEFAULT NULL COMMENT '???ID',
  `user_id` bigint DEFAULT NULL COMMENT '??????ID',
  `status` char(1) DEFAULT '0' COMMENT '???0?? 1???',
  `del_flag` char(1) DEFAULT '0' COMMENT '????',
  `create_by` varchar(64) DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`inheritor_id`),
  UNIQUE KEY `idx_inheritor_no` (`inheritor_no`),
  KEY `idx_project` (`project_id`),
  KEY `idx_region` (`region_code`),
  KEY `idx_level` (`inheritor_level`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_inheritor` WRITE;
/*!40000 ALTER TABLE `ich_inheritor` DISABLE KEYS */;
INSERT INTO `ich_inheritor` VALUES (2,'CR202604071115','倪铫阳','0','1970-12-21','222','汉族','博士',4,'柳州螺蛳粉制作技艺','1',NULL,'450300','广西柳州市','无','无','无','柳州市螺蛳粉协会','2008年，柳州螺蛳手工制作技艺入选广西壮族自治区级非物质文化遗产名录 ，倪铫阳被确立为柳州螺蛳粉手工制作技艺非物质文化遗产传承人。 \n2013年1月，倪铫阳筹建柳州菜饮食文化博物馆并担任馆长，占地面积3000多平方的博物馆成为广西第一家以餐饮为主题的博物馆。 \n2015年7月，柳州螺蛳粉协会成立，倪铫阳担任柳州螺蛳粉首任会长。 \n2016年3月27日，柳州市委书记郑俊康到螺蛳粉产业园调研，倪铫阳汇报螺蛳粉企业发展情况。 \n2017年3月10日，柳州市政协副主席罗铭带队走访倪铫阳，倪铫阳建议政府认真规划，合理安排地点打造像成都锦里、宽窄巷子、阳朔西街等形式，具有柳州特色的美食小吃街。 \n2018年1月，柳州螺蛳粉博物馆成立，倪铫阳出任柳州螺蛳粉博物馆馆长。 \n2019年1月，倪铫阳提案《如何打造柳州特色美食文化一条街》，并认为打造螺蛳特色美食文化街要有总体的方案设计，装修、引进店铺等项目的风格要与总设计一致。 \n2020年11月20日，倪铫阳出席《2020年柳州螺蛳粉产业发展高峰论坛》，就《柳州螺蛳粉与江西米粉生产工艺的比较与创新》《柳州螺蛳粉百亿产业发展之路》《柳州螺蛳粉产业需要企业家精神》等影响螺蛳粉产业发展的问题进行了深入交流研讨。 \n2021年6月10日，倪铫阳出席柳州螺蛳粉地理标志新闻发布会，并介绍了委托第三方机构保护柳州螺蛳粉地理标志商标品牌的做法和成果。 \n2022年6月，柳州市螺蛳粉协会会长倪铫阳在向村民介绍螺蛳粉产业发展情况，鼓励大家种养田螺、红小糯高粱等螺蛳粉原材料，田螺、优质稻、高粱等产业蓬勃发展，拓宽了群众增收致富的渠道。','螺蛳手工制作技艺','柳州螺蛳粉非遗传承人 、柳州螺蛳粉协会会长 、柳州螺蛳粉博物馆馆长 、柳州市政协委员 等。\n2022年1月，入选2021“中国非遗年度人物”100人候选名单。 ','https://baike.baidu.com/pic/%E5%80%AA%E9%93%AB%E9%98%B3/58193336/1/2cf5e0fe9925bc315c603bc92c909ab1cb134954da19?fromModule=lemma_top-image&ct=single#aid=1&pic=2cf5e0fe9925bc315c603bc92c909ab1cb134954da19','0','1',NULL,'0','2','','2026-04-07 03:03:15','',NULL,NULL),(23,'CCR-001','谢庆良','0','1953-01-01',NULL,'仫佬族',NULL,20,'刘三姐歌谣','1',NULL,'451200','广西河池市宜州区',NULL,'13800000001',NULL,NULL,'自幼在壮族歌圩文化氛围中成长，师从多位民间歌师学习刘三姐歌谣，掌握生活歌、爱情歌、仪式歌等七大类歌谣的演唱技艺。','精通壮族民间歌谣的即兴创作与对唱技艺，能熟练运用壮语和汉语演唱，对刘三姐歌谣的曲调、歌词有深入研究和丰富积累。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(24,'CCR-002','刘正城','0','1935-03-01',NULL,'壮族',NULL,21,'壮族歌圩','1',NULL,'450100','广西南宁市',NULL,'13800000002',NULL,NULL,'出生于壮族歌圩世家，自幼参加歌圩活动，年轻时即成为当地知名歌手。数十年来坚持参与和组织歌圩活动，致力于歌圩文化的传承。','精通壮族歌圩的组织流程和传统规程，擅长山歌即兴对唱，对壮族传统歌曲有丰富的积累和深刻理解。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(25,'CCR-003','谭湘光','1','1955-06-01',NULL,'壮族',NULL,22,'壮族织锦技艺','1',NULL,'450126','广西南宁市宾阳县',NULL,'13800000003',NULL,NULL,'1970年16岁时师从中国工艺美术大师梁树英学习壮锦织造，跟随梁大师学艺13年，是其唯一传人。坚守织锦事业50余年从未间断。','精通壮锦全套织造工艺，进行5次技艺升级，将竹笼机直径从30厘米扩大到45-60厘米，突破传统壮锦宽幅限制。代表作\"双准朝花\"壁挂被中国国家博物馆收藏。','中国工艺美术大师、中国织锦工艺大师、广西工匠。2002年创办\"湘光织锦坊\"，先后培养三十多名织艺人。',NULL,'4',NULL,101,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(26,'CCR-004','李村灵','1','1960-01-01',NULL,'壮族',NULL,22,'壮族织锦技艺','1',NULL,'451081','广西百色市靖西市',NULL,'13800000004',NULL,NULL,'出生于壮锦织造世家，自幼跟随家中长辈学习织锦技艺，掌握传统壮锦的全部工艺流程，长期从事壮锦的保护传承和创新研发。','精通壮锦传统纹样设计和织造技艺，在保持传统工艺基础上融入现代设计元素，推动壮锦产品创新。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(27,'CCR-005','覃奶号','1','1945-01-01',NULL,'侗族',NULL,23,'侗族大歌','1',NULL,'450226','广西柳州市三江侗族自治县',NULL,'13800000005',NULL,NULL,'自幼在侗族鼓楼歌唱传统中成长，年轻时即成为当地最出色的女歌师。数十年来坚持教授侗族大歌，培养了大批年轻歌手。','精通侗族大歌的各种歌种，包括鼓楼大歌、声音大歌、童声大歌、叙事大歌等，对侗族多声部演唱技巧有精深造诣。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(28,'CCR-006','吴光祖','0','1944-01-01',NULL,'侗族',NULL,23,'侗族大歌','1',NULL,'450226','广西柳州市三江侗族自治县',NULL,'13800000006',NULL,NULL,'出生于侗族歌师家庭，自幼学习侗族大歌，精通男声大歌各种曲目。长期在三江侗族自治县从事侗族大歌的传唱和教学。','擅长侗族男声大歌的领唱和编排，对侗族大歌的曲式结构和和声技巧有独到研究，能演唱百余首传统大歌曲目。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(29,'CCR-007','陆景平','0','1960-01-01',NULL,'汉族',NULL,24,'钦州坭兴陶烧制技艺','1',NULL,'450700','广西钦州市',NULL,'13800000007',NULL,NULL,'自幼对陶艺产生浓厚兴趣，师从钦州坭兴陶老艺人学艺，经过数十年实践，全面掌握坭兴陶从选泥、制坯、雕刻到烧制的全套工艺。','精通坭兴陶传统制作工艺，尤其在坭兴陶雕刻和窑变艺术方面有很高造诣。作品多次在国内外陶艺展览中获奖。','国家级非物质文化遗产代表性传承人，长期致力于坭兴陶人才培养和国内外展示宣传。',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(30,'CCR-008','韦启初','0','1968-01-01',NULL,'壮族',NULL,25,'壮族铜鼓习俗','2',NULL,'451225','广西河池市环江毛南族自治县',NULL,'13800000008',NULL,NULL,'长期从事壮族铜鼓文化研究和铜鼓铸造，经过218次冶金试验成功研发\"韦氏铜鼓铸造法\"，使传统铜鼓铸造技艺得到复兴。','独创\"韦氏铜鼓铸造法\"，精通铜鼓铸造全套工艺。其铸造厂现有近50名工人，年产铜鼓两万面，产品远销东南亚及欧美市场。','自治区级非遗代表性传承人。2024年铜鼓铸造厂销售额达120万元。',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(31,'CCR-009','苏春发','0','1965-01-01',NULL,'京族',NULL,26,'京族独弦琴艺术','1',NULL,'450681','广西防城港市东兴市',NULL,'13800000009',NULL,NULL,'出生于京族三岛万尾村，自幼学习京族传统文化和独弦琴演奏。2018年被认定为国家级非遗代表性传承人，长期致力于独弦琴艺术的传承推广。','精通京族独弦琴的演奏技艺和乐器制作，能演奏上百首京族传统曲目。在东兴市多所中小学开设独弦琴兴趣班，培养了大批年轻学员。','第五批国家级非物质文化遗产代表性传承人（2018年认定）',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(32,'CCR-010','杨似玉','0','1958-01-01',NULL,'侗族',NULL,28,'侗族木构建筑营造技艺','1',NULL,'450226','广西柳州市三江侗族自治县',NULL,'13800000010',NULL,NULL,'出生于三江侗族自治县平岩村木匠世家，自幼随父学习侗族木构建筑技艺，是侗族建筑\"掌墨师\"的杰出代表。','精通侗族鼓楼、风雨桥、民居等各类木构建筑的营造技艺，不用一钉一铆，全凭榫卯连接。已收徒200多人，其中七八十人成为\"掌墨师\"。香港回归时广西赠港\"同心桥\"模型出自其手。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(33,'CCR-011','覃安业','0','1950-01-01',NULL,'壮族',NULL,30,'布洛陀','1',NULL,'451026','广西百色市田阳区',NULL,'13800000011',NULL,NULL,'出生于壮族布洛陀文化核心区田阳敢壮山一带，自幼跟随祖辈学习布洛陀经诗吟唱，是当代布洛陀口传史诗的重要传承者。','精通布洛陀经诗的各类篇章，能完整吟唱创世史诗，对布洛陀信仰文化有深入的理解和研究。2025年入选第六批国家级代表性传承人。','第六批国家级非物质文化遗产代表性传承人（2025年认定）',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(34,'CCR-012','莫花美','1','1960-01-01',NULL,'壮族',NULL,31,'壮族三声部民歌','1',NULL,'451024','广西百色市德保县',NULL,'13800000012',NULL,NULL,'出生于德保县壮族三声部民歌流传核心区域，自幼学习壮族民歌。在三声部民歌的传承中发挥了关键作用，是该项目的代表性传承人。','精通壮族三声部民歌的高、中、低三个声部演唱，能组织和指导三声部民歌的排演。2025年入选第六批国家级代表性传承人。','第六批国家级非物质文化遗产代表性传承人（2025年认定）',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(35,'CCR-013','欧玉梅','1','1962-01-01',NULL,'瑶族',NULL,32,'瑶族蝴蝶歌','1',NULL,'451123','广西贺州市富川瑶族自治县',NULL,'13800000013',NULL,NULL,'出生于富川瑶族自治县瑶族聚居区，自幼受瑶族蝴蝶歌文化熏陶，师从多位瑶族歌师学习蝴蝶歌演唱技艺。','精通瑶族蝴蝶歌的二声部对唱技艺，能演唱数百首传统蝴蝶歌曲目。2025年入选第六批国家级代表性传承人。','第六批国家级非物质文化遗产代表性传承人（2025年认定）',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(36,'CCR-014','黄志元','0','1958-01-01',NULL,'壮族',NULL,33,'壮剧','1',NULL,'451000','广西百色市',NULL,'13800000014',NULL,NULL,'自幼在壮剧文化环境中成长，师从多位壮剧名家学习表演艺术，长期在广西壮剧团从事壮剧表演和教学工作。','精通壮剧的唱、做、念、舞，对南路壮剧和北路壮剧均有深入研究。2025年入选第六批国家级代表性传承人。','第六批国家级非物质文化遗产代表性传承人（2025年认定）',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(37,'CCR-015','龙付孙','0','1965-01-01',NULL,'汉族',NULL,34,'桂林米粉制作技艺','1',NULL,'450300','广西桂林市',NULL,'13800000015',NULL,NULL,'出生于桂林市米粉世家，自幼跟随家族长辈学习桂林米粉传统制作技艺，在选米、制粉、卤水配制等方面继承了传统工艺精髓。','精通桂林米粉制作全套传统工艺，尤其在卤水配制方面有独到秘方。2025年入选第六批国家级代表性传承人。','第六批国家级非物质文化遗产代表性传承人（2025年认定）',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(38,'CCR-016','韦洁群','1','1958-01-01',NULL,'汉族',NULL,29,'六堡茶制作技艺','1',NULL,'450421','广西梧州市苍梧县',NULL,'13800000016',NULL,NULL,'出生于苍梧县六堡镇制茶世家，自幼跟随家族长辈学习六堡茶制作技艺，完整掌握传统六堡茶从采摘到陈化的全套制作工艺。','精通六堡茶传统制作的杀青、揉捻、堆闷、复揉、干燥、渥堆、汽蒸、压制成型、陈化等全部工序，对六堡茶品质鉴别有极高造诣。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(39,'CCR-017','唐云','1','1955-01-01',NULL,'汉族',NULL,27,'彩调','1',NULL,'450300','广西桂林市',NULL,'13800000017',NULL,NULL,'自幼喜爱彩调艺术，师从多位彩调名家学艺。长期在广西彩调剧团从事彩调表演和教学工作，为彩调艺术的传承发展做出重要贡献。','精通彩调的唱腔、表演和编导，对彩调传统剧目和创新剧目均有深入研究。代表作品多次在全国地方戏展演中获奖。','国家级非物质文化遗产代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(40,'CCR-018','牙运永','0','1960-01-01',NULL,'壮族',NULL,25,'壮族铜鼓习俗','2',NULL,'451224','广西河池市东兰县',NULL,'13800000018',NULL,NULL,'东兰县中学美术教师，1989年开始研发音乐铜鼓，2008年制造出中国第一套五声音阶铜鼓，获得10项国家发明专利。','精通铜鼓铸造工艺和音律研究，在传统铜鼓基础上创新研发了五声音阶铜鼓，使铜鼓能演奏现代音乐作品。','自治区级非遗代表性传承人。获得10项国家发明专利，制造中国第一套五声音阶铜鼓。',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(41,'CCR-019','李人帡','0','1949-01-01',NULL,'汉族',NULL,24,'钦州坭兴陶烧制技艺','1',NULL,'450700','广西钦州市',NULL,'13800000019',NULL,NULL,'出生于钦州制陶世家，自幼跟随父辈学习坭兴陶传统制作工艺，是坭兴陶雕刻艺术的杰出代表，被誉为\"坭兴陶艺术泰斗\"。','精通坭兴陶传统制作和雕刻工艺，创作了大量坭兴陶艺术精品。作品被中国工艺美术馆、广西博物馆等机构收藏。','中国工艺美术大师、国家级非遗代表性传承人',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL),(42,'CCR-020','石濡菲','1','1985-01-01',NULL,'汉族',NULL,29,'六堡茶制作技艺','2',NULL,'450421','广西梧州市苍梧县',NULL,'13800000020',NULL,NULL,'苍梧县六堡镇人，师从国家级传承人韦洁群学习六堡茶制作技艺，是六堡茶制作技艺的新生代传承人，致力于传统制茶工艺的传承与创新。','精通六堡茶传统手工制作技艺，在继承传统的基础上探索茶叶品质提升和产品创新，推动六堡茶走向更广阔市场。','自治区级非遗代表性传承人，全国人大代表',NULL,'4',NULL,NULL,'0','0','admin','2026-04-07 03:16:00','',NULL,NULL);
/*!40000 ALTER TABLE `ich_inheritor` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_media_resource`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_media_resource` (
  `resource_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `business_type` varchar(50) NOT NULL COMMENT '????',
  `business_id` bigint NOT NULL COMMENT '??ID',
  `resource_type` varchar(20) NOT NULL COMMENT '????',
  `resource_name` varchar(200) DEFAULT NULL COMMENT '????',
  `original_name` varchar(200) DEFAULT NULL COMMENT '?????',
  `file_suffix` varchar(20) DEFAULT NULL COMMENT '????',
  `file_size` bigint DEFAULT '0' COMMENT '????????',
  `file_path` varchar(500) NOT NULL COMMENT '????',
  `file_url` varchar(500) NOT NULL COMMENT '????URL',
  `thumbnail_url` varchar(500) DEFAULT NULL COMMENT '???URL',
  `duration` int DEFAULT NULL COMMENT '?????',
  `sort_order` int DEFAULT '0' COMMENT '????',
  `is_cover` tinyint(1) DEFAULT '0' COMMENT '????',
  `description` varchar(500) DEFAULT NULL COMMENT '????',
  `upload_by` varchar(64) DEFAULT NULL COMMENT '???ID',
  `upload_time` datetime DEFAULT NULL COMMENT '????',
  `status` char(1) DEFAULT '0' COMMENT '??',
  `del_flag` char(1) DEFAULT '0' COMMENT '????',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`resource_id`),
  KEY `idx_business` (`business_type`,`business_id`),
  KEY `idx_type` (`resource_type`),
  KEY `idx_upload` (`upload_by`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='??????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_media_resource` WRITE;
/*!40000 ALTER TABLE `ich_media_resource` DISABLE KEYS */;
INSERT INTO `ich_media_resource` VALUES (8,'PROJECT',20,'IMAGE','liusanjie_cover_20260408A001.jpg','刘三姐歌谣封面图.jpg','jpg',2129147,'D:/ruoyi/uploadPath/upload/2026/04/08/liusanjie_cover_20260408A001.jpg','/profile/upload/2026/04/08/liusanjie_cover_20260408A001.jpg',NULL,NULL,1,1,'刘三姐在广西桂林漓江畔演唱壮族歌谣的水彩画风格展示图','admin','2026-04-08 14:11:37','0','0','2026-04-08 14:11:37'),(9,'PROJECT',20,'IMAGE','liusanjie_gallery1_20260408A002.jpg','壮族歌谣传承展示.jpg','jpg',2076879,'D:/ruoyi/uploadPath/upload/2026/04/08/liusanjie_gallery1_20260408A002.jpg','/profile/upload/2026/04/08/liusanjie_gallery1_20260408A002.jpg',NULL,NULL,2,0,'壮族妇女在漓江边进行传统歌谣演唱传承展示','admin','2026-04-08 14:11:37','0','0','2026-04-08 14:11:37'),(10,'PROJECT',20,'VIDEO','impression_liusanjie.mp4','印象刘三姐三月三壮乡歌圩节.mp4','mp4',0,'https://www.bilibili.com/video/BV1WaX6YZEfQ/','https://www.bilibili.com/video/BV1WaX6YZEfQ/',NULL,NULL,3,0,'印象刘三姐三月三壮乡歌圩节演出视频','admin','2026-04-08 14:11:37','0','0','2026-04-08 14:11:37'),(11,'PROJECT',21,'IMAGE','gewei_cover_20260408A003.jpg','壮族歌圩活动封面图.jpg','jpg',2209554,'D:/ruoyi/uploadPath/upload/2026/04/08/gewei_cover_20260408A003.jpg','/profile/upload/2026/04/08/gewei_cover_20260408A003.jpg',NULL,NULL,1,1,'广西壮族三月三歌圩盛况','admin','2026-04-08 14:11:37','0','0','2026-04-08 14:11:37'),(12,'PROJECT',21,'IMAGE','gewei_gallery1_20260408A004.jpg','三月三歌圩大型庆典.jpg','jpg',2160773,'D:/ruoyi/uploadPath/upload/2026/04/08/gewei_gallery1_20260408A004.jpg','/profile/upload/2026/04/08/gewei_gallery1_20260408A004.jpg',NULL,NULL,2,0,'壮族三月三歌圩大型庆典活动全景','admin','2026-04-08 14:11:37','0','0','2026-04-08 14:11:37'),(13,'PROJECT',21,'IMAGE','gewei_gallery2_20260408A005.jpg','壮族对歌场景.jpg','jpg',2104668,'D:/ruoyi/uploadPath/upload/2026/04/08/gewei_gallery2_20260408A005.jpg','/profile/upload/2026/04/08/gewei_gallery2_20260408A005.jpg',NULL,NULL,3,0,'壮族青年男女在竹林间进行传统对歌','admin','2026-04-08 14:11:37','0','0','2026-04-08 14:11:37'),(14,'PROJECT',21,'VIDEO','gewei_bilibili.mp4','壮族歌圩三月三活动视频.mp4','mp4',0,'https://www.bilibili.com/video/BV1WaX6YZEfQ/','https://www.bilibili.com/video/BV1WaX6YZEfQ/',NULL,NULL,4,0,'印象刘三姐三月三壮乡歌圩节精彩片段','admin','2026-04-08 14:11:37','0','0','2026-04-08 14:11:37'),(15,'PROJECT',4,'IMAGE','?????','luosifen_01.png','png',0,'/upload/2026/04/10/luosifen_01.png','/profile/upload/2026/04/10/luosifen_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(16,'PROJECT',22,'IMAGE','??????-????','zhuangzu_zhijin_01.png','png',0,'/upload/2026/04/10/zhuangzu_zhijin_01.png','/profile/upload/2026/04/10/zhuangzu_zhijin_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(17,'PROJECT',22,'IMAGE','??????-????','zhuangzu_zhijin_02.png','png',0,'/upload/2026/04/10/zhuangzu_zhijin_02.png','/profile/upload/2026/04/10/zhuangzu_zhijin_02.png',NULL,NULL,1,0,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(18,'PROJECT',23,'IMAGE','????-????','dongzu_dage_01.png','png',0,'/upload/2026/04/10/dongzu_dage_01.png','/profile/upload/2026/04/10/dongzu_dage_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(19,'PROJECT',23,'IMAGE','????-????','dongzu_dage_02.png','png',0,'/upload/2026/04/10/dongzu_dage_02.png','/profile/upload/2026/04/10/dongzu_dage_02.png',NULL,NULL,1,0,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(20,'PROJECT',24,'IMAGE','?????-????','nixingtao_01.png','png',0,'/upload/2026/04/10/nixingtao_01.png','/profile/upload/2026/04/10/nixingtao_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(21,'PROJECT',24,'IMAGE','?????-????','nixingtao_02.png','png',0,'/upload/2026/04/10/nixingtao_02.png','/profile/upload/2026/04/10/nixingtao_02.png',NULL,NULL,1,0,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(22,'PROJECT',25,'IMAGE','????-?????','tonggu_01.png','png',0,'/upload/2026/04/10/tonggu_01.png','/profile/upload/2026/04/10/tonggu_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(23,'PROJECT',25,'IMAGE','????-????','tonggu_02.png','png',0,'/upload/2026/04/10/tonggu_02.png','/profile/upload/2026/04/10/tonggu_02.png',NULL,NULL,1,0,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(24,'PROJECT',26,'IMAGE','?????-????','duxianqin_01.png','png',0,'/upload/2026/04/10/duxianqin_01.png','/profile/upload/2026/04/10/duxianqin_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(25,'PROJECT',26,'IMAGE','?????-????','duxianqin_02.png','png',0,'/upload/2026/04/10/duxianqin_02.png','/profile/upload/2026/04/10/duxianqin_02.png',NULL,NULL,1,0,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(26,'PROJECT',27,'IMAGE','??-????','caidiao_01.png','png',0,'/upload/2026/04/10/caidiao_01.png','/profile/upload/2026/04/10/caidiao_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(27,'PROJECT',28,'IMAGE','??????-???','dongzu_mugou_01.png','png',0,'/upload/2026/04/10/dongzu_mugou_01.png','/profile/upload/2026/04/10/dongzu_mugou_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(28,'PROJECT',29,'IMAGE','???-????','liubaocha_01.png','png',0,'/upload/2026/04/10/liubaocha_01.png','/profile/upload/2026/04/10/liubaocha_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(29,'PROJECT',29,'IMAGE','???-????','liubaocha_02.png','png',0,'/upload/2026/04/10/liubaocha_02.png','/profile/upload/2026/04/10/liubaocha_02.png',NULL,NULL,1,0,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(30,'PROJECT',30,'IMAGE','???-????','buluotuo_01.png','png',0,'/upload/2026/04/10/buluotuo_01.png','/profile/upload/2026/04/10/buluotuo_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(31,'PROJECT',31,'IMAGE','???????-??','sanshengbu_01.png','png',0,'/upload/2026/04/10/sanshengbu_01.png','/profile/upload/2026/04/10/sanshengbu_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(32,'PROJECT',32,'IMAGE','?????-??','hudiege_01.png','png',0,'/upload/2026/04/10/hudiege_01.png','/profile/upload/2026/04/10/hudiege_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(33,'PROJECT',33,'IMAGE','??-????','zhuangju_01.png','png',0,'/upload/2026/04/10/zhuangju_01.png','/profile/upload/2026/04/10/zhuangju_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(34,'PROJECT',34,'IMAGE','????????','guilin_mifen_01.png','png',0,'/upload/2026/04/10/guilin_mifen_01.png','/profile/upload/2026/04/10/guilin_mifen_01.png',NULL,NULL,0,1,NULL,NULL,NULL,'0','0','2026-04-12 22:36:35'),(35,'PROJECT',4,'IMAGE','柳州螺蛳粉-制作场景','luosifen_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/luosifen_02.png','/profile/upload/2026/04/12/luosifen_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(36,'PROJECT',27,'IMAGE','彩调-舞台表演','caidiao_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/caidiao_02.png','/profile/upload/2026/04/12/caidiao_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(37,'PROJECT',28,'IMAGE','侗族风雨桥全景','dongzu_mugou_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/dongzu_mugou_02.png','/profile/upload/2026/04/12/dongzu_mugou_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(38,'PROJECT',30,'IMAGE','布洛陀祭祀仪式','buluotuo_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/buluotuo_02.png','/profile/upload/2026/04/12/buluotuo_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(39,'PROJECT',31,'IMAGE','壮族三声部民歌-演唱场景','sanshengbu_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/sanshengbu_02.png','/profile/upload/2026/04/12/sanshengbu_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(40,'PROJECT',32,'IMAGE','瑶族蝴蝶歌-对唱表演','hudiege_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/hudiege_02.png','/profile/upload/2026/04/12/hudiege_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(41,'PROJECT',33,'IMAGE','壮剧-武戏表演','zhuangju_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/zhuangju_02.png','/profile/upload/2026/04/12/zhuangju_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(42,'PROJECT',34,'IMAGE','桂林米粉-传统老店','guilin_mifen_02.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/guilin_mifen_02.png','/profile/upload/2026/04/12/guilin_mifen_02.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(43,'PROJECT',4,'VIDEO','柳州螺蛳粉纪录片',NULL,NULL,0,'https://www.bilibili.com/video/BV1aE411M7VN/','https://www.bilibili.com/video/BV1aE411M7VN/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(44,'PROJECT',22,'VIDEO','千年壮锦绽放时代芳华',NULL,NULL,0,'https://www.bilibili.com/video/BV1Ys4y1e7Rn/','https://www.bilibili.com/video/BV1Ys4y1e7Rn/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(45,'PROJECT',23,'VIDEO','侗族大歌-天籁之声',NULL,NULL,0,'https://www.bilibili.com/video/BV1ZV411U7Ka/','https://www.bilibili.com/video/BV1ZV411U7Ka/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(46,'PROJECT',24,'VIDEO','国家非遗坭兴陶',NULL,NULL,0,'https://www.bilibili.com/video/BV1DE411o72Q/','https://www.bilibili.com/video/BV1DE411o72Q/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(47,'PROJECT',25,'VIDEO','铜鼓：鼓韵传承奏新乐',NULL,NULL,0,'https://www.bilibili.com/video/BV1Ps4y1F7nL/','https://www.bilibili.com/video/BV1Ps4y1F7nL/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(48,'PROJECT',26,'VIDEO','京族独弦琴艺术传承',NULL,NULL,0,'https://www.bilibili.com/video/BV1v94y127tE/','https://www.bilibili.com/video/BV1v94y127tE/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(49,'PROJECT',27,'VIDEO','广西彩调双采莲',NULL,NULL,0,'https://www.bilibili.com/video/BV1G142167cd/','https://www.bilibili.com/video/BV1G142167cd/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(50,'PROJECT',28,'VIDEO','侗族木构建筑营造技艺',NULL,NULL,0,'https://www.bilibili.com/video/BV1WaX6YZEfQ/','https://www.bilibili.com/video/BV1WaX6YZEfQ/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(51,'PROJECT',29,'VIDEO','六堡茶制作工艺详解',NULL,NULL,0,'https://www.bilibili.com/video/BV1aE411M7VN/','https://www.bilibili.com/video/BV1aE411M7VN/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(52,'PROJECT',30,'VIDEO','布洛陀文化探秘',NULL,NULL,0,'https://www.bilibili.com/video/BV1WaX6YZEfQ/','https://www.bilibili.com/video/BV1WaX6YZEfQ/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(53,'PROJECT',31,'VIDEO','壮族三声部民歌合唱',NULL,NULL,0,'https://www.bilibili.com/video/BV1ZV411U7Ka/','https://www.bilibili.com/video/BV1ZV411U7Ka/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(54,'PROJECT',32,'VIDEO','瑶族蝴蝶歌非遗纪录',NULL,NULL,0,'https://www.bilibili.com/video/BV1j841117Xk/','https://www.bilibili.com/video/BV1j841117Xk/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(55,'PROJECT',33,'VIDEO','广西壮剧经典折子戏',NULL,NULL,0,'https://www.bilibili.com/video/BV1G142167cd/','https://www.bilibili.com/video/BV1G142167cd/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(56,'PROJECT',34,'VIDEO','桂林米粉制作技艺',NULL,NULL,0,'https://www.bilibili.com/video/BV1aE411M7VN/','https://www.bilibili.com/video/BV1aE411M7VN/',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(57,'INHERITOR',23,'IMAGE','刘三姐山歌对唱图','inheritor_xieqingliang_liusanjie.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_xieqingliang_liusanjie.png','/profile/upload/2026/04/12/inheritor_xieqingliang_liusanjie.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(58,'INHERITOR',24,'IMAGE','壮族歌圩盛会场景','inheritor_liuzhengcheng_gewei.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_liuzhengcheng_gewei.png','/profile/upload/2026/04/12/inheritor_liuzhengcheng_gewei.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(59,'INHERITOR',25,'IMAGE','壮锦精品织物','inheritor_tanxiangguang_zhuangjin.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png','/profile/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(60,'INHERITOR',26,'IMAGE','壮锦织造作品','inheritor_tanxiangguang_zhuangjin.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png','/profile/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(61,'INHERITOR',27,'IMAGE','侗族大歌鼓楼演唱','inheritor_qinnaihao_dongzudage.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png','/profile/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(62,'INHERITOR',28,'IMAGE','侗族大歌合唱场景','inheritor_qinnaihao_dongzudage.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png','/profile/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(63,'INHERITOR',29,'IMAGE','坭兴陶窑变茶壶精品','inheritor_lujingping_nixingtao.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_lujingping_nixingtao.png','/profile/upload/2026/04/12/inheritor_lujingping_nixingtao.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(64,'INHERITOR',30,'IMAGE','壮族铜鼓文物','inheritor_weiqichu_tonggu.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weiqichu_tonggu.png','/profile/upload/2026/04/12/inheritor_weiqichu_tonggu.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(65,'INHERITOR',31,'IMAGE','京族独弦琴演奏','inheritor_suchunfa_duxianqin.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_suchunfa_duxianqin.png','/profile/upload/2026/04/12/inheritor_suchunfa_duxianqin.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(66,'INHERITOR',32,'IMAGE','侗族鼓楼榫卯结构','inheritor_yangsiyu_mugou.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_yangsiyu_mugou.png','/profile/upload/2026/04/12/inheritor_yangsiyu_mugou.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(67,'INHERITOR',33,'IMAGE','布洛陀经诗古籍','inheritor_qinanye_buluotuo.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_qinanye_buluotuo.png','/profile/upload/2026/04/12/inheritor_qinanye_buluotuo.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(68,'INHERITOR',34,'IMAGE','壮族三声部民歌乐谱','inheritor_mohuamei_sanshengbu.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_mohuamei_sanshengbu.png','/profile/upload/2026/04/12/inheritor_mohuamei_sanshengbu.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(69,'INHERITOR',35,'IMAGE','瑶族蝴蝶银饰与刺绣','inheritor_ouyumei_hudiege.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_ouyumei_hudiege.png','/profile/upload/2026/04/12/inheritor_ouyumei_hudiege.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(70,'INHERITOR',36,'IMAGE','壮剧戏服道具展示','inheritor_huangzhiyuan_zhuangju.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_huangzhiyuan_zhuangju.png','/profile/upload/2026/04/12/inheritor_huangzhiyuan_zhuangju.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(71,'INHERITOR',37,'IMAGE','桂林米粉传统制作','inheritor_longfusun_mifen.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_longfusun_mifen.png','/profile/upload/2026/04/12/inheritor_longfusun_mifen.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(72,'INHERITOR',38,'IMAGE','六堡茶陈化仓库','inheritor_weijiequn_liubaocha.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weijiequn_liubaocha.png','/profile/upload/2026/04/12/inheritor_weijiequn_liubaocha.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(73,'INHERITOR',39,'IMAGE','彩调表演道具','inheritor_tangyun_caidiao.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_tangyun_caidiao.png','/profile/upload/2026/04/12/inheritor_tangyun_caidiao.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(74,'INHERITOR',40,'IMAGE','壮族铜鼓传世珍品','inheritor_weiqichu_tonggu.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weiqichu_tonggu.png','/profile/upload/2026/04/12/inheritor_weiqichu_tonggu.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(75,'INHERITOR',41,'IMAGE','坭兴陶窑变精品','inheritor_lujingping_nixingtao.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_lujingping_nixingtao.png','/profile/upload/2026/04/12/inheritor_lujingping_nixingtao.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00'),(76,'INHERITOR',42,'IMAGE','六堡茶传统制作','inheritor_weijiequn_liubaocha.png','png',0,'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weijiequn_liubaocha.png','/profile/upload/2026/04/12/inheritor_weijiequn_liubaocha.png',NULL,NULL,0,0,NULL,'admin',NULL,'0','0','2026-04-13 00:34:00');
/*!40000 ALTER TABLE `ich_media_resource` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_project` (
  `project_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `project_no` varchar(50) NOT NULL COMMENT '????',
  `project_name` varchar(200) NOT NULL COMMENT '????',
  `project_category` varchar(50) DEFAULT NULL COMMENT '????',
  `protection_level` varchar(20) DEFAULT NULL COMMENT '?????1??? 2???? 3?? 4???',
  `batch_no` varchar(50) DEFAULT NULL COMMENT '???',
  `region_code` varchar(20) NOT NULL COMMENT '??????',
  `region_name` varchar(100) DEFAULT NULL COMMENT '??????',
  `ethnic_group` varchar(50) DEFAULT NULL COMMENT '????',
  `pattern_type` varchar(100) DEFAULT NULL COMMENT '????',
  `project_intro` text COMMENT '????',
  `project_content` longtext COMMENT '?????????',
  `protection_measures` text COMMENT '????',
  `inheritance_status` text COMMENT '????',
  `historical_origin` text COMMENT '????',
  `current_status` varchar(20) DEFAULT '0' COMMENT '?????0?? 1???? 2???? 3???? 4????? 5??? -1????',
  `submit_by` varchar(64) DEFAULT NULL COMMENT '???ID',
  `submit_time` datetime DEFAULT NULL COMMENT '????',
  `publish_time` datetime DEFAULT NULL COMMENT '????',
  `view_count` int DEFAULT '0' COMMENT '????',
  `is_top` tinyint(1) DEFAULT '0' COMMENT '?????0? 1??',
  `cover_image` varchar(500) DEFAULT NULL COMMENT '????URL',
  `status` char(1) DEFAULT '0' COMMENT '???0?? 1???',
  `del_flag` char(1) DEFAULT '0' COMMENT '?????0???? 2?????',
  `create_by` varchar(64) DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`project_id`),
  UNIQUE KEY `idx_project_no` (`project_no`),
  KEY `idx_category` (`project_category`),
  KEY `idx_region` (`region_code`),
  KEY `idx_status` (`current_status`),
  KEY `idx_level` (`protection_level`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_project` WRITE;
/*!40000 ALTER TABLE `ich_project` DISABLE KEYS */;
INSERT INTO `ich_project` VALUES (4,'GX202604077881','柳州螺蛳粉制作技艺','8','1',NULL,'450200','广西柳州市','汉族',NULL,NULL,NULL,'2025年1月24日，广西壮族自治区商务厅介绍，广西一企业生产的螺蛳粉产品近日通过印度尼西亚乌拉玛委员会清真产品保证执行局的清真认证，这是印尼清真产品保证执行局颁发的全球首张螺蛳粉清真认证证书。','2019年3月21日，螺蛳粉发源地广西柳州官方表示，感谢海外友人的关心，螺蛳粉是广西非遗，正逐步申请国家和世界级非遗。\n2021年5月24日，广西壮族自治区柳州市申报的柳州螺蛳粉制作技艺经国务院批准列入第五批国家级非物质文化遗产代表性项目名录。\n',NULL,'4','1','2026-04-07 02:44:34','2026-04-22 05:55:26',0,0,'/profile/upload/2026/04/10/luosifen_01.png','0','0','','2018-06-15 10:30:00','',NULL,'无'),(20,'GX-ML-001','刘三姐歌谣','1','1','第一批','451200','广西河池市','壮族',NULL,'刘三姐歌谣是流传于广西宜州及周边地区的壮族民间歌谣，分为生活歌、生产歌、爱情歌、仪式歌、谜语歌、故事歌及创世古歌七大类，被誉为壮族\"歌仙\"文化的核心载体。',NULL,'2006年列入第一批国家级非物质文化遗产名录。南宁市民族文化艺术研究院为保护单位，开展传承人培训、歌谣记录整理等工作。','因传统\"倚歌择配\"社会基础消失及强势文化冲击，后继乏人，传承面临一定挑战。目前通过学校传承、歌圩活动等方式积极保护。','壮族民间认为\"歌圩\"是由刘三姐传歌形成的，刘三姐被视为壮族\"歌仙\"。宜州市被认同为刘三姐的故乡，相关歌谣传承已逾千年，具有\"以歌代言\"的诗性特点和鲜明民族性。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',1300,1,'/profile/upload/2026/04/08/liusanjie_cover_20260408A001.jpg','0','0','admin','2019-03-20 09:15:00','',NULL,NULL),(21,'GX-MS-001','壮族歌圩','10','1','第一批','450100','广西南宁市','壮族',NULL,'壮族歌圩是壮族群众在特定时间、地点举行的节日性聚会歌唱活动，壮语称为\"圩欢\"\"圩逢\"\"笼峒\"\"窝坡\"等，是壮族社会传统文化活动中最重要、最具影响力的文化空间。',NULL,'2006年5月列入首批国家级非遗名录。广西每年举办\"壮族三月三\"系列活动，融合传统与现代表达，年均参与人数超千万。','以青年男女交情（倚歌择配）、赛歌赏歌为主，兼有戏剧、曲艺、体育等文化娱乐活动。如今\"壮族三月三\"已成为广西法定节假日，传承态势良好。','壮族歌圩历史悠久，春季歌圩以三四月间为最盛，农历三月初三举办最多；秋季歌圩集中于农历八九月。每处歌圩一般在相对固定的地方举行，是壮族人民千百年来的文化传统。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',2356,1,'/profile/upload/2026/04/08/gewei_cover_20260408A003.jpg','0','0','admin','2019-09-08 14:20:00','',NULL,NULL),(22,'GX-JY-001','壮族织锦技艺','8','1','第一批','451000','广西百色市','壮族',NULL,'壮锦与云锦、蜀锦、宋锦并称中国四大名锦，是唯一的少数民族织锦。壮锦以棉纱为经、丝绒为纬，采用通经断纬的织造方法，图案生动、色彩斑斓，被誉为广西文化的\"活化石\"。',NULL,'2006年列入第一批国家级非遗名录。通过校企合作、建设传习基地等方式推动传承，壮锦元素已融入现代时尚产品设计。','全套工艺包含纺线、染线、浆线、卷纱、拉纱、梳纱、穿棕穿扣、结花板织锦8道工序。熟练织娘3天才能织1米，复杂纹案1天仅能织10厘米，故有\"寸锦寸金\"之说。','壮族织锦技艺始于汉代、成熟于唐宋、繁荣于明清，传承历史逾千年。宋代《桂海虞衡志》已有\"壮锦\"的明确记载。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',1561,0,'/profile/upload/2026/04/10/zhuangzu_zhijin_01.png','0','0','admin','2020-04-12 11:45:00','',NULL,NULL),(23,'GX-YY-001','侗族大歌','2','1','第一批','450200','广西柳州市','侗族',NULL,'侗族大歌侗语称\"嘎老\"，是侗族多声部民间合唱艺术，无指挥、无伴奏，多在节日时由男女歌队在鼓楼或火塘边对唱。2009年列入联合国教科文组织人类非物质文化遗产代表作名录。',NULL,'2006年列入第一批国家级非遗名录，2009年列入联合国人类非遗代表作名录。三江县建有侗族大歌传习基地，定期举办大歌比赛。','侗族大歌是侗族社会结构、婚恋关系、文化传承和精神生活的重要组成部分。目前三江侗族自治县积极开展传承活动，中小学开设侗族大歌课程。','侗族大歌历史悠久，宋代已有成熟形态。分为鼓楼大歌、声音大歌、童声大歌、叙事大歌等多种形式，被国际音乐界誉为\"天籁之音\"，颠覆了中国民间音乐\"只有单声部\"的学术定论。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',3123,1,'/profile/upload/2026/04/10/dongzu_dage_01.png','0','0','admin','2020-11-25 16:30:00','',NULL,NULL),(24,'GX-JY-002','钦州坭兴陶烧制技艺','8','1','第二批','450700','广西钦州市','汉族',NULL,'钦州坭兴陶与江苏宜兴紫砂陶、云南建水陶、四川荣昌陶并称\"中国四大名陶\"。以钦江两岸特有紫红陶土为原料，取东岸软白泥、西岸硬红泥按4:6比例混合，\"东泥软为肉，西泥硬为骨\"。',NULL,'2008年列入第二批国家级非遗名录。截至2023年行业企业900家，从业人员约1.77万人，产值约18.55亿元，品牌价值24.79亿元。','坭兴陶最独特的是\"窑变\"艺术——在1100°C-1200°C高温下自然烧成，偶然形成天蓝、古铜、虎纹等色泽，有\"中国一绝\"之称。民间有\"火中求宝、难得一件\"之说。','钦州坭兴陶至今已有1300多年历史，起源于唐代，兴盛于清朝咸丰年间。1915年在巴拿马太平洋万国博览会上荣获金牌奖。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',1890,0,'/profile/upload/2026/04/10/nixingtao_01.png','0','0','admin','2021-02-18 08:50:00','',NULL,NULL),(25,'GX-MS-002','壮族铜鼓习俗','10','1','第一批','451200','广西河池市','壮族',NULL,'铜鼓是壮族最具代表性的文化符号，广西河池市是世界铜鼓之乡，拥有传世铜鼓1400多面，占全世界馆藏量的一半以上。壮族铜鼓习俗包括铜鼓铸造、铜鼓舞蹈、铜鼓祭祀等。',NULL,'2006年列入第一批国家级非遗名录。河池市建设铜鼓文化生态保护区，定期举办铜鼓文化节，推动铜鼓文化保护与发展。','韦启初研发的\"韦氏铜鼓铸造法\"经过218次冶金试验成功，其铸造厂年产铜鼓两万面，产品远销东南亚及欧美。传统铜鼓打击技艺仍在东兰、南丹等地广泛传承。','铜鼓在广西的使用历史超过2000年，是壮族历史的\"活化石\"。东兰县、河池市等地至今保存着丰富的铜鼓文化，铜鼓在壮族的节庆、祭祀、丧葬等活动中不可或缺。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',1450,0,'/profile/upload/2026/04/10/tonggu_01.png','0','0','admin','2021-07-05 13:10:00','',NULL,NULL),(26,'GX-YY-002','京族独弦琴艺术','2','1','第三批','450600','广西防城港市','京族',NULL,'京族独弦琴艺术是京族特有的传统音乐艺术，主要分布在广西东兴市的\"京族三岛\"（巫头、万尾、山心）。独弦琴因仅用一根弦演奏而得名，音色优美独特，极具民族特色。',NULL,'2011年列入第三批国家级非遗名录。东兴市建有京族文化博物馆，定期举办京族哈节等活动展示独弦琴艺术。','京族独弦琴艺术在东兴市京族三岛地区传承较好，苏春发等传承人长期致力于独弦琴教学推广。当地中小学开设独弦琴兴趣班。','独弦琴是京族人民在长期海洋生活中创造的独特乐器，历史悠久。独弦琴因制作材质分竹制和木制两种，演奏采用坐式或站式姿势，右手持挑棒弹奏，左手握摇杆改变弦的张力。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',980,0,'/profile/upload/2026/04/10/duxianqin_01.png','0','0','admin','2021-10-22 15:40:00','',NULL,NULL),(27,'GX-XJ-001','彩调','4','1','第一批','450300','广西桂林市','汉族',NULL,'彩调是广西流传最广、最具乡土气息的地方戏剧剧种，因唱腔中常用\"哪嗬咿嗬嗨\"为衬词而得名。主要流传在桂林、柳州、河池、百色等地区，代表性剧目《刘三姐》享誉海内外。',NULL,'2006年列入第一批国家级非遗名录。广西彩调剧团坚持送戏下乡、创编新剧目，将传统剧种与现代题材结合。','彩调传承面临年轻观众流失的挑战，但通过创新剧目、进校园、进社区等方式积极推广。柳州、桂林等地仍有活跃的彩调演出团体。','彩调起源于清代中叶，由桂林地区的民间小调发展而来，吸收了桂剧、湖南花鼓戏等元素。经过200多年发展，彩调形成了唱、做、念、舞完整的表演体系。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',760,0,'/profile/upload/2026/04/10/caidiao_01.png','0','0','admin','2022-01-10 10:05:00','',NULL,NULL),(28,'GX-JY-003','侗族木构建筑营造技艺','8','1','第一批','450200','广西柳州市','侗族',NULL,'侗族木构建筑营造技艺以鼓楼、风雨桥、民居为代表，不用一钉一铆，全凭榫卯连接，体现了侗族人民高超的建筑智慧。三江侗族自治县拥有中国最完整的侗族建筑群。',NULL,'2006年列入第一批国家级非遗名录。三江侗族自治县对现存鼓楼、风雨桥实施保护修缮，并列入全国重点文物保护单位。','杨似玉等传承人已收徒200多人，其中七八十人已成为独立的\"掌墨师\"。三江县建有侗族木构建筑传习所，定期培训年轻工匠。','侗族木构建筑营造技艺代代相传，传承人称为\"掌墨师\"。香港回归时，广西赠送香港特别行政区的\"同心桥\"模型即出自国家级传承人杨似玉之手。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',1230,0,'/profile/upload/2026/04/10/dongzu_mugou_01.png','0','0','admin','2022-05-28 12:30:00','',NULL,NULL),(29,'GX-JY-004','六堡茶制作技艺','8','1','第四批','450400','广西梧州市','汉族',NULL,'六堡茶制作技艺是广西梧州市苍梧县六堡镇的传统制茶技艺。六堡茶属黑茶类，以\"红、浓、陈、醇\"四绝著称，具有独特的槟榔香味。2022年列入联合国教科文组织人类非物质文化遗产代表作名录。',NULL,'2014年列入第四批国家级非遗名录，2022年列入联合国人类非遗代表作名录。梧州市六堡茶年综合产值超200亿元。','六堡茶制作技艺包括杀青、初揉、堆闷、复揉、干燥、筛选、拼配、渥堆、汽蒸、压制成型、陈化等工序。目前梧州市积极推动六堡茶产业发展，传承态势良好。','六堡茶制作技艺历史悠久，可追溯至1500年前。清代嘉庆年间六堡茶以其独特品质被列为二十四名茶之一，通过\"茶船古道\"远销南洋。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',2686,1,'/profile/upload/2026/04/10/liubaocha_01.png','0','0','admin','2022-08-16 09:55:00','',NULL,NULL),(30,'GX-ML-002','布洛陀','1','1','第一批','451000','广西百色市','壮族',NULL,'布洛陀是壮族先民口头文学中的创世神话，布洛陀被壮族尊为创世始祖、道德始祖和文明始祖。布洛陀口传史诗记述了壮族先民开天辟地、创造万物的故事。',NULL,'2006年列入第一批国家级非遗名录。田阳区每年举办布洛陀民俗文化旅游节，弘扬壮族始祖文化。','布洛陀口传史诗目前仍由民间歌师传唱，覃安业等传承人长期致力于布洛陀经诗的收集、整理和传唱工作。田阳区建有布洛陀文化遗址景区。','布洛陀信仰在壮族地区源远流长，田阳敢壮山被视为布洛陀文化的发祥地。每年农历三月初七至初九，数万群众汇聚敢壮山朝拜祈福。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',890,0,'/profile/upload/2026/04/10/buluotuo_01.png','0','0','admin','2023-03-15 11:20:00','',NULL,NULL),(31,'GX-YY-003','壮族三声部民歌','2','1','第二批','451000','广西百色市','壮族',NULL,'壮族三声部民歌是广西壮族独有的多声部民歌形式，主要流传于百色市马隘、德保县及靖西一带。三个声部和谐配合，曲调优美，是壮族音乐文化的瑰宝。',NULL,'2008年列入第二批国家级非遗名录。百色市通过举办歌圩活动、培训传承人等方式推动传承。','莫花美等传承人在德保县长期从事三声部民歌的传唱和教学。当地学校开设了壮族三声部民歌兴趣课程。','壮族三声部民歌历史悠久，是壮族劳动人民在长期生产生活中创造的独特音乐形式。三个声部分别称为\"高声\"\"中声\"和\"低声\"，各声部旋律独立又互相协调。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',650,0,'/profile/upload/2026/04/10/sanshengbu_01.png','0','0','admin','2023-06-20 14:45:00','',NULL,NULL),(32,'GX-YY-004','瑶族蝴蝶歌','2','1','第三批','451100','广西贺州市','瑶族',NULL,'瑶族蝴蝶歌是广西贺州市富川瑶族自治县瑶族同胞的传统二声部民歌，因歌声婉转优美如蝴蝶翩翩起舞而得名。演唱时两人对唱，声部交织，旋律悠扬。',NULL,'2011年列入第三批国家级非遗名录。富川县每年举办瑶族蝴蝶歌文化节，吸引众多瑶族群众参与。','欧玉梅等传承人在富川县积极传承蝴蝶歌文化。当地通过举办蝴蝶歌比赛、进校园等方式推动传承。','瑶族蝴蝶歌流传于富川瑶族自治县及周边瑶族聚居地区，是瑶族人民在节庆、婚恋、劳动中传唱的民间歌曲，承载了丰富的瑶族文化内涵。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',580,0,'/profile/upload/2026/04/10/hudiege_01.png','0','0','admin','2023-09-10 10:35:00','',NULL,NULL),(33,'GX-XJ-002','壮剧','4','1','第一批','451000','广西百色市','壮族',NULL,'壮剧是壮族人民创造的戏剧艺术，融合了壮族民间文学、音乐、舞蹈、说唱等多种艺术形式。壮剧分为南路壮剧、北路壮剧和师公戏三大流派，以百色地区为主要流传区域。',NULL,'2006年列入第一批国家级非遗名录。百色市建有壮剧传习基地，定期举办壮剧展演活动。','黄志元等传承人长期致力于壮剧的表演、教学和创作。广西壮剧团定期创排新剧目，将传统壮剧与现代题材结合。','壮剧形成于清代乾隆年间，至今已有200多年历史。南路壮剧以靖西、德保为中心，北路壮剧以田林为中心，各具特色。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',720,0,'/profile/upload/2026/04/10/zhuangju_01.png','0','0','admin','2023-12-05 16:15:00','',NULL,NULL),(34,'GX-JY-005','桂林米粉制作技艺','8','1','第五批','450300','广西桂林市','汉族',NULL,'桂林米粉是广西桂林市的传统美食，以其独特的制作工艺和丰富的口味闻名全国。米粉制作包括选米、浸泡、磨浆、蒸粉、晾晒等多道工序，卤水配制是核心技艺。',NULL,'2021年列入第五批国家级非遗名录。桂林市制定《桂林米粉地方标准》，推动桂林米粉品牌化、标准化发展。','龙付孙等传承人坚守传统桂林米粉制作技艺，在用料、制粉、卤水配制等方面保持传统工艺。桂林米粉在全国广泛传播，传承态势良好。','桂林米粉起源于秦代，距今已有2000多年历史。相传秦始皇统一岭南时，北方军士不服水土，当地人以大米制成米粉替代面条，逐渐形成了桂林米粉的独特制作技艺。','4',NULL,'2026-04-07 03:16:00','2026-04-07 03:16:00',3501,1,'/profile/upload/2026/04/10/guilin_mifen_01.png','0','0','admin','2024-02-28 09:40:00','',NULL,NULL),(35,'GX202604071572','鸡仔饼','8','2',NULL,'451300','广西来宾市','壮族',NULL,NULL,NULL,NULL,NULL,NULL,'4','1','2026-04-07 22:52:37','2026-04-22 05:55:05',0,0,NULL,'0','2','','2024-07-15 13:55:00','',NULL,NULL),(36,'GX202604103764','宾阳炮龙','6','4',NULL,'450100','广西南宁市','汉族',NULL,'111111111',NULL,'444444444444','333333333333','222222222','4','103','2026-04-10 01:44:56','2026-04-24 15:12:53',0,0,NULL,'0','2','','2024-11-20 15:25:00','',NULL,NULL),(37,'GX202604108057','2222','3','2',NULL,'450100','广西南宁市','壮族',NULL,'2222222222',NULL,NULL,NULL,NULL,'3','103','2026-04-10 20:18:20',NULL,0,0,NULL,'0','0','','2025-04-10 10:50:00','',NULL,NULL),(38,'GX202604106501','2222','3','2',NULL,'450100','广西南宁市','壮族',NULL,'2222222222',NULL,NULL,NULL,NULL,'1','103','2026-04-10 20:19:07',NULL,0,0,NULL,'0','0','','2025-08-22 14:30:00','',NULL,NULL),(39,'GX202604101912','333333333','1','4','22','450100','广西南宁市','苗族',NULL,'4444444444444',NULL,NULL,NULL,NULL,'2','103','2026-04-10 20:19:30',NULL,0,0,NULL,'0','0','','2026-01-15 11:10:00','',NULL,NULL),(40,'GX202604236156','22331','2','2','540300','450100','广西南宁市','汉族',NULL,'22','444',NULL,'555','33','4','1','2026-04-23 10:57:48','2026-04-23 10:58:27',1,0,NULL,'0','2','','2026-03-20 09:30:00','',NULL,NULL);
/*!40000 ALTER TABLE `ich_project` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ich_visit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ich_visit_log` (
  `log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `business_type` varchar(50) DEFAULT NULL COMMENT '????',
  `business_id` bigint DEFAULT NULL COMMENT '??ID',
  `business_name` varchar(200) DEFAULT NULL COMMENT '????',
  `visit_by` bigint DEFAULT NULL COMMENT '???ID',
  `visit_ip` varchar(128) DEFAULT NULL COMMENT '??IP',
  `visit_location` varchar(255) DEFAULT NULL COMMENT '????',
  `user_agent` varchar(500) DEFAULT NULL COMMENT '???UA',
  `visit_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`log_id`),
  KEY `idx_business` (`business_type`,`business_id`),
  KEY `idx_time` (`visit_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ich_visit_log` WRITE;
/*!40000 ALTER TABLE `ich_visit_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `ich_visit_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_config` (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '????',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '?????Y? N??',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;
INSERT INTO `sys_config` VALUES (1,'????-????????','sys.index.skinName','skin-blue','Y','admin','2026-04-03 04:20:43','',NULL,'?? skin-blue??? skin-green??? skin-purple??? skin-red??? skin-yellow'),(2,'????-??????','sys.user.initPassword','123456','Y','admin','2026-04-03 04:20:43','',NULL,'????? 123456'),(3,'????-?????','sys.index.sideTheme','theme-dark','Y','admin','2026-04-03 04:20:43','',NULL,'????theme-dark?????theme-light'),(4,'????-?????','sys.account.captchaEnabled','true','Y','admin','2026-04-03 04:20:43','',NULL,'??????????true???false???'),(5,'????-??????????','sys.account.registerUser','true','Y','admin','2026-04-03 04:20:43','',NULL,'???????????true???false???'),(6,'????-?????','sys.login.blackIPList','','Y','admin','2026-04-03 04:20:43','',NULL,'????IP????????????;????????*??????');
/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??id',
  `parent_id` bigint DEFAULT '0' COMMENT '???id',
  `region_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??????',
  `region_level` tinyint(1) DEFAULT '0' COMMENT '?????1??? 2? 3? 4??',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `order_num` int DEFAULT '0' COMMENT '????',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '???',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0?? 1???',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0???? 2?????',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='???';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;
INSERT INTO `sys_dept` VALUES (100,0,NULL,0,'0','广西非遗管理中心',0,'管理员','13900000000','admin@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(101,100,NULL,0,'0,100','非遗业务部',1,'张主任','13900000010','ywb@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(102,100,NULL,0,'0,100','展示推广部',2,'李主任','13900000020','tgb@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(103,101,NULL,0,'0,100,101','项目管理科',1,'王科长','13900000011','xmk@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(104,101,NULL,0,'0,100,101','审核评估科',2,'刘科长','13900000012','shk@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(105,101,NULL,0,'0,100,101','传承人服务科',3,'陈科长','13900000013','ccr@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(106,101,NULL,0,'0,100,101','活动组织科',4,'赵科长','13900000014','hdz@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(107,101,NULL,0,'0,100,101','数据信息科',5,'孙科长','13900000015','sjk@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(108,102,NULL,0,'0,100,102','数字展厅科',1,'周科长','13900000021','szt@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(109,102,NULL,0,'0,100,102','宣传推广科',2,'吴科长','13900000022','xctg@gxich.com','0','0','admin','2026-04-03 04:20:43','',NULL),(110,0,NULL,0,'0','数字平台外部账号',10,NULL,NULL,NULL,'0','0','admin','2026-04-24 22:11:38','',NULL),(111,110,NULL,0,'0,110','代表性传承人用户',1,NULL,NULL,NULL,'0','0','admin','2026-04-24 22:11:38','',NULL),(112,110,NULL,0,'0,110','社会公众用户',2,NULL,NULL,NULL,'0','0','admin','2026-04-24 22:11:38','',NULL);
/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_dict_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_data` (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '????',
  `dict_sort` int DEFAULT '0' COMMENT '????',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????????????',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??????',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '?????Y? N??',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '???0?? 1???',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`dict_code`)
) ENGINE=InnoDB AUTO_INCREMENT=196 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_dict_data` WRITE;
/*!40000 ALTER TABLE `sys_dict_data` DISABLE KEYS */;
INSERT INTO `sys_dict_data` VALUES (1,1,'男','0','sys_user_sex','','','Y','0','admin','2026-04-03 04:20:43','',NULL,'性别男'),(2,2,'女','1','sys_user_sex','','','N','0','admin','2026-04-03 04:20:43','',NULL,'性别女'),(3,3,'未知','2','sys_user_sex','','','N','0','admin','2026-04-03 04:20:43','',NULL,'性别未知'),(4,1,'显示','0','sys_show_hide','','primary','Y','0','admin','2026-04-03 04:20:43','',NULL,'显示菜单'),(5,2,'隐藏','1','sys_show_hide','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'隐藏菜单'),(6,1,'正常','0','sys_normal_disable','','primary','Y','0','admin','2026-04-03 04:20:43','',NULL,'正常状态'),(7,2,'停用','1','sys_normal_disable','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'停用状态'),(8,1,'正常','0','sys_job_status','','primary','Y','0','admin','2026-04-03 04:20:43','',NULL,'正常状态'),(9,2,'暂停','1','sys_job_status','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'暂停状态'),(10,1,'默认','DEFAULT','sys_job_group','','','Y','0','admin','2026-04-03 04:20:43','',NULL,'默认分组'),(11,2,'系统','SYSTEM','sys_job_group','','','N','0','admin','2026-04-03 04:20:43','',NULL,'系统分组'),(12,1,'是','Y','sys_yes_no','','primary','Y','0','admin','2026-04-03 04:20:43','',NULL,'系统默认是'),(13,2,'否','N','sys_yes_no','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'系统默认否'),(14,1,'通知','1','sys_notice_type','','warning','Y','0','admin','2026-04-03 04:20:43','',NULL,'通知'),(15,2,'公告','2','sys_notice_type','','success','N','0','admin','2026-04-03 04:20:43','',NULL,'公告'),(16,1,'正常','0','sys_notice_status','','primary','Y','0','admin','2026-04-03 04:20:43','',NULL,'正常状态'),(17,2,'关闭','1','sys_notice_status','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'关闭状态'),(18,99,'其他','0','sys_oper_type','','info','N','0','admin','2026-04-03 04:20:43','',NULL,'其他操作'),(19,1,'新增','1','sys_oper_type','','info','N','0','admin','2026-04-03 04:20:43','',NULL,'新增操作'),(20,2,'修改','2','sys_oper_type','','info','N','0','admin','2026-04-03 04:20:43','',NULL,'修改操作'),(21,3,'删除','3','sys_oper_type','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'删除操作'),(22,4,'授权','4','sys_oper_type','','primary','N','0','admin','2026-04-03 04:20:43','',NULL,'授权操作'),(23,5,'导出','5','sys_oper_type','','warning','N','0','admin','2026-04-03 04:20:43','',NULL,'导出操作'),(24,6,'导入','6','sys_oper_type','','warning','N','0','admin','2026-04-03 04:20:43','',NULL,'导入操作'),(25,7,'强退','7','sys_oper_type','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'强退操作'),(26,8,'生成代码','8','sys_oper_type','','warning','N','0','admin','2026-04-03 04:20:43','',NULL,'生成操作'),(27,9,'清空数据','9','sys_oper_type','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'清空操作'),(28,1,'成功','0','sys_common_status','','primary','N','0','admin','2026-04-03 04:20:43','',NULL,'正常状态'),(29,2,'失败','1','sys_common_status','','danger','N','0','admin','2026-04-03 04:20:43','',NULL,'停用状态'),(148,1,'民间文学','1','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(149,2,'传统音乐','2','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(150,3,'传统舞蹈','3','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(151,4,'传统戏剧','4','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(152,5,'曲艺','5','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(153,6,'传统体育、游艺与杂技','6','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(154,7,'传统美术','7','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(155,8,'传统技艺','8','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(156,9,'传统医药','9','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(157,10,'民俗','10','ich_category','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(158,1,'国家级','1','ich_protection_level','','danger','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(159,2,'自治区级','2','ich_protection_level','','warning','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(160,3,'市级','3','ich_protection_level','','primary','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(161,4,'县级','4','ich_protection_level','','info','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(162,1,'草稿','0','ich_audit_status','','info','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(163,2,'乡镇初审','1','ich_audit_status','','primary','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(164,3,'县级复审','2','ich_audit_status','','primary','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(165,4,'市级终审','3','ich_audit_status','','warning','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(166,5,'已发布','4','ich_audit_status','','success','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(167,6,'已归档','5','ich_audit_status','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(168,7,'已驳回','-1','ich_audit_status','','danger','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(169,1,'壮族','壮族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(170,2,'汉族','汉族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(171,3,'瑶族','瑶族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(172,4,'苗族','苗族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(173,5,'侗族','侗族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(174,6,'仫佬族','仫佬族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(175,7,'毛南族','毛南族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(176,8,'京族','京族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(177,9,'水族','水族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(178,10,'彝族','彝族','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(179,11,'其他','其他','ich_ethnic_group','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(180,1,'壮锦纹样','壮锦纹样','ich_pattern_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(181,2,'苗绣纹样','苗绣纹样','ich_pattern_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(182,3,'侗绣纹样','侗绣纹样','ich_pattern_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(183,4,'瑶绣纹样','瑶绣纹样','ich_pattern_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(184,5,'铜鼓纹样','铜鼓纹样','ich_pattern_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(185,6,'其他','其他','ich_pattern_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(186,1,'展览','展览','ich_activity_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(187,2,'演出','演出','ich_activity_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(188,3,'培训','培训','ich_activity_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(189,4,'比赛','比赛','ich_activity_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(190,5,'体验','体验','ich_activity_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(191,6,'讲座','讲座','ich_activity_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(192,1,'图片','IMAGE','ich_resource_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(193,2,'音频','AUDIO','ich_resource_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(194,3,'视频','VIDEO','ich_resource_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL),(195,4,'文档','DOCUMENT','ich_resource_type','','default','N','0','admin','2026-04-06 23:18:28','',NULL,NULL);
/*!40000 ALTER TABLE `sys_dict_data` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_dict_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_type` (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '????',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '???0?? 1???',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`dict_id`),
  UNIQUE KEY `dict_type` (`dict_type`)
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_dict_type` WRITE;
/*!40000 ALTER TABLE `sys_dict_type` DISABLE KEYS */;
INSERT INTO `sys_dict_type` VALUES (1,'用户性别','sys_user_sex','0','admin','2026-04-03 04:20:43','',NULL,'用户性别列表'),(2,'菜单状态','sys_show_hide','0','admin','2026-04-03 04:20:43','',NULL,'菜单状态列表'),(3,'系统开关','sys_normal_disable','0','admin','2026-04-03 04:20:43','',NULL,'系统开关列表'),(4,'任务状态','sys_job_status','0','admin','2026-04-03 04:20:43','',NULL,'任务状态列表'),(5,'任务分组','sys_job_group','0','admin','2026-04-03 04:20:43','',NULL,'任务分组列表'),(6,'系统是否','sys_yes_no','0','admin','2026-04-03 04:20:43','',NULL,'系统是否列表'),(7,'通知类型','sys_notice_type','0','admin','2026-04-03 04:20:43','',NULL,'通知类型列表'),(8,'通知状态','sys_notice_status','0','admin','2026-04-03 04:20:43','',NULL,'通知状态列表'),(9,'操作类型','sys_oper_type','0','admin','2026-04-03 04:20:43','',NULL,'操作类型列表'),(10,'系统状态','sys_common_status','0','admin','2026-04-03 04:20:43','',NULL,'系统状态列表'),(108,'非遗类别','ich_category','0','admin','2026-04-06 23:18:28','',NULL,'非物质文化遗产项目类别'),(109,'保护级别','ich_protection_level','0','admin','2026-04-06 23:18:28','',NULL,'非遗项目保护级别'),(110,'民族','ich_ethnic_group','0','admin','2026-04-06 23:18:28','',NULL,'广西各民族'),(111,'纹样类型','ich_pattern_type','0','admin','2026-04-06 23:18:28','',NULL,'广西特色纹样类型'),(112,'审核状态','ich_audit_status','0','admin','2026-04-06 23:18:28','',NULL,'项目审核状态'),(113,'活动类型','ich_activity_type','0','admin','2026-04-06 23:18:28','',NULL,'非遗活动类型'),(114,'资源类型','ich_resource_type','0','admin','2026-04-06 23:18:28','',NULL,'多媒体资源类型');
/*!40000 ALTER TABLE `sys_dict_type` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job` (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '????',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '????',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '???????',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT 'cron?????',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '3' COMMENT '?????????1???? 2???? 3?????',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '???????0?? 1???',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '???0?? 1???',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='???????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;
INSERT INTO `sys_job` VALUES (1,'????????','DEFAULT','ryTask.ryNoParams','0/10 * * * * ?','3','1','1','admin','2026-04-03 04:20:43','',NULL,''),(2,'????????','DEFAULT','ryTask.ryParams(\'ry\')','0/15 * * * * ?','3','1','1','admin','2026-04-03 04:20:43','',NULL,''),(3,'????????','DEFAULT','ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)','0/20 * * * * ?','3','1','1','admin','2026-04-03 04:20:43','',NULL,'');
/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_job_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job_log` (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '????ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '???????',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0?? 1???',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`job_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_job_log` WRITE;
/*!40000 ALTER TABLE `sys_job_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_job_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_logininfor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_logininfor` (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '??IP??',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '?????',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0?? 1???',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `login_time` datetime DEFAULT NULL COMMENT '????',
  PRIMARY KEY (`info_id`),
  KEY `idx_sys_logininfor_s` (`status`),
  KEY `idx_sys_logininfor_lt` (`login_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='??????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_logininfor` WRITE;
/*!40000 ALTER TABLE `sys_logininfor` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_logininfor` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `parent_id` bigint DEFAULT '0' COMMENT '???ID',
  `order_num` int DEFAULT '0' COMMENT '????',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????',
  `is_frame` int DEFAULT '1' COMMENT '??????0? 1??',
  `is_cache` int DEFAULT '0' COMMENT '?????0?? 1????',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '?????M?? C?? F???',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0?? 1???',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0?? 1???',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#' COMMENT '????',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '??',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` VALUES (1,'系统管理',0,1,'system',NULL,'',1,0,'M','0','0','','system','admin','2026-04-07 23:27:57','',NULL,'系统管理目录'),(100,'用户管理',1,1,'user','system/user/index','',1,0,'C','0','0','system:user:list','user','admin','2026-04-07 23:27:57','',NULL,'用户管理菜单'),(101,'角色管理',1,2,'role','system/role/index','',1,0,'C','0','0','system:role:list','peoples','admin','2026-04-07 23:27:57','',NULL,'角色管理菜单'),(102,'菜单管理',1,3,'menu','system/menu/index','',1,0,'C','0','0','system:menu:list','tree-table','admin','2026-04-07 23:27:57','',NULL,'菜单管理菜单'),(1000,'用户查询',100,1,'','','',1,0,'F','0','0','system:user:query','#','admin','2026-04-07 23:27:57','',NULL,''),(1001,'用户新增',100,2,'','','',1,0,'F','0','0','system:user:add','#','admin','2026-04-07 23:27:57','',NULL,''),(1002,'用户修改',100,3,'','','',1,0,'F','0','0','system:user:edit','#','admin','2026-04-07 23:27:57','',NULL,''),(1003,'用户删除',100,4,'','','',1,0,'F','0','0','system:user:remove','#','admin','2026-04-07 23:27:57','',NULL,''),(1004,'用户导出',100,5,'','','',1,0,'F','0','0','system:user:export','#','admin','2026-04-07 23:27:57','',NULL,''),(1005,'用户导入',100,6,'','','',1,0,'F','0','0','system:user:import','#','admin','2026-04-07 23:27:57','',NULL,''),(1006,'重置密码',100,7,'','','',1,0,'F','0','0','system:user:resetPwd','#','admin','2026-04-07 23:27:57','',NULL,''),(1007,'角色查询',101,1,'','','',1,0,'F','0','0','system:role:query','#','admin','2026-04-07 23:27:57','',NULL,''),(1008,'角色新增',101,2,'','','',1,0,'F','0','0','system:role:add','#','admin','2026-04-07 23:27:57','',NULL,''),(1009,'角色修改',101,3,'','','',1,0,'F','0','0','system:role:edit','#','admin','2026-04-07 23:27:57','',NULL,''),(1010,'角色删除',101,4,'','','',1,0,'F','0','0','system:role:remove','#','admin','2026-04-07 23:27:57','',NULL,''),(1011,'角色导出',101,5,'','','',1,0,'F','0','0','system:role:export','#','admin','2026-04-07 23:27:57','',NULL,''),(1012,'菜单查询',102,1,'','','',1,0,'F','0','0','system:menu:query','#','admin','2026-04-07 23:27:57','',NULL,''),(1013,'菜单新增',102,2,'','','',1,0,'F','0','0','system:menu:add','#','admin','2026-04-07 23:27:57','',NULL,''),(1014,'菜单修改',102,3,'','','',1,0,'F','0','0','system:menu:edit','#','admin','2026-04-07 23:27:57','',NULL,''),(1015,'菜单删除',102,4,'','','',1,0,'F','0','0','system:menu:remove','#','admin','2026-04-07 23:27:57','',NULL,''),(2000,'非遗管理',0,5,'ich',NULL,'',1,0,'M','0','0',NULL,'star','admin','2026-04-03 04:54:00','',NULL,'??????'),(2001,'项目管理',2000,1,'project','ich/project/index','',1,0,'C','0','0','ich:project:list','documentation','admin','2026-04-03 04:54:00','',NULL,'????????'),(2002,'活动管理',2000,2,'activity','ich/activity/index','',1,0,'C','0','0','ich:activity:list','calendar','admin','2026-04-03 04:54:00','',NULL,'????????'),(2003,'传承人管理',2000,3,'inheritor','ich/inheritor/index','',1,0,'C','0','0','ich:inheritor:list','user','admin','2026-04-03 04:54:00','',NULL,'?????????'),(2004,'数据统计',2000,4,'statistics','ich/statistics/index','',1,0,'C','0','0','ich:statistics:view','chart','admin','2026-04-03 04:54:00','',NULL,'????????'),(2005,'审核管理',2000,5,'audit','ich/audit/index','',1,0,'C','0','0','ich:audit:list','edit','admin','2026-04-03 04:54:00','',NULL,'????????'),(2006,'展示中心',0,3,'exhibition',NULL,'',1,0,'M','0','0','ich:exhibition:view','guide','admin','2026-04-03 04:54:00','',NULL,'????????'),(2011,'项目查询',2001,1,'',NULL,'',1,0,'F','0','0','ich:project:query','#','admin','2026-04-03 04:54:00','',NULL,''),(2012,'项目新增',2001,2,'',NULL,'',1,0,'F','0','0','ich:project:add','#','admin','2026-04-03 04:54:00','',NULL,''),(2013,'项目修改',2001,3,'',NULL,'',1,0,'F','0','0','ich:project:edit','#','admin','2026-04-03 04:54:00','',NULL,''),(2014,'项目删除',2001,4,'',NULL,'',1,0,'F','0','0','ich:project:remove','#','admin','2026-04-03 04:54:00','',NULL,''),(2015,'项目导出',2001,5,'',NULL,'',1,0,'F','0','0','ich:project:export','#','admin','2026-04-03 04:54:00','',NULL,''),(2016,'项目提交',2001,6,'',NULL,'',1,0,'F','0','0','ich:project:submit','#','admin','2026-04-03 04:54:00','',NULL,''),(2017,'项目审核',2001,7,'',NULL,'',1,0,'F','0','0','ich:project:audit','#','admin','2026-04-03 04:54:00','',NULL,''),(2021,'活动查询',2002,1,'',NULL,'',1,0,'F','0','0','ich:activity:query','#','admin','2026-04-03 04:54:00','',NULL,''),(2022,'活动新增',2002,2,'',NULL,'',1,0,'F','0','0','ich:activity:add','#','admin','2026-04-03 04:54:00','',NULL,''),(2023,'活动修改',2002,3,'',NULL,'',1,0,'F','0','0','ich:activity:edit','#','admin','2026-04-03 04:54:00','',NULL,''),(2024,'活动删除',2002,4,'',NULL,'',1,0,'F','0','0','ich:activity:remove','#','admin','2026-04-03 04:54:00','',NULL,''),(2025,'活动导出',2002,5,'',NULL,'',1,0,'F','0','0','ich:activity:export','#','admin','2026-04-03 04:54:00','',NULL,''),(2031,'传承人查询',2003,1,'',NULL,'',1,0,'F','0','0','ich:inheritor:query','#','admin','2026-04-03 04:54:00','',NULL,''),(2032,'传承人新增',2003,2,'',NULL,'',1,0,'F','0','0','ich:inheritor:add','#','admin','2026-04-03 04:54:00','',NULL,''),(2033,'传承人修改',2003,3,'',NULL,'',1,0,'F','0','0','ich:inheritor:edit','#','admin','2026-04-03 04:54:00','',NULL,''),(2034,'传承人删除',2003,4,'',NULL,'',1,0,'F','0','0','ich:inheritor:remove','#','admin','2026-04-03 04:54:00','',NULL,''),(2035,'传承人导出',2003,5,'',NULL,'',1,0,'F','0','0','ich:inheritor:export','#','admin','2026-04-03 04:54:00','',NULL,''),(2061,'数字展厅',2006,1,'digital-hall','ich/exhibition/digital-hall-redirect',NULL,1,0,'C','0','0','','peoples','admin','2026-04-24 00:17:21','',NULL,''),(2062,'传承人风采',2006,2,'inheritor-showcase','ich/exhibition/inheritor-redirect',NULL,1,0,'C','0','0','','tree','admin','2026-04-24 00:17:21','',NULL,''),(2063,'非遗活动',2006,3,'activity-public','ich/activity/activity-redirect',NULL,1,0,'C','0','0','','date','admin','2026-04-24 00:17:21','',NULL,''),(2100,'传承人工作台',0,4,'workspace',NULL,'',1,0,'M','0','0','','peoples','admin','2026-04-07 21:45:15','',NULL,''),(2101,'个人中心',2100,1,'center','ich/user/center','',1,0,'C','0','0','ich:user:center','user','admin','2026-04-07 21:45:15','',NULL,''),(2102,'我的项目',2100,2,'myproject','ich/inheritor/myproject','',1,0,'C','0','0','ich:project:list','documentation','admin','2026-04-07 21:45:15','',NULL,''),(2103,'活动参与',2100,3,'myactivity','ich/inheritor/myactivity','',1,0,'C','0','0','ich:activity:list','date','admin','2026-04-07 21:45:15','',NULL,''),(2104,'项目查询',2102,1,'','','',1,0,'F','0','0','ich:project:query','#','admin','2026-04-07 21:45:15','',NULL,''),(2105,'项目新增',2102,2,'','','',1,0,'F','0','0','ich:project:add','#','admin','2026-04-07 21:45:15','',NULL,''),(2106,'项目修改',2102,3,'','','',1,0,'F','0','0','ich:project:edit','#','admin','2026-04-07 21:45:15','',NULL,''),(2107,'项目提交',2102,4,'','','',1,0,'F','0','0','ich:project:submit','#','admin','2026-04-07 21:45:15','',NULL,''),(2108,'活动查询',2103,1,'','','',1,0,'F','0','0','ich:activity:query','#','admin','2026-04-07 21:45:15','',NULL,''),(2109,'活动报名',2103,2,'','','',1,0,'F','0','0','ich:activity:signup','#','admin','2026-04-07 21:45:15','',NULL,''),(2200,'我的空间',0,6,'myspace',NULL,'',1,0,'M','0','0','','example','admin','2026-04-07 21:45:15','',NULL,''),(2201,'个人设置',2200,1,'profile','ich/public/profile','',1,0,'C','0','0','','user','admin','2026-04-07 21:45:15','',NULL,''),(2202,'我的报名',2200,2,'mysignup','ich/public/mysignup','',1,0,'C','0','0','','date','admin','2026-04-07 21:45:15','',NULL,''),(2203,'我的评论',2200,3,'mycomment','ich/public/mycomment','',1,0,'C','0','0','','message','admin','2026-04-07 21:45:15','',NULL,''),(2204,'传承人提交',2003,6,'',NULL,NULL,1,0,'F','0','0','ich:inheritor:submit','#','admin','2026-04-09 23:45:01','',NULL,'');
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_notice` (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '?????1?? 2???',
  `notice_content` longblob COMMENT '????',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0?? 1???',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;
INSERT INTO `sys_notice` VALUES (1,'?????2018-07-01 ????????','2',_binary '?????','0','admin','2026-04-03 04:20:43','',NULL,'???'),(2,'?????2018-07-01 ????????','1',_binary '????','0','admin','2026-04-03 04:20:43','',NULL,'???');
/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_oper_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_oper_log` (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '????',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `business_type` int DEFAULT '0' COMMENT '?????0?? 1?? 2?? 3???',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `operator_type` int DEFAULT '0' COMMENT '?????0?? 1???? 2??????',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '??URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `status` int DEFAULT '0' COMMENT '?????0?? 1???',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `oper_time` datetime DEFAULT NULL COMMENT '????',
  `cost_time` bigint DEFAULT '0' COMMENT '????',
  PRIMARY KEY (`oper_id`),
  KEY `idx_sys_oper_log_bt` (`business_type`),
  KEY `idx_sys_oper_log_s` (`status`),
  KEY `idx_sys_oper_log_ot` (`oper_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='??????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_oper_log` WRITE;
/*!40000 ALTER TABLE `sys_oper_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_oper_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `post_sort` int NOT NULL COMMENT '????',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '???0?? 1???',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;
INSERT INTO `sys_post` VALUES (1,'director','中心主任',1,'0','admin','2026-04-03 04:20:43','',NULL,'非遗管理中心主任'),(2,'manager','部门主管',2,'0','admin','2026-04-03 04:20:43','',NULL,'部门主管'),(3,'specialist','业务专员',3,'0','admin','2026-04-03 04:20:43','',NULL,'业务专员'),(4,'staff','普通员工',4,'0','admin','2026-04-03 04:20:43','',NULL,'普通员工');
/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '???????',
  `role_sort` int NOT NULL COMMENT '????',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '?????1??????? 2??????? 3???????? 4????????????',
  `data_scope_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '???????1?? 2??? 3??? 4?????? 5??? 6????',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '????????????',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '????????????',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '?????0?? 1???',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0???? 2?????',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role` VALUES (1,'超级管理员','admin',1,'1','1',1,1,'0','0','admin','2026-04-03 04:20:43','',NULL,'?????'),(2,'普通角色','common',2,'2','1',1,1,'0','0','admin','2026-04-03 04:20:43','',NULL,'????'),(100,'非遗管理员','ich_admin',3,'1','1',1,1,'0','0','admin','2026-04-07 21:45:15','ichadmin','2026-04-25 09:16:08','非遗业务管理员，负责项目管理、传承人管理、活动管理、审核等'),(101,'非遗传承人','ich_inheritor',4,'5','1',1,1,'0','0','admin','2026-04-07 21:45:15','',NULL,'传承人用户，可管理自己的项目申报、查看审核状态、参与活动'),(102,'公众用户','ich_public',5,'5','1',1,1,'0','0','admin','2026-04-07 21:45:15','',NULL,'公众用户，可浏览展厅、参与活动报名、发表评论');
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_role_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '??ID',
  `dept_id` bigint NOT NULL COMMENT '??ID',
  PRIMARY KEY (`role_id`,`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='????????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;
INSERT INTO `sys_role_dept` VALUES (2,100),(2,101),(2,105);
/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '??ID',
  `menu_id` bigint NOT NULL COMMENT '??ID',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='????????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu` VALUES (1,2000),(1,2001),(1,2002),(1,2003),(1,2004),(1,2005),(1,2006),(1,2011),(1,2012),(1,2013),(1,2014),(1,2015),(1,2016),(1,2017),(1,2021),(1,2022),(1,2023),(1,2024),(1,2025),(1,2031),(1,2032),(1,2033),(1,2034),(1,2035),(1,2061),(1,2062),(1,2063),(2,1000),(2,1001),(2,1002),(2,1003),(2,1004),(2,1005),(2,1006),(2,1007),(2,1008),(2,1009),(2,1010),(2,1011),(2,1012),(2,1013),(2,1014),(2,1015),(2,1016),(2,1017),(2,1018),(2,1019),(2,1020),(2,1021),(2,1022),(2,1023),(2,1024),(2,1030),(2,1031),(2,1032),(2,1033),(2,1034),(2,1035),(2,1036),(2,1037),(2,1038),(2,1039),(2,1040),(2,1041),(2,1042),(2,1043),(2,1044),(2,1045),(2,1046),(2,1047),(2,1048),(2,1049),(2,1050),(2,1051),(2,1052),(2,1053),(2,1054),(2,1055),(2,1056),(2,1057),(2,1058),(2,1059),(2,1060),(100,2000),(100,2001),(100,2002),(100,2003),(100,2004),(100,2005),(100,2006),(100,2011),(100,2012),(100,2013),(100,2014),(100,2015),(100,2016),(100,2017),(100,2021),(100,2022),(100,2023),(100,2024),(100,2025),(100,2031),(100,2032),(100,2033),(100,2034),(100,2035),(100,2061),(100,2062),(100,2063),(100,2204),(101,2006),(101,2031),(101,2033),(101,2061),(101,2062),(101,2063),(101,2100),(101,2101),(101,2102),(101,2103),(101,2104),(101,2105),(101,2106),(101,2107),(101,2108),(101,2109),(101,2204),(102,2006),(102,2061),(102,2062),(102,2063),(102,2200),(102,2201),(102,2202),(102,2203);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '??ID',
  `dept_id` bigint DEFAULT NULL COMMENT '??ID',
  `region_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '????????????',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '????',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '00' COMMENT '?????00?????',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0? 1? 2???',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '??',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0?? 1???',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '?????0???? 2?????',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '????IP',
  `login_date` datetime DEFAULT NULL COMMENT '??????',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `create_time` datetime DEFAULT NULL COMMENT '????',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '???',
  `update_time` datetime DEFAULT NULL COMMENT '????',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '??',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=113 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='?????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,103,NULL,'admin','管理员','00','ry@163.com','15888888888','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-04-25 09:48:58','admin','2026-04-03 04:20:43','','2026-04-25 09:48:58','???'),(2,103,NULL,'ry','若依','00','ry@qq.com','15666666666','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-04-03 04:20:43','admin','2026-04-03 04:20:43','',NULL,'???'),(100,103,NULL,'ichadmin','非遗管理员张三','00','ichadmin@gxich.com','13900000001','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-04-25 09:39:43','admin','2026-04-07 21:45:15','','2026-04-25 09:39:43','非遗业务管理员测试账号'),(101,111,NULL,'inheritor','传承人谭湘光','00','inheritor@gxich.com','13900000002','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2026-04-25 08:14:22','admin','2026-04-07 21:45:15','','2026-04-25 08:14:22','传承人测试账号'),(102,112,NULL,'visitor','公众用户李明','00','visitor@gxich.com','13900000003','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','',NULL,'admin','2026-04-07 21:45:15','','2026-04-24 22:11:38','公众用户测试账号'),(103,111,NULL,'gxadmin','gxadmin','00','','','0','','$2a$10$uwlIa0GLoiP/JbgR/ZjXceZj6v5mcx2twoDFCtKl47QmsLOnOw5WC','0','0','127.0.0.1','2026-04-25 09:53:31','','2026-04-07 21:57:06','admin','2026-04-25 09:53:31',NULL),(104,112,NULL,'public1','public1','00','','','0','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','127.0.0.1','2026-04-24 22:13:15','','2026-04-10 01:51:45','','2026-04-24 22:13:14',NULL),(105,112,NULL,'tourist_xiaowei','小薇','00','xiaowei@example.com','13900000101','1','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2024-06-15 10:00:00','','2026-04-24 22:11:38','公众游客'),(106,112,NULL,'tourist_ah_ming','阿明','00','ahming@example.com','13900000102','0','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2024-08-20 14:30:00','','2026-04-24 22:11:38','公众游客'),(107,112,NULL,'tourist_lianhua','莲花','00','lianhua@example.com','13900000103','1','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2024-10-05 09:15:00','','2026-04-24 22:11:38','公众游客'),(108,112,NULL,'tourist_dayong','大勇','00','dayong@example.com','13900000104','0','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2025-01-12 16:45:00','','2026-04-24 22:11:38','公众游客'),(109,112,NULL,'tourist_xiaoxue','小雪','00','xiaoxue@example.com','13900000105','1','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2025-03-08 11:20:00','','2026-04-24 22:11:38','公众游客'),(110,112,NULL,'tourist_wenbo','文博','00','wenbo@example.com','13900000106','0','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2025-05-18 08:50:00','','2026-04-24 22:11:38','公众游客'),(111,112,NULL,'tourist_yuting','雨婷','00','yuting@example.com','13900000107','1','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2025-07-22 13:10:00','','2026-04-24 22:11:38','公众游客'),(112,112,NULL,'tourist_haoran','浩然','00','haoran@example.com','13900000108','0','','$2a$10$tGEQqEiElVIVppIvc4Yvz.gizWs1PMHDHagyHkTRNQPhb.17e/TwK','0','0','',NULL,'admin','2025-09-30 15:40:00','','2026-04-24 22:11:38','公众游客');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_user_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '??ID',
  `post_id` bigint NOT NULL COMMENT '??ID',
  PRIMARY KEY (`user_id`,`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='????????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;
INSERT INTO `sys_user_post` VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `sys_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '??ID',
  `role_id` bigint NOT NULL COMMENT '??ID',
  PRIMARY KEY (`user_id`,`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='????????';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;
INSERT INTO `sys_user_role` VALUES (1,1),(2,2),(100,100),(101,101),(102,102),(103,101),(103,102),(104,102),(105,102),(106,102),(107,102),(108,102),(109,102),(110,102),(111,102),(112,102);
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

