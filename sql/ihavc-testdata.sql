-- ----------------------------
-- 补充测试账号、分角色权限、更多业务数据
-- 密码一律 admin123
-- user_type: 0高校 1学院 2中学 3个人 4审核员 00系统
-- 导入：docker exec -i ai-show-hub-mysql mysql -uroot -p123456 --default-character-set=utf8mb4 ruoyi < sql/ihavc-testdata.sql
--
-- 账号一览（登录时请选择对应身份）：
-- admin            系统管理员
-- fudan / sysu / thu / hit / gdut / scut / szu / zju / xidian / university   高校
-- peizheng         高校（未认证，走审核）
-- cscollege / medcollege / thucs / sysueng / college                         学院
-- hsfz / szzx / gdsyzx / zhixin / mschool                                    中学
-- student / student2 / ordinary                                              学生（已认证）
-- studentnew       学生（未认证）
-- disabled         停用，不可登录
-- reviewer         资料审核员
-- ----------------------------
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

SET @exist := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sys_user' AND COLUMN_NAME = 'permission');
SET @sqlstmt := IF(@exist = 0, 'ALTER TABLE `sys_user` ADD COLUMN `permission` char(1) DEFAULT ''1'' COMMENT ''认证状态（0已认证 1未认证）'' AFTER `password`', 'SELECT 1');
PREPARE stmt FROM @sqlstmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- ----------------------------
-- 角色拆分：高校 / 学院 / 中学 / 学生 / 审核员
-- ----------------------------
INSERT INTO `sys_role` (`role_id`,`role_name`,`role_key`,`role_sort`,`data_scope`,`menu_check_strictly`,`dept_check_strictly`,`status`,`del_flag`,`create_by`,`create_time`,`remark`) VALUES
(3,'高校招生办','university',3,'1',1,1,'0','0','admin',NOW(),'高校用户：院校、直播、开放日、宣讲报名'),
(4,'学院管理员','college',4,'1',1,1,'0','0','admin',NOW(),'学院用户：本院开放日与咨询直播'),
(5,'中学管理员','school',5,'1',1,1,'0','0','admin',NOW(),'中学用户：咨询会、审核高校报名'),
(6,'个人学生','student',6,'1',1,1,'0','0','admin',NOW(),'个人用户：观看、排队、消息'),
(7,'资料审核员','reviewer',7,'1',1,1,'0','0','admin',NOW(),'审核员：认证资料与消息')
ON DUPLICATE KEY UPDATE `role_name`=VALUES(`role_name`), `role_key`=VALUES(`role_key`), `remark`=VALUES(`remark`);

DELETE FROM `sys_role_menu` WHERE `role_id` IN (3,4,5,6,7);
DELETE FROM `sys_user_type_role`;
INSERT INTO `sys_user_type_role` (`user_type`,`role_id`) VALUES
('0',3),('1',4),('2',5),('3',6),('4',7);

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

INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(4,2100),(4,2110),(4,2140),(4,2150),(4,2160),
(4,2211),(4,2212),(4,2213),(4,2214),
(4,2241),(4,2242),(4,2243),(4,2244),
(4,2255),(4,2256),(4,2257),(4,2258),
(4,2271),(4,2272),(4,2273),(4,2274),
(4,2281),(4,2282),(4,2301),(4,2302),(4,2303);

INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(5,2100),(5,2120),(5,2130),(5,2160),
(5,2221),(5,2222),(5,2223),(5,2224),
(5,2231),(5,2232),(5,2233),(5,2234),
(5,2261),(5,2262),(5,2263),(5,2264),
(5,2281),(5,2282),(5,2283),(5,2284);

INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(6,2160),(6,2231),(6,2241),(6,2251),(6,2281),(6,2301),(6,2302),(6,2303);

INSERT INTO `sys_role_menu` (`role_id`,`menu_id`) VALUES
(7,2100),(7,2160),(7,2130),
(7,2261),(7,2281),(7,2282),(7,2283),(7,2284),
(7,2291),(7,2292),(7,2293),(7,2294),(7,2295);

