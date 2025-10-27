/*
SQLyog Ultimate v12.14 (64 bit)
MySQL - 8.0.21 : Database - db_campusrepair_sys
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`db_campusrepair_sys` /*!40100 DEFAULT CHARACTER SET utf8 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `db_campusrepair_sys`;

/*Table structure for table `banner` */

DROP TABLE IF EXISTS `banner`;

CREATE TABLE `banner` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '轮播图编号',
  `img` varchar(200) DEFAULT NULL COMMENT '图片',
  `url` varchar(200) DEFAULT NULL COMMENT '链接地址',
  `index_radio` varchar(20) DEFAULT NULL COMMENT '是否首页',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COMMENT='轮播图';

/*Data for the table `banner` */

LOCK TABLES `banner` WRITE;

insert  into `banner`(`id`,`img`,`url`,`index_radio`) values 
(5,'http://localhost:9090/file/download/8be24835c73f40c28408a8ba4bef4d3b.png',NULL,'是'),
(6,'http://localhost:9090/file/download/b1503b201d7c4906a97f3ca4238a574c.png',NULL,'是'),
(7,'http://localhost:9090/file/download/c3b6c955e0db411385d9cc4c3aba2763.png',NULL,'否');

UNLOCK TABLES;

/*Table structure for table `category` */

DROP TABLE IF EXISTS `category`;

CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(200) DEFAULT NULL COMMENT '类型名称',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='维修类型';

/*Data for the table `category` */

LOCK TABLES `category` WRITE;

insert  into `category`(`id`,`name`) values 
(1,'教学设备'),
(2,'体育场馆设备'),
(3,'行政办公设备');

UNLOCK TABLES;

/*Table structure for table `comments` */

DROP TABLE IF EXISTS `comments`;

CREATE TABLE `comments` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '评论编号',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '评论内容',
  `create_time` datetime DEFAULT NULL COMMENT '添加时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `user_id` int DEFAULT NULL COMMENT '用户',
  `repairs_id` int DEFAULT NULL COMMENT '维修单',
  `pid` int DEFAULT NULL COMMENT '父评论ID',
  `puser_id` int DEFAULT NULL COMMENT '父级用户ID',
  `score` int DEFAULT NULL COMMENT '评论星级',
  `orders_id` int DEFAULT NULL COMMENT '订单编号',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='评论';

/*Data for the table `comments` */

LOCK TABLES `comments` WRITE;

insert  into `comments`(`id`,`content`,`create_time`,`update_time`,`user_id`,`repairs_id`,`pid`,`puser_id`,`score`,`orders_id`) values 
(1,'不错','2024-03-04 11:26:33','2024-03-04 11:26:33',22,1,NULL,NULL,5,4),
(2,'做的非常不错','2024-03-04 11:49:24','2024-03-04 11:49:24',22,2,NULL,NULL,5,5);

UNLOCK TABLES;

/*Table structure for table `dict` */

DROP TABLE IF EXISTS `dict`;

CREATE TABLE `dict` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '编码',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型',
  `deleted` int DEFAULT '0' COMMENT '删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `c_d` (`code`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='数据字典';

/*Data for the table `dict` */

LOCK TABLES `dict` WRITE;

insert  into `dict`(`id`,`code`,`value`,`type`,`deleted`) values 
(2,'message','message','icon',0),
(3,'menu','menu','icon',0),
(4,'grid','grid','icon',0),
(5,'house','house','icon',0),
(6,'user','user','icon',0),
(7,'file','files','icon',0),
(8,'money','money','icon',0),
(9,'school','school','icon',0),
(10,'notebook','notebook','icon',0),
(11,'coin','coin','icon',0),
(12,'set-up','set-up','icon',0),
(13,'postcard','postcard','icon',0),
(14,'food','food','icon',0),
(15,'position','position','icon',0),
(16,'chat-line-round','chat-line-round','icon',0),
(17,'chat-dot-round','chat-dot-round','icon',0),
(18,'setting','setting','icon',0),
(19,'comment','comment','icon',0);

UNLOCK TABLES;

/*Table structure for table `material` */

DROP TABLE IF EXISTS `material`;

