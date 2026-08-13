-- ----------------------------
-- IHAVC 业务表结构 + 种子数据
-- 对齐 Mapper/实体字段（与 sql/ihavc.sql 中错误的 sys_university 结构不同）
-- 库名：ruoyi
-- ----------------------------
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 关闭验证码，便于网站端无验证码登录与批量接口测试
UPDATE `sys_config` SET `config_value` = 'false' WHERE `config_key` = 'sys.account.captchaEnabled';
UPDATE `sys_config` SET `config_value` = 'true' WHERE `config_key` = 'sys.account.registerUser';

-- sys_user.permission：认证状态（0已认证 1未认证）
SET @exist := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sys_user' AND COLUMN_NAME = 'permission');
SET @sqlstmt := IF(@exist = 0, 'ALTER TABLE `sys_user` ADD COLUMN `permission` char(1) DEFAULT ''1'' COMMENT ''认证状态（0已认证 1未认证）'' AFTER `password`', 'SELECT 1');
PREPARE stmt FROM @sqlstmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
UPDATE `sys_user` SET `permission` = '0' WHERE `permission` IS NULL;

-- ----------------------------
-- 重建院校表（dump 中的结构与 Java Mapper 不一致）
-- ----------------------------
DROP TABLE IF EXISTS `sys_university`;
CREATE TABLE `sys_university` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '学校编号',
  `name` varchar(200) NOT NULL COMMENT '学校名',
  `province_id` bigint DEFAULT NULL COMMENT '省份id',
  `department` varchar(100) DEFAULT NULL COMMENT '所属部委',
  `eucational_level` varchar(50) DEFAULT NULL COMMENT '办学层次',
  `professional_type` varchar(50) DEFAULT NULL COMMENT '院校类型',
  `university_type` varchar(50) DEFAULT NULL COMMENT '办学类型',
  `address` varchar(300) DEFAULT NULL COMMENT '学校地址',
  `email` varchar(100) DEFAULT NULL COMMENT '学校邮箱',
  `phone` varchar(50) DEFAULT NULL COMMENT '学校电话',
  `web_address` varchar(200) DEFAULT NULL COMMENT '学校官网',
  `build_year` varchar(20) DEFAULT NULL COMMENT '创建时间',
  `area` varchar(50) DEFAULT NULL COMMENT '学校面积',
  `leader` varchar(100) DEFAULT NULL COMMENT '主管部门',
  `logo` varchar(500) DEFAULT NULL COMMENT '校徽图片',
  `create_by` varchar(64) DEFAULT '',
  `create_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='大学信息';

DROP TABLE IF EXISTS `province`;
CREATE TABLE `province` (
  `id` bigint NOT NULL COMMENT '省份id',
  `province` varchar(50) NOT NULL COMMENT '省份名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='省份';

DROP TABLE IF EXISTS `label_info`;
CREATE TABLE `label_info` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `label` varchar(50) DEFAULT NULL COMMENT '标签',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校标签';

DROP TABLE IF EXISTS `university_label`;
CREATE TABLE `university_label` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `university_id` bigint NOT NULL,
  `label_id` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校-标签关联';

DROP TABLE IF EXISTS `characteristics`;
CREATE TABLE `characteristics` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL COMMENT '院校特色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校特色';

DROP TABLE IF EXISTS `university_characteristics`;
CREATE TABLE `university_characteristics` (
  `characteristics_id` bigint NOT NULL,
  `university_id` bigint NOT NULL,
  PRIMARY KEY (`characteristics_id`, `university_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校-特色关联';