-- ----------------------------
-- 更多高校 / 学院 / 中学 / 开放日 / 宣讲
-- ----------------------------
INSERT INTO `sys_university` (`id`,`name`,`province_id`,`department`,`eucational_level`,`professional_type`,`university_type`,`address`,`email`,`phone`,`web_address`,`build_year`,`area`,`leader`,`logo`,`create_by`,`create_time`) VALUES
(12,'华南理工大学',19,'教育部','本科','理工','公办','广州市天河区五山路381号','scut@scut.edu.cn','020-87110000','https://www.scut.edu.cn','1952','294公顷','教育部','https://static-data.gaokao.cn/upload/logo/51.jpg','admin',NOW()),
(13,'深圳大学',19,'广东省','本科','综合','公办','深圳市南山区南海大道3688号','szu@szu.edu.cn','0755-26536114','https://www.szu.edu.cn','1983','2.72平方公里','广东省教育厅','https://static-data.gaokao.cn/upload/logo/97.jpg','admin',NOW()),
(14,'浙江大学',11,'教育部','本科','综合','公办','杭州市西湖区余杭塘路866号','zju@zju.edu.cn','0571-87951111','https://www.zju.edu.cn','1897','6.03平方公里','教育部','https://static-data.gaokao.cn/upload/logo/103.jpg','admin',NOW())
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`);

INSERT IGNORE INTO `university_label` (`id`,`university_id`,`label_id`) VALUES
(12,12,1),(13,13,5),(14,14,1);
INSERT IGNORE INTO `university_characteristics` (`characteristics_id`,`university_id`) VALUES
(2,12),(3,12),(8,13),(1,14),(2,14),(3,14),(4,14);

INSERT INTO `sys_college` (`college_id`,`university_id`,`college_name`,`college_email`,`college_phone`,`college_address`,`college_website`,`college_leader`,`student_number`,`advanced_subject`,`college_introduction`,`create_by`,`create_time`) VALUES
(6,11,'计算机科学与技术系','cs@tsinghua.edu.cn','010-62783000','北京市海淀区清华园','https://www.cs.tsinghua.edu.cn','姚老师',2400,'计算机科学,人工智能','清华大学计算机系。','admin',NOW()),
(7,8,'计算机科学与技术学院','cs@hit.edu.cn','0451-86413300','哈尔滨市南岗区','https://cs.hit.edu.cn','唐老师',3800,'计算机系统,软件工程','哈工大计算机学院。','admin',NOW()),
(8,12,'电力学院','ep@scut.edu.cn','020-87110011','广州市五山路','https://www2.scut.edu.cn/ep','林老师',3000,'电气工程','华南理工大学电力学院。','admin',NOW()),
(9,13,'计算机与软件学院','cs@szu.edu.cn','0755-26534200','深圳市南山区','https://csse.szu.edu.cn','黄老师',4200,'软件工程,大数据','深圳大学计算机与软件学院。','admin',NOW()),
(10,14,'计算机科学与技术学院','cs@zju.edu.cn','0571-87951000','杭州市西湖区','https://www.cs.zju.edu.cn','陈老师',3500,'计算机科学','浙江大学计算机学院。','admin',NOW())
ON DUPLICATE KEY UPDATE `college_name`=VALUES(`college_name`);

INSERT INTO `sys_middle_school` (`id`,`name`,`graduate_situation`,`contacts`,`introduce`,`address`,`phone`,`email`,`logo`,`level`,`build_year`,`city`,`start_time`,`end_time`,`create_time`,`create_by`) VALUES
(10,'广州市第六中学','省重点高中','何老师','广州六中是广东省国家级示范性普通高中。','广州市海珠区','020-84412222','gz6z@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1937,'广州','2026-08-16','2026-09-16',NOW(),'admin'),
(11,'中山纪念中学','中山名校','冯老师','中山纪念中学是广东省国家级示范性高中。','中山市','0760-88332211','zsjz@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1934,'中山','2026-08-19','2026-09-19',NOW(),'admin'),
(12,'惠州市第一中学','惠州龙头','罗老师','惠州一中是广东省国家级示范性高中。','惠州市惠城区','0752-2222111','hzyz@edu.cn','https://static-data.gaokao.cn/upload/logo/1001.jpg','国家级示范性',1929,'惠州','2026-08-21','2026-09-21',NOW(),'admin')
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`);