CREATE TABLE `material` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` int DEFAULT NULL COMMENT '记录人',
  `name` varchar(200) DEFAULT NULL COMMENT '材料名',
  `stock` varchar(200) DEFAULT NULL COMMENT '库存量',
  `content` text COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '记录时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='维修材料';

/*Data for the table `material` */

LOCK TABLES `material` WRITE;

insert  into `material`(`id`,`user_id`,`name`,`stock`,`content`,`create_time`) values 
(1,23,'灯泡','10','<p>灯泡</p>','2024-03-04 11:51:51');

UNLOCK TABLES;

/*Table structure for table `member` */

DROP TABLE IF EXISTS `member`;

CREATE TABLE `member` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `name` varchar(200) DEFAULT NULL COMMENT '姓名',
  `user_id` int DEFAULT NULL COMMENT '所属用户',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='用户';

/*Data for the table `member` */

LOCK TABLES `member` WRITE;

insert  into `member`(`id`,`username`,`name`,`user_id`) values 
(1,'张三','张三',22);

UNLOCK TABLES;

/*Table structure for table `messages` */

DROP TABLE IF EXISTS `messages`;

CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '通知内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '通知时间',
  `user_id` int DEFAULT NULL COMMENT '通知人',
  `isread` tinyint(1) DEFAULT '0' COMMENT '是否已读',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='消息通知';

/*Data for the table `messages` */

LOCK TABLES `messages` WRITE;

insert  into `messages`(`id`,`content`,`time`,`user_id`,`isread`) values 
(14,'你的维修单已被接单：教学楼101课室的投影仪坏了','2024-03-04 10:19:59',22,1),
(15,'你的接单被用户催促了，抓紧时间咯！单号：20240304101959','2024-03-04 11:17:14',23,1),
(16,'你的维修单已被接单：办工桌坏了','2024-03-04 11:47:11',22,1),
(17,'你的接单被用户催促了，抓紧时间咯！单号：20240304114711','2024-03-04 11:48:39',23,1);

UNLOCK TABLES;

/*Table structure for table `notice` */

DROP TABLE IF EXISTS `notice`;

CREATE TABLE `notice` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `user_id` int DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='系统公告';

/*Data for the table `notice` */

LOCK TABLES `notice` WRITE;

insert  into `notice`(`id`,`name`,`content`,`create_time`,`user_id`) values 
(9,'校园设备报修系统正式上线','<p>校园设备报修系统正式上线</p>','2024-03-04 00:34:50',1);

UNLOCK TABLES;

/*Table structure for table `orders` */

DROP TABLE IF EXISTS `orders`;

CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(100) DEFAULT NULL COMMENT '接单号',
  `content` text COMMENT '接单明细',
  `state_radio` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '订单状态,已接单|已完成|已评价|已取消',
  `user_id` int DEFAULT NULL COMMENT '下单用户',
  `create_time` datetime DEFAULT NULL COMMENT '下单时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `biz_user_id` int DEFAULT NULL COMMENT '发单用户',
  `goodids` varchar(100) DEFAULT NULL COMMENT '维修单编号',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COMMENT='订单';

/*Data for the table `orders` */

LOCK TABLES `orders` WRITE;

insert  into `orders`(`id`,`name`,`content`,`state_radio`,`user_id`,`create_time`,`update_time`,`biz_user_id`,`goodids`) values 
(5,'20240304114711','接单明细：<br/><ul><li>接单人姓名：李四</li><li>接单人手机：13211112222</li><li>标题：办工桌坏了</li></ul>','已评价',23,'2024-03-04 11:47:12','2024-03-04 11:49:24',22,'2'),
(4,'20240304101959','接单明细：<br/><ul><li>接单人姓名：李四</li><li>接单人手机：13233334444</li><li>标题：教学楼101课室的投影仪坏了</li></ul>','已评价',23,'2024-03-04 10:20:00','2024-03-04 11:26:33',22,'1');

UNLOCK TABLES;

/*Table structure for table `preorders` */

DROP TABLE IF EXISTS `preorders`;

CREATE TABLE `preorders` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` int DEFAULT NULL COMMENT '接单维修工',
  `name` varchar(200) DEFAULT NULL COMMENT '维修单',
  `img` varchar(200) DEFAULT NULL COMMENT '图片',
  `biz_user_id` int DEFAULT NULL COMMENT '发单用户',
  `goodid` int DEFAULT NULL COMMENT '维修单编号',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='待接单记录';