DROP TABLE IF EXISTS `sys_college`;
CREATE TABLE `sys_college` (
  `college_id` bigint NOT NULL AUTO_INCREMENT,
  `university_id` bigint DEFAULT NULL,
  `college_name` varchar(200) DEFAULT NULL,
  `college_email` varchar(100) DEFAULT NULL,
  `college_phone` varchar(50) DEFAULT NULL,
  `college_address` varchar(300) DEFAULT NULL,
  `college_website` varchar(200) DEFAULT NULL,
  `college_leader` varchar(50) DEFAULT NULL,
  `student_number` bigint DEFAULT NULL,
  `advanced_subject` varchar(200) DEFAULT NULL,
  `college_introduction` text,
  `logo` varchar(500) DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `create_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`college_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学院信息';

DROP TABLE IF EXISTS `sys_middle_school`;
CREATE TABLE `sys_middle_school` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `graduate_situation` varchar(500) DEFAULT NULL,
  `contacts` varchar(50) DEFAULT NULL,
  `introduce` text,
  `address` varchar(300) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `logo` varchar(500) DEFAULT NULL,
  `level` varchar(50) DEFAULT NULL,
  `build_year` bigint DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='中学信息';

DROP TABLE IF EXISTS `sys_middle_label`;
CREATE TABLE `sys_middle_label` (
  `middle_school_id` bigint NOT NULL,
  `label` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='中学标签';

DROP TABLE IF EXISTS `sys_midshcool_lecture`;
CREATE TABLE `sys_midshcool_lecture` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `schoolName` varchar(200) DEFAULT NULL,
  `schoolLogo` varchar(500) DEFAULT NULL,
  `lectureTheme` varchar(200) DEFAULT NULL,
  `startTime` datetime DEFAULT NULL,
  `endTime` datetime DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL COMMENT '0报名 1进行中 2已结束',
  `city` varchar(50) DEFAULT NULL,
  `schoolType` varchar(50) DEFAULT NULL,
  `nature` varchar(50) DEFAULT NULL,
  `level` varchar(50) DEFAULT NULL,
  `registration_deadline` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `create_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='中学在线咨询会';

DROP TABLE IF EXISTS `sys_open_day`;
CREATE TABLE `sys_open_day` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `university_id` bigint DEFAULT NULL,
  `university_name` varchar(200) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `registration_deadline` datetime DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL COMMENT 'upcoming/active/ended',
  `title` varchar(200) DEFAULT NULL,
  `description` text,
  `leader` varchar(50) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校开放日';

DROP TABLE IF EXISTS `sys_open_college`;
CREATE TABLE `sys_open_college` (
  `open_day_id` bigint NOT NULL,
  `college_id` bigint NOT NULL,
  PRIMARY KEY (`open_day_id`, `college_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='开放日-学院关联';

DROP TABLE IF EXISTS `sys_university_teacher`;
CREATE TABLE `sys_university_teacher` (
  `teacher_id` bigint NOT NULL AUTO_INCREMENT,
  `college_id` bigint DEFAULT NULL,
  `university_id` bigint DEFAULT NULL,
  `teacher_name` varchar(50) DEFAULT NULL,
  `teacher_position` varchar(50) DEFAULT NULL,
  `teacher_field` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL COMMENT '在线/忙碌/已离线',
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`teacher_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校老师';

DROP TABLE IF EXISTS `sys_open_teacher`;
CREATE TABLE `sys_open_teacher` (
  `open_id` bigint NOT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`open_id`, `teacher_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='开放日-老师关联';

DROP TABLE IF EXISTS `sys_lecture_lives`;
CREATE TABLE `sys_lecture_lives` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `middle_school_id` bigint DEFAULT NULL,
  `lecture_id` bigint DEFAULT NULL,
  `audit_status` varchar(10) DEFAULT NULL COMMENT '0未报名 1审核中 2已同意 3已拒绝 4已取消',
  `university_id` bigint DEFAULT NULL,
  `university_name` varchar(200) DEFAULT NULL,
  `live_title` varchar(200) DEFAULT NULL,
  `live_topic` varchar(200) DEFAULT NULL,
  `lecturer` varchar(100) DEFAULT NULL,
  `live_time` datetime DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL,
  `line_length` bigint DEFAULT 0,
  `live_url` varchar(500) DEFAULT NULL,
  `viewer_count` bigint DEFAULT 0,
  `max_viewers` bigint DEFAULT NULL,
  `description` text,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_by` varchar(64) DEFAULT '',
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='宣讲会直播间';

DROP TABLE IF EXISTS `sys_live_teacher`;
CREATE TABLE `sys_live_teacher` (
  `live_id` bigint NOT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`live_id`, `teacher_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='宣讲会直播-老师关联';

DROP TABLE IF EXISTS `sys_university_lecture_status`;
CREATE TABLE `sys_university_lecture_status` (
  `live_id` bigint NOT NULL,
  `lecture_id` bigint DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL COMMENT '0未报名 1审核中 2同意 3拒绝',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`live_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校报名宣讲会状态';

DROP TABLE IF EXISTS `live_room`;
CREATE TABLE `live_room` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `university_id` bigint DEFAULT NULL,
  `university_name` varchar(200) DEFAULT NULL,
  `live_type` varchar(50) DEFAULT NULL,
  `leader` varchar(50) DEFAULT NULL,
  `description` text,
  `user_name` varchar(50) DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `title` varchar(200) DEFAULT NULL,
  `cover_url` varchar(500) DEFAULT NULL,
  `stream_key` varchar(100) DEFAULT NULL,
  `stream_url` varchar(500) DEFAULT NULL,
  `hls_url` varchar(500) DEFAULT NULL,
  `flv_url` varchar(500) DEFAULT NULL,
  `status` bigint DEFAULT 0 COMMENT '0未开播 1直播中 2直播结束',
  `view_count` bigint DEFAULT 0,
  `like_count` bigint DEFAULT 0,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院校直播间';

DROP TABLE IF EXISTS `sys_open_liveRoom`;
CREATE TABLE `sys_open_liveRoom` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `college_id` bigint DEFAULT NULL,
  `college_name` varchar(200) DEFAULT NULL,
  `university_id` bigint DEFAULT NULL,
  `university_name` varchar(200) DEFAULT NULL,
  `live_type` varchar(50) DEFAULT NULL,
  `leader` varchar(50) DEFAULT NULL,
  `description` text,
  `user_name` varchar(50) DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `title` varchar(200) DEFAULT NULL,
  `cover_url` varchar(500) DEFAULT NULL,
  `stream_key` varchar(100) DEFAULT NULL,
  `stream_url` varchar(500) DEFAULT NULL,
  `hls_url` varchar(500) DEFAULT NULL,
  `flv_url` varchar(500) DEFAULT NULL,
  `status` bigint DEFAULT 0,
  `view_count` bigint DEFAULT 0,
  `like_count` bigint DEFAULT 0,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='开放日直播间';

DROP TABLE IF EXISTS `sys_openLive_teacher`;
CREATE TABLE `sys_openLive_teacher` (
  `open_live_id` bigint NOT NULL,
  `teacher_id` bigint NOT NULL,
  `line_length` bigint DEFAULT 0,
  `live_url` varchar(500) DEFAULT NULL,
  `viewer_count` varchar(50) DEFAULT NULL,
  `max_viewers` varchar(50) DEFAULT NULL,
  `description` text,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_by` varchar(64) DEFAULT '',
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL COMMENT '0下线 1忙碌 2在线',
  PRIMARY KEY (`open_live_id`, `teacher_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='开放日直播-老师关联';

DROP TABLE IF EXISTS `live_stream`;
CREATE TABLE `live_stream` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_id` bigint DEFAULT NULL,
  `stream_id` varchar(100) DEFAULT NULL,
  `protocol` varchar(20) DEFAULT NULL,
  `bitrate` bigint DEFAULT NULL,
  `resolution` varchar(20) DEFAULT NULL,
  `status` bigint DEFAULT 0 COMMENT '0未启动 1活跃 2已结束',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='直播流';

DROP TABLE IF EXISTS `live_recording`;
CREATE TABLE `live_recording` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_id` bigint DEFAULT NULL,
  `file_name` varchar(200) DEFAULT NULL,
  `file_url` varchar(500) DEFAULT NULL,
  `file_size` bigint DEFAULT NULL,
  `duration` bigint DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `status` bigint DEFAULT 0 COMMENT '0录制中 1完成 2处理中 3可用 4删除',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='直播回放';

DROP TABLE IF EXISTS `sys_message`;
CREATE TABLE `sys_message` (
  `message_id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) DEFAULT NULL,
  `content` text,
  `type` varchar(20) DEFAULT NULL,
  `important` varchar(2) DEFAULT '0',
  `status` varchar(2) DEFAULT '0' COMMENT '0未读 1已读',
  `handle_status` varchar(2) DEFAULT '0' COMMENT '0未处理 1已处理',
  `to_dept` varchar(10) DEFAULT NULL COMMENT '0高校 1学院 2中学 3个人 4审核员',
  `to_name` varchar(50) DEFAULT NULL,
  `to_id` bigint DEFAULT NULL,
  `from_user` varchar(50) DEFAULT NULL,
  `from_dept_id` bigint DEFAULT NULL,
  `live_id` bigint DEFAULT NULL,
  `lecture_id` bigint DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`message_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='消息';

DROP TABLE IF EXISTS `sys_certification`;
CREATE TABLE `sys_certification` (
  `cert_id` bigint NOT NULL AUTO_INCREMENT,
  `message_id` bigint DEFAULT NULL,
  `cert_name` varchar(200) DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `upload_user` varchar(50) DEFAULT NULL,
  `upload_user_id` bigint DEFAULT NULL,
  `to_dept` varchar(10) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_time` datetime DEFAULT NULL,
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`cert_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='认证资料';

DROP TABLE IF EXISTS `sys_teacher_queue`;
CREATE TABLE `sys_teacher_queue` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `live_id` bigint NOT NULL,
  `teacher_id` bigint NOT NULL,
  `student_user_id` bigint NOT NULL,
  `queue_position` int DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'waiting',
  `join_time` datetime NOT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `room_id` varchar(64) DEFAULT NULL,
  `teacher_stream_key` varchar(64) DEFAULT NULL,
  `student_stream_key` varchar(64) DEFAULT NULL,
  `rtmp_url` varchar(255) DEFAULT NULL,
  `hls_url` varchar(255) DEFAULT NULL,
  `flv_url` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_by` varchar(64) DEFAULT '',
  `update_by` varchar(64) DEFAULT '',
  PRIMARY KEY (`id`),
  INDEX `idx_live_teacher` (`live_id`, `teacher_id`),
  INDEX `idx_student` (`student_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='老师咨询排队';

DROP TABLE IF EXISTS `sys_user_type_role`;
CREATE TABLE `sys_user_type_role` (
  `user_type` varchar(2) NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_type`, `role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户类型与角色关联';

-- ----------------------------
-- 种子：省份 / 标签 / 特色
-- ----------------------------
INSERT INTO `province` (`id`, `province`) VALUES
(1,'北京'),(2,'天津'),(3,'河北'),(4,'山西'),(5,'内蒙古'),(6,'辽宁'),(7,'吉林'),(8,'黑龙江'),
(9,'上海'),(10,'江苏'),(11,'浙江'),(12,'安徽'),(13,'福建'),(14,'江西'),(15,'山东'),(16,'河南'),
(17,'湖北'),(18,'湖南'),(19,'广东'),(20,'广西'),(21,'海南'),(22,'重庆'),(23,'四川'),(24,'贵州'),
(25,'云南'),(26,'西藏'),(27,'陕西'),(28,'甘肃'),(29,'青海'),(30,'宁夏'),(31,'新疆'),(32,'香港'),
(33,'澳门'),(34,'台湾');

INSERT INTO `label_info` (`id`, `label`) VALUES
(1,'保研资格'),(2,'国际本科'),(3,'军校'),(4,'警校'),(5,'应用型'),(6,'IT特色'),(7,'商科特色');

INSERT INTO `characteristics` (`id`, `name`) VALUES
(1,'985'),(2,'211'),(3,'双一流'),(4,'C9'),(5,'华东五虎'),(6,'两电一邮'),(7,'国防七子'),(8,'省重点');

-- ----------------------------
-- 种子：大学
-- ----------------------------
INSERT INTO `sys_university` (`id`,`name`,`province_id`,`department`,`eucational_level`,`professional_type`,`university_type`,`address`,`email`,`phone`,`web_address`,`build_year`,`area`,`leader`,`logo`,`create_by`,`create_time`) VALUES
(1,'复旦大学',9,'教育部','本科','综合','公办','上海市杨浦区邯郸路220号','fudan@fudan.edu.cn','021-65642222','https://www.fudan.edu.cn','1905','244公顷','教育部','https://static-data.gaokao.cn/upload/logo/132.jpg','admin',NOW()),
(2,'西安电子科技大学',27,'教育部','本科','理工','公办','陕西省西安市西沣路兴隆段266号','xd@xidian.edu.cn','029-81891799','https://www.xidian.edu.cn','1931','4000亩','教育部','https://static-data.gaokao.cn/upload/logo/57.jpg','admin',NOW()),
(3,'广东工业大学',19,'广东省','本科','理工','公办','广州市番禺区广州大学城外环西路100号','gdut@gdut.edu.cn','020-39322114','https://www.gdut.edu.cn','1958','3400亩','广东省教育厅','https://static-data.gaokao.cn/upload/logo/286.jpg','admin',NOW()),
(4,'广州城市理工学院',19,'广东省','本科','理工','民办','广州市白云区太和镇大源南路','gzcity@gcu.edu.cn','020-36093000','https://www.gcu.edu.cn','2004','2000亩','广东省教育厅','https://static-data.gaokao.cn/upload/logo/2059.jpg','admin',NOW()),
(5,'广东东软学院',19,'广东省','本科','理工','民办','佛山市南海区狮山镇南海软件科技园','neusoft@neusoft.edu.cn','0757-86680000','https://www.neusoft.edu.cn','2003','1500亩','广东省教育厅','https://static-data.gaokao.cn/upload/logo/643.jpg','admin',NOW()),
(6,'广州工商学院',19,'广东省','本科','财经','民办','佛山市三水区云东海街道16号','gzgs@gzgs.edu.cn','0757-87810712','https://www.gzgs.edu.cn','1995','1800亩','广东省教育厅','https://static-data.gaokao.cn/upload/logo/633.jpg','admin',NOW()),
(7,'广东培正学院',19,'广东省','本科','财经','民办','广州市花都区迎宾大道中','peizheng@peizheng.edu.cn','020-86427516','https://www.peizheng.edu.cn','1993','1600亩','广东省教育厅','https://static-data.gaokao.cn/upload/logo/965.jpg','admin',NOW()),
(8,'哈尔滨工业大学',8,'工信部','本科','理工','公办','黑龙江省哈尔滨市南岗区西大直街92号','hit@hit.edu.cn','0451-86412114','https://www.hit.edu.cn','1920','511公顷','工业和信息化部','https://static-data.gaokao.cn/upload/logo/3255.jpg','admin',NOW()),
(9,'珠海科技学院',19,'广东省','本科','综合','民办','珠海市金湾区草堂湾','zhtu@zhtu.edu.cn','0756-7626888','https://www.zhtu.edu.cn','2004','2000亩','广东省教育厅','https://static-data.gaokao.cn/upload/logo/1455.jpg','admin',NOW()),
(10,'中山大学',19,'教育部','本科','综合','公办','广州市海珠区新港西路135号','sysu@mail.sysu.edu.cn','020-84112828','https://www.sysu.edu.cn','1924','5.91平方公里','教育部','https://static-data.gaokao.cn/upload/logo/105.jpg','admin',NOW()),
(11,'清华大学',1,'教育部','本科','综合','公办','北京市海淀区清华园1号','info@tsinghua.edu.cn','010-62793001','https://www.tsinghua.edu.cn','1911','442.12公顷','教育部','https://static-data.gaokao.cn/upload/logo/140.jpg','admin',NOW());

INSERT INTO `university_label` (`id`,`university_id`,`label_id`) VALUES
(1,1,1),(2,2,1),(3,3,1),(4,4,5),(5,5,6),(6,6,7),(7,7,7),(8,8,1),(9,9,5),(10,10,1),(11,11,1);

INSERT INTO `university_characteristics` (`characteristics_id`,`university_id`) VALUES
(1,1),(2,1),(3,1),(4,1),(5,1),
(2,2),(3,2),(6,2),
(8,3),
(1,8),(2,8),(3,8),(4,8),(7,8),
(1,10),(2,10),(3,10),
(1,11),(2,11),(3,11),(4,11);

-- ----------------------------
-- 种子：学院
-- ----------------------------
INSERT INTO `sys_college` (`college_id`,`university_id`,`college_name`,`college_email`,`college_phone`,`college_address`,`college_website`,`college_leader`,`student_number`,`advanced_subject`,`college_introduction`,`logo`,`create_by`,`create_time`) VALUES
(1,1,'计算机科学技术学院','cs@fudan.edu.cn','021-65642200','上海市杨浦区邯郸路220号','https://cs.fudan.edu.cn','张伟',3200,'人工智能,软件工程','培养计算机科学与技术领域的高级专门人才。',NULL,'admin',NOW()),
(2,1,'上海医学院','med@fudan.edu.cn','021-54237000','上海市徐汇区医学院路138号','https://shmc.fudan.edu.cn','李明',4100,'临床医学,基础医学','致力于培养医学领域的精英人才。',NULL,'admin',NOW()),
(3,1,'经济学院','econ@fudan.edu.cn','021-65642280','上海市杨浦区国权路600号','https://econ.fudan.edu.cn','王芳',2800,'经济学,金融学','培养经济学理论和实践相结合的高素质人才。',NULL,'admin',NOW()),
(4,10,'工学院','eng@mail.sysu.edu.cn','020-84112800','广州市海珠区新港西路135号','https://eng.sysu.edu.cn','陈强',3600,'电子信息,材料科学','中山大学工学院，面向新工科培养。',NULL,'admin',NOW()),
(5,3,'计算机学院','cs@gdut.edu.cn','020-39322100','广州市番禺区大学城','https://cs.gdut.edu.cn','刘洋',4500,'软件工程,网络空间安全','广东工业大学计算机学院。',NULL,'admin',NOW());

-- ----------------------------
-- 种子：中学
-- ----------------------------
INSERT INTO `sys_middle_school` (`id`,`name`,`graduate_situation`,`contacts`,`introduce`,`address`,`phone`,`email`,`logo`,`level`,`build_year`,`city`,`start_time`,`end_time`,`create_time`,`create_by`) VALUES
(1,'华南师范大学附属中学','近年一本率超90%','周老师','华南师范大学附属中学是广东省首批国家级示范性普通高中。','广州市天河区中山大道西1号','020-85211345','hsfz@hsfz.net.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1952,'广州','2026-08-01','2026-08-31',NOW(),'admin'),
(2,'广东省实验中学','重点本科录取率高','吴老师','广东省实验中学是省属重点中学。','广州市荔湾区','020-81812345','gdsyzx@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1924,'广州','2026-08-10','2026-09-10',NOW(),'admin'),
(3,'深圳中学','清北录取人数居全省前列','郑老师','深圳中学是广东省国家级示范性高中。','深圳市罗湖区人民北路深中街18号','0755-82221245','szzx@szzx.net','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1947,'深圳','2026-08-05','2026-09-05',NOW(),'admin'),
(4,'广州市执信中学','综合实力强','黄老师','执信中学是广州市重点中学。','广州市越秀区执信路','020-87776543','zhixin@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1921,'广州','2026-08-12','2026-09-12',NOW(),'admin'),
(5,'广州市第二中学','黄埔校区办学','赵老师','广州市第二中学是省一级学校。','广州市黄埔区','020-82345678','gz2z@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1930,'广州','2026-08-15','2026-09-15',NOW(),'admin'),
(6,'深圳外国语学校','外语特色突出','钱老师','深圳外国语学校是广东省国家级示范性高中。','深圳市福田区','0755-83334455','szwgy@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1990,'深圳','2026-08-08','2026-09-08',NOW(),'admin'),
(7,'珠海市第一中学','粤港澳大湾区优质高中','孙老师','珠海一中是广东省国家级示范性高中。','珠海市香洲区','0756-2222333','zhyz@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1960,'珠海','2026-08-20','2026-09-20',NOW(),'admin'),
(8,'佛山市第一中学','佛山龙头中学','周老师','佛山一中是广东省国家级示范性高中。','佛山市禅城区','0757-82221111','fsyz@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1913,'佛山','2026-08-18','2026-09-18',NOW(),'admin'),
(9,'东莞中学','莞邑名校','吴老师','东莞中学是广东省国家级示范性高中。','东莞市莞城区','0769-22220000','dgyz@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1902,'东莞','2026-08-22','2026-09-22',NOW(),'admin');

INSERT INTO `sys_middle_label` (`middle_school_id`,`label`) VALUES
(1,'示范性高中'),(1,'重点中学'),
(2,'示范性高中'),(2,'重点中学'),
(3,'示范性高中'),(3,'实验学校'),
(4,'示范性高中'),
(5,'示范性高中'),
(6,'示范性高中'),
(7,'示范性高中'),
(8,'示范性高中'),
(9,'示范性高中');

-- ----------------------------
-- 种子：宣讲会
-- ----------------------------
INSERT INTO `sys_midshcool_lecture` (`id`,`schoolName`,`schoolLogo`,`lectureTheme`,`startTime`,`endTime`,`status`,`city`,`schoolType`,`nature`,`level`,`registration_deadline`,`create_by`,`create_time`) VALUES
(1,'华南师范大学附属中学','https://static-data.gaokao.cn/upload/logo/1001.jpg','2026华附升学在线咨询会','2026-08-20 09:00:00','2026-08-20 17:00:00','0','广州','普通高中','公办','国家级示范性','2026-08-18 18:00:00','admin',NOW()),
(2,'深圳中学','https://static-data.gaokao.cn/upload/logo/1001.jpg','深中高校招生直播周','2026-08-13 09:00:00','2026-08-15 18:00:00','1','深圳','普通高中','公办','国家级示范性','2026-08-12 18:00:00','admin',NOW()),
(3,'广东省实验中学','https://static-data.gaokao.cn/upload/logo/1001.jpg','省实高考志愿填报讲座','2026-07-01 09:00:00','2026-07-01 12:00:00','2','广州','完全中学','公办','国家级示范性','2026-06-28 18:00:00','admin',NOW());

-- ----------------------------
-- 种子：开放日
-- ----------------------------
INSERT INTO `sys_open_day` (`id`,`university_id`,`university_name`,`start_time`,`end_time`,`registration_deadline`,`status`,`title`,`description`,`leader`,`create_time`,`create_by`) VALUES
(1,1,'复旦大学','2026-09-20 09:00:00','2026-09-20 16:00:00','2026-09-15 18:00:00','upcoming','复旦大学2026校园开放日','走进复旦，了解专业与招生政策。','招生办',NOW(),'admin'),
(2,10,'中山大学','2026-08-10 09:00:00','2026-08-20 17:00:00','2026-08-08 18:00:00','active','中山大学暑期开放周','中山大学各学院开放参观与在线咨询。','招生办',NOW(),'admin'),
(3,8,'哈尔滨工业大学','2026-07-10 09:00:00','2026-07-10 16:00:00','2026-07-05 18:00:00','ended','哈工大2026招生开放日','规格严格，功夫到家。','招生办',NOW(),'admin');

INSERT INTO `sys_open_college` (`open_day_id`,`college_id`) VALUES (1,1),(1,2),(1,3),(2,4);

-- ----------------------------
-- 种子：老师
-- ----------------------------
INSERT INTO `sys_university_teacher` (`teacher_id`,`college_id`,`university_id`,`teacher_name`,`teacher_position`,`teacher_field`,`status`,`create_time`,`create_by`) VALUES
(1,1,1,'张老师','招生办主任','计算机招生咨询','在线',NOW(),'admin'),
(2,2,1,'李老师','招生老师','医学招生咨询','在线',NOW(),'admin'),
(3,3,1,'王老师','辅导员','经济管理咨询','忙碌',NOW(),'admin'),
(4,4,10,'陈老师','招生办','工科招生咨询','在线',NOW(),'admin'),
(5,5,3,'刘老师','招生老师','计算机咨询','已离线',NOW(),'admin'),
(6,1,1,'赵老师','副教授','人工智能','在线',NOW(),'admin'),
(7,1,1,'周老师','讲师','软件工程','在线',NOW(),'admin'),
(8,2,1,'吴老师','教授','临床医学','在线',NOW(),'admin');

INSERT INTO `sys_open_teacher` (`open_id`,`teacher_id`) VALUES (1,1),(1,2),(1,3),(2,4);

-- ----------------------------
-- 种子：宣讲会直播
-- ----------------------------
INSERT INTO `sys_lecture_lives` (`id`,`middle_school_id`,`lecture_id`,`audit_status`,`university_id`,`university_name`,`live_title`,`live_topic`,`lecturer`,`live_time`,`status`,`line_length`,`live_url`,`viewer_count`,`max_viewers`,`description`,`create_time`,`create_by`,`start_time`,`end_time`) VALUES
(1,1,1,'2',1,'复旦大学','复旦大学招生宣讲','强基计划与综合评价','复旦大学招生办','2026-08-20 10:00:00','0',3,'http://127.0.0.1:8080/live/fudan.flv',128,500,'复旦大学面向华附的招生宣讲',NOW(),'admin','2026-08-20 10:00:00','2026-08-20 12:00:00'),
(2,3,2,'2',11,'清华大学','清华大学招生宣讲','清北升学路径','清华大学招生办','2026-08-13 14:00:00','1',8,'http://127.0.0.1:8080/live/thu.flv',860,2000,'清华大学在深中的直播宣讲',NOW(),'admin','2026-08-13 14:00:00','2026-08-13 16:00:00'),
(3,1,1,'1',10,'中山大学','中山大学招生宣讲','大湾区人才培养','中山大学招生办','2026-08-20 14:00:00','0',0,NULL,0,500,'审核中的宣讲报名',NOW(),'admin','2026-08-20 14:00:00','2026-08-20 16:00:00');

INSERT INTO `sys_live_teacher` (`live_id`,`teacher_id`) VALUES (1,1),(1,6),(2,4),(2,1);

INSERT INTO `sys_university_lecture_status` (`live_id`,`lecture_id`,`status`,`create_time`,`create_by`) VALUES
(1,1,'2',NOW(),'admin'),
(2,2,'2',NOW(),'admin'),
(3,1,'1',NOW(),'admin');

-- ----------------------------
-- 种子：院校直播间 / 开放日直播间
-- ----------------------------
INSERT INTO `live_room` (`id`,`university_id`,`university_name`,`live_type`,`leader`,`description`,`user_name`,`user_id`,`title`,`cover_url`,`stream_key`,`stream_url`,`hls_url`,`flv_url`,`status`,`view_count`,`like_count`,`start_time`,`end_time`,`created_at`,`create_time`,`create_by`) VALUES
(1,1,'复旦大学','招生直播','招生办','复旦大学招生直播间','fudan',10,'复旦大学2026招生政策解读','https://static-data.gaokao.cn/upload/logo/132.jpg','fudan2026','rtmp://127.0.0.1:1935/live/fudan2026','http://127.0.0.1:8080/live/fudan2026.m3u8','http://127.0.0.1:8080/live/fudan2026.flv',1,1280,86,'2026-08-13 10:00:00',NULL,NOW(),NOW(),'admin'),
(2,8,'哈尔滨工业大学','校园开放','招生办','哈工大校园开放直播','hit',NULL,'哈工大规格严格功夫到家','https://static-data.gaokao.cn/upload/logo/3255.jpg','hit2026','rtmp://127.0.0.1:1935/live/hit2026','http://127.0.0.1:8080/live/hit2026.m3u8','http://127.0.0.1:8080/live/hit2026.flv',0,56,12,'2026-08-20 09:00:00',NULL,NOW(),NOW(),'admin'),
(3,11,'清华大学','招生直播','招生办','清华大学招生直播','thu',NULL,'清华大学强基计划说明会','https://static-data.gaokao.cn/upload/logo/140.jpg','thu2026','rtmp://127.0.0.1:1935/live/thu2026','http://127.0.0.1:8080/live/thu2026.m3u8','http://127.0.0.1:8080/live/thu2026.flv',1,3200,210,'2026-08-13 14:00:00',NULL,NOW(),NOW(),'admin'),
(4,10,'中山大学','校园开放','招生办','中山大学开放日直播','sysu',NULL,'中山大学暑期校园开放','https://static-data.gaokao.cn/upload/logo/105.jpg','sysu2026','rtmp://127.0.0.1:1935/live/sysu2026','http://127.0.0.1:8080/live/sysu2026.m3u8','http://127.0.0.1:8080/live/sysu2026.flv',2,640,40,'2026-08-01 09:00:00','2026-08-01 17:00:00',NOW(),NOW(),'admin');

INSERT INTO `sys_open_liveRoom` (`id`,`college_id`,`college_name`,`university_id`,`university_name`,`live_type`,`leader`,`description`,`user_name`,`user_id`,`title`,`cover_url`,`stream_key`,`stream_url`,`hls_url`,`flv_url`,`status`,`view_count`,`like_count`,`start_time`,`create_time`,`create_by`) VALUES
(1,1,'计算机科学技术学院',1,'复旦大学','学院咨询','张老师','计算机学院开放日直播','张老师',1,'复旦计算机学院开放日','https://static-data.gaokao.cn/upload/logo/132.jpg','fudan_cs','rtmp://127.0.0.1:1935/live/fudan_cs','http://127.0.0.1:8080/live/fudan_cs.m3u8','http://127.0.0.1:8080/live/fudan_cs.flv',1,210,18,'2026-09-20 10:00:00',NOW(),'admin'),
(2,2,'上海医学院',1,'复旦大学','学院咨询','李老师','医学院开放日直播','李老师',2,'复旦医学院开放日','https://static-data.gaokao.cn/upload/logo/132.jpg','fudan_med','rtmp://127.0.0.1:1935/live/fudan_med','http://127.0.0.1:8080/live/fudan_med.m3u8','http://127.0.0.1:8080/live/fudan_med.flv',0,20,2,'2026-09-20 13:00:00',NOW(),'admin'),
(3,4,'工学院',10,'中山大学','学院咨询','陈老师','中大工学院开放日','陈老师',4,'中山大学工学院开放日','https://static-data.gaokao.cn/upload/logo/105.jpg','sysu_eng','rtmp://127.0.0.1:1935/live/sysu_eng','http://127.0.0.1:8080/live/sysu_eng.m3u8','http://127.0.0.1:8080/live/sysu_eng.flv',1,88,6,'2026-08-13 10:00:00',NOW(),'admin');

INSERT INTO `sys_openLive_teacher` (`open_live_id`,`teacher_id`,`line_length`,`live_url`,`viewer_count`,`max_viewers`,`description`,`create_time`,`create_by`,`status`) VALUES
(1,1,2,'http://127.0.0.1:8080/live/fudan_cs.flv','56','200','计算机学院在线咨询',NOW(),'admin','2'),
(1,6,1,'http://127.0.0.1:8080/live/fudan_cs.flv','20','100','人工智能方向咨询',NOW(),'admin','2'),
(3,4,0,'http://127.0.0.1:8080/live/sysu_eng.flv','12','100','工学院咨询',NOW(),'admin','2');

INSERT INTO `live_stream` (`id`,`room_id`,`stream_id`,`protocol`,`bitrate`,`resolution`,`status`,`created_at`) VALUES
(1,1,'fudan2026','rtmp',2500,'1280x720',1,NOW()),
(2,3,'thu2026','rtmp',3000,'1920x1080',1,NOW());

INSERT INTO `live_recording` (`id`,`room_id`,`file_name`,`file_url`,`file_size`,`duration`,`start_time`,`end_time`,`status`,`created_at`) VALUES
(1,4,'sysu-open-day.mp4','http://127.0.0.1:9000/ihavc-files/recordings/sysu-open-day.mp4',102400000,7200,'2026-08-01 09:00:00','2026-08-01 17:00:00',3,NOW());

-- ----------------------------
-- 种子：消息 / 认证 / 排队
-- ----------------------------
INSERT INTO `sys_message` (`message_id`,`title`,`content`,`type`,`important`,`status`,`handle_status`,`to_dept`,`to_name`,`to_id`,`from_user`,`from_dept_id`,`live_id`,`lecture_id`,`create_time`,`create_by`) VALUES
(1,'中山大学报名华附咨询会','中山大学申请参加华附升学在线咨询会，请审核。','lecture','1','0','0','2','华南师范大学附属中学',1,'中山大学',10,3,1,NOW(),'admin'),
(2,'资料审核提醒','请尽快完成高校认证资料审核。','cert','1','0','0','4','审核员',16,'系统',NULL,NULL,NULL,NOW(),'admin'),
(3,'开放日报名成功','您已成功报名复旦大学开放日。','open','0','0','1','3','个人用户',15,'复旦大学',1,NULL,NULL,NOW(),'admin');

INSERT INTO `sys_certification` (`cert_id`,`message_id`,`cert_name`,`file_path`,`file_type`,`upload_user`,`upload_user_id`,`to_dept`,`create_time`,`create_by`) VALUES
(1,2,'高校办学许可证','/profile/upload/cert/license.pdf','pdf','fudan',10,'4',NOW(),'admin');

INSERT INTO `sys_teacher_queue` (`id`,`live_id`,`teacher_id`,`student_user_id`,`queue_position`,`status`,`join_time`,`start_time`,`end_time`,`create_time`,`create_by`) VALUES
(1,1,6,15,1,'waiting','2026-08-13 14:30:00',NULL,NULL,NOW(),'admin'),
(2,1,6,2,2,'waiting','2026-08-13 14:32:00',NULL,NULL,NOW(),'admin'),
(3,1,7,15,1,'consulting','2026-08-13 14:25:00','2026-08-13 14:35:00',NULL,NOW(),'admin'),
(4,2,1,15,1,'completed','2026-08-13 10:00:00','2026-08-13 10:10:00','2026-08-13 10:20:00',NOW(),'admin');

-- ----------------------------
-- 角色 / 用户 / 权限
-- 密码均为 admin123
-- user_type: 0高校 1学院 2中学 3个人 4审核员；00系统
-- dept_id: 高校用户对应 university.id，中学用户对应 school.id，学院用户对应 college_id
-- 角色按用户类型拆分，不再共用 webuser
-- ----------------------------
INSERT INTO `sys_role` (`role_id`,`role_name`,`role_key`,`role_sort`,`data_scope`,`menu_check_strictly`,`dept_check_strictly`,`status`,`del_flag`,`create_by`,`create_time`,`remark`) VALUES
(3,'高校招生办','university',3,'1',1,1,'0','0','admin',NOW(),'高校用户：院校、直播、开放日、宣讲报名'),
(4,'学院管理员','college',4,'1',1,1,'0','0','admin',NOW(),'学院用户：本院开放日与咨询直播'),
(5,'中学管理员','school',5,'1',1,1,'0','0','admin',NOW(),'中学用户：咨询会、审核高校报名'),
(6,'个人学生','student',6,'1',1,1,'0','0','admin',NOW(),'个人用户：观看、排队、消息'),
(7,'资料审核员','reviewer',7,'1',1,1,'0','0','admin',NOW(),'审核员：认证资料与消息')
ON DUPLICATE KEY UPDATE `role_name`=VALUES(`role_name`), `role_key`=VALUES(`role_key`), `remark`=VALUES(`remark`);

INSERT INTO `sys_user` (`user_id`,`dept_id`,`user_name`,`nick_name`,`user_type`,`email`,`phonenumber`,`sex`,`avatar`,`password`,`permission`,`status`,`del_flag`,`create_by`,`create_time`,`remark`) VALUES
(10,1,'fudan','复旦招生办','0','fudan@fudan.edu.cn','13800000010','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校用户-复旦'),
(11,10,'sysu','中山大学招生办','0','sysu@mail.sysu.edu.cn','13800000011','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校用户-中大'),
(12,1,'cscollege','复旦计算机学院','1','cs@fudan.edu.cn','13800000012','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学院用户'),
(13,1,'hsfz','华师附中','2','hsfz@hsfz.net.cn','13800000013','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'中学用户'),
(14,3,'szzx','深圳中学','2','szzx@szzx.net','13800000014','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'中学用户'),
(15,NULL,'student','示例学生','3','student@ihavc.local','13800000015','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'个人用户'),
(16,NULL,'reviewer','资料审核员','4','reviewer@ihavc.local','13800000016','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'审核员')
ON DUPLICATE KEY UPDATE `nick_name` = VALUES(`nick_name`), `user_type` = VALUES(`user_type`), `dept_id` = VALUES(`dept_id`);

DELETE FROM `sys_user_role` WHERE `user_id` BETWEEN 10 AND 16;
INSERT INTO `sys_user_role` (`user_id`,`role_id`) VALUES
(10,3),(11,3),(12,4),(13,5),(14,5),(15,6),(16,7);

DELETE FROM `sys_user_type_role`;
INSERT INTO `sys_user_type_role` (`user_type`,`role_id`) VALUES
('0',3),('1',4),('2',5),('3',6),('4',7);

-- ----------------------------
-- 业务菜单（C 给后台入口，F 给权限标识）
-- ----------------------------
UPDATE `sys_menu` SET `menu_name`='高校管理', `parent_id`=0, `order_num`=4, `path`='university', `component`='system/university/index', `menu_type`='C', `visible`='0', `status`='0', `perms`='system:university:list', `icon`='education', `remark`='高校管理'
WHERE `menu_id` = 2000;

INSERT INTO `sys_menu` (`menu_id`,`menu_name`,`parent_id`,`order_num`,`path`,`component`,`query`,`route_name`,`is_frame`,`is_cache`,`menu_type`,`visible`,`status`,`perms`,`icon`,`create_by`,`create_time`,`remark`) VALUES
(2100,'业务管理',0,5,'business',NULL,'','',1,0,'M','0','0','','guide','admin',NOW(),'业务目录'),
(2110,'学院管理',2100,1,'college','system/university/index','','',1,0,'C','0','0','system:college:list','tree','admin',NOW(),'学院'),
(2120,'中学管理',2100,2,'school','system/university/index','','',1,0,'C','0','0','system:school:list','peoples','admin',NOW(),'中学'),
(2130,'宣讲会',2100,3,'lecture','system/university/index','','',1,0,'C','0','0','system:lecture:list','date','admin',NOW(),'宣讲会'),
(2140,'开放日',2100,4,'openday','system/university/index','','',1,0,'C','0','0','system:day:list','date','admin',NOW(),'开放日'),
(2150,'直播间',2100,5,'liveroom','system/university/index','','',1,0,'C','0','0','system:room:list','video','admin',NOW(),'直播间'),
(2160,'消息中心',2100,6,'message','system/notice/index','','',1,0,'C','0','0','system:message:list','message','admin',NOW(),'消息')
ON DUPLICATE KEY UPDATE `menu_name` = VALUES(`menu_name`);

INSERT INTO `sys_menu` (`menu_id`,`menu_name`,`parent_id`,`order_num`,`path`,`component`,`query`,`route_name`,`is_frame`,`is_cache`,`menu_type`,`visible`,`status`,`perms`,`icon`,`create_by`,`create_time`,`remark`) VALUES
(2201,'高校查询',2000,1,'','','','',1,0,'F','0','0','system:university:query','#','admin',NOW(),''),
(2202,'高校新增',2000,2,'','','','',1,0,'F','0','0','system:university:add','#','admin',NOW(),''),
(2203,'高校修改',2000,3,'','','','',1,0,'F','0','0','system:university:edit','#','admin',NOW(),''),
(2204,'高校删除',2000,4,'','','','',1,0,'F','0','0','system:university:remove','#','admin',NOW(),''),
(2205,'高校导出',2000,5,'','','','',1,0,'F','0','0','system:university:export','#','admin',NOW(),''),
(2211,'学院查询',2110,1,'','','','',1,0,'F','0','0','system:college:query','#','admin',NOW(),''),
(2212,'学院新增',2110,2,'','','','',1,0,'F','0','0','system:college:add','#','admin',NOW(),''),
(2213,'学院修改',2110,3,'','','','',1,0,'F','0','0','system:college:edit','#','admin',NOW(),''),
(2214,'学院删除',2110,4,'','','','',1,0,'F','0','0','system:college:remove','#','admin',NOW(),''),
(2221,'中学查询',2120,1,'','','','',1,0,'F','0','0','system:school:query','#','admin',NOW(),''),
(2222,'中学新增',2120,2,'','','','',1,0,'F','0','0','system:school:add','#','admin',NOW(),''),
(2223,'中学修改',2120,3,'','','','',1,0,'F','0','0','system:school:edit','#','admin',NOW(),''),
(2224,'中学删除',2120,4,'','','','',1,0,'F','0','0','system:school:remove','#','admin',NOW(),''),
(2231,'宣讲查询',2130,1,'','','','',1,0,'F','0','0','system:lecture:query','#','admin',NOW(),''),
(2232,'宣讲新增',2130,2,'','','','',1,0,'F','0','0','system:lecture:add','#','admin',NOW(),''),
(2233,'宣讲修改',2130,3,'','','','',1,0,'F','0','0','system:lecture:edit','#','admin',NOW(),''),
(2234,'宣讲删除',2130,4,'','','','',1,0,'F','0','0','system:lecture:remove','#','admin',NOW(),''),
(2241,'开放日查询',2140,1,'','','','',1,0,'F','0','0','system:day:query','#','admin',NOW(),''),
(2242,'开放日新增',2140,2,'','','','',1,0,'F','0','0','system:day:add','#','admin',NOW(),''),
(2243,'开放日修改',2140,3,'','','','',1,0,'F','0','0','system:day:edit','#','admin',NOW(),''),
(2244,'开放日删除',2140,4,'','','','',1,0,'F','0','0','system:day:remove','#','admin',NOW(),''),
(2251,'直播查询',2150,1,'','','','',1,0,'F','0','0','system:room:query','#','admin',NOW(),''),
(2252,'直播新增',2150,2,'','','','',1,0,'F','0','0','system:room:add','#','admin',NOW(),''),
(2253,'直播修改',2150,3,'','','','',1,0,'F','0','0','system:room:edit','#','admin',NOW(),''),
(2254,'直播删除',2150,4,'','','','',1,0,'F','0','0','system:room:remove','#','admin',NOW(),''),
(2255,'开放日直播列表',2150,5,'','','','',1,0,'F','0','0','system:liveRoom:list','#','admin',NOW(),''),
(2256,'开放日直播新增',2150,6,'','','','',1,0,'F','0','0','system:liveRoom:add','#','admin',NOW(),''),
(2257,'开放日直播修改',2150,7,'','','','',1,0,'F','0','0','system:liveRoom:edit','#','admin',NOW(),''),
(2258,'开放日直播删除',2150,8,'','','','',1,0,'F','0','0','system:liveRoom:remove','#','admin',NOW(),''),
(2261,'宣讲直播列表',2130,5,'','','','',1,0,'F','0','0','system:lives:list','#','admin',NOW(),''),
(2262,'宣讲直播新增',2130,6,'','','','',1,0,'F','0','0','system:lives:add','#','admin',NOW(),''),
(2263,'宣讲直播修改',2130,7,'','','','',1,0,'F','0','0','system:lives:edit','#','admin',NOW(),''),
(2264,'宣讲直播删除',2130,8,'','','','',1,0,'F','0','0','system:lives:remove','#','admin',NOW(),''),
(2271,'老师列表',2110,5,'','','','',1,0,'F','0','0','system:teacher:list','#','admin',NOW(),''),
(2272,'老师新增',2110,6,'','','','',1,0,'F','0','0','system:teacher:add','#','admin',NOW(),''),
(2273,'老师修改',2110,7,'','','','',1,0,'F','0','0','system:teacher:edit','#','admin',NOW(),''),
(2274,'老师删除',2110,8,'','','','',1,0,'F','0','0','system:teacher:remove','#','admin',NOW(),''),
(2281,'消息查询',2160,1,'','','','',1,0,'F','0','0','system:message:query','#','admin',NOW(),''),
(2282,'消息新增',2160,2,'','','','',1,0,'F','0','0','system:message:add','#','admin',NOW(),''),
(2283,'消息修改',2160,3,'','','','',1,0,'F','0','0','system:message:edit','#','admin',NOW(),''),
(2284,'消息删除',2160,4,'','','','',1,0,'F','0','0','system:message:remove','#','admin',NOW(),''),
(2291,'认证列表',2160,5,'','','','',1,0,'F','0','0','system:certification:list','#','admin',NOW(),''),
(2292,'认证查询',2160,6,'','','','',1,0,'F','0','0','system:certification:query','#','admin',NOW(),''),
(2293,'认证新增',2160,7,'','','','',1,0,'F','0','0','system:certification:add','#','admin',NOW(),''),
(2294,'认证修改',2160,8,'','','','',1,0,'F','0','0','system:certification:edit','#','admin',NOW(),''),
(2295,'认证删除',2160,9,'','','','',1,0,'F','0','0','system:certification:remove','#','admin',NOW(),''),
(2301,'排队列表',2150,9,'','','','',1,0,'F','0','0','system:queue:list','#','admin',NOW(),''),
(2302,'排队查询',2150,10,'','','','',1,0,'F','0','0','system:queue:query','#','admin',NOW(),''),
(2303,'排队新增',2150,11,'','','','',1,0,'F','0','0','system:queue:add','#','admin',NOW(),''),
(2304,'排队修改',2150,12,'','','','',1,0,'F','0','0','system:queue:edit','#','admin',NOW(),''),
(2305,'用户查询',100,8,'','','','',1,0,'F','0','0','system:user:query','#','admin',NOW(),''),
(2306,'用户修改',100,9,'','','','',1,0,'F','0','0','system:user:edit','#','admin',NOW(),'')
ON DUPLICATE KEY UPDATE `perms` = VALUES(`perms`);

DELETE FROM `sys_role_menu` WHERE `role_id` IN (3,4,5,6,7);

-- 高校：高校管理 + 学院 + 宣讲 + 开放日 + 直播 + 消息
INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(3,2000),(3,2100),(3,2110),(3,2130),(3,2140),(3,2150),(3,2160),
(3,2201),(3,2202),(3,2203),(3,2204),(3,2205),
(3,2211),(3,2212),(3,2213),(3,2214),
(3,2231),(3,2232),(3,2233),(3,2234),
(3,2241),(3,2242),(3,2243),(3,2244),
(3,2251),(3,2252),(3,2253),(3,2254),(3,2255),(3,2256),(3,2257),(3,2258),
(3,2261),(3,2262),(3,2263),(3,2264),
(3,2271),(3,2272),(3,2273),(3,2274),
(3,2281),(3,2282),(3,2283),(3,2284),
(3,2301),(3,2302),(3,2303),(3,2304);

-- 学院：本院、开放日、开放日直播、老师、消息
INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(4,2100),(4,2110),(4,2140),(4,2150),(4,2160),
(4,2211),(4,2212),(4,2213),(4,2214),
(4,2241),(4,2242),(4,2243),(4,2244),
(4,2255),(4,2256),(4,2257),(4,2258),
(4,2271),(4,2272),(4,2273),(4,2274),
(4,2281),(4,2282),(4,2301),(4,2302),(4,2303);

-- 中学：中学资料、咨询会、宣讲审核、消息
INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(5,2100),(5,2120),(5,2130),(5,2160),
(5,2221),(5,2222),(5,2223),(5,2224),
(5,2231),(5,2232),(5,2233),(5,2234),
(5,2261),(5,2262),(5,2263),(5,2264),
(5,2281),(5,2282),(5,2283),(5,2284);

-- 学生：查询类 + 排队 + 消息（网站端为主）
INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(6,2160),(6,2231),(6,2241),(6,2251),(6,2281),(6,2301),(6,2302),(6,2303);

-- 审核员：认证 + 消息 + 宣讲审核查看
INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(7,2100),(7,2160),(7,2130),
(7,2261),(7,2281),(7,2282),(7,2283),(7,2284),
(7,2291),(7,2292),(7,2293),(7,2294),(7,2295);

SET FOREIGN_KEY_CHECKS = 1;