INSERT INTO `sys_midshcool_lecture` (`id`,`schoolName`,`schoolLogo`,`lectureTheme`,`startTime`,`endTime`,`status`,`city`,`schoolType`,`nature`,`level`,`registration_deadline`,`create_by`,`create_time`) VALUES
(4,'广州市执信中学','https://static-data.gaokao.cn/upload/logo/1001.jpg','执信中学2026高校云咨询','2026-08-25 09:00:00','2026-08-25 17:00:00','0','广州','普通高中','公办','国家级示范性','2026-08-23 18:00:00','admin',NOW()),
(5,'佛山市第一中学','https://static-data.gaokao.cn/upload/logo/1001.jpg','佛山一中升学直播日','2026-08-28 14:00:00','2026-08-28 18:00:00','0','佛山','普通高中','公办','国家级示范性','2026-08-26 18:00:00','admin',NOW())
ON DUPLICATE KEY UPDATE `lectureTheme`=VALUES(`lectureTheme`);

INSERT INTO `sys_open_day` (`id`,`university_id`,`university_name`,`start_time`,`end_time`,`registration_deadline`,`status`,`title`,`description`,`leader`,`create_time`,`create_by`) VALUES
(4,11,'清华大学','2026-09-06 09:00:00','2026-09-06 16:00:00','2026-09-01 18:00:00','upcoming','清华大学校园开放日','走进清华园，了解强基计划。','招生办',NOW(),'admin'),
(5,12,'华南理工大学','2026-08-16 09:00:00','2026-08-18 17:00:00','2026-08-14 18:00:00','active','华工暑期开放日','工科特色与招生政策介绍。','招生办',NOW(),'admin'),
(6,13,'深圳大学','2026-09-12 09:00:00','2026-09-12 16:00:00','2026-09-08 18:00:00','upcoming','深圳大学招生开放日','湾区大学开放日。','招生办',NOW(),'admin')
ON DUPLICATE KEY UPDATE `title`=VALUES(`title`);

INSERT IGNORE INTO `sys_open_college` (`open_day_id`,`college_id`) VALUES (4,6),(5,8),(6,9);

INSERT INTO `sys_university_teacher` (`teacher_id`,`college_id`,`university_id`,`teacher_name`,`teacher_position`,`teacher_field`,`status`,`create_time`,`create_by`) VALUES
(9,6,11,'姚老师','招生办','计算机招生','在线',NOW(),'admin'),
(10,7,8,'唐老师','教授','计算机系统','在线',NOW(),'admin'),
(11,8,12,'林老师','招生老师','电气工程','在线',NOW(),'admin'),
(12,9,13,'黄老师','副教授','软件工程','忙碌',NOW(),'admin'),
(13,10,14,'陈老师','招生办主任','计算机招生','在线',NOW(),'admin')
ON DUPLICATE KEY UPDATE `teacher_name`=VALUES(`teacher_name`);

INSERT IGNORE INTO `sys_open_teacher` (`open_id`,`teacher_id`) VALUES (4,9),(5,11),(6,12);

INSERT INTO `sys_lecture_lives` (`id`,`middle_school_id`,`lecture_id`,`audit_status`,`university_id`,`university_name`,`live_title`,`live_topic`,`lecturer`,`live_time`,`status`,`line_length`,`live_url`,`viewer_count`,`max_viewers`,`description`,`create_time`,`create_by`,`start_time`,`end_time`) VALUES
(4,4,4,'2',12,'华南理工大学','华工招生宣讲','工科人才培养','华工招生办','2026-08-25 10:00:00','0',1,NULL,0,400,'华工面向执信中学宣讲',NOW(),'admin','2026-08-25 10:00:00','2026-08-25 12:00:00'),
(5,8,5,'1',13,'深圳大学','深大招生宣讲','湾区升学','深大招生办','2026-08-28 15:00:00','0',0,NULL,0,300,'待中学审核的宣讲报名',NOW(),'admin','2026-08-28 15:00:00','2026-08-28 17:00:00'),
(6,3,2,'2',14,'浙江大学','浙大招生宣讲','求是创新','浙大招生办','2026-08-14 09:00:00','1',5,'http://127.0.0.1:8088/live/zju.flv',420,1500,'浙大在深中直播',NOW(),'admin','2026-08-14 09:00:00','2026-08-14 11:00:00'),
(7,1,1,'3',7,'广东培正学院','培正学院宣讲','民办本科介绍','培正招生办','2026-08-20 15:00:00','0',0,NULL,0,200,'已被中学拒绝的宣讲报名',NOW(),'admin','2026-08-20 15:00:00','2026-08-20 16:00:00')
ON DUPLICATE KEY UPDATE `live_title`=VALUES(`live_title`);