/*Data for the table `preorders` */

LOCK TABLES `preorders` WRITE;

UNLOCK TABLES;

/*Table structure for table `repairs` */

DROP TABLE IF EXISTS `repairs`;

CREATE TABLE `repairs` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `category_id` int DEFAULT NULL COMMENT '维修类型',
  `user_id` int DEFAULT NULL COMMENT '发单用户',
  `name` varchar(200) DEFAULT NULL COMMENT '维修标题',
  `content` text COMMENT '详细内容',
  `img` varchar(200) DEFAULT NULL COMMENT '图片',
  `create_time` datetime DEFAULT NULL COMMENT '发布时间',
  `state_radio` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '待接单' COMMENT '状态,待接单|已接单',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='维修单';

/*Data for the table `repairs` */

LOCK TABLES `repairs` WRITE;

insert  into `repairs`(`id`,`category_id`,`user_id`,`name`,`content`,`img`,`create_time`,`state_radio`) values 
(1,1,22,'教学楼101课室的投影仪坏了','<p>教学楼101课室的投影仪坏了</p>','http://localhost:9090/file/download/a44fa46bf007499e929e62157e3393f8.png','2024-03-04 00:41:42','待接单'),
(2,3,22,'办工桌坏了','<p>办工桌坏了办工桌坏了办工桌坏了办工桌坏了</p>','http://localhost:9090/file/download/f7e7eff3f38b4544bd6cd5e1c2059175.jpg','2024-03-04 11:46:34','已接单');

UNLOCK TABLES;

/*Table structure for table `sys_permission` */

DROP TABLE IF EXISTS `sys_permission`;

