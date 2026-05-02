-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springboot3k189cnzd
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `springboot3k189cnzd`
--

/*!40000 DROP DATABASE IF EXISTS `springboot3k189cnzd`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springboot3k189cnzd` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springboot3k189cnzd`;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货人',
  `phone` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '电话',
  `isdefault` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='地址';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'2025-12-24 15:03:12',11,'宇宙银河系金星1号','金某','13823888881','是'),(2,'2025-12-24 15:03:12',12,'宇宙银河系木星1号','木某','13823888882','是'),(3,'2025-12-24 15:03:12',13,'宇宙银河系水星1号','水某','13823888883','是'),(4,'2025-12-24 15:03:12',14,'宇宙银河系火星1号','火某','13823888884','是'),(5,'2025-12-24 15:03:12',15,'宇宙银河系土星1号','土某','13823888885','是'),(6,'2025-12-24 15:03:12',16,'宇宙银河系月球1号','月某','13823888886','是'),(7,'2025-12-24 15:03:12',17,'宇宙银河系黑洞1号','黑某','13823888887','是'),(8,'2025-12-24 15:03:12',18,'宇宙银河系地球1号','地某','13823888888','是'),(9,'2025-12-24 15:14:10',1766588959523,'江苏省-常州市-戚墅堰区-某小区26号','张三','13111111111','是');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'shangpinxinxi' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商户名称',
  PRIMARY KEY (`id`),
  KEY `price` (`price`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`price`) REFERENCES `shangpinxinxi` (`price`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (1,'2025-12-24 15:13:38','shangpinxinxi',1766588959523,9,'大疆 Mavic 3 Pro 专业航拍无人机','upload/1766589097253_243.png',1,400,'1');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chargerecord`
--

DROP TABLE IF EXISTS `chargerecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chargerecord` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色',
  `amount` double NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='充值记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chargerecord`
--

LOCK TABLES `chargerecord` WRITE;
/*!40000 ALTER TABLE `chargerecord` DISABLE KEYS */;
INSERT INTO `chargerecord` VALUES (1,'2025-12-24 15:03:12',1,'用户名1','角色1',1),(2,'2025-12-24 15:03:12',2,'用户名2','角色2',2),(3,'2025-12-24 15:03:12',3,'用户名3','角色3',3),(4,'2025-12-24 15:03:12',4,'用户名4','角色4',4),(5,'2025-12-24 15:03:12',5,'用户名5','角色5',5),(6,'2025-12-24 15:03:12',6,'用户名6','角色6',6),(7,'2025-12-24 15:03:12',7,'用户名7','角色7',7),(8,'2025-12-24 15:03:12',8,'用户名8','角色8',8),(9,'2025-12-24 15:14:25',1766588959523,'1','用户',1000);
/*!40000 ALTER TABLE `chargerecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COLLATE utf8mb4_unicode_ci COMMENT '提问',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `isread` int(11) DEFAULT '0' COMMENT '已读/未读(1:已读,0:未读)',
  `uname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `uimage` longtext COLLATE utf8mb4_unicode_ci COMMENT '用户头像',
  `type` int(11) DEFAULT '1' COMMENT '内容类型(1:文本,2:图片,3:视频,4:文件,5:表情)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI智能客服';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'2025-12-24 15:03:12',1,1,'提问1','回复1',1,1,'用户名1','upload/chat_uimage1.jpg,upload/chat_uimage2.jpg,upload/chat_uimage3.jpg',1),(2,'2025-12-24 15:03:12',2,2,'提问2','回复2',2,2,'用户名2','upload/chat_uimage2.jpg,upload/chat_uimage3.jpg,upload/chat_uimage4.jpg',2),(3,'2025-12-24 15:03:12',3,3,'提问3','回复3',3,3,'用户名3','upload/chat_uimage3.jpg,upload/chat_uimage4.jpg,upload/chat_uimage5.jpg',3),(4,'2025-12-24 15:03:12',4,4,'提问4','回复4',4,4,'用户名4','upload/chat_uimage4.jpg,upload/chat_uimage5.jpg,upload/chat_uimage6.jpg',4),(5,'2025-12-24 15:03:12',5,5,'提问5','回复5',5,5,'用户名5','upload/chat_uimage5.jpg,upload/chat_uimage6.jpg,upload/chat_uimage7.jpg',5),(6,'2025-12-24 15:03:12',6,6,'提问6','回复6',6,6,'用户名6','upload/chat_uimage6.jpg,upload/chat_uimage7.jpg,upload/chat_uimage8.jpg',6),(7,'2025-12-24 15:03:12',7,7,'提问7','回复7',7,7,'用户名7','upload/chat_uimage7.jpg,upload/chat_uimage8.jpg,upload/chat_uimage1.jpg',7),(8,'2025-12-24 15:03:12',8,8,'提问8','回复8',8,8,'用户名8','upload/chat_uimage8.jpg,upload/chat_uimage1.jpg,upload/chat_uimage2.jpg',8),(9,'2025-12-24 15:21:43',1766588959523,1766588959523,NULL,'我是您的智能助手小搏，请问有什么可以帮您！',0,1,'ai',NULL,1),(10,'2025-12-24 15:22:21',1766588959523,NULL,'什么无人机便宜又实惠',NULL,0,1,'1','upload/1766588941089_457.jpg',1),(11,'2025-12-24 15:22:47',1766588959523,1766588959523,NULL,'**以下是一些价格实惠且性能不错的无人机推荐**：\n\n1. **大疆DJI Mini 4K**  \n   - **价格区间**：入门级，性价比高。  \n   - **特点**：重量仅249克，无需复杂登记即可飞行；支持4K/30fps视频拍摄，配备三轴机械云台和EIS电子增稳，画面稳定清晰；续航最长可达31分钟，适合长时间拍摄；支持智能跟随、一键短片等智能功能，操作简单易上手。  \n   - **适用场景**：旅行记录、家庭聚会、短视频创作等日常拍摄需求。\n\n2. **博坦ATOM 2**  \n   - **价格区间**：入门级，价格亲民。  \n   - **特点**：重量不足249克，折叠后小巧便携；配备4800万像素Sony CMOS传感器，支持4K HDR视频拍摄，色彩和细节表现优秀；具备AI智能跟随功能，可锁定目标自动拍摄；支持10公里图传，飞行稳定；续航时间约30分钟，满足基础拍摄需求。  \n   - **适用场景**：户外探险、城市风光拍摄、旅行记录等。\n\n3. **兽无人机SG700**  \n   - **价格区间**：入门级，价格实惠。  \n   - **特点**：支持4K高清航拍，配备50倍变焦功能，可拉近拍摄远处细节；双摄像头设计，飞行中可切换视角；光流定位功能确保悬停稳定，适合新手操作；支持轨迹飞行和VR模式，增加飞行趣味性。  \n   - **适用场景**：日常航拍、创意拍摄、娱乐飞行等。\n\n4. **4DRC无人机F4**  \n   - **价格区间**：入门级，高性价比。  \n   - **特点**：支持6K高清拍摄，画面细节丰富；配备360°全向避障系统，飞行安全系数高；三轴自稳云台确保画面稳定；折叠设计便于携带，适合户外使用。  \n   - **适用场景**：风景拍摄、运动跟拍、旅行记录等。\n\n5. **大疆DJI Flip**  \n   - **价格区间**：进阶级，性能与价格平衡。  \n   - **特点**：重量不足250克，折叠设计便携；配备1/1.3英寸传感器，支持4K/60fps HDR视频拍摄，画质清晰细腻；支持竖拍和慢动作录制，满足短视频创作需求；具备前向避障和AI智能跟拍功能，飞行安全且操作简便。  \n   - **适用场景**：婚礼跟拍、旅行纪录片、商业广告等需要高质量画面的场景。',NULL,1,'ai',NULL,1);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chatmessage`
--

DROP TABLE IF EXISTS `chatmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chatmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `format` int(11) DEFAULT NULL COMMENT '格式(1:文字，2:图片)',
  `isread` int(11) DEFAULT '0' COMMENT '消息已读(0:未读，1:已读)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chatmessage`
--

LOCK TABLES `chatmessage` WRITE;
/*!40000 ALTER TABLE `chatmessage` DISABLE KEYS */;
INSERT INTO `chatmessage` VALUES (1,'2025-12-24 15:13:43',1766588959523,1766588920941,'在吗',1,1),(2,'2025-12-24 15:19:14',1766588920941,1766588959523,'在',1,1);
/*!40000 ALTER TABLE `chatmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(200) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  `type` int(11) DEFAULT NULL COMMENT '参数类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL,1),(2,'picture2','upload/picture2.jpg',NULL,1),(3,'picture3','upload/picture3.jpg',NULL,1),(11,'baidu','{\"appId\":\"49214550\",\"apiKey\":\"7Otjpv2kn0ljQk45qXOXh5MO\",\"secretKey\":\"BMfbXRbTIVaB4C3SbRTtGqDv1wHDvyXS\"}',NULL,2),(12,'qianfan','{\"accessKey\":\"9dd9b2ea56b042c6a468bfeada1209a3\",\"accessSecretKey\":\"45a0aa98b86b4c54b9dc8ede3cc67274\"}',NULL,2),(13,'aliyun','{\"accessKeyId\":\"LTAI5tFUSkPQR7FpEY8U7tY7\",\"accessKeySecret\":\"ZJrNPnyem4IT5HGOWPxl8nx7GRINw9\"}',NULL,2),(21,'bLoginBackgroundImg','',NULL,3),(22,'bRegisterBackgroundImg','',NULL,3),(23,'bIndexBackgroundImg','',NULL,3),(24,'bTopLogo','',NULL,3),(25,'bHomeLogo','',NULL,3),(26,'fLoginBackgroundImg','',NULL,3),(27,'fRegisterBackgroudImg','',NULL,3),(28,'fTopLogo','',NULL,3);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `istop` int(11) DEFAULT '0' COMMENT '是否置顶',
  `toptime` datetime DEFAULT NULL COMMENT '置顶时间',
  `cover` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `isanon` int(11) DEFAULT '0' COMMENT '是否匿名(1:是,0:否)',
  `delflag` int(11) DEFAULT '0' COMMENT '是否删除(1:是,0:否)',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`),
  KEY `typename` (`typename`),
  CONSTRAINT `forum_ibfk_1` FOREIGN KEY (`typename`) REFERENCES `forumtype` (`typename`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社区讨论';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (1,'2025-12-24 15:03:12','帖子标题1','帖子内容1',0,'用户名1','upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover1.jpg,upload/forum_cover2.jpg,upload/forum_cover3.jpg',1,0,'分类名称1',1),(2,'2025-12-24 15:03:12','帖子标题2','帖子内容2',0,'用户名2','upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover2.jpg,upload/forum_cover3.jpg,upload/forum_cover4.jpg',2,0,'分类名称2',2),(3,'2025-12-24 15:03:12','帖子标题3','帖子内容3',0,'用户名3','upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover3.jpg,upload/forum_cover4.jpg,upload/forum_cover5.jpg',3,0,'分类名称3',3),(4,'2025-12-24 15:03:12','帖子标题4','帖子内容4',0,'用户名4','upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover4.jpg,upload/forum_cover5.jpg,upload/forum_cover6.jpg',4,0,'分类名称4',4),(5,'2025-12-24 15:03:12','帖子标题5','帖子内容5',0,'用户名5','upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover5.jpg,upload/forum_cover6.jpg,upload/forum_cover7.jpg',5,0,'分类名称5',5),(6,'2025-12-24 15:03:12','帖子标题6','帖子内容6',0,'用户名6','upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover6.jpg,upload/forum_cover7.jpg,upload/forum_cover8.jpg',6,0,'分类名称6',6),(7,'2025-12-24 15:03:12','帖子标题7','帖子内容7',0,'用户名7','upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover7.jpg,upload/forum_cover8.jpg,upload/forum_cover1.jpg',7,0,'分类名称7',7),(8,'2025-12-24 15:03:12','帖子标题8','帖子内容8',0,'用户名8','upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg','开放',0,'2025-12-24 23:03:12','upload/forum_cover8.jpg,upload/forum_cover1.jpg,upload/forum_cover2.jpg',8,0,'分类名称8',8),(9,'2025-12-24 15:18:36','无人机','<p>内容</p>',0,'1','upload/1766588941089_457.jpg','开放',0,'2025-12-24 23:18:37','upload/1766589512855_807.png',1,0,'分类名称7',1766588959523),(10,'2025-12-24 15:18:43',NULL,'<p>评论</p>',9,'1','upload/1766588941089_457.jpg',NULL,0,NULL,NULL,0,0,NULL,1766588959523);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forumreport`
--

DROP TABLE IF EXISTS `forumreport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forumreport` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `forumid` bigint(20) DEFAULT NULL COMMENT '论坛id',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `userid` bigint(20) NOT NULL COMMENT '举报用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '举报用户名',
  `reporteduserid` bigint(20) NOT NULL COMMENT '被举报用户id',
  `reportedusername` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '被举报用户名',
  `reason` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报原因',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片补充',
  `handleadvise` longtext COLLATE utf8mb4_unicode_ci COMMENT '处理建议',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '处理中' COMMENT '状态',
  `reporttype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '主题帖举报' COMMENT '举报类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='论坛举报';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forumreport`
--

LOCK TABLES `forumreport` WRITE;
/*!40000 ALTER TABLE `forumreport` DISABLE KEYS */;
INSERT INTO `forumreport` VALUES (1,'2025-12-24 15:03:12',1,'帖子标题1',1,'举报用户名1',1,'被举报用户名1','举报原因1','upload/forumreport_picture1.jpg,upload/forumreport_picture2.jpg,upload/forumreport_picture3.jpg','处理建议1','处理中','主题帖举报'),(2,'2025-12-24 15:03:12',2,'帖子标题2',2,'举报用户名2',2,'被举报用户名2','举报原因2','upload/forumreport_picture2.jpg,upload/forumreport_picture3.jpg,upload/forumreport_picture4.jpg','处理建议2','处理中','主题帖举报'),(3,'2025-12-24 15:03:12',3,'帖子标题3',3,'举报用户名3',3,'被举报用户名3','举报原因3','upload/forumreport_picture3.jpg,upload/forumreport_picture4.jpg,upload/forumreport_picture5.jpg','处理建议3','处理中','主题帖举报'),(4,'2025-12-24 15:03:12',4,'帖子标题4',4,'举报用户名4',4,'被举报用户名4','举报原因4','upload/forumreport_picture4.jpg,upload/forumreport_picture5.jpg,upload/forumreport_picture6.jpg','处理建议4','处理中','主题帖举报'),(5,'2025-12-24 15:03:12',5,'帖子标题5',5,'举报用户名5',5,'被举报用户名5','举报原因5','upload/forumreport_picture5.jpg,upload/forumreport_picture6.jpg,upload/forumreport_picture7.jpg','处理建议5','处理中','主题帖举报'),(6,'2025-12-24 15:03:12',6,'帖子标题6',6,'举报用户名6',6,'被举报用户名6','举报原因6','upload/forumreport_picture6.jpg,upload/forumreport_picture7.jpg,upload/forumreport_picture8.jpg','处理建议6','处理中','主题帖举报'),(7,'2025-12-24 15:03:12',7,'帖子标题7',7,'举报用户名7',7,'被举报用户名7','举报原因7','upload/forumreport_picture7.jpg,upload/forumreport_picture8.jpg,upload/forumreport_picture1.jpg','处理建议7','处理中','主题帖举报'),(8,'2025-12-24 15:03:12',8,'帖子标题8',8,'举报用户名8',8,'被举报用户名8','举报原因8','upload/forumreport_picture8.jpg,upload/forumreport_picture1.jpg,upload/forumreport_picture2.jpg','处理建议8','处理中','主题帖举报'),(9,'2025-12-24 15:18:55',1,'帖子标题1',1766588959523,'1',1,'用户名1','违规','upload/1766589535122_964.png','无违规','已处理','主题帖举报');
/*!40000 ALTER TABLE `forumreport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forumtype`
--

DROP TABLE IF EXISTS `forumtype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forumtype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`),
  KEY `forumtype_xv23` (`typename`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='论坛类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forumtype`
--

LOCK TABLES `forumtype` WRITE;
/*!40000 ALTER TABLE `forumtype` DISABLE KEYS */;
INSERT INTO `forumtype` VALUES (1,'2025-12-24 15:03:12','分类名称1'),(2,'2025-12-24 15:03:12','分类名称2'),(3,'2025-12-24 15:03:12','分类名称3'),(4,'2025-12-24 15:03:12','分类名称4'),(5,'2025-12-24 15:03:12','分类名称5'),(6,'2025-12-24 15:03:12','分类名称6'),(7,'2025-12-24 15:03:12','分类名称7'),(8,'2025-12-24 15:03:12','分类名称8');
/*!40000 ALTER TABLE `forumtype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend`
--

DROP TABLE IF EXISTS `friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `friend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `alias` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '别名',
  `type` int(11) DEFAULT '0' COMMENT '类型(0:好友申请，1:好友，2:消息)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='好友表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend`
--

LOCK TABLES `friend` WRITE;
/*!40000 ALTER TABLE `friend` DISABLE KEYS */;
INSERT INTO `friend` VALUES (1,'2025-12-24 15:13:43',1766588959523,1766588920941,'1','upload/1766588902949_946.jpg',NULL,'shangjia',NULL,2),(2,'2025-12-24 15:13:43',1766588920941,1766588959523,'1','upload/1766588941089_457.jpg',NULL,'yonghu',NULL,2);
/*!40000 ALTER TABLE `friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `haijixinxi`
--

DROP TABLE IF EXISTS `haijixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `haijixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺名称',
  `shangpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `xinghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `yanse` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '颜色',
  `daxiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '大小',
  `zhongliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '重量',
  `xuhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '续航',
  `guige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规格',
  `dianchishuliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电池数量',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiaxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家姓名',
  `yajinjine` double DEFAULT NULL COMMENT '押金金额',
  `zujin` double DEFAULT NULL COMMENT '租金/小时',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shiyongmude` longtext COLLATE utf8mb4_unicode_ci COMMENT '使用目的',
  `zulinshuliang` int(11) DEFAULT NULL COMMENT '租赁数量',
  `qujishijian` datetime DEFAULT NULL COMMENT '取机时间',
  `haijishijian` datetime DEFAULT NULL COMMENT '还机时间',
  `zulinshizhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '租赁时长',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='还机信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `haijixinxi`
--

LOCK TABLES `haijixinxi` WRITE;
/*!40000 ALTER TABLE `haijixinxi` DISABLE KEYS */;
INSERT INTO `haijixinxi` VALUES (1,'2025-12-24 15:03:12','茶语轩阁','AutelEVOIIPro','道通','旗舰航拍','EVOIIPro','星云灰','368×280×120mm','1127g','40分钟','1英寸传感器','3块','upload/haijixinxi_AutelEVOIIPro1.jpg,upload/haijixinxi_AutelEVOIIPro2.jpg,upload/haijixinxi_AutelEVOIIPro3.jpg','25','徐梦琪',14,14,'14','陈曦','使用目的1',1,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长1',101,1,1,'已支付'),(2,'2025-12-24 15:03:12','宠伴小屋','AutelEVOLite+','道通','便携航拍','EVOLite+','星耀黑','268×70×180mm','780g','40分钟','1英寸CMOS5000万像素','2块','upload/haijixinxi_AutelEVOLite+1.jpg,upload/haijixinxi_AutelEVOLite+2.jpg,upload/haijixinxi_AutelEVOLite+3.jpg','28','周宇恒',15,15,'15','赵阳','使用目的2',2,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长2',90,2,2,'已支付'),(3,'2025-12-24 15:03:12','香薰满屋','WalkeraF210','华科尔','穿越机','F210','荧光绿','210×210×80mm','350g','8分钟','FPV摄像头','3块','upload/haijixinxi_WalkeraF2101.jpg,upload/haijixinxi_WalkeraF2102.jpg,upload/haijixinxi_WalkeraF2103.jpg','22','陈浩然',19,19,'16','刘敏','使用目的3',3,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长3',83,3,3,'已支付'),(4,'2025-12-24 15:03:12','运动装备库','YuneecQ5004K','昊翔','消费级','Q5004K','白色','500×400×200mm','1500g','25分钟','3轴云台','2块','upload/haijixinxi_YuneecQ5004K1.jpg,upload/haijixinxi_YuneecQ5004K2.jpg,upload/haijixinxi_YuneecQ5004K3.jpg','23','赵思雨',17,17,'13','王浩','使用目的4',4,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长4',130,4,4,'已支付'),(5,'2025-12-24 15:03:12','甜品蜜语','WalkeraVoyager5','华科尔','专业影视','Voyager5','黑色','650×500×280mm','3500g','35分钟','云台防抖','2块','upload/haijixinxi_WalkeraVoyager51.jpg,upload/haijixinxi_WalkeraVoyager52.jpg,upload/haijixinxi_WalkeraVoyager53.jpg','27','高雨欣',27,27,'18','吴芳','使用目的5',5,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长5',88,5,5,'已支付'),(6,'2025-12-24 15:03:12','渔具部落','YuneecTyphoonH520','昊翔','行业应用','TyphoonH520','橙色','570×450×220mm','2200g','25分钟','六旋翼设计','4块','upload/haijixinxi_YuneecTyphoonH5201.jpg,upload/haijixinxi_YuneecTyphoonH5202.jpg,upload/haijixinxi_YuneecTyphoonH5203.jpg','21','梁美丽',20,20,'17','周凯','使用目的6',6,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长6',89,6,6,'已支付'),(7,'2025-12-24 15:03:12','墨韵文具','RyzeTelloEDU','睿炽','教育编程','TelloEDU','天蓝色','110×90×40mm','80g','13分钟','720P摄像头','4块','upload/haijixinxi_RyzeTelloEDU1.jpg,upload/haijixinxi_RyzeTelloEDU2.jpg,upload/haijixinxi_RyzeTelloEDU3.jpg','26','马子轩',4,4,'12','李娜','使用目的7',7,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长7',189,7,7,'已支付'),(8,'2025-12-24 15:03:12','烘焙小坊','YuneecMantisQ','昊翔','便携','MantisQ','银灰色','245×180×75mm','450g','33分钟','4K/30fps','2块','upload/haijixinxi_YuneecMantisQ1.jpg,upload/haijixinxi_YuneecMantisQ2.jpg,upload/haijixinxi_YuneecMantisQ3.jpg','24','林文博',11,11,'11','张强','使用目的8',8,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长8',150,8,8,'已支付'),(9,'2025-12-24 15:16:11','飞航无人机专营店','大疆 Mavic 3 Pro 专业航拍无人机','大疆','专业影视','Mavic 3 Pro','深空灰','折叠后 250×180×80mm','895g','46 分钟','专业航拍套装（含遥控器、备用桨叶）','3','upload/1766589097253_243.png','1','李四',400,20,'1','张三','拍照',2,'2025-12-24 23:15:57','2025-12-25 23:16:07','25',1400,1766588959523,9,'已支付');
/*!40000 ALTER TABLE `haijixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单编号',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `buynumber` int(11) DEFAULT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `total` double DEFAULT NULL COMMENT '总价',
  `type` int(11) DEFAULT NULL COMMENT '支付类型',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单状态',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收货人',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'shangpinxinxi' COMMENT '商品表名',
  `logistics` longtext COLLATE utf8mb4_unicode_ci COMMENT '物流',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商户名称',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户角色',
  `returnreason` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '退货原因',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'2025-12-24 15:14:16','4130943700918',9,'大疆 Mavic 3 Pro 专业航拍无人机','upload/1766589097253_243.png',1,400,400,1,'已完成','江苏省-常州市-戚墅堰区-某小区26号','13111111111','张三','备注',1766588959523,'shangpinxinxi',NULL,'1','',NULL,'yonghu',NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qujixinxi`
--

DROP TABLE IF EXISTS `qujixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qujixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺名称',
  `shangpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `xinghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `yanse` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '颜色',
  `daxiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '大小',
  `zhongliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '重量',
  `xuhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '续航',
  `guige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规格',
  `dianchishuliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电池数量',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiaxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家姓名',
  `yajinjine` double DEFAULT NULL COMMENT '押金金额',
  `zujin` double DEFAULT NULL COMMENT '租金/小时',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shiyongmude` longtext COLLATE utf8mb4_unicode_ci COMMENT '使用目的',
  `zulinshuliang` int(11) DEFAULT NULL COMMENT '租赁数量',
  `qujishijian` datetime DEFAULT NULL COMMENT '取机时间',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='取机信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qujixinxi`
--

LOCK TABLES `qujixinxi` WRITE;
/*!40000 ALTER TABLE `qujixinxi` DISABLE KEYS */;
INSERT INTO `qujixinxi` VALUES (1,'2025-12-24 15:03:12','茶语轩阁','AutelEVOIIPro','道通','旗舰航拍','EVOIIPro','星云灰','368×280×120mm','1127g','40分钟','1英寸传感器','3块','upload/qujixinxi_AutelEVOIIPro1.jpg,upload/qujixinxi_AutelEVOIIPro2.jpg,upload/qujixinxi_AutelEVOIIPro3.jpg','25','徐梦琪',14,14,'14','陈曦','使用目的1',1,'2025-12-24 23:03:12',1,1),(2,'2025-12-24 15:03:12','宠伴小屋','AutelEVOLite+','道通','便携航拍','EVOLite+','星耀黑','268×70×180mm','780g','40分钟','1英寸CMOS5000万像素','2块','upload/qujixinxi_AutelEVOLite+1.jpg,upload/qujixinxi_AutelEVOLite+2.jpg,upload/qujixinxi_AutelEVOLite+3.jpg','28','周宇恒',15,15,'15','赵阳','使用目的2',2,'2025-12-24 23:03:12',2,2),(3,'2025-12-24 15:03:12','香薰满屋','WalkeraF210','华科尔','穿越机','F210','荧光绿','210×210×80mm','350g','8分钟','FPV摄像头','3块','upload/qujixinxi_WalkeraF2101.jpg,upload/qujixinxi_WalkeraF2102.jpg,upload/qujixinxi_WalkeraF2103.jpg','22','陈浩然',19,19,'16','刘敏','使用目的3',3,'2025-12-24 23:03:12',3,3),(4,'2025-12-24 15:03:12','运动装备库','YuneecQ5004K','昊翔','消费级','Q5004K','白色','500×400×200mm','1500g','25分钟','3轴云台','2块','upload/qujixinxi_YuneecQ5004K1.jpg,upload/qujixinxi_YuneecQ5004K2.jpg,upload/qujixinxi_YuneecQ5004K3.jpg','23','赵思雨',17,17,'13','王浩','使用目的4',4,'2025-12-24 23:03:12',4,4),(5,'2025-12-24 15:03:12','甜品蜜语','WalkeraVoyager5','华科尔','专业影视','Voyager5','黑色','650×500×280mm','3500g','35分钟','云台防抖','2块','upload/qujixinxi_WalkeraVoyager51.jpg,upload/qujixinxi_WalkeraVoyager52.jpg,upload/qujixinxi_WalkeraVoyager53.jpg','27','高雨欣',27,27,'18','吴芳','使用目的5',5,'2025-12-24 23:03:12',5,5),(6,'2025-12-24 15:03:12','渔具部落','YuneecTyphoonH520','昊翔','行业应用','TyphoonH520','橙色','570×450×220mm','2200g','25分钟','六旋翼设计','4块','upload/qujixinxi_YuneecTyphoonH5201.jpg,upload/qujixinxi_YuneecTyphoonH5202.jpg,upload/qujixinxi_YuneecTyphoonH5203.jpg','21','梁美丽',20,20,'17','周凯','使用目的6',6,'2025-12-24 23:03:12',6,6),(7,'2025-12-24 15:03:12','墨韵文具','RyzeTelloEDU','睿炽','教育编程','TelloEDU','天蓝色','110×90×40mm','80g','13分钟','720P摄像头','4块','upload/qujixinxi_RyzeTelloEDU1.jpg,upload/qujixinxi_RyzeTelloEDU2.jpg,upload/qujixinxi_RyzeTelloEDU3.jpg','26','马子轩',4,4,'12','李娜','使用目的7',7,'2025-12-24 23:03:12',7,7),(8,'2025-12-24 15:03:12','烘焙小坊','YuneecMantisQ','昊翔','便携','MantisQ','银灰色','245×180×75mm','450g','33分钟','4K/30fps','2块','upload/qujixinxi_YuneecMantisQ1.jpg,upload/qujixinxi_YuneecMantisQ2.jpg,upload/qujixinxi_YuneecMantisQ3.jpg','24','林文博',11,11,'11','张强','使用目的8',8,'2025-12-24 23:03:12',8,8),(9,'2025-12-24 15:15:59','飞航无人机专营店','大疆 Mavic 3 Pro 专业航拍无人机','大疆','专业影视','Mavic 3 Pro','深空灰','折叠后 250×180×80mm','895g','46 分钟','专业航拍套装（含遥控器、备用桨叶）','3','upload/1766589097253_243.png','1','李四',400,20,'1','张三','拍照',2,'2025-12-24 23:15:57',1766588959523,9);
/*!40000 ALTER TABLE `qujixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangjia`
--

DROP TABLE IF EXISTS `shangjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangjiazhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商家账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `shangjiaxingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商家姓名',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `yingyezhizhao` longtext COLLATE utf8mb4_unicode_ci COMMENT '营业执照',
  `xingyezizhi` longtext COLLATE utf8mb4_unicode_ci COMMENT '行业资质',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shangjiazhanghao` (`shangjiazhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1766588920942 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商家';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangjia`
--

LOCK TABLES `shangjia` WRITE;
/*!40000 ALTER TABLE `shangjia` DISABLE KEYS */;
INSERT INTO `shangjia` VALUES (21,'2025-12-24 15:03:12','25','123456','徐梦琪','upload/shangjia_AutelEVOIIPro1.jpg,upload/shangjia_AutelEVOIIPro2.jpg,upload/shangjia_AutelEVOIIPro3.jpg','男',50,'','','是','',200),(22,'2025-12-24 15:03:12','28','123456','周宇恒','upload/shangjia_AutelEVOLite+1.jpg,upload/shangjia_AutelEVOLite+2.jpg,upload/shangjia_AutelEVOLite+3.jpg','女',25,'','','是','',200),(23,'2025-12-24 15:03:12','22','123456','陈浩然','upload/shangjia_WalkeraF2101.jpg,upload/shangjia_WalkeraF2102.jpg,upload/shangjia_WalkeraF2103.jpg','男',24,'','','是','',200),(24,'2025-12-24 15:03:12','23','123456','赵思雨','upload/shangjia_YuneecQ5004K1.jpg,upload/shangjia_YuneecQ5004K2.jpg,upload/shangjia_YuneecQ5004K3.jpg','女',41,'','','是','',200),(25,'2025-12-24 15:03:12','27','123456','高雨欣','upload/shangjia_WalkeraVoyager51.jpg,upload/shangjia_WalkeraVoyager52.jpg,upload/shangjia_WalkeraVoyager53.jpg','女',33,'','','是','',200),(26,'2025-12-24 15:03:12','21','123456','梁美丽','upload/shangjia_YuneecTyphoonH5201.jpg,upload/shangjia_YuneecTyphoonH5202.jpg,upload/shangjia_YuneecTyphoonH5203.jpg','男',39,'','','是','',200),(27,'2025-12-24 15:03:12','26','123456','马子轩','upload/shangjia_RyzeTelloEDU1.jpg,upload/shangjia_RyzeTelloEDU2.jpg,upload/shangjia_RyzeTelloEDU3.jpg','女',30,'','','是','',200),(28,'2025-12-24 15:03:12','24','123456','林文博','upload/shangjia_YuneecMantisQ1.jpg,upload/shangjia_YuneecMantisQ2.jpg,upload/shangjia_YuneecMantisQ3.jpg','男',28,'','','是','',200),(1766588920941,'2025-12-24 15:08:40','1','1','李四','upload/1766588902949_946.jpg','男',36,'upload/1766588915094_735.doc','upload/1766588919520_948.doc','是','通过',0);
/*!40000 ALTER TABLE `shangjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangpinleixing`
--

DROP TABLE IF EXISTS `shangpinleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangpinleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangpinleixing`
--

LOCK TABLES `shangpinleixing` WRITE;
/*!40000 ALTER TABLE `shangpinleixing` DISABLE KEYS */;
INSERT INTO `shangpinleixing` VALUES (1,'2025-12-24 15:03:12','旗舰航拍'),(2,'2025-12-24 15:03:12','便携航拍'),(3,'2025-12-24 15:03:12','穿越机'),(4,'2025-12-24 15:03:12','消费级'),(5,'2025-12-24 15:03:12','专业影视'),(6,'2025-12-24 15:03:12','行业应用'),(7,'2025-12-24 15:03:12','教育编程'),(8,'2025-12-24 15:03:12','便携');
/*!40000 ALTER TABLE `shangpinleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangpinxinxi`
--

DROP TABLE IF EXISTS `shangpinxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangpinxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺名称',
  `shangpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `xinghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `yanse` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '颜色',
  `daxiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '大小',
  `zhongliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '重量',
  `xuhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '续航',
  `guige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规格',
  `dianchishuliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电池数量',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '视频',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiaxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家姓名',
  `onelimittimes` int(11) DEFAULT '-1' COMMENT '单限',
  `alllimittimes` int(11) DEFAULT '-1' COMMENT '库存',
  `price` double NOT NULL DEFAULT '0' COMMENT '价格',
  `zulinguize` longtext COLLATE utf8mb4_unicode_ci COMMENT '租赁规则',
  `yajinjine` double DEFAULT NULL COMMENT '押金金额',
  `zujin` double DEFAULT NULL COMMENT '租金/小时',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `onshelves` int(11) DEFAULT '1' COMMENT '是否上架',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  KEY `shangpinxinxi_price` (`price`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangpinxinxi`
--

LOCK TABLES `shangpinxinxi` WRITE;
/*!40000 ALTER TABLE `shangpinxinxi` DISABLE KEYS */;
INSERT INTO `shangpinxinxi` VALUES (1,'2025-12-24 15:03:12','茶语轩阁','AutelEVOIIPro','道通','旗舰航拍','EVOIIPro','星云灰','368×280×120mm','1127g','40分钟','1英寸传感器','3块','upload/shangpinxinxi_AutelEVOIIPro1.jpg,upload/shangpinxinxi_AutelEVOIIPro2.jpg,upload/shangpinxinxi_AutelEVOIIPro3.jpg','','25','徐梦琪',1,45,101,'提前归还不退剩余租金',14,14,'2025-12-24 23:03:12',1,1),(2,'2025-12-24 15:03:12','宠伴小屋','AutelEVOLite+','道通','便携航拍','EVOLite+','星耀黑','268×70×180mm','780g','40分钟','1英寸CMOS5000万像素','2块','upload/shangpinxinxi_AutelEVOLite+1.jpg,upload/shangpinxinxi_AutelEVOLite+2.jpg,upload/shangpinxinxi_AutelEVOLite+3.jpg','','28','周宇恒',2,24,90,'儿童需在成人陪同下操作',15,15,'2025-12-24 23:03:12',1,2),(3,'2025-12-24 15:03:12','香薰满屋','WalkeraF210','华科尔','穿越机','F210','荧光绿','210×210×80mm','350g','8分钟','FPV摄像头','3块','upload/shangpinxinxi_WalkeraF2101.jpg,upload/shangpinxinxi_WalkeraF2102.jpg,upload/shangpinxinxi_WalkeraF2103.jpg','','22','陈浩然',3,36,83,'仅限18-60岁有操作资质者租赁',19,19,'2025-12-24 23:03:12',1,3),(4,'2025-12-24 15:03:12','运动装备库','YuneecQ5004K','昊翔','消费级','Q5004K','白色','500×400×200mm','1500g','25分钟','3轴云台','2块','upload/shangpinxinxi_YuneecQ5004K1.jpg,upload/shangpinxinxi_YuneecQ5004K2.jpg,upload/shangpinxinxi_YuneecQ5004K3.jpg','','23','赵思雨',4,38,130,'单日租赁时长不超过8小时',17,17,'2025-12-24 23:03:12',1,4),(5,'2025-12-24 15:03:12','甜品蜜语','WalkeraVoyager5','华科尔','专业影视','Voyager5','黑色','650×500×280mm','3500g','35分钟','云台防抖','2块','upload/shangpinxinxi_WalkeraVoyager51.jpg,upload/shangpinxinxi_WalkeraVoyager52.jpg,upload/shangpinxinxi_WalkeraVoyager53.jpg','','27','高雨欣',5,75,88,'租赁需出示有效身份证件|押金2000元起',27,27,'2025-12-24 23:03:12',1,5),(6,'2025-12-24 15:03:12','渔具部落','YuneecTyphoonH520','昊翔','行业应用','TyphoonH520','橙色','570×450×220mm','2200g','25分钟','六旋翼设计','4块','upload/shangpinxinxi_YuneecTyphoonH5201.jpg,upload/shangpinxinxi_YuneecTyphoonH5202.jpg,upload/shangpinxinxi_YuneecTyphoonH5203.jpg','','21','梁美丽',6,93,89,'取机时需现场检查设备完好',20,20,'2025-12-24 23:03:12',1,6),(7,'2025-12-24 15:03:12','墨韵文具','RyzeTelloEDU','睿炽','教育编程','TelloEDU','天蓝色','110×90×40mm','80g','13分钟','720P摄像头','4块','upload/shangpinxinxi_RyzeTelloEDU1.jpg,upload/shangpinxinxi_RyzeTelloEDU2.jpg,upload/shangpinxinxi_RyzeTelloEDU3.jpg','','26','马子轩',7,26,189,'违反规则押金不予退还',4,4,'2025-12-24 23:03:12',1,7),(8,'2025-12-24 15:03:12','烘焙小坊','YuneecMantisQ','昊翔','便携','MantisQ','银灰色','245×180×75mm','450g','33分钟','4K/30fps','2块','upload/shangpinxinxi_YuneecMantisQ1.jpg,upload/shangpinxinxi_YuneecMantisQ2.jpg,upload/shangpinxinxi_YuneecMantisQ3.jpg','','24','林文博',8,25,150,'租赁期间购买意外险可选',11,11,'2025-12-24 23:03:12',1,8),(9,'2025-12-24 15:12:08','飞航无人机专营店','大疆 Mavic 3 Pro 专业航拍无人机','大疆','专业影视','Mavic 3 Pro','深空灰','折叠后 250×180×80mm','895g','46 分钟','专业航拍套装（含遥控器、备用桨叶）','3','upload/1766589097253_243.png','upload/1766589125307_258.mp4','1','李四',3,19,400,'租赁需缴纳押金，设备无损坏 / 遗失则全额退还；\n租赁时长不足 1 小时按 1 小时计费；\n设备损坏需按官方维修报价赔偿',400,20,NULL,1,1);
/*!40000 ALTER TABLE `shangpinxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `smsregistercode`
--

DROP TABLE IF EXISTS `smsregistercode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `smsregistercode` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mobile` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色',
  `code` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '验证码',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='短信验证码';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `smsregistercode`
--

LOCK TABLES `smsregistercode` WRITE;
/*!40000 ALTER TABLE `smsregistercode` DISABLE KEYS */;
INSERT INTO `smsregistercode` VALUES (1,'2025-12-24 15:03:12','手机1','角色1','验证码1'),(2,'2025-12-24 15:03:12','手机2','角色2','验证码2'),(3,'2025-12-24 15:03:12','手机3','角色3','验证码3'),(4,'2025-12-24 15:03:12','手机4','角色4','验证码4'),(5,'2025-12-24 15:03:12','手机5','角色5','验证码5'),(6,'2025-12-24 15:03:12','手机6','角色6','验证码6'),(7,'2025-12-24 15:03:12','手机7','角色7','验证码7'),(8,'2025-12-24 15:03:12','手机8','角色8','验证码8'),(9,'2025-12-24 15:09:06','13111111111','用户','188642');
/*!40000 ALTER TABLE `smsregistercode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1,'2025-12-24 15:13:36',1766588959523,9,'shangpinxinxi','大疆 Mavic 3 Pro 专业航拍无人机','upload/1766589097253_243.png','1',NULL,NULL);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IP地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemnotice`
--

DROP TABLE IF EXISTS `systemnotice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `systemnotice` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统公告';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemnotice`
--

LOCK TABLES `systemnotice` WRITE;
/*!40000 ALTER TABLE `systemnotice` DISABLE KEYS */;
INSERT INTO `systemnotice` VALUES (1,'2025-12-24 15:03:12','<p>这是无人机销售公告信息</p>');
/*!40000 ALTER TABLE `systemnotice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(255) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','30hnoaztgyu8252d3mcn8brh2zc1z7ca','2025-12-24 15:09:30','2025-12-24 16:19:25'),(2,1766588920941,'1','shangjia','商家','t7w5x0jdj18f0kqvf3czp6u2lpmymj4f','2025-12-24 15:10:04','2025-12-24 16:10:05'),(3,1766588959523,'1','yonghu','用户','kc9jpa30y1o7qc8nvsvver4ux7lici1c','2025-12-24 15:12:17','2025-12-24 16:24:31');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  `image` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2025-12-24 15:03:12','admin','admin','管理员','upload/image1.jpg');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiushenqing`
--

DROP TABLE IF EXISTS `weixiushenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiushenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpumingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺名称',
  `shangpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangpinleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `weixiuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '维修内容',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shangchuantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '上传图片',
  `shangchuanshipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '上传视频',
  `zhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiushenqing`
--

LOCK TABLES `weixiushenqing` WRITE;
/*!40000 ALTER TABLE `weixiushenqing` DISABLE KEYS */;
INSERT INTO `weixiushenqing` VALUES (1,'2025-12-24 15:03:12','茶语轩阁','AutelEVOIIPro','道通','旗舰航拍','upload/weixiushenqing_AutelEVOIIPro1.jpg,upload/weixiushenqing_AutelEVOIIPro2.jpg,upload/weixiushenqing_AutelEVOIIPro3.jpg','格式化存储卡释放空间','14','陈曦','upload/weixiushenqing_AutelEVOIIPro1.jpg,upload/weixiushenqing_AutelEVOIIPro2.jpg,upload/weixiushenqing_AutelEVOIIPro3.jpg','','已维修','2025-12-24 23:03:12'),(2,'2025-12-24 15:03:12','宠伴小屋','AutelEVOLite+','道通','便携航拍','upload/weixiushenqing_AutelEVOLite+1.jpg,upload/weixiushenqing_AutelEVOLite+2.jpg,upload/weixiushenqing_AutelEVOLite+3.jpg','清洁电池触点氧化','15','赵阳','upload/weixiushenqing_AutelEVOLite+1.jpg,upload/weixiushenqing_AutelEVOLite+2.jpg,upload/weixiushenqing_AutelEVOLite+3.jpg','','已维修','2025-12-24 23:03:12'),(3,'2025-12-24 15:03:12','香薰满屋','WalkeraF210','华科尔','穿越机','upload/weixiushenqing_WalkeraF2101.jpg,upload/weixiushenqing_WalkeraF2102.jpg,upload/weixiushenqing_WalkeraF2103.jpg','检查螺旋桨裂纹磨损','16','刘敏','upload/weixiushenqing_WalkeraF2101.jpg,upload/weixiushenqing_WalkeraF2102.jpg,upload/weixiushenqing_WalkeraF2103.jpg','','已维修','2025-12-24 23:03:12'),(4,'2025-12-24 15:03:12','运动装备库','YuneecQ5004K','昊翔','消费级','upload/weixiushenqing_YuneecQ5004K1.jpg,upload/weixiushenqing_YuneecQ5004K2.jpg,upload/weixiushenqing_YuneecQ5004K3.jpg','擦拭避障传感器镜头','13','王浩','upload/weixiushenqing_YuneecQ5004K1.jpg,upload/weixiushenqing_YuneecQ5004K2.jpg,upload/weixiushenqing_YuneecQ5004K3.jpg','','已维修','2025-12-24 23:03:12'),(5,'2025-12-24 15:03:12','甜品蜜语','WalkeraVoyager5','华科尔','专业影视','upload/weixiushenqing_WalkeraVoyager51.jpg,upload/weixiushenqing_WalkeraVoyager52.jpg,upload/weixiushenqing_WalkeraVoyager53.jpg','升级APP及固件版本','18','吴芳','upload/weixiushenqing_WalkeraVoyager51.jpg,upload/weixiushenqing_WalkeraVoyager52.jpg,upload/weixiushenqing_WalkeraVoyager53.jpg','','已维修','2025-12-24 23:03:12'),(6,'2025-12-24 15:03:12','渔具部落','YuneecTyphoonH520','昊翔','行业应用','upload/weixiushenqing_YuneecTyphoonH5201.jpg,upload/weixiushenqing_YuneecTyphoonH5202.jpg,upload/weixiushenqing_YuneecTyphoonH5203.jpg','清理电机灰尘异物','17','周凯','upload/weixiushenqing_YuneecTyphoonH5201.jpg,upload/weixiushenqing_YuneecTyphoonH5202.jpg,upload/weixiushenqing_YuneecTyphoonH5203.jpg','','已维修','2025-12-24 23:03:12'),(7,'2025-12-24 15:03:12','墨韵文具','RyzeTelloEDU','睿炽','教育编程','upload/weixiushenqing_RyzeTelloEDU1.jpg,upload/weixiushenqing_RyzeTelloEDU2.jpg,upload/weixiushenqing_RyzeTelloEDU3.jpg','电池每月充放电1次','12','李娜','upload/weixiushenqing_RyzeTelloEDU1.jpg,upload/weixiushenqing_RyzeTelloEDU2.jpg,upload/weixiushenqing_RyzeTelloEDU3.jpg','','已维修','2025-12-24 23:03:12'),(8,'2025-12-24 15:03:12','烘焙小坊','YuneecMantisQ','昊翔','便携','upload/weixiushenqing_YuneecMantisQ1.jpg,upload/weixiushenqing_YuneecMantisQ2.jpg,upload/weixiushenqing_YuneecMantisQ3.jpg','清洁机身灰尘污渍','11','张强','upload/weixiushenqing_YuneecMantisQ1.jpg,upload/weixiushenqing_YuneecMantisQ2.jpg,upload/weixiushenqing_YuneecMantisQ3.jpg','','已维修','2025-12-24 23:03:12'),(9,'2025-12-24 15:15:18','飞航无人机专营店','大疆 Mavic 3 Pro 专业航拍无人机','大疆','专业影视','upload/1766589097253_243.png','操控不了','1','张三','upload/1766589311495_787.png','upload/1766589315339_526.mp4','已维修','2025-12-24 23:14:55');
/*!40000 ALTER TABLE `weixiushenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiuxinxi`
--

DROP TABLE IF EXISTS `weixiuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpumingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺名称',
  `shangpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangpinleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `weixiuneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '维修内容',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shangchuantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '上传图片',
  `shangchuanshipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '上传视频',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `weixiushijian` datetime DEFAULT NULL COMMENT '维修时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='维修信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiuxinxi`
--

LOCK TABLES `weixiuxinxi` WRITE;
/*!40000 ALTER TABLE `weixiuxinxi` DISABLE KEYS */;
INSERT INTO `weixiuxinxi` VALUES (1,'2025-12-24 15:03:12','茶语轩阁','AutelEVOIIPro','道通','旗舰航拍','upload/weixiuxinxi_AutelEVOIIPro1.jpg,upload/weixiuxinxi_AutelEVOIIPro2.jpg,upload/weixiuxinxi_AutelEVOIIPro3.jpg','格式化存储卡释放空间','14','陈曦','upload/weixiuxinxi_AutelEVOIIPro1.jpg,upload/weixiuxinxi_AutelEVOIIPro2.jpg,upload/weixiuxinxi_AutelEVOIIPro3.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(2,'2025-12-24 15:03:12','宠伴小屋','AutelEVOLite+','道通','便携航拍','upload/weixiuxinxi_AutelEVOLite+1.jpg,upload/weixiuxinxi_AutelEVOLite+2.jpg,upload/weixiuxinxi_AutelEVOLite+3.jpg','清洁电池触点氧化','15','赵阳','upload/weixiuxinxi_AutelEVOLite+1.jpg,upload/weixiuxinxi_AutelEVOLite+2.jpg,upload/weixiuxinxi_AutelEVOLite+3.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(3,'2025-12-24 15:03:12','香薰满屋','WalkeraF210','华科尔','穿越机','upload/weixiuxinxi_WalkeraF2101.jpg,upload/weixiuxinxi_WalkeraF2102.jpg,upload/weixiuxinxi_WalkeraF2103.jpg','检查螺旋桨裂纹磨损','16','刘敏','upload/weixiuxinxi_WalkeraF2101.jpg,upload/weixiuxinxi_WalkeraF2102.jpg,upload/weixiuxinxi_WalkeraF2103.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(4,'2025-12-24 15:03:12','运动装备库','YuneecQ5004K','昊翔','消费级','upload/weixiuxinxi_YuneecQ5004K1.jpg,upload/weixiuxinxi_YuneecQ5004K2.jpg,upload/weixiuxinxi_YuneecQ5004K3.jpg','擦拭避障传感器镜头','13','王浩','upload/weixiuxinxi_YuneecQ5004K1.jpg,upload/weixiuxinxi_YuneecQ5004K2.jpg,upload/weixiuxinxi_YuneecQ5004K3.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(5,'2025-12-24 15:03:12','甜品蜜语','WalkeraVoyager5','华科尔','专业影视','upload/weixiuxinxi_WalkeraVoyager51.jpg,upload/weixiuxinxi_WalkeraVoyager52.jpg,upload/weixiuxinxi_WalkeraVoyager53.jpg','升级APP及固件版本','18','吴芳','upload/weixiuxinxi_WalkeraVoyager51.jpg,upload/weixiuxinxi_WalkeraVoyager52.jpg,upload/weixiuxinxi_WalkeraVoyager53.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(6,'2025-12-24 15:03:12','渔具部落','YuneecTyphoonH520','昊翔','行业应用','upload/weixiuxinxi_YuneecTyphoonH5201.jpg,upload/weixiuxinxi_YuneecTyphoonH5202.jpg,upload/weixiuxinxi_YuneecTyphoonH5203.jpg','清理电机灰尘异物','17','周凯','upload/weixiuxinxi_YuneecTyphoonH5201.jpg,upload/weixiuxinxi_YuneecTyphoonH5202.jpg,upload/weixiuxinxi_YuneecTyphoonH5203.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(7,'2025-12-24 15:03:12','墨韵文具','RyzeTelloEDU','睿炽','教育编程','upload/weixiuxinxi_RyzeTelloEDU1.jpg,upload/weixiuxinxi_RyzeTelloEDU2.jpg,upload/weixiuxinxi_RyzeTelloEDU3.jpg','电池每月充放电1次','12','李娜','upload/weixiuxinxi_RyzeTelloEDU1.jpg,upload/weixiuxinxi_RyzeTelloEDU2.jpg,upload/weixiuxinxi_RyzeTelloEDU3.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(8,'2025-12-24 15:03:12','烘焙小坊','YuneecMantisQ','昊翔','便携','upload/weixiuxinxi_YuneecMantisQ1.jpg,upload/weixiuxinxi_YuneecMantisQ2.jpg,upload/weixiuxinxi_YuneecMantisQ3.jpg','清洁机身灰尘污渍','11','张强','upload/weixiuxinxi_YuneecMantisQ1.jpg,upload/weixiuxinxi_YuneecMantisQ2.jpg,upload/weixiuxinxi_YuneecMantisQ3.jpg','','2025-12-24 23:03:12','2025-12-24 23:03:12'),(9,'2025-12-24 15:17:19','飞航无人机专营店','大疆 Mavic 3 Pro 专业航拍无人机','大疆','专业影视','upload/1766589097253_243.png','操控不了','1','张三','upload/1766589311495_787.png','upload/1766589315339_526.mp4','2025-12-24 23:14:55','2025-12-24 23:17:19');
/*!40000 ALTER TABLE `weixiuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wurenjikepu`
--

DROP TABLE IF EXISTS `wurenjikepu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wurenjikepu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `kepuleixing` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '科普类型',
  `yingyongchangjing` longtext COLLATE utf8mb4_unicode_ci COMMENT '应用场景',
  `caozuoyaodian` longtext COLLATE utf8mb4_unicode_ci COMMENT '操作要点',
  `wenzhangxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '文章详情',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='无人机科普';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wurenjikepu`
--

LOCK TABLES `wurenjikepu` WRITE;
/*!40000 ALTER TABLE `wurenjikepu` DISABLE KEYS */;
INSERT INTO `wurenjikepu` VALUES (1,'2025-12-24 15:03:12','无人机灯光秀：科技与艺术的完美融合','消费级&amp;行业级无人机-表演','节日庆典、商业活动、品牌宣传','1.根据表演主题设计无人机编队图案和飞行轨迹，使用专业编程软件；2.提前测试每架无人机的灯光效果和飞行状态，确保同步性；3.选择合适的表演时间和地点，避免强光环境影响视觉效果；4.安排专人负责现场指挥和应急处理，应对突发情况','无人机灯光秀通过数百架甚至数千架无人机的协同飞行，在空中组成各种绚丽的图案，成为当下热门的表演形式。本文揭秘无人机灯光秀的实现原理，从编队编程、灯光控制、飞行协同三个方面进行讲解。结合经典灯光秀案例，分析图案设计的创意来源和表达技巧。同时介绍灯光秀无人机的特殊配置，如高亮度LED灯、精准定位系统等，以及表演过程中的安全保障措施。','upload/wurenjikepu_无人机灯光秀：科技与艺术的完美融合1.jpg,upload/wurenjikepu_无人机灯光秀：科技与艺术的完美融合2.jpg,upload/wurenjikepu_无人机灯光秀：科技与艺术的完美融合3.jpg'),(2,'2025-12-24 15:03:12','物流无人机：开启空中配送新时代','行业级无人机-物流','偏远地区物资配送、紧急药品配送、校园/社区配送','1.根据配送物资的重量和体积选择合适的无人机机型；2.规划最优配送航线，避开禁飞区和危险区域；3.确保配送舱密封性良好，防止物资在运输过程中损坏或丢失；4.到达目的地后，精准控制无人机降落，完成物资交接','物流无人机的出现打破了传统物流的地域限制，尤其在偏远地区和紧急场景中展现出巨大优势。本文介绍物流无人机的载重能力、续航里程、导航系统等核心技术，详解其在偏远地区如何解决物资配送难的问题，在紧急药品配送中如何实现快速直达，在校园和社区配送中如何提高配送效率。同时分析物流无人机发展面临的挑战，如法规限制、安全保障等，以及未来的发展趋势。','upload/wurenjikepu_物流无人机：开启空中配送新时代1.jpg,upload/wurenjikepu_物流无人机：开启空中配送新时代2.jpg,upload/wurenjikepu_物流无人机：开启空中配送新时代3.jpg'),(3,'2025-12-24 15:03:12','无人机维修入门：常见故障的排查与解决','全品类无人机-维修','无人机日常使用故障、轻微碰撞故障、部件老化故障','1.飞行后若无人机无法启动，先检查电池是否安装到位及电量情况；2.螺旋桨转动异常时，检查是否有异物缠绕或螺旋桨损坏；3.摄像头拍摄模糊，清洁镜头并检查镜头是否松动；4.信号连接不稳定，检查遥控器电池和无人机天线是否正常','无人机在使用过程中难免会出现各种故障，掌握基本的维修技巧可以帮助用户快速解决问题。本文列举无人机常见的故障类型，如无法起飞、信号中断、拍摄异常等，针对每种故障给出详细的排查步骤和解决方法。介绍维修无人机所需的基本工具，如螺丝刀、镊子、万用表等，以及维修时的安全注意事项。同时推荐专业的无人机维修渠道和学习资源，帮助用户进一步提升维修能力','upload/wurenjikepu_无人机维修入门：常见故障的排查与解决1.jpg,upload/wurenjikepu_无人机维修入门：常见故障的排查与解决2.jpg,upload/wurenjikepu_无人机维修入门：常见故障的排查与解决3.jpg'),(4,'2025-12-24 15:03:12','无人机电池保养：延长续航的实用技巧','消费级&amp;行业级无人机-配件','无人机日常使用、长期存放、频繁作业场景','1.充电时使用原装充电器，避免过度充电或过度放电；2.电池使用后待温度降至常温再进行充电，防止高温损坏；3.长期不使用时，将电池电量保持在40%-60%，并定期补充电量；4.避免在极端温度环境下使用或存放电池','电池是无人机的核心动力来源，其性能直接影响无人机的飞行效果和使用寿命。本文详细讲解无人机锂电池的工作原理，分析影响电池续航的因素，如飞行环境、操作习惯等。针对不同使用场景给出具体的保养方法，比如日常使用后如何清洁电池触点，频繁作业时如何合理轮换电池，长期存放时如何做好防潮、防压措施。同时分享电池故障的识别方法，帮助用户及时发现并处理电池问题。','upload/wurenjikepu_无人机电池保养：延长续航的实用技巧1.jpg,upload/wurenjikepu_无人机电池保养：延长续航的实用技巧2.jpg,upload/wurenjikepu_无人机电池保养：延长续航的实用技巧3.jpg'),(5,'2025-12-24 15:03:12','军用无人机：现代战场的无形利刃','行业级无人机-军用','战场侦察、精准打击、情报收集','1.具备高度的隐身性能和抗干扰能力，适应复杂战场环境；2.搭载先进的侦察设备和武器系统，实现侦察与打击一体化；3.通过卫星导航系统实现超视距飞行和精准定位；4.建立完善的通信链路，确保与指挥中心的实时数据传输','军用无人机在现代战争中发挥着越来越重要的作用，成为改变战场格局的关键装备。本文介绍军用无人机的发展历程和技术特点，详解其在战场侦察中如何获取敌方情报，在精准打击中如何实现对目标的定点清除，在情报收集中如何快速传输战场信息。对比不同类型军用无人机的作战优势，如侦察无人机的隐蔽性、攻击无人机的火力强度等。同时探讨军用无人机的未来发展方向，如智能化、集群作战等。','upload/wurenjikepu_军用无人机：现代战场的无形利刃1.jpg,upload/wurenjikepu_军用无人机：现代战场的无形利刃2.jpg,upload/wurenjikepu_军用无人机：现代战场的无形利刃3.jpg'),(6,'2025-12-24 15:03:12','测绘无人机：精准高效的地理信息采集工具','行业级无人机-测绘','国土测绘、城市规划测量、工程建设测绘','1.根据测绘精度要求设置飞行参数，如飞行高度、重叠度；2.搭载专业测绘设备，如RTK模块提升定位精度；3.飞行前进行控制点布设，确保测绘数据准确性；4.完成飞行后及时对采集的数据进行整理和校正','测绘工作对精度要求极高，传统测绘方式效率低下，测绘无人机的应用实现了地理信息采集的精准化和高效化。本文介绍测绘无人机的技术优势，如厘米级定位精度、大面积快速采集等。详解其在国土测绘中如何获取地形地貌数据，在城市规划测量中如何绘制详细的城市三维模型，在工程建设测绘中如何进行施工进度监测和土方量计算。同时阐述测绘数据处理软件的使用方法，帮助测绘人员快速生成精准的测绘成果。','upload/wurenjikepu_测绘无人机：精准高效的地理信息采集工具1.jpg,upload/wurenjikepu_测绘无人机：精准高效的地理信息采集工具2.jpg,upload/wurenjikepu_测绘无人机：精准高效的地理信息采集工具3.jpg'),(7,'2025-12-24 15:03:12','无人机航拍技巧：拍出电影感大片','消费级无人机-航拍','风景摄影、城市全景拍摄、活动现场记录','1.运用黄金分割构图法，将主体置于画面关键位置；2.根据场景选择合适拍摄模式，如延时摄影展现光影变化，环绕拍摄突出主体；3.控制飞行高度和角度，结合俯拍、仰拍、平拍丰富画面层次；4.拍摄过程中保持机身稳定，避免画面抖动','想要用无人机拍出令人惊艳的作品，掌握专业技巧至关重要。本文从构图、光影、拍摄模式三个维度展开，结合具体场景讲解实用技巧。比如在风景摄影中，如何利用前景增强画面纵深感；在城市全景拍摄时，如何通过拼接技术获得超广视角画面；在活动现场记录中，如何跟踪移动主体确保拍摄清晰。同时推荐适合航拍的无人机机型及后期修图软件，帮助摄影爱好者提升作品质感。','upload/wurenjikepu_无人机航拍技巧：拍出电影感大片1.jpg,upload/wurenjikepu_无人机航拍技巧：拍出电影感大片2.jpg,upload/wurenjikepu_无人机航拍技巧：拍出电影感大片3.jpg'),(8,'2025-12-24 15:03:12','无人机与AI结合：开启智能化飞行新时代','全品类无人机-技术','智能避障、自主飞行、场景识别','1.熟悉无人机AI功能的操作方法，如一键起降、自动跟随；2.在复杂环境中开启智能避障功能，提升飞行安全性；3.利用AI场景识别技术，让无人机自动优化拍摄参数；4.定期更新无人机固件，确保AI功能的稳定性和先进性','人工智能技术的融入让无人机变得更加智能，为用户带来了更便捷的飞行体验。本文介绍无人机与AI结合的核心技术，如计算机视觉、机器学习、智能算法等。详解AI技术在无人机智能避障中如何识别障碍物并规划绕行路线，在自主飞行中如何根据预设任务完成飞行，在场景识别中如何自动匹配最佳拍摄模式。结合具体产品案例，展示AI无人机的实用功能，如自动跟随拍摄、手势控制等，展望无人机智能化的未来发展前景。','upload/wurenjikepu_无人机与AI结合：开启智能化飞行新时代1.jpg,upload/wurenjikepu_无人机与AI结合：开启智能化飞行新时代2.jpg,upload/wurenjikepu_无人机与AI结合：开启智能化飞行新时代3.jpg');
/*!40000 ALTER TABLE `wurenjikepu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yajintuihai`
--

DROP TABLE IF EXISTS `yajintuihai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yajintuihai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺名称',
  `shangpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `xinghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `yanse` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '颜色',
  `daxiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '大小',
  `zhongliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '重量',
  `xuhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '续航',
  `guige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规格',
  `dianchishuliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电池数量',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiaxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家姓名',
  `yajinjine` double DEFAULT NULL COMMENT '押金金额',
  `zujin` double DEFAULT NULL COMMENT '租金/小时',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shiyongmude` longtext COLLATE utf8mb4_unicode_ci COMMENT '使用目的',
  `zulinshuliang` int(11) DEFAULT NULL COMMENT '租赁数量',
  `qujishijian` datetime DEFAULT NULL COMMENT '取机时间',
  `haijishijian` datetime DEFAULT NULL COMMENT '还机时间',
  `zulinshizhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '租赁时长',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='押金退还';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yajintuihai`
--

LOCK TABLES `yajintuihai` WRITE;
/*!40000 ALTER TABLE `yajintuihai` DISABLE KEYS */;
INSERT INTO `yajintuihai` VALUES (1,'2025-12-24 15:03:12','茶语轩阁','AutelEVOIIPro','道通','旗舰航拍','EVOIIPro','星云灰','368×280×120mm','1127g','40分钟','1英寸传感器','3块','upload/yajintuihai_AutelEVOIIPro1.jpg,upload/yajintuihai_AutelEVOIIPro2.jpg,upload/yajintuihai_AutelEVOIIPro3.jpg','25','徐梦琪',14,14,'14','陈曦','使用目的1',1,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长1',101,1,1,'已支付'),(2,'2025-12-24 15:03:12','宠伴小屋','AutelEVOLite+','道通','便携航拍','EVOLite+','星耀黑','268×70×180mm','780g','40分钟','1英寸CMOS5000万像素','2块','upload/yajintuihai_AutelEVOLite+1.jpg,upload/yajintuihai_AutelEVOLite+2.jpg,upload/yajintuihai_AutelEVOLite+3.jpg','28','周宇恒',15,15,'15','赵阳','使用目的2',2,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长2',90,2,2,'已支付'),(3,'2025-12-24 15:03:12','香薰满屋','WalkeraF210','华科尔','穿越机','F210','荧光绿','210×210×80mm','350g','8分钟','FPV摄像头','3块','upload/yajintuihai_WalkeraF2101.jpg,upload/yajintuihai_WalkeraF2102.jpg,upload/yajintuihai_WalkeraF2103.jpg','22','陈浩然',19,19,'16','刘敏','使用目的3',3,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长3',83,3,3,'已支付'),(4,'2025-12-24 15:03:12','运动装备库','YuneecQ5004K','昊翔','消费级','Q5004K','白色','500×400×200mm','1500g','25分钟','3轴云台','2块','upload/yajintuihai_YuneecQ5004K1.jpg,upload/yajintuihai_YuneecQ5004K2.jpg,upload/yajintuihai_YuneecQ5004K3.jpg','23','赵思雨',17,17,'13','王浩','使用目的4',4,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长4',130,4,4,'已支付'),(5,'2025-12-24 15:03:12','甜品蜜语','WalkeraVoyager5','华科尔','专业影视','Voyager5','黑色','650×500×280mm','3500g','35分钟','云台防抖','2块','upload/yajintuihai_WalkeraVoyager51.jpg,upload/yajintuihai_WalkeraVoyager52.jpg,upload/yajintuihai_WalkeraVoyager53.jpg','27','高雨欣',27,27,'18','吴芳','使用目的5',5,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长5',88,5,5,'已支付'),(6,'2025-12-24 15:03:12','渔具部落','YuneecTyphoonH520','昊翔','行业应用','TyphoonH520','橙色','570×450×220mm','2200g','25分钟','六旋翼设计','4块','upload/yajintuihai_YuneecTyphoonH5201.jpg,upload/yajintuihai_YuneecTyphoonH5202.jpg,upload/yajintuihai_YuneecTyphoonH5203.jpg','21','梁美丽',20,20,'17','周凯','使用目的6',6,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长6',89,6,6,'已支付'),(7,'2025-12-24 15:03:12','墨韵文具','RyzeTelloEDU','睿炽','教育编程','TelloEDU','天蓝色','110×90×40mm','80g','13分钟','720P摄像头','4块','upload/yajintuihai_RyzeTelloEDU1.jpg,upload/yajintuihai_RyzeTelloEDU2.jpg,upload/yajintuihai_RyzeTelloEDU3.jpg','26','马子轩',4,4,'12','李娜','使用目的7',7,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长7',189,7,7,'已支付'),(8,'2025-12-24 15:03:12','烘焙小坊','YuneecMantisQ','昊翔','便携','MantisQ','银灰色','245×180×75mm','450g','33分钟','4K/30fps','2块','upload/yajintuihai_YuneecMantisQ1.jpg,upload/yajintuihai_YuneecMantisQ2.jpg,upload/yajintuihai_YuneecMantisQ3.jpg','24','林文博',11,11,'11','张强','使用目的8',8,'2025-12-24 23:03:12','2025-12-24 23:03:12','租赁时长8',150,8,8,'已支付'),(9,'2025-12-24 15:16:56','飞航无人机专营店','大疆 Mavic 3 Pro 专业航拍无人机','大疆','专业影视','Mavic 3 Pro','深空灰','折叠后 250×180×80mm','895g','46 分钟','专业航拍套装（含遥控器、备用桨叶）','3','upload/1766589097253_243.png','1','李四',400,20,'1','张三','拍照',2,'2025-12-24 23:15:57','2025-12-25 23:16:07','25',1400,1766588920941,9,'已支付');
/*!40000 ALTER TABLE `yajintuihai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `yingyezhizhao` longtext COLLATE utf8mb4_unicode_ci COMMENT '营业执照',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `mobile` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1766588959524 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2025-12-24 15:03:12','14','123456','陈曦','男',50,'upload/yonghu_touxiang1.jpg','','是','','13823888881',200),(12,'2025-12-24 15:03:12','15','123456','赵阳','女',25,'upload/yonghu_touxiang2.jpg','','是','','13823888882',200),(13,'2025-12-24 15:03:12','16','123456','刘敏','男',24,'upload/yonghu_touxiang3.jpg','','是','','13823888883',200),(14,'2025-12-24 15:03:12','13','123456','王浩','女',41,'upload/yonghu_touxiang4.jpg','','是','','13823888884',200),(15,'2025-12-24 15:03:12','18','123456','吴芳','女',33,'upload/yonghu_touxiang5.jpg','','是','','13823888885',200),(16,'2025-12-24 15:03:12','17','123456','周凯','男',39,'upload/yonghu_touxiang6.jpg','','是','','13823888886',200),(17,'2025-12-24 15:03:12','12','123456','李娜','女',30,'upload/yonghu_touxiang7.jpg','','是','','13823888887',200),(18,'2025-12-24 15:03:12','11','123456','张强','男',28,'upload/yonghu_touxiang8.jpg','','是','','13823888888',200),(1766588959523,'2025-12-24 15:09:19','1','1','张三','男',20,'upload/1766588941089_457.jpg','','是','通过','13111111111',600);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zhangdanxinxi`
--

DROP TABLE IF EXISTS `zhangdanxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zhangdanxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `pingtaizongjiaoyizonge` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '平台总交易总额',
  `danbaojiaoyizijinzonge` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '担保交易资金总额',
  `pingtaiyongjinzongshouru` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '平台佣金总收入',
  `shangjiayingjiesuanzongjine` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家应结算总金额',
  `zhangdanriqi` date DEFAULT NULL COMMENT '账单日期',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='账单信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zhangdanxinxi`
--

LOCK TABLES `zhangdanxinxi` WRITE;
/*!40000 ALTER TABLE `zhangdanxinxi` DISABLE KEYS */;
INSERT INTO `zhangdanxinxi` VALUES (1,'2025-12-24 15:03:12','9457','9457','9457','9457','2025-12-24','upload/zhangdanxinxi_tupian1.jpg,upload/zhangdanxinxi_tupian2.jpg,upload/zhangdanxinxi_tupian3.jpg'),(2,'2025-12-24 15:03:12','8205','8205','8205','8205','2025-12-24','upload/zhangdanxinxi_tupian2.jpg,upload/zhangdanxinxi_tupian3.jpg,upload/zhangdanxinxi_tupian4.jpg'),(3,'2025-12-24 15:03:12','6875','6875','6875','6875','2025-12-24','upload/zhangdanxinxi_tupian3.jpg,upload/zhangdanxinxi_tupian4.jpg,upload/zhangdanxinxi_tupian5.jpg'),(4,'2025-12-24 15:03:12','7823','7823','7823','7823','2025-12-24','upload/zhangdanxinxi_tupian4.jpg,upload/zhangdanxinxi_tupian5.jpg,upload/zhangdanxinxi_tupian6.jpg'),(5,'2025-12-24 15:03:12','7348','7348','7348','7348','2025-12-24','upload/zhangdanxinxi_tupian5.jpg,upload/zhangdanxinxi_tupian6.jpg,upload/zhangdanxinxi_tupian7.jpg'),(6,'2025-12-24 15:03:12','6679','6679','6679','6679','2025-12-24','upload/zhangdanxinxi_tupian6.jpg,upload/zhangdanxinxi_tupian7.jpg,upload/zhangdanxinxi_tupian8.jpg'),(7,'2025-12-24 15:03:12','8537','8537','8537','8537','2025-12-24','upload/zhangdanxinxi_tupian7.jpg,upload/zhangdanxinxi_tupian8.jpg,upload/zhangdanxinxi_tupian1.jpg'),(8,'2025-12-24 15:03:12','8963','8963','8963','8963','2025-12-24','upload/zhangdanxinxi_tupian8.jpg,upload/zhangdanxinxi_tupian1.jpg,upload/zhangdanxinxi_tupian2.jpg'),(9,'2025-12-24 15:20:53','60000','10000','50000','40000','2025-12-24','upload/1766589652761_21.jpg');
/*!40000 ALTER TABLE `zhangdanxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zulinshenqing`
--

DROP TABLE IF EXISTS `zulinshenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zulinshenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianpumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺名称',
  `shangpinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `shangpinleixing` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品类型',
  `xinghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号',
  `yanse` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '颜色',
  `daxiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '大小',
  `zhongliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '重量',
  `xuhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '续航',
  `guige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规格',
  `dianchishuliang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电池数量',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiaxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家姓名',
  `yajinjine` double DEFAULT NULL COMMENT '押金金额',
  `zujin` double DEFAULT NULL COMMENT '租金/小时',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shiyongmude` longtext COLLATE utf8mb4_unicode_ci COMMENT '使用目的',
  `zulinshuliang` int(11) DEFAULT NULL COMMENT '租赁数量',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='租赁申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zulinshenqing`
--

LOCK TABLES `zulinshenqing` WRITE;
/*!40000 ALTER TABLE `zulinshenqing` DISABLE KEYS */;
INSERT INTO `zulinshenqing` VALUES (1,'2025-12-24 15:03:12','茶语轩阁','AutelEVOIIPro','道通','旗舰航拍','EVOIIPro','星云灰','368×280×120mm','1127g','40分钟','1英寸传感器','3块','upload/zulinshenqing_AutelEVOIIPro1.jpg,upload/zulinshenqing_AutelEVOIIPro2.jpg,upload/zulinshenqing_AutelEVOIIPro3.jpg','25','徐梦琪',14,14,'2025-12-24 23:03:12','14','陈曦','使用目的1',1,'是',''),(2,'2025-12-24 15:03:12','宠伴小屋','AutelEVOLite+','道通','便携航拍','EVOLite+','星耀黑','268×70×180mm','780g','40分钟','1英寸CMOS5000万像素','2块','upload/zulinshenqing_AutelEVOLite+1.jpg,upload/zulinshenqing_AutelEVOLite+2.jpg,upload/zulinshenqing_AutelEVOLite+3.jpg','28','周宇恒',15,15,'2025-12-24 23:03:12','15','赵阳','使用目的2',2,'是',''),(3,'2025-12-24 15:03:12','香薰满屋','WalkeraF210','华科尔','穿越机','F210','荧光绿','210×210×80mm','350g','8分钟','FPV摄像头','3块','upload/zulinshenqing_WalkeraF2101.jpg,upload/zulinshenqing_WalkeraF2102.jpg,upload/zulinshenqing_WalkeraF2103.jpg','22','陈浩然',19,19,'2025-12-24 23:03:12','16','刘敏','使用目的3',3,'是',''),(4,'2025-12-24 15:03:12','运动装备库','YuneecQ5004K','昊翔','消费级','Q5004K','白色','500×400×200mm','1500g','25分钟','3轴云台','2块','upload/zulinshenqing_YuneecQ5004K1.jpg,upload/zulinshenqing_YuneecQ5004K2.jpg,upload/zulinshenqing_YuneecQ5004K3.jpg','23','赵思雨',17,17,'2025-12-24 23:03:12','13','王浩','使用目的4',4,'是',''),(5,'2025-12-24 15:03:12','甜品蜜语','WalkeraVoyager5','华科尔','专业影视','Voyager5','黑色','650×500×280mm','3500g','35分钟','云台防抖','2块','upload/zulinshenqing_WalkeraVoyager51.jpg,upload/zulinshenqing_WalkeraVoyager52.jpg,upload/zulinshenqing_WalkeraVoyager53.jpg','27','高雨欣',27,27,'2025-12-24 23:03:12','18','吴芳','使用目的5',5,'是',''),(6,'2025-12-24 15:03:12','渔具部落','YuneecTyphoonH520','昊翔','行业应用','TyphoonH520','橙色','570×450×220mm','2200g','25分钟','六旋翼设计','4块','upload/zulinshenqing_YuneecTyphoonH5201.jpg,upload/zulinshenqing_YuneecTyphoonH5202.jpg,upload/zulinshenqing_YuneecTyphoonH5203.jpg','21','梁美丽',20,20,'2025-12-24 23:03:12','17','周凯','使用目的6',6,'是',''),(7,'2025-12-24 15:03:12','墨韵文具','RyzeTelloEDU','睿炽','教育编程','TelloEDU','天蓝色','110×90×40mm','80g','13分钟','720P摄像头','4块','upload/zulinshenqing_RyzeTelloEDU1.jpg,upload/zulinshenqing_RyzeTelloEDU2.jpg,upload/zulinshenqing_RyzeTelloEDU3.jpg','26','马子轩',4,4,'2025-12-24 23:03:12','12','李娜','使用目的7',7,'是',''),(8,'2025-12-24 15:03:12','烘焙小坊','YuneecMantisQ','昊翔','便携','MantisQ','银灰色','245×180×75mm','450g','33分钟','4K/30fps','2块','upload/zulinshenqing_YuneecMantisQ1.jpg,upload/zulinshenqing_YuneecMantisQ2.jpg,upload/zulinshenqing_YuneecMantisQ3.jpg','24','林文博',11,11,'2025-12-24 23:03:12','11','张强','使用目的8',8,'是',''),(9,'2025-12-24 15:14:54','飞航无人机专营店','大疆 Mavic 3 Pro 专业航拍无人机','大疆','专业影视','Mavic 3 Pro','深空灰','折叠后 250×180×80mm','895g','46 分钟','专业航拍套装（含遥控器、备用桨叶）','3','upload/1766589097253_243.png','1','李四',400,20,'2025-12-24 23:14:45','1','张三','拍照',2,'是','通过');
/*!40000 ALTER TABLE `zulinshenqing` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-04 10:38:34