INSERT IGNORE INTO `sys_live_teacher` (`live_id`,`teacher_id`) VALUES (4,11),(6,13);
INSERT INTO `sys_university_lecture_status` (`live_id`,`lecture_id`,`status`,`create_time`,`create_by`) VALUES
(4,4,'2',NOW(),'admin'),
(5,5,'1',NOW(),'admin'),
(6,2,'2',NOW(),'admin'),
(7,1,'3',NOW(),'admin')
ON DUPLICATE KEY UPDATE `status`=VALUES(`status`);

-- ----------------------------
-- 测试用户（密码 admin123）
-- dept_id: 高校=university.id 学院=college_id 中学=school.id
-- permission: 0已认证 1未认证
-- ----------------------------
INSERT INTO `sys_user` (`user_id`,`dept_id`,`user_name`,`nick_name`,`user_type`,`email`,`phonenumber`,`sex`,`avatar`,`password`,`permission`,`status`,`del_flag`,`create_by`,`create_time`,`remark`) VALUES
(10,1,'fudan','复旦招生办','0','fudan@fudan.edu.cn','13800000010','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-复旦'),
(11,10,'sysu','中山大学招生办','0','sysu@mail.sysu.edu.cn','13800000011','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-中大'),
(12,1,'cscollege','复旦计算机学院','1','cs@fudan.edu.cn','13800000012','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学院-复旦计算机'),
(13,1,'hsfz','华师附中','2','hsfz@hsfz.net.cn','13800000013','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'中学-华附'),
(14,3,'szzx','深圳中学','2','szzx@szzx.net','13800000014','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'中学-深中'),
(15,NULL,'student','示例学生','3','student@ihavc.local','13800000015','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学生-已认证'),
(16,NULL,'reviewer','资料审核员','4','reviewer@ihavc.local','13800000016','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'审核员'),
(17,11,'thu','清华招生办','0','thu@tsinghua.edu.cn','13800000017','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-清华'),
(18,8,'hit','哈工大招生办','0','hit@hit.edu.cn','13800000018','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-哈工大'),
(19,3,'gdut','广工招生办','0','gdut@gdut.edu.cn','13800000019','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-广工'),
(20,12,'scut','华工招生办','0','scut@scut.edu.cn','13800000020','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-华工'),
(21,13,'szu','深大招生办','0','szu@szu.edu.cn','13800000021','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-深大'),
(22,14,'zju','浙大招生办','0','zju@zju.edu.cn','13800000022','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-浙大'),
(23,1,'university','高校演示账号','0','university@ihavc.local','13800000023','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-演示名 university'),
(24,2,'medcollege','复旦医学院','1','med@fudan.edu.cn','13800000024','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学院-复旦医学院'),
(25,6,'thucs','清华计算机系','1','cs@tsinghua.edu.cn','13800000025','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学院-清华计算机'),
(26,1,'college','学院演示账号','1','college@ihavc.local','13800000026','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学院-演示名 college'),
(27,2,'gdsyzx','省实验中学','2','gdsyzx@edu.cn','13800000027','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'中学-省实'),
(28,4,'zhixin','执信中学','2','zhixin@edu.cn','13800000028','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'中学-执信'),
(29,1,'mschool','中学演示账号','2','ms@ihavc.local','13800000029','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'中学-演示账号'),
(30,NULL,'student2','李同学','3','student2@ihavc.local','13800000030','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学生-已认证'),
(31,NULL,'ordinary','普通用户演示','3','ordinary@ihavc.local','13800000031','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学生-演示名 ordinary'),
(32,NULL,'studentnew','未认证学生','3','newstu@ihavc.local','13800000032','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','1','0','0','admin',NOW(),'学生-未认证'),
(33,7,'peizheng','培正学院招生办','0','peizheng@peizheng.edu.cn','13800000033','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','1','0','0','admin',NOW(),'高校-未认证，走审核流程'),
(34,NULL,'disabled','停用账号','3','disabled@ihavc.local','13800000034','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','1','0','admin',NOW(),'停用，不可登录'),
(35,2,'xidian','西电招生办','0','xd@xidian.edu.cn','13800000035','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'高校-西电'),
(36,4,'sysueng','中大工学院','1','eng@mail.sysu.edu.cn','13800000036','0','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','0','admin',NOW(),'学院-中大工学院')
ON DUPLICATE KEY UPDATE `nick_name`=VALUES(`nick_name`), `user_type`=VALUES(`user_type`), `dept_id`=VALUES(`dept_id`), `permission`=VALUES(`permission`), `status`=VALUES(`status`), `remark`=VALUES(`remark`);

DELETE FROM `sys_user_role` WHERE `user_id` BETWEEN 10 AND 36;
INSERT INTO `sys_user_role` (`user_id`,`role_id`) VALUES
(10,3),(11,3),(17,3),(18,3),(19,3),(20,3),(21,3),(22,3),(23,3),(33,3),(35,3),
(12,4),(24,4),(25,4),(26,4),(36,4),
(13,5),(14,5),(27,5),(28,5),(29,5),
(15,6),(30,6),(31,6),(32,6),(34,6),
(16,7);

INSERT INTO `live_room` (`id`,`university_id`,`university_name`,`live_type`,`leader`,`description`,`user_name`,`user_id`,`title`,`cover_url`,`stream_key`,`stream_url`,`hls_url`,`flv_url`,`status`,`view_count`,`like_count`,`start_time`,`end_time`,`created_at`,`create_time`,`create_by`) VALUES
(5,3,'广东工业大学','招生直播','招生办','广工招生直播','gdut',19,'广工2026招生咨询','https://static-data.gaokao.cn/upload/logo/286.jpg','gdut2026','rtmp://127.0.0.1:1935/live/gdut2026','http://127.0.0.1:8088/live/gdut2026.m3u8','http://127.0.0.1:8088/live/gdut2026.flv',0,40,3,'2026-08-22 10:00:00',NULL,NOW(),NOW(),'admin'),
(6,12,'华南理工大学','招生直播','招生办','华工招生直播','scut',20,'华工工科招生说明会','https://static-data.gaokao.cn/upload/logo/51.jpg','scut2026','rtmp://127.0.0.1:1935/live/scut2026','http://127.0.0.1:8088/live/scut2026.m3u8','http://127.0.0.1:8088/live/scut2026.flv',1,210,19,'2026-08-14 09:00:00',NULL,NOW(),NOW(),'admin'),
(7,13,'深圳大学','校园开放','招生办','深大开放日直播','szu',21,'深大校园开放直播','https://static-data.gaokao.cn/upload/logo/97.jpg','szu2026','rtmp://127.0.0.1:1935/live/szu2026','http://127.0.0.1:8088/live/szu2026.m3u8','http://127.0.0.1:8088/live/szu2026.flv',0,18,1,'2026-09-12 09:00:00',NULL,NOW(),NOW(),'admin'),
(8,14,'浙江大学','招生直播','招生办','浙大招生直播','zju',22,'浙大强基计划说明会','https://static-data.gaokao.cn/upload/logo/103.jpg','zju2026','rtmp://127.0.0.1:1935/live/zju2026','http://127.0.0.1:8088/live/zju2026.m3u8','http://127.0.0.1:8088/live/zju2026.flv',1,980,77,'2026-08-14 09:00:00',NULL,NOW(),NOW(),'admin')
ON DUPLICATE KEY UPDATE `title`=VALUES(`title`), `user_id`=VALUES(`user_id`);

UPDATE `live_room` SET `user_id`=10 WHERE `id`=1;
UPDATE `live_room` SET `user_id`=18 WHERE `id`=2;
UPDATE `live_room` SET `user_id`=17 WHERE `id`=3;
UPDATE `live_room` SET `user_id`=11 WHERE `id`=4;

INSERT INTO `sys_open_liveRoom` (`id`,`college_id`,`college_name`,`university_id`,`university_name`,`live_type`,`leader`,`description`,`user_name`,`user_id`,`title`,`cover_url`,`stream_key`,`stream_url`,`hls_url`,`flv_url`,`status`,`view_count`,`like_count`,`start_time`,`create_time`,`create_by`) VALUES
(4,6,'计算机科学与技术系',11,'清华大学','学院咨询','姚老师','清华计算机系开放日','姚老师',9,'清华计算机系开放日','https://static-data.gaokao.cn/upload/logo/140.jpg','thu_cs','rtmp://127.0.0.1:1935/live/thu_cs','http://127.0.0.1:8088/live/thu_cs.m3u8','http://127.0.0.1:8088/live/thu_cs.flv',0,0,0,'2026-09-06 10:00:00',NOW(),'admin'),
(5,8,'电力学院',12,'华南理工大学','学院咨询','林老师','华工电力学院咨询','林老师',11,'华工电力学院开放日','https://static-data.gaokao.cn/upload/logo/51.jpg','scut_ep','rtmp://127.0.0.1:1935/live/scut_ep','http://127.0.0.1:8088/live/scut_ep.m3u8','http://127.0.0.1:8088/live/scut_ep.flv',1,66,5,'2026-08-16 10:00:00',NOW(),'admin')
ON DUPLICATE KEY UPDATE `title`=VALUES(`title`);

INSERT IGNORE INTO `sys_openLive_teacher` (`open_live_id`,`teacher_id`,`line_length`,`live_url`,`viewer_count`,`max_viewers`,`description`,`create_time`,`create_by`,`status`) VALUES
(4,9,0,NULL,'0','100','清华计算机咨询',NOW(),'admin','0'),
(5,11,1,'http://127.0.0.1:8088/live/scut_ep.flv','22','150','华工电力咨询',NOW(),'admin','2');

INSERT INTO `sys_message` (`message_id`,`title`,`content`,`type`,`important`,`status`,`handle_status`,`to_dept`,`to_name`,`to_id`,`from_user`,`from_dept_id`,`live_id`,`lecture_id`,`create_time`,`create_by`) VALUES
(4,'深圳大学报名佛山一中咨询会','深圳大学申请参加佛山一中升学直播日，请中学审核。','lecture','1','0','0','2','佛山市第一中学',8,'深圳大学',13,5,5,NOW(),'admin'),
(5,'培正学院认证待审','广东培正学院提交办学许可证，请审核员处理。','cert','1','0','0','4','资料审核员',16,'培正学院',7,NULL,NULL,NOW(),'admin'),
(6,'广工开放日邀请','广东工业大学邀请华附参加校园开放活动。','open','0','0','0','2','华南师范大学附属中学',1,'广东工业大学',3,NULL,NULL,NOW(),'admin'),
(7,'排队提醒','您在复旦计算机咨询排队中，请留意呼叫。','queue','0','0','1','3','示例学生',15,'系统',NULL,1,NULL,NOW(),'admin'),
(8,'执信中学咨询会已通过','华南理工大学报名执信中学咨询会已通过审核。','lecture','0','1','1','0','华南理工大学',12,'广州市执信中学',4,4,4,NOW(),'admin')
ON DUPLICATE KEY UPDATE `title`=VALUES(`title`);

INSERT INTO `sys_certification` (`cert_id`,`message_id`,`cert_name`,`file_path`,`file_type`,`upload_user`,`upload_user_id`,`to_dept`,`create_time`,`create_by`) VALUES
(2,5,'民办高校办学许可证','/profile/upload/cert/peizheng-license.pdf','pdf','peizheng',33,'4',NOW(),'admin')
ON DUPLICATE KEY UPDATE `cert_name`=VALUES(`cert_name`);

INSERT INTO `sys_teacher_queue` (`id`,`live_id`,`teacher_id`,`student_user_id`,`queue_position`,`status`,`join_time`,`create_time`,`create_by`) VALUES
(6,1,1,30,3,'waiting','2026-08-14 10:00:00',NOW(),'admin'),
(7,1,6,31,4,'waiting','2026-08-14 10:05:00',NOW(),'admin'),
(8,2,1,15,2,'waiting','2026-08-14 10:10:00',NOW(),'admin')
ON DUPLICATE KEY UPDATE `status`=VALUES(`status`);

INSERT INTO `sys_notice` (`notice_id`,`notice_title`,`notice_type`,`notice_content`,`status`,`create_by`,`create_time`,`remark`) VALUES
(10,'测试环境账号说明','2','网站与后台测试账号密码均为 admin123。高校 fudan/sysu/thu/hit/gdut/scut/szu/zju/xidian；学院 cscollege/medcollege/thucs/sysueng；中学 hsfz/szzx/zhixin；学生 student/ordinary；审核 reviewer；管理员 admin。未认证 peizheng/studentnew；停用 disabled。','0','admin',NOW(),'testdata')
ON DUPLICATE KEY UPDATE `notice_title`=VALUES(`notice_title`);

SET FOREIGN_KEY_CHECKS = 1;