CREATE TABLE `sys_permission` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '路径',
  `orders` int DEFAULT '1' COMMENT '顺序',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'grid' COMMENT '图标',
  `page` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '页面路径',
  `auth` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '权限',
  `pid` int DEFAULT NULL COMMENT '父级编号',
  `deleted` int DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `type` int DEFAULT NULL COMMENT '类型',
  `hide` tinyint(1) DEFAULT '0' COMMENT '是否隐藏',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `a_d_index` (`auth`,`deleted`) USING BTREE,
  UNIQUE KEY `p_p_d_index` (`path`,`page`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=841 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='权限菜单';

/*Data for the table `sys_permission` */

LOCK TABLES `sys_permission` WRITE;

insert  into `sys_permission`(`id`,`name`,`path`,`orders`,`icon`,`page`,`auth`,`pid`,`deleted`,`create_time`,`update_time`,`type`,`hide`) values 
(1,'系统管理','',2,'menu',NULL,NULL,NULL,0,'2023-01-16 20:45:51','2023-01-16 20:45:51',1,0),
(3,'用户管理','user',1,'user','User','user.list',1,0,'2023-01-16 20:45:51','2023-01-16 20:45:51',2,0),
(4,'用户新增','',1,NULL,'','user.add',3,0,'2023-01-16 20:45:51','2023-01-16 20:45:51',3,0),
(8,'用户编辑','',1,NULL,NULL,'user.edit',3,0,NULL,'2023-01-28 11:45:21',3,0),
(9,'用户删除',NULL,1,NULL,NULL,'user.delete',3,0,'2023-01-29 11:04:15','2023-01-29 11:04:15',3,0),
(10,'角色管理','role',1,'grid','Role','role.list',1,0,'2023-01-31 20:32:59','2023-01-31 20:32:59',2,0),
(11,'权限管理','permission',1,'position','Permission','permission.list',1,0,'2023-01-31 20:33:25','2023-01-31 20:33:25',2,0),
(12,'首页','home',1,'house','Home',NULL,NULL,0,'2023-01-31 21:03:00','2023-01-31 21:03:00',2,0),
(13,'数据字典管理','dict',1,'grid','Dict','dict.list',1,0,'2023-02-02 20:41:32','2023-02-02 20:41:32',2,0),
(14,'批量删除',NULL,1,'',NULL,'user.deleteBatch',3,0,'2023-02-02 22:32:22','2023-02-02 22:32:22',3,0),
(15,'用户导入',NULL,1,NULL,NULL,'user.import',3,0,'2023-02-02 22:32:53','2023-02-02 22:32:53',3,0),
(16,'用户导出',NULL,1,NULL,NULL,'user.export',3,0,'2023-02-02 22:33:08','2023-02-02 22:33:08',3,0),
(21,'角色新增',NULL,1,NULL,'','role.add',10,0,'2023-01-16 20:45:51','2023-01-16 20:45:51',3,0),
(22,'角色编辑',NULL,1,NULL,NULL,'role.edit',10,0,NULL,'2023-01-28 11:45:21',3,0),
(23,'角色删除',NULL,1,NULL,NULL,'role.delete',10,0,'2023-01-29 11:04:15','2023-01-29 11:04:15',3,0),
(25,'批量删除',NULL,1,NULL,NULL,'role.deleteBatch',10,0,'2023-02-02 22:32:22','2023-02-02 22:32:22',3,0),
(26,'角色导入',NULL,1,NULL,NULL,'role.import',10,0,'2023-02-02 22:32:53','2023-02-02 22:32:53',3,0),
(27,'角色导出',NULL,1,NULL,NULL,'role.export',10,0,'2023-02-02 22:33:08','2023-02-02 22:33:08',3,0),
(30,'权限新增',NULL,1,NULL,'','permission.add',11,0,'2023-01-16 20:45:51','2023-01-16 20:45:51',3,0),
(31,'权限编辑',NULL,1,NULL,NULL,'permission.edit',11,0,NULL,'2023-01-28 11:45:21',3,0),
(32,'权限删除',NULL,1,NULL,NULL,'permission.delete',11,0,'2023-01-29 11:04:15','2023-01-29 11:04:15',3,0),
(34,'权限导入',NULL,1,NULL,NULL,'permission.import',11,0,'2023-02-02 22:32:53','2023-02-02 22:32:53',3,0),
(35,'权限导出',NULL,1,NULL,NULL,'permission.export',11,0,'2023-02-02 22:33:08','2023-02-02 22:33:08',3,0),
(37,'数据字典新增',NULL,1,NULL,'','dict.add',13,0,'2023-01-16 20:45:51','2023-01-16 20:45:51',3,0),
(38,'数据字典编辑',NULL,1,NULL,NULL,'dict.edit',13,0,NULL,'2023-01-28 11:45:21',3,0),
(39,'数据字典删除',NULL,1,NULL,NULL,'dict.delete',13,0,'2023-01-29 11:04:15','2023-01-29 11:04:15',3,0),
(40,'批量删除',NULL,1,NULL,NULL,'dict.deleteBatch',13,0,'2023-02-02 22:32:22','2023-02-02 22:32:22',3,0),
(41,'数据字典导入',NULL,1,NULL,NULL,'dict.import',13,0,'2023-02-02 22:32:53','2023-02-02 22:32:53',3,0),
(42,'数据字典导出',NULL,1,NULL,NULL,'dict.export',13,0,'2023-02-02 22:33:08','2023-02-02 22:33:08',3,0),
(186,'数据图表','dashboard',1,'grid','Dashboard',NULL,NULL,186,NULL,'2023-04-18 10:56:38',2,0),
(505,'公告管理','notice',1,'comment','Notice',NULL,NULL,0,NULL,NULL,2,0),
(506,'公告查询',NULL,1,'grid',NULL,'notice.list',505,0,NULL,NULL,3,0),
(507,'公告新增',NULL,1,'grid',NULL,'notice.add',505,0,NULL,NULL,3,0),
(508,'公告导入',NULL,1,'grid',NULL,'notice.import',505,0,NULL,NULL,3,0),
(509,'公告导出',NULL,1,'grid',NULL,'notice.export',505,0,NULL,NULL,3,0),
(510,'批量删除',NULL,1,'grid',NULL,'notice.deleteBatch',505,0,NULL,NULL,3,0),
(511,'公告编辑',NULL,1,'grid',NULL,'notice.edit',505,0,NULL,NULL,3,0),
(512,'公告删除',NULL,1,'grid',NULL,'notice.delete',505,0,NULL,NULL,3,0),
(665,'用户管理','member',1,'grid','Member',NULL,NULL,0,NULL,NULL,2,0),
(666,'用户查询',NULL,1,'grid',NULL,'member.list',665,0,NULL,NULL,3,0),
(667,'用户新增',NULL,1,'grid',NULL,'member.add',665,0,NULL,NULL,3,0),
(668,'用户导入',NULL,1,'grid',NULL,'member.import',665,0,NULL,NULL,3,0),
(669,'用户导出',NULL,1,'grid',NULL,'member.export',665,0,NULL,NULL,3,0),
(670,'批量删除',NULL,1,'grid',NULL,'member.deleteBatch',665,0,NULL,NULL,3,0),
(671,'用户编辑',NULL,1,'grid',NULL,'member.edit',665,0,NULL,NULL,3,0),
(672,'用户删除',NULL,1,'grid',NULL,'member.delete',665,0,NULL,NULL,3,0),
(673,'维修工管理','worker',1,'grid','Worker',NULL,NULL,0,NULL,NULL,2,0),
(674,'维修工查询',NULL,1,'grid',NULL,'worker.list',673,0,NULL,NULL,3,0),
(675,'维修工新增',NULL,1,'grid',NULL,'worker.add',673,0,NULL,NULL,3,0),
(676,'维修工导入',NULL,1,'grid',NULL,'worker.import',673,0,NULL,NULL,3,0),
(677,'维修工导出',NULL,1,'grid',NULL,'worker.export',673,0,NULL,NULL,3,0),
(678,'批量删除',NULL,1,'grid',NULL,'worker.deleteBatch',673,0,NULL,NULL,3,0),
(679,'维修工编辑',NULL,1,'grid',NULL,'worker.edit',673,0,NULL,NULL,3,0),
(680,'维修工删除',NULL,1,'grid',NULL,'worker.delete',673,0,NULL,NULL,3,0),
(681,'维修类型管理','category',1,'grid','Category',NULL,NULL,0,NULL,NULL,2,0),
(682,'维修类型查询',NULL,1,'grid',NULL,'category.list',681,0,NULL,NULL,3,0),
(683,'维修类型新增',NULL,1,'grid',NULL,'category.add',681,0,NULL,NULL,3,0),
(684,'维修类型导入',NULL,1,'grid',NULL,'category.import',681,0,NULL,NULL,3,0),
(685,'维修类型导出',NULL,1,'grid',NULL,'category.export',681,0,NULL,NULL,3,0),
(686,'批量删除',NULL,1,'grid',NULL,'category.deleteBatch',681,0,NULL,NULL,3,0),
(687,'维修类型编辑',NULL,1,'grid',NULL,'category.edit',681,0,NULL,NULL,3,0),
(688,'维修类型删除',NULL,1,'grid',NULL,'category.delete',681,0,NULL,NULL,3,0),
(689,'维修单管理','repairs',1,'grid','Repairs',NULL,NULL,0,NULL,NULL,2,0),
(690,'维修单查询',NULL,1,'grid',NULL,'repairs.list',689,0,NULL,NULL,3,0),
(691,'维修单新增',NULL,1,'grid',NULL,'repairs.add',689,0,NULL,NULL,3,0),
(692,'维修单导入',NULL,1,'grid',NULL,'repairs.import',689,0,NULL,NULL,3,0),
(693,'维修单导出',NULL,1,'grid',NULL,'repairs.export',689,0,NULL,NULL,3,0),
(694,'批量删除',NULL,1,'grid',NULL,'repairs.deleteBatch',689,0,NULL,NULL,3,0),
(695,'维修单编辑',NULL,1,'grid',NULL,'repairs.edit',689,0,NULL,NULL,3,0),
(696,'维修单删除',NULL,1,'grid',NULL,'repairs.delete',689,0,NULL,NULL,3,0),
(697,'待接单记录管理','preorders',1,'grid','Preorders',NULL,NULL,0,NULL,NULL,2,0),
(698,'待接单记录查询',NULL,1,'grid',NULL,'preorders.list',697,0,NULL,NULL,3,0),
(699,'待接单记录新增',NULL,1,'grid',NULL,'preorders.add',697,0,NULL,NULL,3,0),
(700,'待接单记录导入',NULL,1,'grid',NULL,'preorders.import',697,0,NULL,NULL,3,0),
(701,'待接单记录导出',NULL,1,'grid',NULL,'preorders.export',697,0,NULL,NULL,3,0),
(702,'批量删除',NULL,1,'grid',NULL,'preorders.deleteBatch',697,0,NULL,NULL,3,0),
(703,'待接单记录编辑',NULL,1,'grid',NULL,'preorders.edit',697,0,NULL,NULL,3,0),
(704,'待接单记录删除',NULL,1,'grid',NULL,'preorders.delete',697,0,NULL,NULL,3,0),
(705,'订单信息','orders',1,'grid','Orders',NULL,NULL,0,NULL,'2024-03-04 10:08:47',2,0),
(706,'订单查询',NULL,1,'grid',NULL,'orders.list',705,0,NULL,NULL,3,0),
(707,'订单新增',NULL,1,'grid',NULL,'orders.add',705,0,NULL,NULL,3,0),
(708,'订单导入',NULL,1,'grid',NULL,'orders.import',705,0,NULL,NULL,3,0),
(709,'订单导出',NULL,1,'grid',NULL,'orders.export',705,0,NULL,NULL,3,0),
(710,'批量删除',NULL,1,'grid',NULL,'orders.deleteBatch',705,0,NULL,NULL,3,0),
(711,'订单编辑',NULL,1,'grid',NULL,'orders.edit',705,0,NULL,NULL,3,0),
(712,'订单删除',NULL,1,'grid',NULL,'orders.delete',705,0,NULL,NULL,3,0),
(713,'消息通知管理','messages',1,'grid','Messages',NULL,NULL,0,NULL,NULL,2,0),
(714,'消息通知查询',NULL,1,'grid',NULL,'messages.list',713,0,NULL,NULL,3,0),
(715,'消息通知新增',NULL,1,'grid',NULL,'messages.add',713,0,NULL,NULL,3,0),
(716,'消息通知导入',NULL,1,'grid',NULL,'messages.import',713,0,NULL,NULL,3,0),
(717,'消息通知导出',NULL,1,'grid',NULL,'messages.export',713,0,NULL,NULL,3,0),
(718,'批量删除',NULL,1,'grid',NULL,'messages.deleteBatch',713,0,NULL,NULL,3,0),
(719,'消息通知编辑',NULL,1,'grid',NULL,'messages.edit',713,0,NULL,NULL,3,0),
(720,'消息通知删除',NULL,1,'grid',NULL,'messages.delete',713,0,NULL,NULL,3,0),
(721,'订单评论管理','comments',1,'grid','Comments',NULL,NULL,0,NULL,NULL,2,0),
(722,'订单评论查询',NULL,1,'grid',NULL,'comments.list',721,0,NULL,NULL,3,0),
(723,'订单评论新增',NULL,1,'grid',NULL,'comments.add',721,0,NULL,NULL,3,0),
(724,'订单评论导入',NULL,1,'grid',NULL,'comments.import',721,0,NULL,NULL,3,0),
(725,'订单评论导出',NULL,1,'grid',NULL,'comments.export',721,0,NULL,NULL,3,0),
(726,'批量删除',NULL,1,'grid',NULL,'comments.deleteBatch',721,0,NULL,NULL,3,0),
(727,'订单评论编辑',NULL,1,'grid',NULL,'comments.edit',721,0,NULL,NULL,3,0),
(728,'订单评论删除',NULL,1,'grid',NULL,'comments.delete',721,0,NULL,NULL,3,0),
(729,'维修材料管理','material',1,'grid','Material',NULL,NULL,0,NULL,NULL,2,0),
(730,'维修材料查询',NULL,1,'grid',NULL,'material.list',729,0,NULL,NULL,3,0),
(731,'维修材料新增',NULL,1,'grid',NULL,'material.add',729,0,NULL,NULL,3,0),
(732,'维修材料导入',NULL,1,'grid',NULL,'material.import',729,0,NULL,NULL,3,0),
(733,'维修材料导出',NULL,1,'grid',NULL,'material.export',729,0,NULL,NULL,3,0),
(734,'批量删除',NULL,1,'grid',NULL,'material.deleteBatch',729,0,NULL,NULL,3,0),
(735,'维修材料编辑',NULL,1,'grid',NULL,'material.edit',729,0,NULL,NULL,3,0),
(736,'维修材料删除',NULL,1,'grid',NULL,'material.delete',729,0,NULL,NULL,3,0),
(737,'轮播图管理','banner',1,'grid','Banner',NULL,NULL,0,NULL,NULL,2,0),
(738,'轮播图查询',NULL,1,'grid',NULL,'banner.list',737,0,NULL,NULL,3,0),
(739,'轮播图新增',NULL,1,'grid',NULL,'banner.add',737,0,NULL,NULL,3,0),
(740,'轮播图导入',NULL,1,'grid',NULL,'banner.import',737,0,NULL,NULL,3,0),
(741,'轮播图导出',NULL,1,'grid',NULL,'banner.export',737,0,NULL,NULL,3,0),
(742,'批量删除',NULL,1,'grid',NULL,'banner.deleteBatch',737,0,NULL,NULL,3,0),
(743,'轮播图编辑',NULL,1,'grid',NULL,'banner.edit',737,0,NULL,NULL,3,0),
(744,'轮播图删除',NULL,1,'grid',NULL,'banner.delete',737,0,NULL,NULL,3,0),
(840,'数据统计','statistics',1,'grid','Statistics',NULL,NULL,0,NULL,NULL,2,0);

UNLOCK TABLES;

/*Table structure for table `sys_role` */

DROP TABLE IF EXISTS `sys_role`;

CREATE TABLE `sys_role` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `flag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '唯一标识',
  `deleted` int DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `flag_deleted_idnex` (`flag`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='角色';

/*Data for the table `sys_role` */

LOCK TABLES `sys_role` WRITE;

insert  into `sys_role`(`id`,`name`,`flag`,`deleted`,`create_time`,`update_time`) values 
(1,'管理员','ADMIN',0,'2023-01-16 19:49:44','2023-01-16 19:49:55'),
(8,'用户','member',0,'2024-03-04 00:27:23','2024-03-04 00:27:23'),
(9,'维修工','worker',0,'2024-03-04 00:27:23','2024-03-04 00:27:23');

UNLOCK TABLES;

/*Table structure for table `sys_role_permission` */

DROP TABLE IF EXISTS `sys_role_permission`;

CREATE TABLE `sys_role_permission` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `role_id` int NOT NULL COMMENT '角色',
  `permission_id` int NOT NULL COMMENT '权限',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `role_id` (`role_id`,`permission_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7955 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='角色权限';

/*Data for the table `sys_role_permission` */

LOCK TABLES `sys_role_permission` WRITE;

insert  into `sys_role_permission`(`id`,`role_id`,`permission_id`) values 
(7927,1,1),
(7928,1,3),
(7929,1,4),
(7930,1,8),
(7931,1,9),
(7935,1,10),
(7942,1,11),
(7837,1,12),
(7948,1,13),
(7932,1,14),
(7933,1,15),
(7934,1,16),
(7936,1,21),
(7937,1,22),
(7938,1,23),
(7939,1,25),
(7940,1,26),
(7941,1,27),
(7943,1,30),
(7944,1,31),
(7945,1,32),
(7946,1,34),
(7947,1,35),
(7949,1,37),
(7950,1,38),
(7951,1,39),
(7952,1,40),
(7953,1,41),
(7954,1,42),
(7838,1,505),
(7839,1,506),
(7840,1,507),
(7841,1,508),
(7842,1,509),
(7843,1,510),
(7844,1,511),
(7845,1,512),
(7846,1,665),
(7847,1,666),
(7848,1,667),
(7849,1,668),
(7850,1,669),
(7851,1,670),
(7852,1,671),
(7853,1,672),
(7854,1,673),
(7855,1,674),
(7856,1,675),
(7857,1,676),
(7858,1,677),
(7859,1,678),
(7860,1,679),
(7861,1,680),
(7862,1,681),
(7863,1,682),
(7864,1,683),
(7865,1,684),
(7866,1,685),
(7867,1,686),
(7868,1,687),
(7869,1,688),
(7870,1,689),
(7871,1,690),
(7872,1,691),
(7873,1,692),
(7874,1,693),
(7875,1,694),
(7876,1,695),
(7877,1,696),
(7878,1,697),
(7879,1,698),
(7880,1,699),
(7881,1,700),
(7882,1,701),
(7883,1,702),
(7884,1,703),
(7885,1,704),
(7886,1,705),
(7887,1,706),
(7888,1,707),
(7889,1,708),
(7890,1,709),
(7891,1,710),
(7892,1,711),
(7893,1,712),
(7894,1,713),
(7895,1,714),
(7896,1,715),
(7897,1,716),
(7898,1,717),
(7899,1,718),
(7900,1,719),
(7901,1,720),
(7902,1,721),
(7903,1,722),
(7904,1,723),
(7905,1,724),
(7906,1,725),
(7907,1,726),
(7908,1,727),
(7909,1,728),
(7910,1,729),
(7911,1,730),
(7912,1,731),
(7913,1,732),
(7914,1,733),
(7915,1,734),
(7916,1,735),
(7917,1,736),
(7918,1,737),
(7919,1,738),
(7920,1,739),
(7921,1,740),
(7922,1,741),
(7923,1,742),
(7924,1,743),
(7925,1,744),
(7926,1,840),
(4644,3,12),
(4645,3,490),
(4646,3,491),
(4647,3,494),
(4648,3,495),
(4649,3,496),
(5561,4,12),
(5562,4,505),
(5563,4,506),
(5564,5,12),
(5565,5,505),
(5566,5,506),
(6605,6,12),
(6606,6,505),
(6607,6,506),
(6608,7,12),
(6609,7,505),
(6610,7,506),
(7819,8,12),
(7816,8,505),
(7820,8,506),
(7817,8,689),
(7821,8,690),
(7822,8,691),
(7823,8,695),
(7824,8,696),
(7818,8,705),
(7825,8,706),
(7827,9,12),
(7826,9,505),
(7828,9,506),
(7829,9,729),
(7830,9,730),
(7831,9,731),
(7832,9,732),
(7833,9,733),
(7834,9,734),
(7835,9,735),
(7836,9,736);

UNLOCK TABLES;

/*Table structure for table `sys_user` */

DROP TABLE IF EXISTS `sys_user`;

CREATE TABLE `sys_user` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '昵称',
  `email` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮箱',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `uid` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户唯一id',
  `deleted` int NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `create_time` datetime DEFAULT NULL COMMENT '添加时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `score` int DEFAULT '0' COMMENT '积分',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uid_index` (`uid`) USING BTREE,
  UNIQUE KEY `username_index` (`username`,`deleted`) USING BTREE,
  UNIQUE KEY `email_index` (`email`,`deleted`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户';

/*Data for the table `sys_user` */

LOCK TABLES `sys_user` WRITE;

insert  into `sys_user`(`id`,`username`,`password`,`name`,`email`,`address`,`uid`,`deleted`,`create_time`,`update_time`,`avatar`,`role`,`score`) values 
(1,'admin','$2a$10$sz5GIsQI162NS90.iuF6KuqUq6VeUb4uXztDDMDlry44Hazid/lhm','管理员','admin@qq.com','广州南沙区','4918ea50c06a458f94878abe741b4f51',0,'2022-12-09 20:08:17','2022-12-09 20:08:17','http://localhost:9090/file/download/cce151d3972b4780acf5a115f6a55f48.png','ADMIN',0),
(22,'张三','$2a$10$Zcs5689Wk5hfGpkAwPL4h.fpyBD8qxLgEQ0R3KBV6LZ/niNKwG1ry','张三','zhangsan@qq.com',NULL,'711b2dd8ad8444959704a52a08fef226',0,'2024-03-04 00:33:47','2024-03-04 00:33:47','http://localhost:9090/file/download/452976b70dc54efebcdb134c28af2b8d.jpg','member',0),
(23,'李四','$2a$10$8WVu0/aD2rhAppQWHdiOmOmkbe5skLPS0DGBvEAz1UfYIIUC58fsq','李四','lisi@qq.com',NULL,'cc4ac5e253f5461f8d7902389f3da41c',0,'2024-03-04 00:36:41','2024-03-04 00:36:41','http://localhost:9090/file/download/7038076a65514975aafbdacf0da00372.jpg','worker',0);

UNLOCK TABLES;

/*Table structure for table `worker` */

DROP TABLE IF EXISTS `worker`;

CREATE TABLE `worker` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `name` varchar(200) DEFAULT NULL COMMENT '姓名',
  `user_id` int DEFAULT NULL COMMENT '所属用户',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='维修工';

/*Data for the table `worker` */

LOCK TABLES `worker` WRITE;

insert  into `worker`(`id`,`username`,`name`,`user_id`) values 
(1,'李四','李四',23);

UNLOCK TABLES;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
