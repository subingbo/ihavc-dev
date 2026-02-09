/*
 Navicat Premium Dump SQL

 Source Server         : ruoyi
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : 192.168.43.102:3306
 Source Schema         : ruoyi

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 08/02/2026 15:29:35
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for QRTZ_BLOB_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_BLOB_TRIGGERS`;
CREATE TABLE `QRTZ_BLOB_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_BLOB_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_BLOB_TRIGGERS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_CALENDARS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_CALENDARS`;
CREATE TABLE `QRTZ_CALENDARS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_CALENDARS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_CRON_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_CRON_TRIGGERS`;
CREATE TABLE `QRTZ_CRON_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_CRON_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_CRON_TRIGGERS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_FIRED_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_FIRED_TRIGGERS`;
CREATE TABLE `QRTZ_FIRED_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '已触发的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_FIRED_TRIGGERS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_JOB_DETAILS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_JOB_DETAILS`;
CREATE TABLE `QRTZ_JOB_DETAILS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '任务详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_JOB_DETAILS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_LOCKS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_LOCKS`;
CREATE TABLE `QRTZ_LOCKS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_LOCKS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_PAUSED_TRIGGER_GRPS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_PAUSED_TRIGGER_GRPS`;
CREATE TABLE `QRTZ_PAUSED_TRIGGER_GRPS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '暂停的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_PAUSED_TRIGGER_GRPS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_SCHEDULER_STATE
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_SCHEDULER_STATE`;
CREATE TABLE `QRTZ_SCHEDULER_STATE`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '调度器状态表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_SCHEDULER_STATE
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_SIMPLE_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_SIMPLE_TRIGGERS`;
CREATE TABLE `QRTZ_SIMPLE_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_SIMPLE_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_SIMPLE_TRIGGERS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_SIMPROP_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_SIMPROP_TRIGGERS`;
CREATE TABLE `QRTZ_SIMPROP_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_SIMPROP_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_SIMPROP_TRIGGERS
-- ----------------------------

-- ----------------------------
-- Table structure for QRTZ_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_TRIGGERS`;
CREATE TABLE `QRTZ_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `QRTZ_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `QRTZ_JOB_DETAILS` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '触发器详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of QRTZ_TRIGGERS
-- ----------------------------

-- ----------------------------
-- Table structure for characteristics
-- ----------------------------
DROP TABLE IF EXISTS `characteristics`;
CREATE TABLE `characteristics`  (
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校特色，985，211等',
  `id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of characteristics
-- ----------------------------
INSERT INTO `characteristics` VALUES ('985', 1);
INSERT INTO `characteristics` VALUES ('211', 2);
INSERT INTO `characteristics` VALUES ('双一流', 3);
INSERT INTO `characteristics` VALUES ('101计划', 4);
INSERT INTO `characteristics` VALUES ('C9', 5);
INSERT INTO `characteristics` VALUES ('E9', 6);
INSERT INTO `characteristics` VALUES ('国防七子', 7);
INSERT INTO `characteristics` VALUES ('五院四系', 8);
INSERT INTO `characteristics` VALUES ('两电一邮', 9);
INSERT INTO `characteristics` VALUES ('八大美院', 10);
INSERT INTO `characteristics` VALUES ('华东五虎', 11);

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (5, 'university_label', '院校与标签的连接表', 'label_info', 'id', 'UniversityLabel', 'sub', 'element-plus', 'com.ruoyi.system', 'system', 'label', '关联院校和标签', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-20 13:29:19', '', '2025-10-20 13:31:56', NULL);
INSERT INTO `gen_table` VALUES (7, 'label_info', '标签信息', NULL, NULL, 'LabelInfo', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'labelInfo', '查询标签信息', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-20 13:30:06', '', '2025-11-05 13:34:22', NULL);
INSERT INTO `gen_table` VALUES (8, 'sys_university_college', '学院与院校的关联表', 'sys_college', 'college_id', 'SysUniversityCollege', 'sub', 'element-plus', 'com.ruoyi.system', 'system', 'college', '关联院校与学院', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-20 13:47:53', '', '2025-10-20 13:48:58', NULL);
INSERT INTO `gen_table` VALUES (10, 'sys_university', '大学信息', NULL, NULL, 'SysUniversity', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'university', '大学信息', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07', NULL);
INSERT INTO `gen_table` VALUES (12, 'university_characteristics', '特色与院校关联表', NULL, NULL, 'UniversityCharacteristics', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'characteristics', '特色和院校关联', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-11-05 20:02:43', '', '2025-11-05 20:03:21', NULL);
INSERT INTO `gen_table` VALUES (13, 'characteristics', '特色信息', NULL, NULL, 'Characteristics', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'characteristics', '特色信息', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-11-05 20:06:55', '', '2025-11-05 20:07:31', NULL);
INSERT INTO `gen_table` VALUES (15, 'sys_midshcool_lecture', '中学在线咨询会信息表', NULL, NULL, 'SysMidshcoolLecture', 'crud', '', 'com.ruoyi.system', 'system', 'lecture', '中学在线咨询会信息', 'ruoyi', '0', '/', NULL, 'admin', '2025-11-18 13:29:05', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (16, 'live_recording', '直播回放表', NULL, NULL, 'LiveRecording', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'recording', '直播回放', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27', NULL);
INSERT INTO `gen_table` VALUES (18, 'live_stream', '直播流信息表', NULL, NULL, 'LiveStream', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'stream', '直播流信息', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42', NULL);
INSERT INTO `gen_table` VALUES (19, 'live_room', '直播间信息表', NULL, NULL, 'LiveRoom', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'room', '直播间信息', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37', NULL);
INSERT INTO `gen_table` VALUES (21, 'sys_open_college', '院校开放日和学院关联表', 'sys_college', 'college_id', 'SysOpenCollege', 'sub', 'element-plus', 'com.ruoyi.system', 'system', 'college', '院校开放日和学院关联表', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:36:40', NULL);
INSERT INTO `gen_table` VALUES (23, 'sys_university_teacher', '院校老师', NULL, NULL, 'SysUniversityTeacher', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'teacher', '院校老师', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20', NULL);
INSERT INTO `gen_table` VALUES (24, 'sys_lecture_lives', '查询中学宣讲会的直播间信息', NULL, NULL, 'SysLectureLives', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'lives', '查询中学宣讲会的直播间', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15', NULL);
INSERT INTO `gen_table` VALUES (26, 'sys_message', '消息表', NULL, NULL, 'SysMessage', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'message', '消息', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12', NULL);
INSERT INTO `gen_table` VALUES (27, 'sys_certification', '认证资料表', '', '', 'SysCertification', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'certification', '认证资料', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-21 15:56:59', '', '2025-12-21 15:58:57', NULL);
INSERT INTO `gen_table` VALUES (28, 'sys_middle_school', '中学信息', NULL, NULL, 'SysMiddleSchool', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'school', '中学信息', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-21 21:04:22', '', '2025-12-21 21:04:49', NULL);
INSERT INTO `gen_table` VALUES (29, 'sys_live_teacher', '宣讲会直播间和院校老师的关联表', 'sys_university_teacher', 'teacher_id', 'SysLiveTeacher', 'sub', 'element-plus', 'com.ruoyi.system', 'system', 'teacher', '宣讲会直播间和院校老师的关联表', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-22 18:51:12', '', '2025-12-22 18:54:36', NULL);
INSERT INTO `gen_table` VALUES (30, 'sys_teacher_queue', '学生咨询老师排队表', NULL, NULL, 'SysTeacherQueue', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'queue', '学生咨询老师排队', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16', NULL);
INSERT INTO `gen_table` VALUES (32, 'sys_university_lecture_status', '院校报名中学宣讲会的状态表', NULL, NULL, 'SysUniversityLectureStatus', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'status', '院校报名中学宣讲会的状态表', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48', NULL);
INSERT INTO `gen_table` VALUES (33, 'sys_open_day', '院校开放日', NULL, NULL, 'SysOpenDay', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'day', '院校开放日', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53', NULL);
INSERT INTO `gen_table` VALUES (34, 'sys_open_teacher', '开放日老师关联表', NULL, NULL, 'SysOpenTeacher', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'teacher', '开放日老师关联表', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2026-02-03 21:58:19', '', '2026-02-03 21:59:31', NULL);
INSERT INTO `gen_table` VALUES (35, 'sys_college', '学院信息', NULL, NULL, 'SysCollege', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'college', '学院信息', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30', NULL);
INSERT INTO `gen_table` VALUES (36, 'sys_openLive_teacher', '开放日直播间和老师的关联表', NULL, NULL, 'SysOpenliveTeacher', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'teacher', '开放日直播间和老师的关联表', 'ruoyi', '0', '/', '{}', 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51', NULL);
INSERT INTO `gen_table` VALUES (37, 'sys_open_liveRoom', '开放日直播间', NULL, NULL, 'SysOpenLiveroom', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'liveRoom', '开放日直播间', 'ruoyi', '0', '/', '{\"parentMenuId\":1}', 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 383 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (40, 5, 'id', NULL, 'int', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-10-20 13:29:19', '', '2025-10-20 13:31:56');
INSERT INTO `gen_table_column` VALUES (41, 5, 'university_id', '学校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-10-20 13:29:19', '', '2025-10-20 13:31:56');
INSERT INTO `gen_table_column` VALUES (42, 5, 'label_id', '标签id', 'int', 'Long', 'labelId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-10-20 13:29:19', '', '2025-10-20 13:31:56');
INSERT INTO `gen_table_column` VALUES (46, 7, 'id', '标签id', 'int', 'Long', 'id', '1', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 1, 'admin', '2025-10-20 13:30:06', '', '2025-11-05 13:34:22');
INSERT INTO `gen_table_column` VALUES (47, 7, 'label', '标签，军校，保研资格，国际本科', 'varchar(255)', 'String', 'label', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-10-20 13:30:06', '', '2025-11-05 13:34:22');
INSERT INTO `gen_table_column` VALUES (48, 8, 'college_id', '学院id', 'int', 'Long', 'collegeId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-10-20 13:47:53', '', '2025-10-20 13:48:58');
INSERT INTO `gen_table_column` VALUES (49, 8, 'university_id', '院校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-10-20 13:47:53', '', '2025-10-20 13:48:58');
INSERT INTO `gen_table_column` VALUES (60, 10, 'id', '学校编号', 'int', 'Long', 'id', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (61, 10, 'name', '学校名', 'varchar(255)', 'String', 'name', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (62, 10, 'province_id', '省份id', 'int', 'Long', 'provinceId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (63, 10, 'department', '所属部位，教育部等', 'varchar(255)', 'String', 'department', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (64, 10, 'eucational_level', '办学层次，本专科，中外合作，内地与港澳台', 'varchar(255)', 'String', 'eucationalLevel', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (65, 10, 'professional_type', '院校类型，综合，理工，财经，政法等', 'varchar(255)', 'String', 'professionalType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 6, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (66, 10, 'university_type', '办学类型，公办或民办', 'varchar(255)', 'String', 'universityType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 7, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (67, 10, 'address', '学校地址', 'varchar(255)', 'String', 'address', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (68, 10, 'email', '学校邮箱', 'varchar(255)', 'String', 'email', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (69, 10, 'phone', '学校电话', 'varchar(255)', 'String', 'phone', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (70, 10, 'web_address', '学校官网', 'varchar(255)', 'String', 'webAddress', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (71, 10, 'build_year', '创建时间', 'varchar(255)', 'String', 'buildYear', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (72, 10, 'area', '学校面积', 'varchar(255)', 'String', 'area', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (73, 10, 'leader', '主管部门', 'varchar(255)', 'String', 'leader', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (74, 10, 'logo', '校徽图片', 'varchar(255)', 'String', 'logo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07');
INSERT INTO `gen_table_column` VALUES (78, 12, 'characteristics_id', '院校特色，985，211，双一流，c9等的id', 'int', 'Long', 'characteristicsId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 1, 'admin', '2025-11-05 20:02:43', '', '2025-11-05 20:03:21');
INSERT INTO `gen_table_column` VALUES (79, 12, 'university_id', '学校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-11-05 20:02:43', '', '2025-11-05 20:03:21');
INSERT INTO `gen_table_column` VALUES (80, 13, 'name', '院校特色，985，211等', 'varchar(255)', 'String', 'name', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 1, 'admin', '2025-11-05 20:06:55', '', '2025-11-05 20:07:31');
INSERT INTO `gen_table_column` VALUES (81, 13, 'id', '特色id', 'int', 'Long', 'id', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2025-11-05 20:06:55', '', '2025-11-05 20:07:31');
INSERT INTO `gen_table_column` VALUES (93, 15, 'id', '中学在线咨询ID', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (94, 15, 'schoolName', '中学名', 'varchar(250)', 'String', 'schoolName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (95, 15, 'schoolLogo', '中学logo', 'varchar(500)', 'String', 'schoolLogo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 3, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (96, 15, 'lectureTheme', '中学在线咨询主题', 'varchar(250)', 'String', 'lectureTheme', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (97, 15, 'startTime', '开始时间', 'datetime', 'Date', 'startTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (98, 15, 'endTime', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (99, 15, 'status', '中学在线咨询会状态', 'varchar(10)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 7, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (100, 15, 'city', '中学所在城市', 'varchar(5)', 'String', 'city', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (101, 15, 'schoolType', '中学类型', 'varchar(10)', 'String', 'schoolType', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', '', 9, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (102, 15, 'nature', '办学性质', 'varchar(10)', 'String', 'nature', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (103, 15, 'level', '学校等级', 'varchar(10)', 'String', 'level', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-11-18 13:29:05', '', NULL);
INSERT INTO `gen_table_column` VALUES (104, 16, 'id', NULL, 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (105, 16, 'room_id', '直播间ID', 'bigint', 'Long', 'roomId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (106, 16, 'file_name', '文件名', 'varchar(255)', 'String', 'fileName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (107, 16, 'file_url', '文件URL', 'varchar(255)', 'String', 'fileUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (108, 16, 'file_size', '文件大小(字节)', 'bigint', 'Long', 'fileSize', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (109, 16, 'duration', '时长(秒)', 'int', 'Long', 'duration', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (110, 16, 'start_time', '开始时间', 'datetime', 'Date', 'startTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 7, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (111, 16, 'end_time', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (112, 16, 'status', '状态：0录制中 1录制完成 2处理中 3可用 4删除', 'tinyint', 'Long', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 9, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (113, 16, 'created_at', NULL, 'datetime', 'Date', 'createdAt', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 10, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (114, 16, 'updated_at', NULL, 'datetime', 'Date', 'updatedAt', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 11, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:27');
INSERT INTO `gen_table_column` VALUES (130, 18, 'id', NULL, 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (131, 18, 'room_id', '直播间ID', 'bigint', 'Long', 'roomId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (132, 18, 'stream_id', '流ID', 'varchar(64)', 'String', 'streamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (133, 18, 'protocol', '协议类型', 'varchar(20)', 'String', 'protocol', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (134, 18, 'bitrate', '码率', 'int', 'Long', 'bitrate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (135, 18, 'resolution', '分辨率', 'varchar(20)', 'String', 'resolution', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (136, 18, 'status', '状态：0未启动 1活跃 2已结束', 'tinyint', 'Long', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 7, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (137, 18, 'created_at', NULL, 'datetime', 'Date', 'createdAt', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (138, 18, 'updated_at', NULL, 'datetime', 'Date', 'updatedAt', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 9, 'admin', '2025-11-28 13:11:33', '', '2025-11-28 13:13:42');
INSERT INTO `gen_table_column` VALUES (139, 19, 'id', '直播间id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (140, 19, 'title', '直播标题', 'varchar(255)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (141, 19, 'cover_url', '封面URL', 'varchar(255)', 'String', 'coverUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (142, 19, 'user_id', '主播用户ID', 'bigint', 'Long', 'userId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (143, 19, 'stream_key', '推流密钥', 'varchar(64)', 'String', 'streamKey', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (144, 19, 'stream_url', '推流地址', 'varchar(255)', 'String', 'streamUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (145, 19, 'hls_url', 'HLS播放地址', 'varchar(255)', 'String', 'hlsUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (146, 19, 'flv_url', 'HTTP-FLV播放地址', 'varchar(255)', 'String', 'flvUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (147, 19, 'status', '状态：0未开播 1直播中 2直播结束', 'tinyint', 'Long', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 15, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (148, 19, 'view_count', '观看人数', 'bigint', 'Long', 'viewCount', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (149, 19, 'like_count', '点赞数', 'bigint', 'Long', 'likeCount', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (150, 19, 'start_time', '开播时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 18, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (151, 19, 'end_time', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 19, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (152, 19, 'created_at', '', 'datetime', 'Date', 'createdAt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 20, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (153, 19, 'updated_at', '', 'datetime', 'Date', 'updatedAt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 21, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (154, 19, 'university_name', '院校名称(所属单位名称)', 'varchar(255)', 'String', 'universityName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (155, 19, 'university_id', '院校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (156, 19, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'datetime', '', 22, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (157, 19, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'input', '', 23, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (158, 19, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 24, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (159, 19, 'update_by', '更新者', 'datetime', 'Date', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 25, 'admin', '2025-12-02 20:23:51', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (175, 21, 'open_day_id', '开放日id', 'int', 'Long', 'openDayId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:36:40');
INSERT INTO `gen_table_column` VALUES (176, 21, 'college_id', '学院id', 'int', 'Long', 'collegeId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:36:40');
INSERT INTO `gen_table_column` VALUES (189, 23, 'teacher_id', '老师id', 'int', 'Long', 'teacherId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (190, 23, 'college_id', '学院id', 'int', 'Long', 'collegeId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (191, 23, 'university_id', '院校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (192, 23, 'teacher_name', '老师名称', 'varchar(255)', 'String', 'teacherName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (193, 23, 'teacher_position', '老师职位', 'varchar(255)', 'String', 'teacherPosition', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (194, 23, 'teacher_field', '老师的领域', 'varchar(255)', 'String', 'teacherField', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (195, 23, 'status', '老师状态（已离线，在线，忙碌）', 'varchar(255)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 7, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (196, 23, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (197, 23, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (198, 23, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (199, 23, 'update_by', '更新者', 'datetime', 'Date', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-02 20:24:07', '', '2025-12-02 20:27:20');
INSERT INTO `gen_table_column` VALUES (200, 24, 'id', '直播id', 'int', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (201, 24, 'middle_school_id', '所属中学id', 'int', 'Long', 'middleSchoolId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (202, 24, 'university_id', '直播院校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (203, 24, 'university_name', '直播院校名称', 'varchar(255)', 'String', 'universityName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (204, 24, 'live_title', '直播标题', 'varchar(255)', 'String', 'liveTitle', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (205, 24, 'live_topic', '直播主题', 'varchar(255)', 'String', 'liveTopic', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (206, 24, 'lecturer', '主讲人（如清华大学招生办等）', 'varchar(100)', 'String', 'lecturer', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (207, 24, 'live_time', '直播时间', 'datetime', 'Date', 'liveTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (208, 24, 'status', '直播状态', 'varchar(20)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 9, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (209, 24, 'line_length', '排队人数', 'bigint(20) unsigned zerofill', 'Long', 'lineLength', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (210, 24, 'live_url', '直播链接', 'varchar(500)', 'String', 'liveUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 11, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (211, 24, 'viewer_count', '观看人数', 'int', 'Long', 'viewerCount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (212, 24, 'max_viewers', '最大观看人数限制', 'int', 'Long', 'maxViewers', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (213, 24, 'description', '直播描述', 'text', 'String', 'description', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 14, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (214, 24, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 15, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (215, 24, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 16, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (216, 24, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 17, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (217, 24, 'update_by', '更新者', 'varchar(255)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 18, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (218, 24, 'start_time', '开始时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 19, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (219, 24, 'end_time', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 20, 'admin', '2025-12-17 22:40:01', '', '2025-12-17 22:41:15');
INSERT INTO `gen_table_column` VALUES (237, 26, 'message_id', '消息id', 'int', 'Long', 'messageId', '1', '1', '0', '1', NULL, '1', '1', 'EQ', 'input', '', 1, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (238, 26, 'title', '消息标题', 'varchar(255)', 'String', 'title', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (239, 26, 'content', '消息内容', 'varchar(500)', 'String', 'content', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'editor', '', 3, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (240, 26, 'type', '消息类型', 'varchar(255)', 'String', 'type', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 4, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (241, 26, 'important', '消息是否重要(0 非重要， 1 重要)', 'varchar(255)', 'String', 'important', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (242, 26, 'status', '消息状态（0未读 1已读）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 6, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (243, 26, 'handle_status', '处理状态（0为未处理，1为已处理）', 'varchar(255)', 'String', 'handleStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 7, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (244, 26, 'to_dept', '接收用户类型（0高校 1学院 2中学 3个人 4审核员）', 'varchar(10)', 'String', 'toDept', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (245, 26, 'to_name', '接收用户名称', 'varchar(255)', 'String', 'toName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 9, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (246, 26, 'to_id', '接收用户id', 'int', 'Long', 'toId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (247, 26, 'from_user', '发送者', 'varchar(100)', 'String', 'fromUser', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (248, 26, 'lecture_id', '宣讲会id', 'int', 'Long', 'lectureId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (249, 26, 'start_time', '开始时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 13, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (250, 26, 'end_time', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 14, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (251, 26, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'datetime', '', 15, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (252, 26, 'create_by', '创建者', 'varchar(100)', 'String', 'createBy', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'input', '', 16, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (253, 26, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 17, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (254, 26, 'update_by', '更新者', 'varchar(100)', 'String', 'updateBy', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2025-12-20 14:06:36', '', '2025-12-20 14:07:12');
INSERT INTO `gen_table_column` VALUES (255, 27, 'cert_id', '认证资料id', 'int', 'Long', 'certId', '1', '1', '0', '1', NULL, NULL, '1', 'EQ', 'input', '', 1, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (256, 27, 'message_id', '所属的消息id', 'int', 'Long', 'messageId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (257, 27, 'cert_name', '资料名称', 'varchar(255)', 'String', 'certName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (258, 27, 'file_path', '文件存储路径', 'varchar(500)', 'String', 'filePath', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 4, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (259, 27, 'file_type', '文件类型', 'varchar(10)', 'String', 'fileType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 5, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (260, 27, 'upload_user', '上传用户名称', 'int', 'Long', 'uploadUser', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (261, 27, 'upload_user_id', '上传用户id', 'int', 'Long', 'uploadUserId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (262, 27, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (263, 27, 'create_by', '创建者', 'varchar(100)', 'String', 'createBy', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (264, 27, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 10, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (265, 27, 'update_by', '更新者', 'varchar(255)', 'String', 'updateBy', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-21 15:57:00', '', '2025-12-21 15:58:57');
INSERT INTO `gen_table_column` VALUES (266, 28, 'id', '中学id', 'int', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-21 21:04:22', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (267, 28, 'name', '中学名称', 'varchar(255)', 'String', 'name', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-21 21:04:22', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (268, 28, 'address', '中学地址', 'varchar(255)', 'String', 'address', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-21 21:04:22', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (269, 28, 'phone', '中学电话', 'varchar(255)', 'String', 'phone', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-21 21:04:22', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (270, 28, 'email', '中学邮箱', 'varchar(255)', 'String', 'email', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-21 21:04:22', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (271, 28, 'logo', '中学校徽', 'varchar(255)', 'String', 'logo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-21 21:04:22', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (272, 28, 'level', '学校等级(国家示范级，省一级等)', 'varchar(20)', 'String', 'level', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (273, 28, 'build_year', '中学创建时间', 'int', 'Long', 'buildYear', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (274, 28, 'city', '广东省内地级市', 'varchar(255)', 'String', 'city', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (275, 28, 'start_time', '咨询开始时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 10, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (276, 28, 'end_time', '咨询结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 11, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (277, 28, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (278, 28, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (279, 28, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 14, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (280, 28, 'update_by', '更新者', 'varchar(255)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 15, 'admin', '2025-12-21 21:04:23', '', '2025-12-21 21:04:49');
INSERT INTO `gen_table_column` VALUES (281, 19, 'live_type', '直播类型', 'varchar(255)', 'String', 'liveType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 4, '', '2025-12-21 23:50:07', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (282, 19, 'leader', '直播负责人', 'varchar(255)', 'String', 'leader', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, '', '2025-12-21 23:50:07', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (283, 19, 'desc', '直播描述', 'varchar(255)', 'String', 'desc', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, '', '2025-12-21 23:50:07', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (284, 19, 'user_name', '主播姓名', 'varchar(255)', 'String', 'userName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 7, '', '2025-12-21 23:50:07', '', '2025-12-21 23:53:37');
INSERT INTO `gen_table_column` VALUES (285, 29, 'live_id', '宣讲会直播间id', 'int', 'Long', 'liveId', '1', '0', '0', '1', NULL, '0', '1', 'EQ', 'input', '', 1, 'admin', '2025-12-22 18:51:12', '', '2025-12-22 18:54:36');
INSERT INTO `gen_table_column` VALUES (286, 29, 'teacher_id', '直播间老师id', 'int', 'Long', 'teacherId', '1', '0', '0', '1', NULL, '0', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-22 18:51:12', '', '2025-12-22 18:54:36');
INSERT INTO `gen_table_column` VALUES (287, 30, 'id', '队列记录ID', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, '1', 'EQ', 'input', '', 1, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (288, 30, 'live_id', '直播间ID', 'bigint', 'Long', 'liveId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (289, 30, 'teacher_id', '老师ID', 'bigint', 'Long', 'teacherId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (290, 30, 'student_user_id', '学生用户ID', 'bigint', 'Long', 'studentUserId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (291, 30, 'queue_position', '排队位置', 'int', 'Long', 'queuePosition', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (292, 30, 'status', '状态(waiting-等待中,consulting-咨询中,completed-已完成,cancelled-已取消)', 'varchar(20)', 'String', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 6, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (293, 30, 'join_time', '加入排队时间', 'datetime', 'Date', 'joinTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 7, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (294, 30, 'start_time', '开始咨询时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (295, 30, 'end_time', '结束咨询时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 9, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (296, 30, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'datetime', '', 10, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (297, 30, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 11, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (298, 30, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (299, 30, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-22 19:21:29', '', '2025-12-22 19:22:16');
INSERT INTO `gen_table_column` VALUES (307, 32, 'live_id', '院校直播间id', 'int', 'Long', 'liveId', '1', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 1, 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48');
INSERT INTO `gen_table_column` VALUES (308, 32, 'lecture_id', '中学宣讲会id', 'int', 'Long', 'lectureId', '1', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48');
INSERT INTO `gen_table_column` VALUES (309, 32, 'status', '院校报名中学宣讲会的状态(0 未报名 1 审核中 2 同意 3 拒绝)', 'varchar(255)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 3, 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48');
INSERT INTO `gen_table_column` VALUES (310, 32, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 4, 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48');
INSERT INTO `gen_table_column` VALUES (311, 32, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 5, 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48');
INSERT INTO `gen_table_column` VALUES (312, 32, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48');
INSERT INTO `gen_table_column` VALUES (313, 32, 'update_by', '更新者', 'varchar(255)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-01-15 20:36:02', '', '2026-01-15 20:36:48');
INSERT INTO `gen_table_column` VALUES (314, 33, 'id', '开放日id', 'int', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (315, 33, 'university_id', '院校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (316, 33, 'university_name', '院校名称', 'varchar(255)', 'String', 'universityName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (317, 33, 'start_time', '活动开始时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 4, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (318, 33, 'end_time', '活动结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (319, 33, 'registration_deadline', '报名截止时间', 'datetime', 'Date', 'registrationDeadline', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (320, 33, 'status', '开放日状态', 'varchar(255)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 7, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (321, 33, 'title', '开放日标题', 'varchar(255)', 'String', 'title', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (322, 33, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (323, 33, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (324, 33, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (325, 33, 'update_by', '更新者', 'datetime', 'Date', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2026-02-01 23:57:26', '', '2026-02-01 23:57:53');
INSERT INTO `gen_table_column` VALUES (326, 34, 'open_id', '开放日id', 'int', 'Long', 'openId', '1', '0', '0', '1', NULL, '1', '1', 'EQ', 'input', '', 1, 'admin', '2026-02-03 21:58:19', '', '2026-02-03 21:59:31');
INSERT INTO `gen_table_column` VALUES (327, 34, 'teacher_id', '老师id', 'int', 'Long', 'teacherId', '1', '0', '0', '1', NULL, '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-02-03 21:58:19', '', '2026-02-03 21:59:31');
INSERT INTO `gen_table_column` VALUES (328, 35, 'college_id', '学院id', 'int', 'Long', 'collegeId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (329, 35, 'university_id', '院校id', 'int', 'Long', 'universityId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (330, 35, 'college_name', '学院名称', 'varchar(255)', 'String', 'collegeName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (331, 35, 'college_email', '学院邮箱', 'varchar(255)', 'String', 'collegeEmail', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (332, 35, 'college_phone', '学院电话', 'varchar(255)', 'String', 'collegePhone', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (333, 35, 'college_address', '学院地址', 'varchar(255)', 'String', 'collegeAddress', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (334, 35, 'college_website', '学院官网', 'varchar(255)', 'String', 'collegeWebsite', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (335, 35, 'college_leader', '学院院长', 'varchar(255)', 'String', 'collegeLeader', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (336, 35, 'student_number', '学生数量', 'int', 'Long', 'studentNumber', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (337, 35, 'advanced_subject', '优势学科', 'varchar(255)', 'String', 'advancedSubject', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2026-02-03 23:00:07', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (338, 35, 'college_introduction', '学院简介', 'varchar(255)', 'String', 'collegeIntroduction', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2026-02-03 23:00:08', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (339, 35, 'create_by', '信息创建来源', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2026-02-03 23:00:08', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (340, 35, 'create_time', '信息创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2026-02-03 23:00:08', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (341, 35, 'update_by', '信息更新来源', 'varchar(255)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 14, 'admin', '2026-02-03 23:00:08', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (342, 35, 'update_time', '信息更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 15, 'admin', '2026-02-03 23:00:08', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (343, 35, 'logo', '学院院徽', 'varchar(255)', 'String', 'logo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2026-02-03 23:00:08', '', '2026-02-03 23:00:30');
INSERT INTO `gen_table_column` VALUES (344, 36, 'open_live_id', '开放日直播id', 'int', 'Long', 'openLiveId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (345, 36, 'teacher_id', '老师id', 'int', 'Long', 'teacherId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (346, 36, 'line_length', '排队人数', 'bigint', 'Long', 'lineLength', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (347, 36, 'live_url', '直播链接', 'varchar(255)', 'String', 'liveUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (348, 36, 'viewer_count', '观看人数', 'varchar(255)', 'String', 'viewerCount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (349, 36, 'max_viewers', '最大观看人数限制', 'varchar(255)', 'String', 'maxViewers', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (350, 36, 'description', '直播描述', 'varchar(255)', 'String', 'description', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (351, 36, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (352, 36, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (353, 36, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (354, 36, 'update_by', '更新者', 'varchar(255)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (355, 36, 'start_time', '开始时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 12, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (356, 36, 'end_time', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 13, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (357, 36, 'status', '状态(0 下线,1 忙碌,2 在线)', 'varchar(255)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 14, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:26:51');
INSERT INTO `gen_table_column` VALUES (358, 37, 'id', '开放日学院直播间id', 'int', 'Long', 'id', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (359, 37, 'college_id', '学院id', 'int', 'Long', 'collegeId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (360, 37, 'college_name', '学院名称', 'varchar(255)', 'String', 'collegeName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (361, 37, 'university_id', '院校id', 'int', 'Long', 'universityId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (362, 37, 'university_name', '院校名称(所属单位名称)', 'varchar(255)', 'String', 'universityName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (363, 37, 'live_type', '直播类型', 'varchar(255)', 'String', 'liveType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 6, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (364, 37, 'leader', '直播负责人', 'varchar(255)', 'String', 'leader', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (365, 37, 'description', '直播描述', 'varchar(255)', 'String', 'description', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (366, 37, 'user_name', '主播姓名', 'varchar(255)', 'String', 'userName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 9, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (367, 37, 'user_id', '主播用户ID', 'bigint', 'Long', 'userId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (368, 37, 'title', '直播标题', 'varchar(255)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (369, 37, 'cover_url', '封面URL', 'varchar(1000)', 'String', 'coverUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 12, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (370, 37, 'stream_key', '推流密钥', 'varchar(64)', 'String', 'streamKey', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (371, 37, 'stream_url', '推流地址', 'varchar(255)', 'String', 'streamUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (372, 37, 'hls_url', 'HLS播放地址', 'varchar(255)', 'String', 'hlsUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (373, 37, 'flv_url', 'HTTP-FLV播放地址', 'varchar(255)', 'String', 'flvUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (374, 37, 'status', '状态：0未开播 1直播中 2直播结束', 'tinyint', 'Long', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 17, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (375, 37, 'view_count', '观看人数', 'bigint', 'Long', 'viewCount', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (376, 37, 'like_count', '点赞数', 'bigint', 'Long', 'likeCount', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 19, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (377, 37, 'start_time', '开播时间', 'datetime', 'Date', 'startTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 20, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (378, 37, 'end_time', '结束时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 21, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (379, 37, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 22, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (380, 37, 'create_by', '创建者', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 23, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (381, 37, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 24, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');
INSERT INTO `gen_table_column` VALUES (382, 37, 'update_by', '更新者', 'datetime', 'Date', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 25, 'admin', '2026-02-08 15:22:50', '', '2026-02-08 15:23:45');

-- ----------------------------
-- Table structure for label_info
-- ----------------------------
DROP TABLE IF EXISTS `label_info`;
CREATE TABLE `label_info`  (
  `id` int NOT NULL,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签，军校，保研资格，国际本科',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of label_info
-- ----------------------------
INSERT INTO `label_info` VALUES (1, '保研资格');
INSERT INTO `label_info` VALUES (2, '国外本科');
INSERT INTO `label_info` VALUES (3, '军校');
INSERT INTO `label_info` VALUES (4, '警校');

-- ----------------------------
-- Table structure for live_recording
-- ----------------------------
DROP TABLE IF EXISTS `live_recording`;
CREATE TABLE `live_recording`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_id` bigint NOT NULL COMMENT '直播间ID',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文件名',
  `file_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件URL',
  `file_size` bigint NULL DEFAULT NULL COMMENT '文件大小(字节)',
  `duration` int NULL DEFAULT NULL COMMENT '时长(秒)',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态：0录制中 1录制完成 2处理中 3可用 4删除',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_room_id`(`room_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '直播回放表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of live_recording
-- ----------------------------

-- ----------------------------
-- Table structure for live_room
-- ----------------------------
DROP TABLE IF EXISTS `live_room`;
CREATE TABLE `live_room`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '直播间id',
  `university_id` int NULL DEFAULT NULL COMMENT '院校id',
  `university_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校名称(所属单位名称)',
  `live_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播类型',
  `leader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播负责人',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播描述',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主播姓名',
  `user_id` bigint NULL DEFAULT NULL COMMENT '主播用户ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '直播标题',
  `cover_url` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面URL',
  `stream_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '推流密钥',
  `stream_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '推流地址',
  `hls_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HLS播放地址',
  `flv_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HTTP-FLV播放地址',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态：0未开播 1直播中 2直播结束',
  `view_count` bigint NOT NULL DEFAULT 0 COMMENT '观看人数',
  `like_count` bigint NOT NULL DEFAULT 0 COMMENT '点赞数',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开播时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `update_by` datetime NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_stream_key`(`stream_key` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '直播间信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of live_room
-- ----------------------------
INSERT INTO `live_room` VALUES (7, NULL, NULL, NULL, NULL, NULL, NULL, 1005, 'Docker容器技术', 'https://example.com/cover5.jpg', 'docker_live_005', '', 'https://example.com/live/docker005.m3u8', 'https://example.com/live/docker005.flv', 2, 250, 95, '2025-12-02 16:00:00', '2025-12-02 18:00:00', '2025-12-02 13:22:06', '2025-12-21 19:13:04', NULL, NULL, NULL, NULL);
INSERT INTO `live_room` VALUES (8, 10006, '南京大学', NULL, NULL, NULL, NULL, 1006, 'Redis缓存实战', 'https://example.com/cover6.jpg', 'redis_live_006', '', 'https://example.com/live/redis006.m3u8', 'https://example.com/live/redis006.flv', 2, 160, 55, '2025-12-02 11:00:00', '2025-12-02 13:00:00', '2025-12-02 13:22:13', '2025-12-30 20:59:07', NULL, NULL, NULL, NULL);
INSERT INTO `live_room` VALUES (9, NULL, NULL, NULL, NULL, NULL, NULL, 1007, '微服务架构设计', 'https://example.com/cover7.jpg', 'micro_live_007', '', 'https://example.com/live/micro007.m3u8', 'https://example.com/live/micro007.flv', 2, 300, 120, '2025-12-02 15:00:00', '2025-12-02 17:00:00', '2025-12-02 13:22:19', '2025-12-21 19:13:04', NULL, NULL, NULL, NULL);
INSERT INTO `live_room` VALUES (11, 10001, '清华大学', NULL, NULL, NULL, NULL, 1001, '121212', '121212', '2121212', '121212', '12121', '12121', 2, 0, 0, '2026-01-01 09:00:00', '2026-02-01 19:26:54', '2025-12-21 19:26:40', '2026-02-01 19:27:00', NULL, NULL, NULL, NULL);
INSERT INTO `live_room` VALUES (13, 1, '清华大学', '学术讲座', '张教授', '清华大学公开课：人工智能前沿技术探讨', '张三', 10001, 'AI技术前沿讲座', 'https://example.com/cover1.jpg', 'stream_key_01', 'rtmp://push.example.com/live/01', 'https://play.example.com/hls/001.m3u8', 'https://play.example.com/live/001.flv', 2, 3500, 1200, '2026-01-16 14:00:00', '2026-01-20 16:30:00', '2025-12-21 10:00:00', '2026-01-29 21:46:00', NULL, NULL, NULL, NULL);
INSERT INTO `live_room` VALUES (16, 1, NULL, NULL, NULL, NULL, NULL, NULL, '测试直播间', '/profile/LiveRoomCover/2025/12/26/屏幕截图 2025-12-26 201943_20251226211904A009.png', 'test_stream_key_001', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2025-12-26 21:19:03', '2025-12-26 21:19:03', NULL, NULL, NULL, NULL);
INSERT INTO `live_room` VALUES (20, 2, NULL, NULL, NULL, NULL, NULL, NULL, '测试直播间', '/profile/LiveRoomCover/2025/12/27/屏幕截图 2025-12-26 201943_20251227133723A004.png', 'test_stream_key_002', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2025-12-27 13:37:20', '2025-12-27 13:37:20', NULL, NULL, NULL, NULL);
INSERT INTO `live_room` VALUES (21, 1, NULL, NULL, NULL, NULL, NULL, NULL, '测试直播间', '/profile/LiveRoomCover/2025/12/27/屏幕截图 2025-12-26 201943_20251227133737A005.png', 'test_stream_key_003', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2025-12-27 13:37:34', '2025-12-27 13:37:34', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for live_stream
-- ----------------------------
DROP TABLE IF EXISTS `live_stream`;
CREATE TABLE `live_stream`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_id` bigint NOT NULL COMMENT '直播间ID',
  `stream_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '流ID',
  `protocol` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '协议类型',
  `bitrate` int NULL DEFAULT NULL COMMENT '码率',
  `resolution` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分辨率',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态：0未启动 1活跃 2已结束',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_stream_id`(`stream_id` ASC) USING BTREE,
  INDEX `idx_room_id`(`room_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '直播流信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of live_stream
-- ----------------------------

-- ----------------------------
-- Table structure for province
-- ----------------------------
DROP TABLE IF EXISTS `province`;
CREATE TABLE `province`  (
  `id` int NOT NULL COMMENT '省份id',
  `province` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of province
-- ----------------------------
INSERT INTO `province` VALUES (1, '北京');
INSERT INTO `province` VALUES (2, '上海');
INSERT INTO `province` VALUES (3, '广东');
INSERT INTO `province` VALUES (4, '天津');
INSERT INTO `province` VALUES (5, '河北');
INSERT INTO `province` VALUES (6, '山西');
INSERT INTO `province` VALUES (7, '内蒙古');
INSERT INTO `province` VALUES (8, '辽宁');
INSERT INTO `province` VALUES (9, '吉林');
INSERT INTO `province` VALUES (10, '黑龙江');
INSERT INTO `province` VALUES (11, '江苏');
INSERT INTO `province` VALUES (12, '浙江');
INSERT INTO `province` VALUES (13, '安徽');
INSERT INTO `province` VALUES (14, '福建');
INSERT INTO `province` VALUES (15, '江西');
INSERT INTO `province` VALUES (16, '山东');
INSERT INTO `province` VALUES (17, '河南');
INSERT INTO `province` VALUES (18, '湖北');
INSERT INTO `province` VALUES (19, '湖南');
INSERT INTO `province` VALUES (20, '广西');
INSERT INTO `province` VALUES (21, '海南');
INSERT INTO `province` VALUES (22, '重庆');
INSERT INTO `province` VALUES (23, '四川');
INSERT INTO `province` VALUES (24, '贵州');
INSERT INTO `province` VALUES (25, '云南');
INSERT INTO `province` VALUES (26, '西藏');
INSERT INTO `province` VALUES (27, '陕西');
INSERT INTO `province` VALUES (28, '甘肃');
INSERT INTO `province` VALUES (29, '青海');
INSERT INTO `province` VALUES (30, '宁夏');
INSERT INTO `province` VALUES (31, '新疆');
INSERT INTO `province` VALUES (32, '香港');
INSERT INTO `province` VALUES (33, '澳门');
INSERT INTO `province` VALUES (34, '台湾');

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '已触发的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '任务详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '暂停的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '调度器状态表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for sys_broadcast
-- ----------------------------
DROP TABLE IF EXISTS `sys_broadcast`;
CREATE TABLE `sys_broadcast`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '直播id',
  `university_id` int NULL DEFAULT NULL COMMENT '院校id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播名',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播标题',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播状态(进行中，未开始，已结束，封禁)',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `like_count` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '点赞数',
  `is_reviewed` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否审核',
  `review_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `review_remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审核备注',
  `total_viewers` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '累计观看人数',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播地址url',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` datetime NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_broadcast
-- ----------------------------

-- ----------------------------
-- Table structure for sys_certification
-- ----------------------------
DROP TABLE IF EXISTS `sys_certification`;
CREATE TABLE `sys_certification`  (
  `cert_id` int NOT NULL AUTO_INCREMENT COMMENT '认证资料id',
  `message_id` int NULL DEFAULT NULL COMMENT '所属的消息id',
  `cert_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资料名称',
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件存储路径',
  `file_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件类型',
  `to_dept` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '接收用户的类型（0高校 1学院 2中学 3个人 4审核员）',
  `upload_user` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '上传用户名称',
  `upload_user_id` int NULL DEFAULT NULL COMMENT '上传用户id',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`cert_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '认证资料表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_certification
-- ----------------------------
INSERT INTO `sys_certification` VALUES (1, 1, '', '/profile/certification/2025/12/21/屏幕截图 2025-11-18 180032_20251221172732A001.png', 'png', NULL, NULL, NULL, '2025-12-21 17:27:32', NULL, NULL, NULL);
INSERT INTO `sys_certification` VALUES (2, 2, '', '/profile/certification/2025/12/21/第五次作业-ch4-2_20251221173201A002.pdf', 'pdf', NULL, NULL, NULL, '2025-12-21 17:32:01', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_college
-- ----------------------------
DROP TABLE IF EXISTS `sys_college`;
CREATE TABLE `sys_college`  (
  `college_id` int NOT NULL COMMENT '学院id',
  `university_id` int NOT NULL COMMENT '院校id',
  `college_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学院名称',
  `college_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院邮箱',
  `college_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院电话',
  `college_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院地址',
  `college_website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院官网',
  `college_leader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院院长',
  `student_number` int NULL DEFAULT NULL COMMENT '学生数量',
  `advanced_subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '优势学科',
  `college_introduction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院简介',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '信息创建来源',
  `create_time` datetime NULL DEFAULT NULL COMMENT '信息创建时间',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '信息更新来源',
  `update_time` datetime NULL DEFAULT NULL COMMENT '信息更新时间',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院院徽',
  PRIMARY KEY (`college_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_college
-- ----------------------------
INSERT INTO `sys_college` VALUES (1, 10248, '机械学院', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_college` VALUES (2, 10248, '电子信息学院', 'ee@sjtu.edu.cn', '021-12345679', '上海市闵行区东川路800号', 'https://ee.sjtu.edu.cn', '李华教授', 800, '电子信息工程,通信工程', '电子信息学院是国内一流的电子信息人才培养基地。', NULL, '2026-02-07 00:40:46', NULL, NULL, NULL);
INSERT INTO `sys_college` VALUES (3, 10001, '经济学院', 'econ@pku.edu.cn', '010-12345680', '北京市海淀区颐和园路5号', 'https://econ.pku.edu.cn', '王伟教授', 1500, '经济学,金融学', '经济学院是中国经济学研究的重要基地。', NULL, '2026-02-07 00:40:46', NULL, NULL, NULL);
INSERT INTO `sys_college` VALUES (4, 10246, '医学院', 'med@fudan.edu.cn', '021-12345681', '上海市徐汇区医学院路138号', 'https://med.fudan.edu.cn', '刘芳教授', 2000, '临床医学,基础医学', '复旦大学医学院是国内顶尖的医学教育机构。', NULL, '2026-02-07 00:40:46', NULL, NULL, NULL);
INSERT INTO `sys_college` VALUES (5, 10248, '材料科学与工程学院', 'mse@sjtu.edu.cn', '021-12345682', '上海市闵行区东川路800号', 'https://mse.sjtu.edu.cn', '陈明教授', 600, '材料科学,纳米技术', '材料学院在材料科学研究领域处于国内领先地位。', NULL, '2026-02-07 00:40:46', NULL, NULL, NULL);
INSERT INTO `sys_college` VALUES (6, 1005, '计算机学院', 'cs@zju.edu.cn', '0571-12345678', '浙江省杭州市西湖区余杭塘路866号', 'https://cs.zju.edu.cn', '赵刚教授', 1800, '计算机科学,人工智能', '浙江大学计算机学院是国内外知名的计算机人才培养基地。', NULL, '2026-02-07 00:40:46', NULL, NULL, NULL);
INSERT INTO `sys_college` VALUES (7, 1005, '生物医学工程学院', 'bme@zju.edu.cn', '0571-12345679', '浙江省杭州市西湖区余杭塘路866号', 'https://bme.zju.edu.cn', '孙丽教授', 700, '生物医学工程', '生物医学工程学院在医疗器械研发方面具有突出优势。', NULL, '2026-02-07 00:40:46', NULL, NULL, NULL);
INSERT INTO `sys_college` VALUES (101, 10001, '计算机科学与技术学院', 'cs@university.edu.cn', '010-12345678', '北京市海淀区大学路1号', 'https://cs.university.edu.cn', '张明教授', 1200, '计算机科学与技术,软件工程,人工智能', '计算机科学与技术学院是国内领先的计算机人才培养基地，拥有国家级实验教学示范中心和多个省部级重点实验室。', NULL, '2025-12-18 23:28:55', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-10-01 02:32:41', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-10-01 02:32:41', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-10-01 02:32:41', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'false', 'Y', 'admin', '2025-10-01 02:32:41', 'admin', '2025-10-01 18:04:34', '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2025-10-01 02:32:41', 'admin', '2025-10-01 18:05:44', '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-10-01 02:32:41', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2025-10-01 02:32:41', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2025-10-01 02:32:41', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 116 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (1, 0, '', '学院', 0, NULL, NULL, NULL, '0', '0', '', NULL, '', NULL);
INSERT INTO `sys_dept` VALUES (2, 0, '', '中学', 0, NULL, NULL, NULL, '0', '0', '', NULL, '', NULL);
INSERT INTO `sys_dept` VALUES (3, 0, '', '个人', 0, NULL, NULL, NULL, '0', '0', '', NULL, '', NULL);
INSERT INTO `sys_dept` VALUES (4, 0, '', '资料审核员', 0, NULL, NULL, NULL, '0', '0', '', NULL, '', NULL);
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL);
INSERT INTO `sys_dept` VALUES (115, 0, '', '高校', 0, NULL, NULL, NULL, '0', '0', '', NULL, '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '停用状态');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-10-01 02:32:40', '', NULL, '登录状态列表');

-- ----------------------------
-- Table structure for sys_guangdong_city
-- ----------------------------
DROP TABLE IF EXISTS `sys_guangdong_city`;
CREATE TABLE `sys_guangdong_city`  (
  `city_id` int NOT NULL COMMENT '广东城市id',
  `city_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '广东城市名称',
  PRIMARY KEY (`city_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_guangdong_city
-- ----------------------------
INSERT INTO `sys_guangdong_city` VALUES (1, '广州');
INSERT INTO `sys_guangdong_city` VALUES (2, '深圳');
INSERT INTO `sys_guangdong_city` VALUES (3, '珠海');
INSERT INTO `sys_guangdong_city` VALUES (4, '汕头');
INSERT INTO `sys_guangdong_city` VALUES (5, '佛山');
INSERT INTO `sys_guangdong_city` VALUES (6, '韶关');
INSERT INTO `sys_guangdong_city` VALUES (7, '湛江');
INSERT INTO `sys_guangdong_city` VALUES (8, '肇庆');
INSERT INTO `sys_guangdong_city` VALUES (9, '江门');
INSERT INTO `sys_guangdong_city` VALUES (10, '茂名');
INSERT INTO `sys_guangdong_city` VALUES (11, '惠州');
INSERT INTO `sys_guangdong_city` VALUES (12, '梅州');
INSERT INTO `sys_guangdong_city` VALUES (13, '汕尾');
INSERT INTO `sys_guangdong_city` VALUES (14, '河源');
INSERT INTO `sys_guangdong_city` VALUES (15, '阳江');
INSERT INTO `sys_guangdong_city` VALUES (16, '清远');
INSERT INTO `sys_guangdong_city` VALUES (17, '东莞');
INSERT INTO `sys_guangdong_city` VALUES (18, '中山');
INSERT INTO `sys_guangdong_city` VALUES (19, '潮州');
INSERT INTO `sys_guangdong_city` VALUES (20, '揭阳');
INSERT INTO `sys_guangdong_city` VALUES (21, '云浮');

-- ----------------------------
-- Table structure for sys_high_student
-- ----------------------------
DROP TABLE IF EXISTS `sys_high_student`;
CREATE TABLE `sys_high_student`  (
  `id` int NOT NULL COMMENT '高中生id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '高中生姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '高中生电话',
  `email` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '高中生邮箱',
  `region` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生高考所在地',
  `gender` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '性别',
  `nationality` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '民族',
  `score` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '高考总分',
  `create_time` datetime NULL DEFAULT NULL COMMENT '用户创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '用户更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_high_student
-- ----------------------------

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-10-01 02:32:41', '', '2025-12-21 18:55:23', '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-10-01 02:32:41', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-10-01 02:32:41', '', NULL, '');
INSERT INTO `sys_job` VALUES (100, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '0 * * * * ?', '1', '1', '0', 'admin', '2025-12-21 18:58:53', 'admin', '2025-12-26 20:13:31', '');
INSERT INTO `sys_job` VALUES (101, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '0 * * * * ?', '1', '1', '0', 'admin', '2026-01-31 10:33:44', 'admin', '2026-01-31 10:34:03', '');
INSERT INTO `sys_job` VALUES (102, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '0 * * * * ?', '1', '1', '0', 'admin', '2026-01-31 17:48:39', '', '2026-01-31 17:48:42', '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19549 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------
INSERT INTO `sys_job_log` VALUES (19246, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：40毫秒', '0', '', '2026-02-03 21:57:57');
INSERT INTO `sys_job_log` VALUES (19247, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：19毫秒', '0', '', '2026-02-03 21:57:57');
INSERT INTO `sys_job_log` VALUES (19248, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：34毫秒', '0', '', '2026-02-03 21:57:57');
INSERT INTO `sys_job_log` VALUES (19249, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-03 21:58:56');
INSERT INTO `sys_job_log` VALUES (19250, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：11毫秒', '0', '', '2026-02-03 21:58:56');
INSERT INTO `sys_job_log` VALUES (19251, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：23毫秒', '0', '', '2026-02-03 21:58:56');
INSERT INTO `sys_job_log` VALUES (19252, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-03 21:59:56');
INSERT INTO `sys_job_log` VALUES (19253, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-03 21:59:56');
INSERT INTO `sys_job_log` VALUES (19254, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-03 21:59:56');
INSERT INTO `sys_job_log` VALUES (19255, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-03 22:00:56');
INSERT INTO `sys_job_log` VALUES (19256, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-03 22:00:56');
INSERT INTO `sys_job_log` VALUES (19257, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：17毫秒', '0', '', '2026-02-03 22:00:56');
INSERT INTO `sys_job_log` VALUES (19258, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-03 22:01:56');
INSERT INTO `sys_job_log` VALUES (19259, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-03 22:01:56');
INSERT INTO `sys_job_log` VALUES (19260, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：10毫秒', '0', '', '2026-02-03 22:01:56');
INSERT INTO `sys_job_log` VALUES (19261, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-03 22:03:56');
INSERT INTO `sys_job_log` VALUES (19262, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：18毫秒', '0', '', '2026-02-03 22:03:56');
INSERT INTO `sys_job_log` VALUES (19263, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：19毫秒', '0', '', '2026-02-03 22:03:56');
INSERT INTO `sys_job_log` VALUES (19264, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-03 22:04:56');
INSERT INTO `sys_job_log` VALUES (19265, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-03 22:04:56');
INSERT INTO `sys_job_log` VALUES (19266, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：12毫秒', '0', '', '2026-02-03 22:04:56');
INSERT INTO `sys_job_log` VALUES (19267, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-03 22:05:56');
INSERT INTO `sys_job_log` VALUES (19268, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-03 22:05:56');
INSERT INTO `sys_job_log` VALUES (19269, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-03 22:05:56');
INSERT INTO `sys_job_log` VALUES (19270, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-03 22:06:56');
INSERT INTO `sys_job_log` VALUES (19271, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-03 22:06:56');
INSERT INTO `sys_job_log` VALUES (19272, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：9毫秒', '0', '', '2026-02-03 22:06:56');
INSERT INTO `sys_job_log` VALUES (19273, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：40毫秒', '0', '', '2026-02-03 22:59:57');
INSERT INTO `sys_job_log` VALUES (19274, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：19毫秒', '0', '', '2026-02-03 22:59:57');
INSERT INTO `sys_job_log` VALUES (19275, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：54毫秒', '0', '', '2026-02-03 22:59:57');
INSERT INTO `sys_job_log` VALUES (19276, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-03 23:00:56');
INSERT INTO `sys_job_log` VALUES (19277, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-03 23:00:56');
INSERT INTO `sys_job_log` VALUES (19278, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：12毫秒', '0', '', '2026-02-03 23:00:56');
INSERT INTO `sys_job_log` VALUES (19279, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-03 23:01:56');
INSERT INTO `sys_job_log` VALUES (19280, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：8毫秒', '0', '', '2026-02-03 23:01:56');
INSERT INTO `sys_job_log` VALUES (19281, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-03 23:01:56');
INSERT INTO `sys_job_log` VALUES (19282, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-03 23:02:56');
INSERT INTO `sys_job_log` VALUES (19283, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-03 23:02:56');
INSERT INTO `sys_job_log` VALUES (19284, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：8毫秒', '0', '', '2026-02-03 23:02:56');
INSERT INTO `sys_job_log` VALUES (19285, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-03 23:03:56');
INSERT INTO `sys_job_log` VALUES (19286, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-03 23:03:56');
INSERT INTO `sys_job_log` VALUES (19287, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-03 23:03:56');
INSERT INTO `sys_job_log` VALUES (19288, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：28毫秒', '0', '', '2026-02-05 19:10:58');
INSERT INTO `sys_job_log` VALUES (19289, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：54毫秒', '0', '', '2026-02-05 19:10:58');
INSERT INTO `sys_job_log` VALUES (19290, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：48毫秒', '0', '', '2026-02-05 19:10:58');
INSERT INTO `sys_job_log` VALUES (19291, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：22毫秒', '0', '', '2026-02-05 19:11:58');
INSERT INTO `sys_job_log` VALUES (19292, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：17毫秒', '0', '', '2026-02-05 19:11:58');
INSERT INTO `sys_job_log` VALUES (19293, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：30毫秒', '0', '', '2026-02-05 19:11:58');
INSERT INTO `sys_job_log` VALUES (19294, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:12:58');
INSERT INTO `sys_job_log` VALUES (19295, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:12:58');
INSERT INTO `sys_job_log` VALUES (19296, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:12:58');
INSERT INTO `sys_job_log` VALUES (19297, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：23毫秒', '0', '', '2026-02-05 19:13:58');
INSERT INTO `sys_job_log` VALUES (19298, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：22毫秒', '0', '', '2026-02-05 19:13:58');
INSERT INTO `sys_job_log` VALUES (19299, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：38毫秒', '0', '', '2026-02-05 19:13:58');
INSERT INTO `sys_job_log` VALUES (19300, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：19毫秒', '0', '', '2026-02-05 19:14:58');
INSERT INTO `sys_job_log` VALUES (19301, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：21毫秒', '0', '', '2026-02-05 19:14:58');
INSERT INTO `sys_job_log` VALUES (19302, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：36毫秒', '0', '', '2026-02-05 19:14:58');
INSERT INTO `sys_job_log` VALUES (19303, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:15:58');
INSERT INTO `sys_job_log` VALUES (19304, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：10毫秒', '0', '', '2026-02-05 19:15:58');
INSERT INTO `sys_job_log` VALUES (19305, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：10毫秒', '0', '', '2026-02-05 19:15:58');
INSERT INTO `sys_job_log` VALUES (19306, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:16:58');
INSERT INTO `sys_job_log` VALUES (19307, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：16毫秒', '0', '', '2026-02-05 19:16:58');
INSERT INTO `sys_job_log` VALUES (19308, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：23毫秒', '0', '', '2026-02-05 19:16:58');
INSERT INTO `sys_job_log` VALUES (19309, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：18毫秒', '0', '', '2026-02-05 19:17:58');
INSERT INTO `sys_job_log` VALUES (19310, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：39毫秒', '0', '', '2026-02-05 19:17:58');
INSERT INTO `sys_job_log` VALUES (19311, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：49毫秒', '0', '', '2026-02-05 19:17:58');
INSERT INTO `sys_job_log` VALUES (19312, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:18:58');
INSERT INTO `sys_job_log` VALUES (19313, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:18:58');
INSERT INTO `sys_job_log` VALUES (19314, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：15毫秒', '0', '', '2026-02-05 19:18:58');
INSERT INTO `sys_job_log` VALUES (19315, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:19:58');
INSERT INTO `sys_job_log` VALUES (19316, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:19:58');
INSERT INTO `sys_job_log` VALUES (19317, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：14毫秒', '0', '', '2026-02-05 19:19:58');
INSERT INTO `sys_job_log` VALUES (19318, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:20:58');
INSERT INTO `sys_job_log` VALUES (19319, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:20:58');
INSERT INTO `sys_job_log` VALUES (19320, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:20:58');
INSERT INTO `sys_job_log` VALUES (19321, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:21:58');
INSERT INTO `sys_job_log` VALUES (19322, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:21:58');
INSERT INTO `sys_job_log` VALUES (19323, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:21:58');
INSERT INTO `sys_job_log` VALUES (19324, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:22:58');
INSERT INTO `sys_job_log` VALUES (19325, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:22:58');
INSERT INTO `sys_job_log` VALUES (19326, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:22:58');
INSERT INTO `sys_job_log` VALUES (19327, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:23:58');
INSERT INTO `sys_job_log` VALUES (19328, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:23:58');
INSERT INTO `sys_job_log` VALUES (19329, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:23:58');
INSERT INTO `sys_job_log` VALUES (19330, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:24:58');
INSERT INTO `sys_job_log` VALUES (19331, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:24:58');
INSERT INTO `sys_job_log` VALUES (19332, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:24:58');
INSERT INTO `sys_job_log` VALUES (19333, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:25:58');
INSERT INTO `sys_job_log` VALUES (19334, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:25:58');
INSERT INTO `sys_job_log` VALUES (19335, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:25:58');
INSERT INTO `sys_job_log` VALUES (19336, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:26:58');
INSERT INTO `sys_job_log` VALUES (19337, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:26:58');
INSERT INTO `sys_job_log` VALUES (19338, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:26:58');
INSERT INTO `sys_job_log` VALUES (19339, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:27:58');
INSERT INTO `sys_job_log` VALUES (19340, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:27:58');
INSERT INTO `sys_job_log` VALUES (19341, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:27:58');
INSERT INTO `sys_job_log` VALUES (19342, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:28:58');
INSERT INTO `sys_job_log` VALUES (19343, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:28:58');
INSERT INTO `sys_job_log` VALUES (19344, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:28:58');
INSERT INTO `sys_job_log` VALUES (19345, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:29:58');
INSERT INTO `sys_job_log` VALUES (19346, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:29:58');
INSERT INTO `sys_job_log` VALUES (19347, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:29:58');
INSERT INTO `sys_job_log` VALUES (19348, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:30:58');
INSERT INTO `sys_job_log` VALUES (19349, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:30:58');
INSERT INTO `sys_job_log` VALUES (19350, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:30:58');
INSERT INTO `sys_job_log` VALUES (19351, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：33毫秒', '0', '', '2026-02-05 19:31:58');
INSERT INTO `sys_job_log` VALUES (19352, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：35毫秒', '0', '', '2026-02-05 19:31:58');
INSERT INTO `sys_job_log` VALUES (19353, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：36毫秒', '0', '', '2026-02-05 19:31:58');
INSERT INTO `sys_job_log` VALUES (19354, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:32:58');
INSERT INTO `sys_job_log` VALUES (19355, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:32:58');
INSERT INTO `sys_job_log` VALUES (19356, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：11毫秒', '0', '', '2026-02-05 19:32:58');
INSERT INTO `sys_job_log` VALUES (19357, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:33:58');
INSERT INTO `sys_job_log` VALUES (19358, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:33:58');
INSERT INTO `sys_job_log` VALUES (19359, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:33:58');
INSERT INTO `sys_job_log` VALUES (19360, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:34:58');
INSERT INTO `sys_job_log` VALUES (19361, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:34:58');
INSERT INTO `sys_job_log` VALUES (19362, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：10毫秒', '0', '', '2026-02-05 19:34:58');
INSERT INTO `sys_job_log` VALUES (19363, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:35:58');
INSERT INTO `sys_job_log` VALUES (19364, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：31毫秒', '0', '', '2026-02-05 19:35:58');
INSERT INTO `sys_job_log` VALUES (19365, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：34毫秒', '0', '', '2026-02-05 19:35:58');
INSERT INTO `sys_job_log` VALUES (19366, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:36:58');
INSERT INTO `sys_job_log` VALUES (19367, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:36:58');
INSERT INTO `sys_job_log` VALUES (19368, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：14毫秒', '0', '', '2026-02-05 19:36:58');
INSERT INTO `sys_job_log` VALUES (19369, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:38:58');
INSERT INTO `sys_job_log` VALUES (19370, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：14毫秒', '0', '', '2026-02-05 19:38:58');
INSERT INTO `sys_job_log` VALUES (19371, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：14毫秒', '0', '', '2026-02-05 19:38:58');
INSERT INTO `sys_job_log` VALUES (19372, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：16毫秒', '0', '', '2026-02-05 19:39:58');
INSERT INTO `sys_job_log` VALUES (19373, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:39:58');
INSERT INTO `sys_job_log` VALUES (19374, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：20毫秒', '0', '', '2026-02-05 19:39:58');
INSERT INTO `sys_job_log` VALUES (19375, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：11毫秒', '0', '', '2026-02-05 19:40:58');
INSERT INTO `sys_job_log` VALUES (19376, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：13毫秒', '0', '', '2026-02-05 19:40:58');
INSERT INTO `sys_job_log` VALUES (19377, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：19毫秒', '0', '', '2026-02-05 19:40:58');
INSERT INTO `sys_job_log` VALUES (19378, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:41:58');
INSERT INTO `sys_job_log` VALUES (19379, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:41:58');
INSERT INTO `sys_job_log` VALUES (19380, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：11毫秒', '0', '', '2026-02-05 19:41:58');
INSERT INTO `sys_job_log` VALUES (19381, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:42:58');
INSERT INTO `sys_job_log` VALUES (19382, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:42:58');
INSERT INTO `sys_job_log` VALUES (19383, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：14毫秒', '0', '', '2026-02-05 19:42:58');
INSERT INTO `sys_job_log` VALUES (19384, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:43:58');
INSERT INTO `sys_job_log` VALUES (19385, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:43:58');
INSERT INTO `sys_job_log` VALUES (19386, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:43:58');
INSERT INTO `sys_job_log` VALUES (19387, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:44:58');
INSERT INTO `sys_job_log` VALUES (19388, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:44:58');
INSERT INTO `sys_job_log` VALUES (19389, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：9毫秒', '0', '', '2026-02-05 19:44:58');
INSERT INTO `sys_job_log` VALUES (19390, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：10毫秒', '0', '', '2026-02-05 19:45:58');
INSERT INTO `sys_job_log` VALUES (19391, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：10毫秒', '0', '', '2026-02-05 19:45:58');
INSERT INTO `sys_job_log` VALUES (19392, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：12毫秒', '0', '', '2026-02-05 19:45:58');
INSERT INTO `sys_job_log` VALUES (19393, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:46:58');
INSERT INTO `sys_job_log` VALUES (19394, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:46:58');
INSERT INTO `sys_job_log` VALUES (19395, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:46:58');
INSERT INTO `sys_job_log` VALUES (19396, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：3毫秒', '0', '', '2026-02-05 19:47:58');
INSERT INTO `sys_job_log` VALUES (19397, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:47:58');
INSERT INTO `sys_job_log` VALUES (19398, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:47:58');
INSERT INTO `sys_job_log` VALUES (19399, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:48:58');
INSERT INTO `sys_job_log` VALUES (19400, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:48:58');
INSERT INTO `sys_job_log` VALUES (19401, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:48:58');
INSERT INTO `sys_job_log` VALUES (19402, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:49:58');
INSERT INTO `sys_job_log` VALUES (19403, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:49:58');
INSERT INTO `sys_job_log` VALUES (19404, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:49:58');
INSERT INTO `sys_job_log` VALUES (19405, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:50:58');
INSERT INTO `sys_job_log` VALUES (19406, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:50:58');
INSERT INTO `sys_job_log` VALUES (19407, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：12毫秒', '0', '', '2026-02-05 19:50:58');
INSERT INTO `sys_job_log` VALUES (19408, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:51:58');
INSERT INTO `sys_job_log` VALUES (19409, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:51:58');
INSERT INTO `sys_job_log` VALUES (19410, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:51:58');
INSERT INTO `sys_job_log` VALUES (19411, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:52:58');
INSERT INTO `sys_job_log` VALUES (19412, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：3毫秒', '0', '', '2026-02-05 19:52:58');
INSERT INTO `sys_job_log` VALUES (19413, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:52:58');
INSERT INTO `sys_job_log` VALUES (19414, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:53:58');
INSERT INTO `sys_job_log` VALUES (19415, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:53:58');
INSERT INTO `sys_job_log` VALUES (19416, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:53:58');
INSERT INTO `sys_job_log` VALUES (19417, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:54:58');
INSERT INTO `sys_job_log` VALUES (19418, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：16毫秒', '0', '', '2026-02-05 19:54:58');
INSERT INTO `sys_job_log` VALUES (19419, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：17毫秒', '0', '', '2026-02-05 19:54:58');
INSERT INTO `sys_job_log` VALUES (19420, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:55:58');
INSERT INTO `sys_job_log` VALUES (19421, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:55:58');
INSERT INTO `sys_job_log` VALUES (19422, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:55:58');
INSERT INTO `sys_job_log` VALUES (19423, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:56:58');
INSERT INTO `sys_job_log` VALUES (19424, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:56:58');
INSERT INTO `sys_job_log` VALUES (19425, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:56:58');
INSERT INTO `sys_job_log` VALUES (19426, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:57:58');
INSERT INTO `sys_job_log` VALUES (19427, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:57:58');
INSERT INTO `sys_job_log` VALUES (19428, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:57:58');
INSERT INTO `sys_job_log` VALUES (19429, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:58:58');
INSERT INTO `sys_job_log` VALUES (19430, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 19:58:58');
INSERT INTO `sys_job_log` VALUES (19431, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-05 19:58:58');
INSERT INTO `sys_job_log` VALUES (19432, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 19:59:58');
INSERT INTO `sys_job_log` VALUES (19433, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 19:59:58');
INSERT INTO `sys_job_log` VALUES (19434, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 19:59:58');
INSERT INTO `sys_job_log` VALUES (19435, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：4毫秒', '0', '', '2026-02-05 20:00:58');
INSERT INTO `sys_job_log` VALUES (19436, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 20:00:58');
INSERT INTO `sys_job_log` VALUES (19437, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：4毫秒', '0', '', '2026-02-05 20:00:58');
INSERT INTO `sys_job_log` VALUES (19438, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:01:58');
INSERT INTO `sys_job_log` VALUES (19439, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-05 20:01:58');
INSERT INTO `sys_job_log` VALUES (19440, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:01:58');
INSERT INTO `sys_job_log` VALUES (19441, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-05 20:02:58');
INSERT INTO `sys_job_log` VALUES (19442, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：13毫秒', '0', '', '2026-02-05 20:02:58');
INSERT INTO `sys_job_log` VALUES (19443, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-05 20:02:58');
INSERT INTO `sys_job_log` VALUES (19444, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:03:58');
INSERT INTO `sys_job_log` VALUES (19445, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 20:03:58');
INSERT INTO `sys_job_log` VALUES (19446, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：12毫秒', '0', '', '2026-02-05 20:03:58');
INSERT INTO `sys_job_log` VALUES (19447, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:04:58');
INSERT INTO `sys_job_log` VALUES (19448, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-05 20:04:58');
INSERT INTO `sys_job_log` VALUES (19449, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：13毫秒', '0', '', '2026-02-05 20:04:58');
INSERT INTO `sys_job_log` VALUES (19450, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-05 20:05:58');
INSERT INTO `sys_job_log` VALUES (19451, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-05 20:05:58');
INSERT INTO `sys_job_log` VALUES (19452, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 20:05:58');
INSERT INTO `sys_job_log` VALUES (19453, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:06:58');
INSERT INTO `sys_job_log` VALUES (19454, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:06:58');
INSERT INTO `sys_job_log` VALUES (19455, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：12毫秒', '0', '', '2026-02-05 20:06:58');
INSERT INTO `sys_job_log` VALUES (19456, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：13毫秒', '0', '', '2026-02-05 20:07:58');
INSERT INTO `sys_job_log` VALUES (19457, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：12毫秒', '0', '', '2026-02-05 20:07:58');
INSERT INTO `sys_job_log` VALUES (19458, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：15毫秒', '0', '', '2026-02-05 20:07:58');
INSERT INTO `sys_job_log` VALUES (19459, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-05 20:08:58');
INSERT INTO `sys_job_log` VALUES (19460, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：8毫秒', '0', '', '2026-02-05 20:08:58');
INSERT INTO `sys_job_log` VALUES (19461, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：11毫秒', '0', '', '2026-02-05 20:08:58');
INSERT INTO `sys_job_log` VALUES (19462, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:09:58');
INSERT INTO `sys_job_log` VALUES (19463, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:09:58');
INSERT INTO `sys_job_log` VALUES (19464, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：5毫秒', '0', '', '2026-02-05 20:09:58');
INSERT INTO `sys_job_log` VALUES (19465, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-05 20:10:58');
INSERT INTO `sys_job_log` VALUES (19466, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：3毫秒', '0', '', '2026-02-05 20:10:58');
INSERT INTO `sys_job_log` VALUES (19467, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：15毫秒', '0', '', '2026-02-05 20:10:58');
INSERT INTO `sys_job_log` VALUES (19468, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：13毫秒', '0', '', '2026-02-05 20:36:58');
INSERT INTO `sys_job_log` VALUES (19469, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：20毫秒', '0', '', '2026-02-05 20:36:58');
INSERT INTO `sys_job_log` VALUES (19470, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：22毫秒', '0', '', '2026-02-05 20:36:58');
INSERT INTO `sys_job_log` VALUES (19471, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-05 20:37:58');
INSERT INTO `sys_job_log` VALUES (19472, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：9毫秒', '0', '', '2026-02-05 20:37:58');
INSERT INTO `sys_job_log` VALUES (19473, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-05 20:37:58');
INSERT INTO `sys_job_log` VALUES (19474, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：23毫秒', '0', '', '2026-02-06 11:05:00');
INSERT INTO `sys_job_log` VALUES (19475, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：66毫秒', '0', '', '2026-02-06 11:05:00');
INSERT INTO `sys_job_log` VALUES (19476, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：42毫秒', '0', '', '2026-02-06 11:05:00');
INSERT INTO `sys_job_log` VALUES (19477, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：17毫秒', '0', '', '2026-02-06 11:06:01');
INSERT INTO `sys_job_log` VALUES (19478, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：14毫秒', '0', '', '2026-02-06 11:06:01');
INSERT INTO `sys_job_log` VALUES (19479, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：23毫秒', '0', '', '2026-02-06 11:06:01');
INSERT INTO `sys_job_log` VALUES (19480, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：15毫秒', '0', '', '2026-02-06 11:06:58');
INSERT INTO `sys_job_log` VALUES (19481, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：25毫秒', '0', '', '2026-02-06 11:06:58');
INSERT INTO `sys_job_log` VALUES (19482, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：27毫秒', '0', '', '2026-02-06 11:06:58');
INSERT INTO `sys_job_log` VALUES (19483, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-06 11:07:58');
INSERT INTO `sys_job_log` VALUES (19484, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：9毫秒', '0', '', '2026-02-06 11:07:58');
INSERT INTO `sys_job_log` VALUES (19485, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：16毫秒', '0', '', '2026-02-06 11:07:58');
INSERT INTO `sys_job_log` VALUES (19486, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：7毫秒', '0', '', '2026-02-06 11:08:58');
INSERT INTO `sys_job_log` VALUES (19487, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：9毫秒', '0', '', '2026-02-06 11:08:58');
INSERT INTO `sys_job_log` VALUES (19488, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：10毫秒', '0', '', '2026-02-06 11:08:58');
INSERT INTO `sys_job_log` VALUES (19489, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-06 11:09:58');
INSERT INTO `sys_job_log` VALUES (19490, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：8毫秒', '0', '', '2026-02-06 11:09:58');
INSERT INTO `sys_job_log` VALUES (19491, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：11毫秒', '0', '', '2026-02-06 11:09:58');
INSERT INTO `sys_job_log` VALUES (19492, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：25毫秒', '0', '', '2026-02-08 11:54:00');
INSERT INTO `sys_job_log` VALUES (19493, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：44毫秒', '0', '', '2026-02-08 11:54:00');
INSERT INTO `sys_job_log` VALUES (19494, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：45毫秒', '0', '', '2026-02-08 11:54:00');
INSERT INTO `sys_job_log` VALUES (19495, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：45毫秒', '0', '', '2026-02-08 11:55:00');
INSERT INTO `sys_job_log` VALUES (19496, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：23毫秒', '0', '', '2026-02-08 11:55:00');
INSERT INTO `sys_job_log` VALUES (19497, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：43毫秒', '0', '', '2026-02-08 11:55:00');
INSERT INTO `sys_job_log` VALUES (19498, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：14毫秒', '0', '', '2026-02-08 11:56:00');
INSERT INTO `sys_job_log` VALUES (19499, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：23毫秒', '0', '', '2026-02-08 11:56:00');
INSERT INTO `sys_job_log` VALUES (19500, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：25毫秒', '0', '', '2026-02-08 11:56:00');
INSERT INTO `sys_job_log` VALUES (19501, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：9毫秒', '0', '', '2026-02-08 11:57:00');
INSERT INTO `sys_job_log` VALUES (19502, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：14毫秒', '0', '', '2026-02-08 11:57:00');
INSERT INTO `sys_job_log` VALUES (19503, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：13毫秒', '0', '', '2026-02-08 11:57:00');
INSERT INTO `sys_job_log` VALUES (19504, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：14毫秒', '0', '', '2026-02-08 11:58:00');
INSERT INTO `sys_job_log` VALUES (19505, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：10毫秒', '0', '', '2026-02-08 11:58:00');
INSERT INTO `sys_job_log` VALUES (19506, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：17毫秒', '0', '', '2026-02-08 11:58:00');
INSERT INTO `sys_job_log` VALUES (19507, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：23毫秒', '0', '', '2026-02-08 11:59:00');
INSERT INTO `sys_job_log` VALUES (19508, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：17毫秒', '0', '', '2026-02-08 11:59:00');
INSERT INTO `sys_job_log` VALUES (19509, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：17毫秒', '0', '', '2026-02-08 11:59:00');
INSERT INTO `sys_job_log` VALUES (19510, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：10毫秒', '0', '', '2026-02-08 12:00:00');
INSERT INTO `sys_job_log` VALUES (19511, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-08 12:00:00');
INSERT INTO `sys_job_log` VALUES (19512, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：20毫秒', '0', '', '2026-02-08 12:00:00');
INSERT INTO `sys_job_log` VALUES (19513, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：8毫秒', '0', '', '2026-02-08 12:01:00');
INSERT INTO `sys_job_log` VALUES (19514, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-08 12:01:00');
INSERT INTO `sys_job_log` VALUES (19515, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：14毫秒', '0', '', '2026-02-08 12:01:00');
INSERT INTO `sys_job_log` VALUES (19516, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：19毫秒', '0', '', '2026-02-08 15:18:59');
INSERT INTO `sys_job_log` VALUES (19517, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：43毫秒', '0', '', '2026-02-08 15:18:59');
INSERT INTO `sys_job_log` VALUES (19518, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：50毫秒', '0', '', '2026-02-08 15:18:59');
INSERT INTO `sys_job_log` VALUES (19519, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：12毫秒', '0', '', '2026-02-08 15:19:59');
INSERT INTO `sys_job_log` VALUES (19520, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：17毫秒', '0', '', '2026-02-08 15:19:59');
INSERT INTO `sys_job_log` VALUES (19521, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：11毫秒', '0', '', '2026-02-08 15:19:59');
INSERT INTO `sys_job_log` VALUES (19522, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-08 15:20:59');
INSERT INTO `sys_job_log` VALUES (19523, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：10毫秒', '0', '', '2026-02-08 15:20:59');
INSERT INTO `sys_job_log` VALUES (19524, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：9毫秒', '0', '', '2026-02-08 15:20:59');
INSERT INTO `sys_job_log` VALUES (19525, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：10毫秒', '0', '', '2026-02-08 15:21:59');
INSERT INTO `sys_job_log` VALUES (19526, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：6毫秒', '0', '', '2026-02-08 15:21:59');
INSERT INTO `sys_job_log` VALUES (19527, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：12毫秒', '0', '', '2026-02-08 15:21:59');
INSERT INTO `sys_job_log` VALUES (19528, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-08 15:22:59');
INSERT INTO `sys_job_log` VALUES (19529, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-08 15:22:59');
INSERT INTO `sys_job_log` VALUES (19530, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：12毫秒', '0', '', '2026-02-08 15:22:59');
INSERT INTO `sys_job_log` VALUES (19531, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-08 15:23:59');
INSERT INTO `sys_job_log` VALUES (19532, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-08 15:23:59');
INSERT INTO `sys_job_log` VALUES (19533, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-08 15:23:59');
INSERT INTO `sys_job_log` VALUES (19534, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-08 15:24:59');
INSERT INTO `sys_job_log` VALUES (19535, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：7毫秒', '0', '', '2026-02-08 15:24:59');
INSERT INTO `sys_job_log` VALUES (19536, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：7毫秒', '0', '', '2026-02-08 15:24:59');
INSERT INTO `sys_job_log` VALUES (19537, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：6毫秒', '0', '', '2026-02-08 15:25:59');
INSERT INTO `sys_job_log` VALUES (19538, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：5毫秒', '0', '', '2026-02-08 15:25:59');
INSERT INTO `sys_job_log` VALUES (19539, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：6毫秒', '0', '', '2026-02-08 15:25:59');
INSERT INTO `sys_job_log` VALUES (19540, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：4毫秒', '0', '', '2026-02-08 15:26:59');
INSERT INTO `sys_job_log` VALUES (19541, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：4毫秒', '0', '', '2026-02-08 15:26:59');
INSERT INTO `sys_job_log` VALUES (19542, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：3毫秒', '0', '', '2026-02-08 15:26:59');
INSERT INTO `sys_job_log` VALUES (19543, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：4毫秒', '0', '', '2026-02-08 15:27:59');
INSERT INTO `sys_job_log` VALUES (19544, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：4毫秒', '0', '', '2026-02-08 15:27:59');
INSERT INTO `sys_job_log` VALUES (19545, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：5毫秒', '0', '', '2026-02-08 15:27:59');
INSERT INTO `sys_job_log` VALUES (19546, '修改中学宣讲会状态', 'DEFAULT', 'midshcoolLectureTask.checkLectureStatusTask()', '修改中学宣讲会状态 总共耗时：8毫秒', '0', '', '2026-02-08 15:28:59');
INSERT INTO `sys_job_log` VALUES (19547, '修改直播间状态', 'DEFAULT', 'myTask.checkLiveStatusTask()', '修改直播间状态 总共耗时：15毫秒', '0', '', '2026-02-08 15:28:59');
INSERT INTO `sys_job_log` VALUES (19548, '修改高校在线咨询会状态', 'DEFAULT', 'lectureLiveStatusTask.checkLectureLiveStatusTask()', '修改高校在线咨询会状态 总共耗时：19毫秒', '0', '', '2026-02-08 15:28:59');

-- ----------------------------
-- Table structure for sys_lecture_lives
-- ----------------------------
DROP TABLE IF EXISTS `sys_lecture_lives`;
CREATE TABLE `sys_lecture_lives`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '直播id',
  `middle_school_id` int NOT NULL COMMENT '所属中学id',
  `audit_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '审核状态(0未报名 1审核中 2已同意 3已拒绝 4已取消',
  `lecture_id` int NULL DEFAULT NULL COMMENT '宣讲会id',
  `university_id` int NULL DEFAULT NULL COMMENT '直播院校id',
  `university_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播院校名称',
  `live_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播标题',
  `live_topic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播主题',
  `lecturer` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主讲人（如清华大学招生办等）',
  `live_time` datetime NULL DEFAULT NULL COMMENT '直播时间',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播状态',
  `line_length` bigint(20) UNSIGNED ZEROFILL NULL DEFAULT NULL COMMENT '排队人数',
  `live_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播链接',
  `viewer_count` int NULL DEFAULT 0 COMMENT '观看人数',
  `max_viewers` int NULL DEFAULT NULL COMMENT '最大观看人数限制',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '直播描述',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_lecture_lives
-- ----------------------------
INSERT INTO `sys_lecture_lives` VALUES (1, 1, NULL, NULL, 1, '清华大学', '清华大学2025年招生政策解读', '招生政策', '清华大学招生办主任', '2025-03-15 14:00:00', '直播中', 00000000000000000123, 'https://live.example.com/tsinghua001', 450, 1000, '详细介绍清华大学2025年招生政策和录取标准', '2025-12-17 23:22:55', '2026-02-01 19:39:00', 'admin', 'admin', '2025-03-15 14:00:00', '2027-03-15 16:00:00');
INSERT INTO `sys_lecture_lives` VALUES (2, 1, NULL, NULL, 1, '清华大学', '清华理工科专业选择指南', '专业介绍', '清华大学工程学院院长', '2025-03-16 10:00:00', '已结束', 00000000000000000089, 'https://live.example.com/tsinghua002', 0, 800, '针对理工科专业的详细解读和选择建议', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-16 10:00:00', '2025-03-16 12:00:00');
INSERT INTO `sys_lecture_lives` VALUES (3, 2, NULL, NULL, 1, '清华大学', '清华大学校园生活分享', '校园文化', '清华大学学生会主席', '2025-03-17 15:30:00', '已结束', 00000000000000000045, 'https://live.example.com/tsinghua003', 0, 600, '真实校园生活体验和学习环境介绍', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-17 15:30:00', '2025-03-17 17:00:00');
INSERT INTO `sys_lecture_lives` VALUES (4, 3, NULL, NULL, 1, '清华大学', '清华大学国际交流项目', '国际合作', '清华大学国际处处长', '2025-03-18 09:00:00', '已结束', 00000000000000000067, 'https://live.example.com/tsinghua004', 0, 500, '国际交流项目和海外学习机会介绍', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-18 09:00:00', '2025-03-18 11:00:00');
INSERT INTO `sys_lecture_lives` VALUES (5, 1, NULL, NULL, 1, '清华大学', '清华大学奖学金政策说明', '奖学金', '清华大学财务处处长', '2025-03-19 14:00:00', '已结束', 00000000000000000078, 'https://live.example.com/tsinghua005', 0, 400, '各类奖学金申请条件和发放标准', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-19 14:00:00', '2025-03-19 15:30:00');
INSERT INTO `sys_lecture_lives` VALUES (6, 2, NULL, NULL, 1002, '北京大学', '北京大学2025年招生新政', '招生政策', '北京大学招生办主任', '2025-03-20 10:00:00', '已结束', 00000000000000000156, 'https://live.example.com/pku001', 0, 1200, '北京大学最新招生政策和改革措施', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-20 10:00:00', '2025-03-20 12:00:00');
INSERT INTO `sys_lecture_lives` VALUES (7, 3, NULL, NULL, 1002, '北京大学', '北大文科专业优势分析', '专业介绍', '北京大学文学院教授', '2025-03-21 14:30:00', '已结束', 00000000000000000092, 'https://live.example.com/pku002', 0, 700, '文科专业特色和就业前景分析', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-21 14:30:00', '2025-03-21 16:30:00');
INSERT INTO `sys_lecture_lives` VALUES (8, 4, NULL, NULL, 1002, '北京大学', '北京大学医学部招生说明', '医学专业', '北京大学医学部主任', '2025-03-22 09:30:00', '已结束', 00000000000000000134, 'https://live.example.com/pku003', 0, 900, '医学专业招生要求和培养方案', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-22 09:30:00', '2025-03-22 11:30:00');
INSERT INTO `sys_lecture_lives` VALUES (9, 2, NULL, NULL, 1002, '北京大学', '北大创新创业教育', '创新教育', '北京大学创新创业学院院长', '2025-03-23 13:00:00', '已结束', 00000000000000000061, 'https://live.example.com/pku004', 0, 550, '创新创业课程和实践活动介绍', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-23 13:00:00', '2025-03-23 15:00:00');
INSERT INTO `sys_lecture_lives` VALUES (10, 5, NULL, NULL, 1002, '北京大学', '北京大学国际暑期学校', '暑期项目', '北京大学国际合作处处长', '2025-03-24 15:00:00', '已结束', 00000000000000000043, 'https://live.example.com/pku005', 0, 350, '国际暑期学校项目报名指南', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-24 15:00:00', '2025-03-24 17:00:00');
INSERT INTO `sys_lecture_lives` VALUES (11, 4, NULL, NULL, 1003, '复旦大学', '复旦大学2025年综合评价招生', '招生政策', '复旦大学招生办主任', '2025-03-25 10:30:00', '已结束', 00000000000000000112, 'https://live.example.com/fudan001', 0, 850, '综合评价招生政策和申请流程', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-25 10:30:00', '2025-03-25 12:30:00');
INSERT INTO `sys_lecture_lives` VALUES (12, 6, NULL, NULL, 1003, '复旦大学', '复旦经济管理类专业解读', '专业介绍', '复旦大学经济学院院长', '2025-03-26 14:00:00', '已结束', 00000000000000000084, 'https://live.example.com/fudan002', 0, 650, '经济管理类专业特色和就业方向', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-26 14:00:00', '2025-03-26 16:00:00');
INSERT INTO `sys_lecture_lives` VALUES (13, 5, NULL, NULL, 1003, '复旦大学', '复旦大学上海医学院介绍', '医学专业', '复旦大学上海医学院院长', '2025-03-27 09:00:00', '已结束', 00000000000000000145, 'https://live.example.com/fudan003', 0, 950, '医学院招生政策和专业特色', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-27 09:00:00', '2025-03-27 11:00:00');
INSERT INTO `sys_lecture_lives` VALUES (14, 7, NULL, NULL, 1003, '复旦大学', '复旦新闻传播学院专场', '传媒专业', '复旦大学新闻学院教授', '2025-03-28 13:30:00', '已结束', 00000000000000000076, 'https://live.example.com/fudan004', 0, 480, '新闻传播专业培养方案解读', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-28 13:30:00', '2025-03-28 15:30:00');
INSERT INTO `sys_lecture_lives` VALUES (15, 4, NULL, NULL, 1003, '复旦大学', '复旦大学国际文化交流', '国际教育', '复旦大学国际文化交流学院', '2025-03-29 16:00:00', '已结束', 00000000000000000039, 'https://live.example.com/fudan005', 0, 300, '国际文化交流项目和语言学习', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-03-29 16:00:00', '2025-03-29 18:00:00');
INSERT INTO `sys_lecture_lives` VALUES (16, 8, NULL, NULL, 1004, '上海交通大学', '上海交大工科专业优势', '工科专业', '上海交通大学工程学院', '2025-04-01 10:00:00', '已结束', 00000000000000000128, 'https://live.example.com/sjtu001', 0, 1100, '工科专业特色和科研实力展示', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-04-01 10:00:00', '2025-04-01 12:00:00');
INSERT INTO `sys_lecture_lives` VALUES (17, 9, NULL, NULL, 1005, '浙江大学', '浙江大学综合实力介绍', '院校介绍', '浙江大学招生办主任', '2025-04-02 14:00:00', '已结束', 00000000000000000095, 'https://live.example.com/zju001', 0, 750, '浙江大学整体情况和专业设置', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-04-02 14:00:00', '2025-04-02 16:00:00');
INSERT INTO `sys_lecture_lives` VALUES (18, 10, NULL, NULL, 1006, '南京大学', '南京大学文科特色专业', '文科专业', '南京大学文学院院长', '2025-04-03 09:30:00', '已结束', 00000000000000000082, 'https://live.example.com/nju001', 0, 580, '文科专业优势和学术传统', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-04-03 09:30:00', '2025-04-03 11:30:00');
INSERT INTO `sys_lecture_lives` VALUES (19, 7, NULL, NULL, 1007, '中国科学技术大学', '中科大理科人才培养', '理科教育', '中科大教务处主任', '2025-04-04 13:00:00', '已结束', 00000000000000000107, 'https://live.example.com/ustc001', 0, 680, '理科人才培养模式和科研训练', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-04-04 13:00:00', '2025-04-04 15:00:00');
INSERT INTO `sys_lecture_lives` VALUES (20, 8, NULL, NULL, 1008, '哈尔滨工业大学', '哈工大航天特色专业', '航天专业', '哈工大航天学院教授', '2025-04-05 15:30:00', '已结束', 00000000000000000071, 'https://live.example.com/hit001', 0, 520, '航天专业特色和就业前景', '2025-12-17 23:22:55', '2026-01-31 10:34:00', 'admin', 'admin', '2025-04-05 15:30:00', '2025-04-05 17:30:00');

-- ----------------------------
-- Table structure for sys_live_teacher
-- ----------------------------
DROP TABLE IF EXISTS `sys_live_teacher`;
CREATE TABLE `sys_live_teacher`  (
  `live_id` int NOT NULL COMMENT '宣讲会直播间id',
  `teacher_id` int NOT NULL COMMENT '直播间老师id',
  `line_length` bigint NULL DEFAULT NULL COMMENT '排队人数',
  `live_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播链接',
  `viewer_count` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '观看人数',
  `max_viewers` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '最大观看人数限制',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播描述',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '状态(0 下线,1 忙碌,2 在线)',
  PRIMARY KEY (`live_id`, `teacher_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_live_teacher
-- ----------------------------
INSERT INTO `sys_live_teacher` VALUES (1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_live_teacher` VALUES (1, 11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_live_teacher` VALUES (1, 12, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_live_teacher` VALUES (2, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_live_teacher` VALUES (2, 11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_live_teacher` VALUES (2, 12, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_live_teacher` VALUES (3, 11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_live_teacher` VALUES (3, 12, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 349 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 03:35:48');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-10-01 14:00:54');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-10-01 14:00:58');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 14:01:02');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 14:59:18');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-01 15:27:18');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 15:27:25');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-01 15:38:03');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 15:38:08');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-01 18:02:41');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-10-01 18:03:23');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-10-01 18:03:37');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 18:03:41');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-01 18:05:18');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 18:05:27');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-01 19:34:23');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-03 14:56:20');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-03 17:42:18');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-03 17:44:39');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-03 17:44:40');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-03 17:52:19');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-03 17:52:20');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-03 17:52:24');
INSERT INTO `sys_logininfor` VALUES (123, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-03 17:52:25');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-03 21:32:42');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-03 21:33:43');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-03 21:33:58');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-04 16:57:29');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-04 17:41:27');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-18 09:58:46');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-19 18:51:37');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-20 00:09:28');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-20 12:49:03');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-20 14:30:09');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-20 14:30:11');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-20 14:30:14');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-20 14:30:16');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-21 00:22:48');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-21 00:22:56');
INSERT INTO `sys_logininfor` VALUES (139, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-21 00:22:59');
INSERT INTO `sys_logininfor` VALUES (140, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-24 12:55:57');
INSERT INTO `sys_logininfor` VALUES (141, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-24 13:26:12');
INSERT INTO `sys_logininfor` VALUES (142, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-24 13:30:27');
INSERT INTO `sys_logininfor` VALUES (143, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-24 13:30:31');
INSERT INTO `sys_logininfor` VALUES (144, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-24 21:44:35');
INSERT INTO `sys_logininfor` VALUES (145, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-25 11:39:16');
INSERT INTO `sys_logininfor` VALUES (146, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-10-25 11:39:20');
INSERT INTO `sys_logininfor` VALUES (147, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-25 11:39:23');
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-25 21:07:25');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-25 23:31:53');
INSERT INTO `sys_logininfor` VALUES (150, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-26 22:47:49');
INSERT INTO `sys_logininfor` VALUES (151, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-28 21:59:18');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-10-30 17:48:27');
INSERT INTO `sys_logininfor` VALUES (153, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-02 20:29:06');
INSERT INTO `sys_logininfor` VALUES (154, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-11-02 20:29:19');
INSERT INTO `sys_logininfor` VALUES (155, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-02 20:29:27');
INSERT INTO `sys_logininfor` VALUES (156, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-05 13:32:59');
INSERT INTO `sys_logininfor` VALUES (157, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-05 20:01:43');
INSERT INTO `sys_logininfor` VALUES (158, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-06 21:22:41');
INSERT INTO `sys_logininfor` VALUES (159, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-06 22:15:32');
INSERT INTO `sys_logininfor` VALUES (160, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-07 13:32:47');
INSERT INTO `sys_logininfor` VALUES (161, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-09 18:18:59');
INSERT INTO `sys_logininfor` VALUES (162, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-14 00:24:14');
INSERT INTO `sys_logininfor` VALUES (163, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-14 00:25:51');
INSERT INTO `sys_logininfor` VALUES (164, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-14 00:33:53');
INSERT INTO `sys_logininfor` VALUES (165, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-11-14 00:34:05');
INSERT INTO `sys_logininfor` VALUES (166, 'susu', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2025-11-14 00:34:14');
INSERT INTO `sys_logininfor` VALUES (167, 'susu', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', 'Cannot invoke \"com.ruoyi.common.core.domain.entity.SysUser.getPassword()\" because \"user\" is null', '2025-11-14 00:43:18');
INSERT INTO `sys_logininfor` VALUES (168, NULL, '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '1', '* 必须填写', '2025-11-14 13:12:39');
INSERT INTO `sys_logininfor` VALUES (169, NULL, '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '1', '* 必须填写', '2025-11-14 13:16:53');
INSERT INTO `sys_logininfor` VALUES (170, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 13:19:13');
INSERT INTO `sys_logininfor` VALUES (171, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 13:27:23');
INSERT INTO `sys_logininfor` VALUES (172, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 13:35:06');
INSERT INTO `sys_logininfor` VALUES (173, NULL, '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '1', '* 必须填写', '2025-11-14 13:35:15');
INSERT INTO `sys_logininfor` VALUES (174, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 13:35:22');
INSERT INTO `sys_logininfor` VALUES (175, NULL, '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '1', '* 必须填写', '2025-11-14 13:35:29');
INSERT INTO `sys_logininfor` VALUES (176, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 13:35:34');
INSERT INTO `sys_logininfor` VALUES (177, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 19:45:35');
INSERT INTO `sys_logininfor` VALUES (178, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 20:44:06');
INSERT INTO `sys_logininfor` VALUES (179, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 21:44:20');
INSERT INTO `sys_logininfor` VALUES (180, 'susu', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2025-11-14 22:05:19');
INSERT INTO `sys_logininfor` VALUES (181, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-14 22:05:27');
INSERT INTO `sys_logininfor` VALUES (182, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-14 22:49:42');
INSERT INTO `sys_logininfor` VALUES (183, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-18 13:28:53');
INSERT INTO `sys_logininfor` VALUES (184, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-18 18:15:57');
INSERT INTO `sys_logininfor` VALUES (185, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-20 20:07:35');
INSERT INTO `sys_logininfor` VALUES (186, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-20 20:07:48');
INSERT INTO `sys_logininfor` VALUES (187, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-11-28 13:10:07');
INSERT INTO `sys_logininfor` VALUES (188, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-30 21:24:49');
INSERT INTO `sys_logininfor` VALUES (189, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-11-30 22:45:26');
INSERT INTO `sys_logininfor` VALUES (190, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-01 21:34:33');
INSERT INTO `sys_logininfor` VALUES (191, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-02 00:40:20');
INSERT INTO `sys_logininfor` VALUES (192, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-02 12:45:38');
INSERT INTO `sys_logininfor` VALUES (193, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-02 13:05:57');
INSERT INTO `sys_logininfor` VALUES (194, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-02 13:33:19');
INSERT INTO `sys_logininfor` VALUES (195, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-02 20:23:35');
INSERT INTO `sys_logininfor` VALUES (196, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-02 23:21:09');
INSERT INTO `sys_logininfor` VALUES (197, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-04 01:08:28');
INSERT INTO `sys_logininfor` VALUES (198, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-14 21:36:39');
INSERT INTO `sys_logininfor` VALUES (199, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-15 18:57:04');
INSERT INTO `sys_logininfor` VALUES (200, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-15 23:41:17');
INSERT INTO `sys_logininfor` VALUES (201, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-17 21:32:04');
INSERT INTO `sys_logininfor` VALUES (202, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-17 22:32:48');
INSERT INTO `sys_logininfor` VALUES (203, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-17 23:43:35');
INSERT INTO `sys_logininfor` VALUES (204, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-18 00:30:58');
INSERT INTO `sys_logininfor` VALUES (205, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-18 00:31:52');
INSERT INTO `sys_logininfor` VALUES (206, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-18 23:22:28');
INSERT INTO `sys_logininfor` VALUES (207, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-19 11:42:22');
INSERT INTO `sys_logininfor` VALUES (208, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 01:26:05');
INSERT INTO `sys_logininfor` VALUES (209, 'zhangsan', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-20 01:26:19');
INSERT INTO `sys_logininfor` VALUES (210, 'zhangsa', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-20 01:29:32');
INSERT INTO `sys_logininfor` VALUES (211, 'university', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2025-12-20 01:43:00');
INSERT INTO `sys_logininfor` VALUES (212, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-20 01:43:34');
INSERT INTO `sys_logininfor` VALUES (213, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 10:58:35');
INSERT INTO `sys_logininfor` VALUES (214, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-20 13:30:57');
INSERT INTO `sys_logininfor` VALUES (215, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 13:37:53');
INSERT INTO `sys_logininfor` VALUES (216, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-20 14:06:17');
INSERT INTO `sys_logininfor` VALUES (217, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 14:09:31');
INSERT INTO `sys_logininfor` VALUES (218, 'zhangs', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-20 14:25:53');
INSERT INTO `sys_logininfor` VALUES (219, 'zhang', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-20 14:26:47');
INSERT INTO `sys_logininfor` VALUES (220, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 14:38:17');
INSERT INTO `sys_logininfor` VALUES (221, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 16:45:19');
INSERT INTO `sys_logininfor` VALUES (222, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 16:45:49');
INSERT INTO `sys_logininfor` VALUES (223, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 17:34:31');
INSERT INTO `sys_logininfor` VALUES (224, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 17:37:07');
INSERT INTO `sys_logininfor` VALUES (225, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 17:39:32');
INSERT INTO `sys_logininfor` VALUES (226, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '1', '用户不存在/密码错误', '2025-12-20 17:39:32');
INSERT INTO `sys_logininfor` VALUES (227, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '1', '用户不存在/密码错误', '2025-12-20 17:40:51');
INSERT INTO `sys_logininfor` VALUES (228, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-20 17:41:38');
INSERT INTO `sys_logininfor` VALUES (229, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 17:41:57');
INSERT INTO `sys_logininfor` VALUES (230, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 18:00:58');
INSERT INTO `sys_logininfor` VALUES (231, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 18:01:38');
INSERT INTO `sys_logininfor` VALUES (232, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 18:02:01');
INSERT INTO `sys_logininfor` VALUES (233, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 19:50:58');
INSERT INTO `sys_logininfor` VALUES (234, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 19:52:28');
INSERT INTO `sys_logininfor` VALUES (235, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 19:53:02');
INSERT INTO `sys_logininfor` VALUES (236, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:27:45');
INSERT INTO `sys_logininfor` VALUES (237, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:31:45');
INSERT INTO `sys_logininfor` VALUES (238, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:43:43');
INSERT INTO `sys_logininfor` VALUES (239, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:52:22');
INSERT INTO `sys_logininfor` VALUES (240, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:53:28');
INSERT INTO `sys_logininfor` VALUES (241, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:53:44');
INSERT INTO `sys_logininfor` VALUES (242, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:54:47');
INSERT INTO `sys_logininfor` VALUES (243, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 20:57:42');
INSERT INTO `sys_logininfor` VALUES (244, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 21:59:17');
INSERT INTO `sys_logininfor` VALUES (245, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 22:00:30');
INSERT INTO `sys_logininfor` VALUES (246, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 22:26:36');
INSERT INTO `sys_logininfor` VALUES (247, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 22:27:03');
INSERT INTO `sys_logininfor` VALUES (248, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 22:44:30');
INSERT INTO `sys_logininfor` VALUES (249, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-20 23:30:54');
INSERT INTO `sys_logininfor` VALUES (250, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-20 23:43:16');
INSERT INTO `sys_logininfor` VALUES (251, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 00:19:13');
INSERT INTO `sys_logininfor` VALUES (252, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-21 00:27:54');
INSERT INTO `sys_logininfor` VALUES (253, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 00:30:24');
INSERT INTO `sys_logininfor` VALUES (254, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 00:32:22');
INSERT INTO `sys_logininfor` VALUES (255, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 01:04:34');
INSERT INTO `sys_logininfor` VALUES (256, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 01:12:55');
INSERT INTO `sys_logininfor` VALUES (257, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 01:18:26');
INSERT INTO `sys_logininfor` VALUES (258, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-21 14:08:15');
INSERT INTO `sys_logininfor` VALUES (259, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 14:10:04');
INSERT INTO `sys_logininfor` VALUES (260, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-21 15:56:51');
INSERT INTO `sys_logininfor` VALUES (261, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 17:16:09');
INSERT INTO `sys_logininfor` VALUES (262, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-21 18:46:31');
INSERT INTO `sys_logininfor` VALUES (263, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-21 18:51:16');
INSERT INTO `sys_logininfor` VALUES (264, '华清大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-21 19:22:49');
INSERT INTO `sys_logininfor` VALUES (265, '华hua清大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-21 19:23:32');
INSERT INTO `sys_logininfor` VALUES (266, '华hua1清大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-21 20:52:46');
INSERT INTO `sys_logininfor` VALUES (267, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-21 21:04:02');
INSERT INTO `sys_logininfor` VALUES (268, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-21 23:47:31');
INSERT INTO `sys_logininfor` VALUES (269, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-22 00:12:04');
INSERT INTO `sys_logininfor` VALUES (270, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-22 00:14:58');
INSERT INTO `sys_logininfor` VALUES (271, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-22 00:28:57');
INSERT INTO `sys_logininfor` VALUES (272, '1212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 13:07:54');
INSERT INTO `sys_logininfor` VALUES (273, '12112', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 13:08:40');
INSERT INTO `sys_logininfor` VALUES (274, '121112', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 13:09:40');
INSERT INTO `sys_logininfor` VALUES (275, '1211112', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 13:28:46');
INSERT INTO `sys_logininfor` VALUES (276, '12111121', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 13:29:25');
INSERT INTO `sys_logininfor` VALUES (277, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-22 18:50:39');
INSERT INTO `sys_logininfor` VALUES (278, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-22 19:21:23');
INSERT INTO `sys_logininfor` VALUES (279, '华h清大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 19:35:27');
INSERT INTO `sys_logininfor` VALUES (280, '清华大学1', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 19:49:53');
INSERT INTO `sys_logininfor` VALUES (281, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-22 20:03:48');
INSERT INTO `sys_logininfor` VALUES (282, '121', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 20:25:42');
INSERT INTO `sys_logininfor` VALUES (283, '煞笔', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-22 20:29:39');
INSERT INTO `sys_logininfor` VALUES (284, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-22 20:46:13');
INSERT INTO `sys_logininfor` VALUES (285, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-22 22:12:02');
INSERT INTO `sys_logininfor` VALUES (286, 'sususu', '103.151.172.35', 'XX XX', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2025-12-22 22:33:32');
INSERT INTO `sys_logininfor` VALUES (287, 'sususu', '103.151.172.35', 'XX XX', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2025-12-22 22:37:08');
INSERT INTO `sys_logininfor` VALUES (288, '清华大学', '103.151.172.35', 'XX XX', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2025-12-22 22:37:23');
INSERT INTO `sys_logininfor` VALUES (289, '121212', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '注册成功', '2025-12-23 00:24:22');
INSERT INTO `sys_logininfor` VALUES (290, '清华大学', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-23 00:25:29');
INSERT INTO `sys_logininfor` VALUES (291, 'admin', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-23 00:30:44');
INSERT INTO `sys_logininfor` VALUES (292, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-23 00:33:04');
INSERT INTO `sys_logininfor` VALUES (293, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-23 19:53:41');
INSERT INTO `sys_logininfor` VALUES (294, '1212121212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-23 19:53:54');
INSERT INTO `sys_logininfor` VALUES (295, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-26 14:32:45');
INSERT INTO `sys_logininfor` VALUES (296, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-26 14:34:55');
INSERT INTO `sys_logininfor` VALUES (297, '中学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-26 14:37:49');
INSERT INTO `sys_logininfor` VALUES (298, '中学1', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2025-12-26 18:44:32');
INSERT INTO `sys_logininfor` VALUES (299, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-26 20:07:42');
INSERT INTO `sys_logininfor` VALUES (300, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-26 20:28:28');
INSERT INTO `sys_logininfor` VALUES (301, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-27 13:36:35');
INSERT INTO `sys_logininfor` VALUES (302, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-27 15:31:00');
INSERT INTO `sys_logininfor` VALUES (303, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-27 22:52:56');
INSERT INTO `sys_logininfor` VALUES (304, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2025-12-30 20:52:33');
INSERT INTO `sys_logininfor` VALUES (305, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 15:32:47');
INSERT INTO `sys_logininfor` VALUES (306, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-14 15:07:47');
INSERT INTO `sys_logininfor` VALUES (307, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-14 17:49:27');
INSERT INTO `sys_logininfor` VALUES (308, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2026-01-15 16:56:51');
INSERT INTO `sys_logininfor` VALUES (309, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-15 16:57:12');
INSERT INTO `sys_logininfor` VALUES (310, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-15 17:01:13');
INSERT INTO `sys_logininfor` VALUES (311, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-15 17:02:00');
INSERT INTO `sys_logininfor` VALUES (312, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-15 17:05:51');
INSERT INTO `sys_logininfor` VALUES (313, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-15 17:07:59');
INSERT INTO `sys_logininfor` VALUES (314, '审核员', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2026-01-15 17:09:48');
INSERT INTO `sys_logininfor` VALUES (315, '审核员', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-15 17:09:55');
INSERT INTO `sys_logininfor` VALUES (316, '审核员', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-15 17:10:31');
INSERT INTO `sys_logininfor` VALUES (317, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-15 20:34:49');
INSERT INTO `sys_logininfor` VALUES (318, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-15 21:03:46');
INSERT INTO `sys_logininfor` VALUES (319, '中学11', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '注册成功', '2026-01-15 21:04:54');
INSERT INTO `sys_logininfor` VALUES (320, '中学11', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-15 21:05:06');
INSERT INTO `sys_logininfor` VALUES (321, '中学11', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-15 21:05:51');
INSERT INTO `sys_logininfor` VALUES (322, '清华大学', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-15 21:06:05');
INSERT INTO `sys_logininfor` VALUES (323, '清华大学', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-15 21:06:11');
INSERT INTO `sys_logininfor` VALUES (324, '清华大学', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-16 15:29:30');
INSERT INTO `sys_logininfor` VALUES (325, '审核员', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-16 16:31:27');
INSERT INTO `sys_logininfor` VALUES (326, '清华大学', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-16 17:13:31');
INSERT INTO `sys_logininfor` VALUES (327, '清华大学', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-16 17:14:17');
INSERT INTO `sys_logininfor` VALUES (328, '审核员', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-16 17:14:26');
INSERT INTO `sys_logininfor` VALUES (329, '审核员', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-16 17:14:57');
INSERT INTO `sys_logininfor` VALUES (330, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-16 20:51:48');
INSERT INTO `sys_logininfor` VALUES (331, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-31 09:50:02');
INSERT INTO `sys_logininfor` VALUES (332, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-31 10:29:11');
INSERT INTO `sys_logininfor` VALUES (333, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-01-31 17:23:50');
INSERT INTO `sys_logininfor` VALUES (334, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-01 18:39:14');
INSERT INTO `sys_logininfor` VALUES (335, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-01 18:40:25');
INSERT INTO `sys_logininfor` VALUES (336, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-01 19:20:47');
INSERT INTO `sys_logininfor` VALUES (337, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-02-01 23:55:59');
INSERT INTO `sys_logininfor` VALUES (338, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-02 20:42:32');
INSERT INTO `sys_logininfor` VALUES (339, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-03 21:01:12');
INSERT INTO `sys_logininfor` VALUES (340, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-02-03 21:58:10');
INSERT INTO `sys_logininfor` VALUES (341, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-05 19:12:06');
INSERT INTO `sys_logininfor` VALUES (342, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-05 19:16:16');
INSERT INTO `sys_logininfor` VALUES (343, '11', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '注册成功', '2026-02-05 19:38:38');
INSERT INTO `sys_logininfor` VALUES (344, '12121211111212', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-06 11:05:00');
INSERT INTO `sys_logininfor` VALUES (345, 'susu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '1', '用户不存在/密码错误', '2026-02-08 11:54:16');
INSERT INTO `sys_logininfor` VALUES (346, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-08 11:54:21');
INSERT INTO `sys_logininfor` VALUES (347, 'sususu', '127.0.0.1', '内网IP', 'Unknown', 'Unknown', '0', '登录成功', '2026-02-08 11:55:01');
INSERT INTO `sys_logininfor` VALUES (348, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-02-08 15:22:34');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2109 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-10-01 02:32:38', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-10-01 02:32:38', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-10-01 02:32:38', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-10-01 02:32:38', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-10-01 02:32:38', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-10-01 02:32:38', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-10-01 02:32:38', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-10-01 02:32:38', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-10-01 02:32:38', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-10-01 02:32:38', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-10-01 02:32:38', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2025-10-01 02:32:38', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2025-10-01 02:32:38', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2025-10-01 02:32:38', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2025-10-01 02:32:38', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2025-10-01 02:32:38', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-10-01 02:32:38', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-10-01 02:32:38', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-10-01 02:32:38', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-10-01 02:32:38', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-10-01 02:32:38', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-10-01 02:32:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '院校管理', 0, 1, 'system/university', 'system/university/index', NULL, '', 1, 0, 'C', '0', '0', '', 'education', 'admin', '2025-10-01 16:14:06', 'admin', '2025-10-18 10:37:14', '');
INSERT INTO `sys_menu` VALUES (2007, '关联院校与学院', 3, 1, 'college', 'system/college/index', NULL, '', 1, 0, 'C', '0', '0', 'system:college:list', '#', 'admin', '2025-10-20 13:49:38', '', NULL, '关联院校与学院菜单');
INSERT INTO `sys_menu` VALUES (2008, '关联院校与学院查询', 2007, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:query', '#', 'admin', '2025-10-20 13:49:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2009, '关联院校与学院新增', 2007, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:add', '#', 'admin', '2025-10-20 13:49:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2010, '关联院校与学院修改', 2007, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:edit', '#', 'admin', '2025-10-20 13:49:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2011, '关联院校与学院删除', 2007, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:remove', '#', 'admin', '2025-10-20 13:49:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2012, '关联院校与学院导出', 2007, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:export', '#', 'admin', '2025-10-20 13:49:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2013, '关联院校和标签', 3, 1, 'label', 'system/label/index', NULL, '', 1, 0, 'C', '0', '0', 'system:label:list', '#', 'admin', '2025-10-20 13:50:03', '', NULL, '关联院校和标签菜单');
INSERT INTO `sys_menu` VALUES (2014, '关联院校和标签查询', 2013, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:label:query', '#', 'admin', '2025-10-20 13:50:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2015, '关联院校和标签新增', 2013, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:label:add', '#', 'admin', '2025-10-20 13:50:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2016, '关联院校和标签修改', 2013, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:label:edit', '#', 'admin', '2025-10-20 13:50:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2017, '关联院校和标签删除', 2013, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:label:remove', '#', 'admin', '2025-10-20 13:50:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2018, '关联院校和标签导出', 2013, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:label:export', '#', 'admin', '2025-10-20 13:50:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2019, '消息', 3, 1, 'message', 'system/message/index', NULL, '', 1, 0, 'C', '0', '0', 'system:message:list', '#', 'admin', '2025-12-20 23:40:22', '', NULL, '消息菜单');
INSERT INTO `sys_menu` VALUES (2020, '消息查询', 2019, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:message:query', '#', 'admin', '2025-12-20 23:40:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2021, '消息新增', 2019, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:message:add', '#', 'admin', '2025-12-20 23:40:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2022, '消息修改', 2019, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:message:edit', '#', 'admin', '2025-12-20 23:40:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2023, '消息删除', 2019, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:message:remove', '#', 'admin', '2025-12-20 23:40:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2024, '消息导出', 2019, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:message:export', '#', 'admin', '2025-12-20 23:40:23', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2025, '直播间信息', 3, 1, 'room', 'system/room/index', NULL, '', 1, 0, 'C', '0', '0', 'system:room:list', '#', 'admin', '2025-12-20 23:44:12', '', NULL, '直播间信息菜单');
INSERT INTO `sys_menu` VALUES (2026, '直播间信息查询', 2025, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:query', '#', 'admin', '2025-12-20 23:44:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2027, '直播间信息新增', 2025, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:add', '#', 'admin', '2025-12-20 23:44:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2028, '直播间信息修改', 2025, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:edit', '#', 'admin', '2025-12-20 23:44:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2029, '直播间信息删除', 2025, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:remove', '#', 'admin', '2025-12-20 23:44:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2030, '直播间信息导出', 2025, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:export', '#', 'admin', '2025-12-20 23:44:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2031, '大学信息', 3, 1, 'university', 'system/university/index', NULL, '', 1, 0, 'C', '0', '0', 'system:university:list', '#', 'admin', '2025-12-21 00:29:04', '', NULL, '大学信息菜单');
INSERT INTO `sys_menu` VALUES (2032, '大学信息查询', 2031, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:university:query', '#', 'admin', '2025-12-21 00:29:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2033, '大学信息新增', 2031, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:university:add', '#', 'admin', '2025-12-21 00:29:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2034, '大学信息修改', 2031, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:university:edit', '#', 'admin', '2025-12-21 00:29:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2035, '大学信息删除', 2031, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:university:remove', '#', 'admin', '2025-12-21 00:29:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2036, '大学信息导出', 2031, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:university:export', '#', 'admin', '2025-12-21 00:29:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2037, '查询中学宣讲会的直播间', 3, 1, 'lives', 'system/lives/index', NULL, '', 1, 0, 'C', '0', '0', 'system:lives:list', '#', 'admin', '2025-12-21 14:08:57', '', NULL, '查询中学宣讲会的直播间菜单');
INSERT INTO `sys_menu` VALUES (2038, '查询中学宣讲会的直播间查询', 2037, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lives:query', '#', 'admin', '2025-12-21 14:08:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2039, '查询中学宣讲会的直播间新增', 2037, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lives:add', '#', 'admin', '2025-12-21 14:08:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2040, '查询中学宣讲会的直播间修改', 2037, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lives:edit', '#', 'admin', '2025-12-21 14:08:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2041, '查询中学宣讲会的直播间删除', 2037, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lives:remove', '#', 'admin', '2025-12-21 14:08:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2042, '查询中学宣讲会的直播间导出', 2037, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lives:export', '#', 'admin', '2025-12-21 14:08:57', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2043, '认证资料', 3, 1, 'certification', 'system/certification/index', NULL, '', 1, 0, 'C', '0', '0', 'system:certification:list', '#', 'admin', '2025-12-21 15:59:54', '', NULL, '认证资料菜单');
INSERT INTO `sys_menu` VALUES (2044, '认证资料查询', 2043, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:query', '#', 'admin', '2025-12-21 15:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2045, '认证资料新增', 2043, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:add', '#', 'admin', '2025-12-21 15:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2046, '认证资料修改', 2043, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:edit', '#', 'admin', '2025-12-21 15:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2047, '认证资料删除', 2043, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:remove', '#', 'admin', '2025-12-21 15:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2048, '认证资料导出', 2043, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:export', '#', 'admin', '2025-12-21 15:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2049, '直播间信息', 3, 1, 'room', 'system/room/index', NULL, '', 1, 0, 'C', '0', '0', 'system:room:list', '#', 'admin', '2025-12-21 23:54:25', '', NULL, '直播间信息菜单');
INSERT INTO `sys_menu` VALUES (2050, '直播间信息查询', 2049, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:query', '#', 'admin', '2025-12-21 23:54:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2051, '直播间信息新增', 2049, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:add', '#', 'admin', '2025-12-21 23:54:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2052, '直播间信息修改', 2049, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:edit', '#', 'admin', '2025-12-21 23:54:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2053, '直播间信息删除', 2049, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:remove', '#', 'admin', '2025-12-21 23:54:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2054, '直播间信息导出', 2049, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:room:export', '#', 'admin', '2025-12-21 23:54:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2055, '宣讲会直播间和院校老师的关联表', 3, 1, 'teacher', 'system/teacher/index', NULL, '', 1, 0, 'C', '0', '0', 'system:teacher:list', '#', 'admin', '2025-12-22 18:55:08', '', NULL, '宣讲会直播间和院校老师的关联表菜单');
INSERT INTO `sys_menu` VALUES (2056, '宣讲会直播间和院校老师的关联表查询', 2055, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teacher:query', '#', 'admin', '2025-12-22 18:55:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2057, '宣讲会直播间和院校老师的关联表新增', 2055, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teacher:add', '#', 'admin', '2025-12-22 18:55:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2058, '宣讲会直播间和院校老师的关联表修改', 2055, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teacher:edit', '#', 'admin', '2025-12-22 18:55:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2059, '宣讲会直播间和院校老师的关联表删除', 2055, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teacher:remove', '#', 'admin', '2025-12-22 18:55:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2060, '宣讲会直播间和院校老师的关联表导出', 2055, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teacher:export', '#', 'admin', '2025-12-22 18:55:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2061, '学生咨询老师排队', 3, 1, 'queue', 'system/queue/index', NULL, '', 1, 0, 'C', '0', '0', 'system:queue:list', '#', 'admin', '2025-12-22 19:22:40', '', NULL, '学生咨询老师排队菜单');
INSERT INTO `sys_menu` VALUES (2062, '学生咨询老师排队查询', 2061, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:queue:query', '#', 'admin', '2025-12-22 19:22:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2063, '学生咨询老师排队新增', 2061, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:queue:add', '#', 'admin', '2025-12-22 19:22:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2064, '学生咨询老师排队修改', 2061, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:queue:edit', '#', 'admin', '2025-12-22 19:22:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2065, '学生咨询老师排队删除', 2061, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:queue:remove', '#', 'admin', '2025-12-22 19:22:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2066, '学生咨询老师排队导出', 2061, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:queue:export', '#', 'admin', '2025-12-22 19:22:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2067, '院校报名中学宣讲会的状态表', 3, 1, 'status', 'system/status/index', NULL, '', 1, 0, 'C', '0', '0', 'system:status:list', '#', 'admin', '2025-12-27 15:34:02', '', NULL, '院校报名中学宣讲会的状态表菜单');
INSERT INTO `sys_menu` VALUES (2068, '院校报名中学宣讲会的状态表查询', 2067, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:query', '#', 'admin', '2025-12-27 15:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2069, '院校报名中学宣讲会的状态表新增', 2067, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:add', '#', 'admin', '2025-12-27 15:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2070, '院校报名中学宣讲会的状态表修改', 2067, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:edit', '#', 'admin', '2025-12-27 15:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2071, '院校报名中学宣讲会的状态表删除', 2067, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:remove', '#', 'admin', '2025-12-27 15:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2072, '院校报名中学宣讲会的状态表导出', 2067, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:export', '#', 'admin', '2025-12-27 15:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2073, '中学在线咨询会信息', 3, 1, 'lecture', 'system/lecture/index', NULL, '', 1, 0, 'C', '0', '0', 'system:lecture:list', '#', 'admin', '2026-01-13 15:34:13', '', NULL, '中学在线咨询会信息菜单');
INSERT INTO `sys_menu` VALUES (2074, '中学在线咨询会信息查询', 2073, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lecture:query', '#', 'admin', '2026-01-13 15:34:13', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2075, '中学在线咨询会信息新增', 2073, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lecture:add', '#', 'admin', '2026-01-13 15:34:13', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2076, '中学在线咨询会信息修改', 2073, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lecture:edit', '#', 'admin', '2026-01-13 15:34:13', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2077, '中学在线咨询会信息删除', 2073, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lecture:remove', '#', 'admin', '2026-01-13 15:34:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2078, '中学在线咨询会信息导出', 2073, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:lecture:export', '#', 'admin', '2026-01-13 15:34:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2079, '中学信息', 3, 1, 'school', 'system/school/index', NULL, '', 1, 0, 'C', '0', '0', 'system:school:list', '#', 'admin', '2026-01-13 15:55:30', '', NULL, '中学信息菜单');
INSERT INTO `sys_menu` VALUES (2080, '中学信息查询', 2079, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:school:query', '#', 'admin', '2026-01-13 15:55:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2081, '中学信息新增', 2079, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:school:add', '#', 'admin', '2026-01-13 15:55:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2082, '中学信息修改', 2079, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:school:edit', '#', 'admin', '2026-01-13 15:55:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2083, '中学信息删除', 2079, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:school:remove', '#', 'admin', '2026-01-13 15:55:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2084, '中学信息导出', 2079, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:school:export', '#', 'admin', '2026-01-13 15:55:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2085, '认证资料', 3, 1, 'certification', 'system/certification/index', NULL, '', 1, 0, 'C', '0', '0', 'system:certification:list', '#', 'admin', '2026-01-14 17:50:07', '', NULL, '认证资料菜单');
INSERT INTO `sys_menu` VALUES (2086, '认证资料查询', 2085, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:query', '#', 'admin', '2026-01-14 17:50:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2087, '认证资料新增', 2085, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:add', '#', 'admin', '2026-01-14 17:50:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2088, '认证资料修改', 2085, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:edit', '#', 'admin', '2026-01-14 17:50:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2089, '认证资料删除', 2085, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:remove', '#', 'admin', '2026-01-14 17:50:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2090, '认证资料导出', 2085, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:certification:export', '#', 'admin', '2026-01-14 17:50:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2091, '院校报名中学宣讲会的状态表', 3, 1, 'status', 'system/status/index', NULL, '', 1, 0, 'C', '0', '0', 'system:status:list', '#', 'admin', '2026-01-15 20:37:18', '', NULL, '院校报名中学宣讲会的状态表菜单');
INSERT INTO `sys_menu` VALUES (2092, '院校报名中学宣讲会的状态表查询', 2091, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:query', '#', 'admin', '2026-01-15 20:37:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2093, '院校报名中学宣讲会的状态表新增', 2091, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:add', '#', 'admin', '2026-01-15 20:37:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2094, '院校报名中学宣讲会的状态表修改', 2091, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:edit', '#', 'admin', '2026-01-15 20:37:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2095, '院校报名中学宣讲会的状态表删除', 2091, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:remove', '#', 'admin', '2026-01-15 20:37:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2096, '院校报名中学宣讲会的状态表导出', 2091, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:status:export', '#', 'admin', '2026-01-15 20:37:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2097, '院校开放日', 3, 1, 'day', 'system/day/index', NULL, '', 1, 0, 'C', '0', '0', 'system:day:list', '#', 'admin', '2026-02-01 23:58:27', '', NULL, '院校开放日菜单');
INSERT INTO `sys_menu` VALUES (2098, '院校开放日查询', 2097, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:day:query', '#', 'admin', '2026-02-01 23:58:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2099, '院校开放日新增', 2097, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:day:add', '#', 'admin', '2026-02-01 23:58:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2100, '院校开放日修改', 2097, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:day:edit', '#', 'admin', '2026-02-01 23:58:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2101, '院校开放日删除', 2097, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:day:remove', '#', 'admin', '2026-02-01 23:58:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2102, '院校开放日导出', 2097, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:day:export', '#', 'admin', '2026-02-01 23:58:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2103, '学院信息', 3, 1, 'college', 'system/college/index', NULL, '', 1, 0, 'C', '0', '0', 'system:college:list', '#', 'admin', '2026-02-03 23:01:00', '', NULL, '学院信息菜单');
INSERT INTO `sys_menu` VALUES (2104, '学院信息查询', 2103, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:query', '#', 'admin', '2026-02-03 23:01:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2105, '学院信息新增', 2103, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:add', '#', 'admin', '2026-02-03 23:01:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2106, '学院信息修改', 2103, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:edit', '#', 'admin', '2026-02-03 23:01:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2107, '学院信息删除', 2103, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:remove', '#', 'admin', '2026-02-03 23:01:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2108, '学院信息导出', 2103, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:college:export', '#', 'admin', '2026-02-03 23:01:00', '', NULL, '');

-- ----------------------------
-- Table structure for sys_message
-- ----------------------------
DROP TABLE IF EXISTS `sys_message`;
CREATE TABLE `sys_message`  (
  `message_id` int NOT NULL AUTO_INCREMENT COMMENT '消息id',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息标题',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息内容',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息类型',
  `important` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息是否重要(0 非重要， 1 重要)',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '消息状态（0未读 1已读）',
  `handle_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处理状态（0为未处理，1为已处理）',
  `to_dept` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '接收用户类型（0高校 1学院 2中学 3个人 4审核员）',
  `to_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '接收用户名称',
  `to_id` int NULL DEFAULT NULL COMMENT '接收用户id',
  `from_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '发送者',
  `from_dept_id` int NULL DEFAULT NULL COMMENT '发送者单位id',
  `live_id` int NULL DEFAULT NULL COMMENT '高校直播宣讲会id',
  `lecture_id` int NULL DEFAULT NULL COMMENT '宣讲会id',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `update_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`message_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_message
-- ----------------------------
INSERT INTO `sys_message` VALUES (1, '华南师范大学附属中学邀请您参加宣讲会', '华南师范大学附属中学邀请您参加【探索STEM职业生涯，开启科学探索之旅】宣讲会，请及时处理。', '邀请', '1', '0', '0', '0', '清华大学', 1, 'sususu', NULL, NULL, 1, '2025-11-15 09:18:05', '2025-11-16 09:18:09', '2025-12-26 14:41:01', NULL, '2025-12-26 14:41:00', NULL);
INSERT INTO `sys_message` VALUES (2, '清华大学报名参加宣讲会', '清华大学申请报名参加【探索STEM职业生涯，开启科学探索之旅】宣讲会，请及时处理。', '大学报名中学宣讲会', '1', '0', '0', '2', '华南师范大学附属中学', NULL, 'sususu', NULL, NULL, 1, '2025-11-15 09:18:05', '2025-11-16 09:18:09', '2025-12-26 14:42:36', NULL, '2025-12-26 14:42:35', NULL);
INSERT INTO `sys_message` VALUES (3, '广东省实验中学邀请您参加宣讲会', '广东省实验中学邀请您参加【国际教育理念与升学路径规划】宣讲会,请及时处理。', '邀请', '1', '0', '0', '0', '上海交通大学', 10248, '清华大学', NULL, NULL, 7, '2024-03-20 19:00:00', '2024-03-20 21:00:00', '2026-01-16 15:30:16', NULL, '2026-01-16 15:30:14', NULL);
INSERT INTO `sys_message` VALUES (4, '广东省实验中学邀请您参加宣讲会', '广东省实验中学邀请您参加【国际教育理念与升学路径规划】宣讲会,请及时处理。', '邀请', '1', '0', '0', '0', '外交学院', 10040, '清华大学', NULL, NULL, 7, '2024-03-20 19:00:00', '2024-03-20 21:00:00', '2026-01-16 15:30:16', NULL, '2026-01-16 15:30:14', NULL);

-- ----------------------------
-- Table structure for sys_message_copy1
-- ----------------------------
DROP TABLE IF EXISTS `sys_message_copy1`;
CREATE TABLE `sys_message_copy1`  (
  `message_id` int NOT NULL AUTO_INCREMENT COMMENT '消息id',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息标题',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息内容',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息类型',
  `important` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息是否重要(0 非重要， 1 重要)',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '消息状态（0未读 1已读）',
  `handle_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处理状态（0为未处理，1为已处理）',
  `to_dept` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '接收用户类型（0高校 1学院 2中学 3个人 4审核员）',
  `to_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '接收用户名称',
  `to_id` int NULL DEFAULT NULL COMMENT '接收用户id',
  `from_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '发送者',
  `lecture_id` int NULL DEFAULT NULL COMMENT '宣讲会id',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `update_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`message_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '消息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_message_copy1
-- ----------------------------

-- ----------------------------
-- Table structure for sys_middle_label
-- ----------------------------
DROP TABLE IF EXISTS `sys_middle_label`;
CREATE TABLE `sys_middle_label`  (
  `middle_school_id` int NOT NULL AUTO_INCREMENT COMMENT '中学id',
  `label` int NULL DEFAULT NULL COMMENT '中学特色',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` datetime NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`middle_school_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_middle_label
-- ----------------------------

-- ----------------------------
-- Table structure for sys_middle_label_info
-- ----------------------------
DROP TABLE IF EXISTS `sys_middle_label_info`;
CREATE TABLE `sys_middle_label_info`  (
  `label_id` int NOT NULL AUTO_INCREMENT COMMENT '中学特色id',
  `label` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签名称',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` datetime NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`label_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_middle_label_info
-- ----------------------------

-- ----------------------------
-- Table structure for sys_middle_school
-- ----------------------------
DROP TABLE IF EXISTS `sys_middle_school`;
CREATE TABLE `sys_middle_school`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '中学id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学名称',
  `graduate_situation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '毕业生情况',
  `contacts` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系人',
  `introduce` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校简介',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学地址',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学邮箱',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学校徽',
  `level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校等级(国家示范级，省一级等)',
  `build_year` int NULL DEFAULT NULL COMMENT '中学创建时间',
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '广东省内地级市',
  `start_time` datetime NULL DEFAULT NULL COMMENT '咨询开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '咨询结束时间',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_middle_school
-- ----------------------------
INSERT INTO `sys_middle_school` VALUES (1, '广州市第八十九中学', NULL, NULL, NULL, ' 广东省广州市天河区天源路1219号', '020-37217550', 'GZ89405@163.com‌', NULL, NULL, 1919, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (2, '华南师范大学附属中学', NULL, NULL, NULL, '广东省广州市天河区中山大道西1号', '020-38630511', ' ‌public@hsfz.net.cn‌', NULL, NULL, 1888, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (3, '真光中学', NULL, NULL, NULL, ' 广东省广州市荔湾区培真路17号', '020-81698283', NULL, NULL, NULL, 1872, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (4, '广州中学', NULL, NULL, NULL, '广东省广州市天河区贤韵街5号', '020-87595728', 'gdgzzx@vip.163.com', NULL, NULL, 1963, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (5, '广州大学附属中学', NULL, NULL, NULL, '广东省广州市番禺区国医西路31号', '\r\n020-83801104', 'gdfzedu@163.com', NULL, NULL, 1948, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (6, '广东省实验中学', NULL, NULL, NULL, '广州市荔湾区龙溪大道省实路1号', '020-81505108', 'gdsyzxn@126.com', NULL, NULL, 1872, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (7, '广州市第十六中学', NULL, NULL, NULL, '广东省广州市越秀区中山二路37号', '\r\n020-37633227', 'gz16zhong@vip.163.com', NULL, NULL, 1934, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (8, '广州市第八十六中学', NULL, NULL, NULL, '广州市黄埔区大沙西路5号', '\r\n020-82277650', ' ‌13710827226@hotmail.com‌', NULL, NULL, 1956, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (9, '广东广雅中学', NULL, NULL, NULL, '广州市荔湾区广雅路1号', '81261232', 'gdgyzx@163.com ', NULL, NULL, 1888, '广州', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (10, '广州市第二中学', NULL, NULL, NULL, '广州市黄埔区水西路11号', '\r\n020-83563810', 'gzoffice@vip.163.com‌', NULL, NULL, 1930, '广州', NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_midshcool_lecture
-- ----------------------------
DROP TABLE IF EXISTS `sys_midshcool_lecture`;
CREATE TABLE `sys_midshcool_lecture`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '中学在线咨询ID',
  `schoolName` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '中学名',
  `schoolLogo` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学logo',
  `lectureTheme` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '中学在线咨询主题',
  `startTime` datetime NOT NULL COMMENT '开始时间',
  `endTime` datetime NOT NULL COMMENT '结束时间',
  `registration_deadline` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '报名截止时间',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '进入' COMMENT '中学在线咨询会状态,(报名咨询会 0， 报名已结束 1， 活动进行中 2， 活动已结束 3)',
  `city` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '中学所在城市',
  `schoolType` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '中学类型',
  `nature` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '办学性质',
  `level` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学校等级',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '中学在线咨询会信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_midshcool_lecture
-- ----------------------------
INSERT INTO `sys_midshcool_lecture` VALUES (1, '华南师范大学附属中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657138560541.jpg', '探索STEM职业生涯，开启科学探索之旅', '2025-11-15 09:18:05', '2025-11-16 09:18:09', NULL, '3', '广州', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (3, '石门中学', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmYn1GDlOJiH4NNLfyqcZVP4h9mqGRnn713w&s', '艺术与人文学科展示，培养创造性思维', '2024-03-16 15:30:00', '2024-03-16 17:30:00', NULL, '3', '佛山', '完全中学', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (4, '广州市第二中学', 'https://zxxkstatic.zxxk.com/mingxiao/skins/img/more-mx-bg.png', '商业与创业洞察，培养未来商业领袖', '2024-03-17 16:00:00', '2024-03-17 18:00:00', NULL, '3', '佛山', '普通高中', '公办', '省重点');
INSERT INTO `sys_midshcool_lecture` VALUES (5, '广州市执信中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657137290964.jpg', '医学与健康科学概览，探索生命奥秘', '2024-03-18 14:30:00', '2024-03-18 16:30:00', NULL, '3', '佛山', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (6, '广东广雅中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657135863679.jpg', '工程与技术未来，创新科技发展', '2024-03-19 15:00:00', '2024-03-19 17:00:00', NULL, '3', '深圳', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (7, '广东省实验中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657136423539.jpg', '国际教育理念与升学路径规划', '2024-03-20 19:00:00', '2024-03-20 21:00:00', NULL, '3', '广州', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (8, '广州市执信中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657137290964.jpg', '医学与健康科学概览，探索生命奥秘', '2024-03-18 14:30:00', '2024-03-18 16:30:00', NULL, '3', '佛山', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (9, '广州市执信中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657137290964.jpg', '医学与健康科学概览，探索生命奥秘', '2024-03-18 14:30:00', '2024-03-18 16:30:00', NULL, '3', '佛山', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (10, '广东广雅中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657135863679.jpg', '工程与技术未来，创新科技发展', '2024-03-19 15:00:00', '2024-03-19 17:00:00', NULL, '3', '深圳', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (11, '广东省实验中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657136423539.jpg', '国际教育理念与升学路径规划', '2024-03-20 19:00:00', '2024-03-20 21:00:00', NULL, '3', '广州', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (12, '广东广雅中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657135863679.jpg', '工程与技术未来，创新科技发展', '2024-03-19 15:00:00', '2024-03-19 17:00:00', NULL, '3', '深圳', '普通高中', '公办', '国家级示范性');
INSERT INTO `sys_midshcool_lecture` VALUES (13, '广东省实验中学', 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657136423539.jpg', '国际教育理念与升学路径规划', '2024-03-20 19:00:00', '2027-03-20 21:00:00', NULL, '2', '广州', '普通高中', '公办', '国家级示范性');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2025-10-01 02:32:41', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2025-10-01 02:32:41', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_openLive_teacher
-- ----------------------------
DROP TABLE IF EXISTS `sys_openLive_teacher`;
CREATE TABLE `sys_openLive_teacher`  (
  `open_live_id` int NOT NULL COMMENT '开放日直播id',
  `teacher_id` int NOT NULL COMMENT '老师id',
  `college_id` int NULL DEFAULT NULL COMMENT '学院id',
  `line_length` bigint NULL DEFAULT NULL COMMENT '排队人数',
  `live_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播链接',
  `viewer_count` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '观看人数',
  `max_viewers` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '最大观看人数限制',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播描述',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '状态(0 下线,1 忙碌,2 在线)',
  PRIMARY KEY (`open_live_id`, `teacher_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_openLive_teacher
-- ----------------------------

-- ----------------------------
-- Table structure for sys_open_college
-- ----------------------------
DROP TABLE IF EXISTS `sys_open_college`;
CREATE TABLE `sys_open_college`  (
  `open_day_id` int NOT NULL COMMENT '开放日id',
  `college_id` int NOT NULL COMMENT '学院id',
  PRIMARY KEY (`open_day_id`, `college_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_open_college
-- ----------------------------
INSERT INTO `sys_open_college` VALUES (1, 102);
INSERT INTO `sys_open_college` VALUES (1, 103);
INSERT INTO `sys_open_college` VALUES (2, 3);
INSERT INTO `sys_open_college` VALUES (2, 101);
INSERT INTO `sys_open_college` VALUES (3, 4);
INSERT INTO `sys_open_college` VALUES (3, 105);
INSERT INTO `sys_open_college` VALUES (4, 1);
INSERT INTO `sys_open_college` VALUES (4, 2);
INSERT INTO `sys_open_college` VALUES (4, 5);
INSERT INTO `sys_open_college` VALUES (5, 6);
INSERT INTO `sys_open_college` VALUES (5, 7);
INSERT INTO `sys_open_college` VALUES (6, 102);
INSERT INTO `sys_open_college` VALUES (6, 103);
INSERT INTO `sys_open_college` VALUES (6, 106);
INSERT INTO `sys_open_college` VALUES (6, 107);
INSERT INTO `sys_open_college` VALUES (7, 3);
INSERT INTO `sys_open_college` VALUES (7, 101);
INSERT INTO `sys_open_college` VALUES (7, 108);
INSERT INTO `sys_open_college` VALUES (8, 4);
INSERT INTO `sys_open_college` VALUES (8, 106);
INSERT INTO `sys_open_college` VALUES (8, 109);
INSERT INTO `sys_open_college` VALUES (9, 1);
INSERT INTO `sys_open_college` VALUES (9, 2);
INSERT INTO `sys_open_college` VALUES (9, 5);
INSERT INTO `sys_open_college` VALUES (9, 110);
INSERT INTO `sys_open_college` VALUES (10, 6);
INSERT INTO `sys_open_college` VALUES (10, 7);
INSERT INTO `sys_open_college` VALUES (10, 111);

-- ----------------------------
-- Table structure for sys_open_day
-- ----------------------------
DROP TABLE IF EXISTS `sys_open_day`;
CREATE TABLE `sys_open_day`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '开放日id',
  `university_id` int NULL DEFAULT NULL COMMENT '院校id',
  `university_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校名称',
  `start_time` datetime NULL DEFAULT NULL COMMENT '活动开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '活动结束时间',
  `registration_deadline` datetime NULL DEFAULT NULL COMMENT '报名截止时间',
  `leader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '开放日描述',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '开放日状态(未开始 0，报名已截止 1，进行中 2，已结束3)',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '开放日标题',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `update_by` datetime NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_open_day
-- ----------------------------
INSERT INTO `sys_open_day` VALUES (1, 1, '清华大学', '2026-03-15 09:00:00', '2026-03-15 17:00:00', '2026-03-10 18:00:00', '张老师', '清华大学春季校园开放日，欢迎广大考生和家长前来参观交流', '0', '清华大学2026年春季校园开放日', '2026-02-01 10:00:00', 'admin', '2026-02-01 10:00:00', '2026-02-01 10:00:00');
INSERT INTO `sys_open_day` VALUES (2, 10001, '北京大学', '2026-03-22 08:30:00', '2026-03-22 16:30:00', '2026-03-17 17:00:00', '李老师', '北京大学综合招生咨询会，各院系教授现场答疑', '0', '北京大学校园开放日暨招生咨询会', '2026-02-02 14:30:00', 'admin', '2026-02-02 14:30:00', '2026-02-02 14:30:00');
INSERT INTO `sys_open_day` VALUES (3, 10246, '复旦大学', '2026-04-05 09:30:00', '2026-04-05 17:30:00', '2026-03-31 18:00:00', '王老师', '复旦大学开放日活动，包含校园参观、专业介绍、实验室体验', '0', '复旦大学2026年春季开放日', '2026-02-03 09:15:00', 'admin', '2026-02-03 09:15:00', '2026-02-03 09:15:00');
INSERT INTO `sys_open_day` VALUES (4, 10248, '上海交通大学', '2026-04-12 08:00:00', '2026-04-12 18:00:00', '2026-04-07 20:00:00', '陈老师', '交大开放日全天活动，包含招生政策解读、学生社团展示', '0', '上海交通大学校园开放日', '2026-02-04 16:20:00', 'admin', '2026-02-04 16:20:00', '2026-02-04 16:20:00');
INSERT INTO `sys_open_day` VALUES (5, 1005, '浙江大学', '2026-04-18 10:00:00', '2026-04-18 18:00:00', '2026-04-13 17:00:00', '赵老师', '浙大紫金港校区开放日，体验创新人才培养模式', '0', '浙江大学校园开放日活动', '2026-02-05 11:45:00', 'admin', '2026-02-05 11:45:00', '2026-02-05 11:45:00');
INSERT INTO `sys_open_day` VALUES (6, 1, '清华大学', '2026-05-10 09:00:00', '2026-05-10 17:00:00', '2026-05-05 18:00:00', '刘老师', '清华大学夏季开放日，重点展示科研成果', '0', '清华大学夏季科研开放日', '2026-02-07 00:40:46', 'admin', '2026-02-07 00:40:46', '2026-02-07 00:40:46');
INSERT INTO `sys_open_day` VALUES (7, 10001, '北京大学', '2026-05-20 08:30:00', '2026-05-20 16:30:00', '2026-05-15 17:00:00', '周老师', '北京大学人文社科专场开放日', '0', '北京大学人文社科开放日', '2026-02-07 00:40:46', 'admin', '2026-02-07 00:40:46', '2026-02-07 00:40:46');
INSERT INTO `sys_open_day` VALUES (8, 10246, '复旦大学', '2026-06-08 09:30:00', '2026-06-08 17:30:00', '2026-06-03 18:00:00', '吴老师', '复旦大学医学专场开放日', '0', '复旦大学医学开放日', '2026-02-07 00:40:46', 'admin', '2026-02-07 00:40:46', '2026-02-07 00:40:46');
INSERT INTO `sys_open_day` VALUES (9, 10248, '上海交通大学', '2026-06-15 08:00:00', '2026-06-15 18:00:00', '2026-06-10 20:00:00', '郑老师', '上海交通大学工程类专场', '0', '上海交通大学工程类开放日', '2026-02-07 00:40:46', 'admin', '2026-02-07 00:40:46', '2026-02-07 00:40:46');
INSERT INTO `sys_open_day` VALUES (10, 1005, '浙江大学', '2026-06-25 10:00:00', '2026-06-25 18:00:00', '2026-06-20 17:00:00', '钱老师', '浙江大学信息技术专场', '0', '浙江大学信息技术开放日', '2026-02-07 00:40:46', 'admin', '2026-02-07 00:40:46', '2026-02-07 00:40:46');

-- ----------------------------
-- Table structure for sys_open_liveRoom
-- ----------------------------
DROP TABLE IF EXISTS `sys_open_liveRoom`;
CREATE TABLE `sys_open_liveRoom`  (
  `id` int NOT NULL COMMENT '开放日学院直播间id',
  `college_id` int NOT NULL COMMENT '学院id',
  `college_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院名称',
  `university_id` int NULL DEFAULT NULL COMMENT '院校id',
  `university_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校名称(所属单位名称)',
  `live_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播类型',
  `leader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播负责人',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '直播描述',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主播姓名',
  `user_id` bigint NULL DEFAULT NULL COMMENT '主播用户ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '直播标题',
  `cover_url` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面URL',
  `stream_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '推流密钥',
  `stream_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '推流地址',
  `hls_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HLS播放地址',
  `flv_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HTTP-FLV播放地址',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态：0未开播 1直播中 2直播结束',
  `view_count` bigint NOT NULL DEFAULT 0 COMMENT '观看人数',
  `like_count` bigint NOT NULL DEFAULT 0 COMMENT '点赞数',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开播时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `update_by` datetime NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`id`, `college_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_open_liveRoom
-- ----------------------------

-- ----------------------------
-- Table structure for sys_open_teacher
-- ----------------------------
DROP TABLE IF EXISTS `sys_open_teacher`;
CREATE TABLE `sys_open_teacher`  (
  `open_id` int NOT NULL COMMENT '开放日id',
  `teacher_id` int NOT NULL COMMENT '老师id',
  PRIMARY KEY (`open_id`, `teacher_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_open_teacher
-- ----------------------------

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 457 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '菜单管理', 3, 'com.ruoyi.system.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/4', '127.0.0.1', '内网IP', '4', '{\"msg\":\"菜单已分配,不允许删除\",\"code\":601}', 0, NULL, '2025-10-01 14:21:59', 7);
INSERT INTO `sys_oper_log` VALUES (101, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-10-01 02:32:38\",\"icon\":\"guide\",\"isCache\":\"0\",\"isFrame\":\"0\",\"menuId\":4,\"menuName\":\"若依官网\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"http://ruoyi.vip\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 14:22:22', 12);
INSERT INTO `sys_oper_log` VALUES (102, '菜单管理', 3, 'com.ruoyi.system.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/4', '127.0.0.1', '内网IP', '4', '{\"msg\":\"菜单已分配,不允许删除\",\"code\":601}', 0, NULL, '2025-10-01 14:23:25', 3);
INSERT INTO `sys_oper_log` VALUES (103, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 14:59:44', 70);
INSERT INTO `sys_oper_log` VALUES (104, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"university\",\"className\":\"SysUniversity\",\"columns\":[{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校ID\",\"columnId\":1,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityName\",\"columnComment\":\"院校名称\",\"columnId\":2,\"columnName\":\"university_name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"universityName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityCode\",\"columnComment\":\"院校代码\",\"columnId\":3,\"columnName\":\"university_code\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityCode\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityType\",\"columnComment\":\"院校类型\",\"columnId\":4,\"columnName\":\"university_type\",\"columnType\":\"enum(\'综合\',\'理工\',\'师范\',\'财经\',\'医药\',\'农林\',\'艺术\',\'体育\',\'军事\',\'其他\')\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":f', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:01:44', 46);
INSERT INTO `sys_oper_log` VALUES (105, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university\"}', NULL, 0, NULL, '2025-10-01 15:02:02', 35);
INSERT INTO `sys_oper_log` VALUES (106, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"university\",\"perms\":\"system:university:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:15:36', 7);
INSERT INTO `sys_oper_log` VALUES (107, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"university\",\"perms\":\"system:university:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:19:04', 6);
INSERT INTO `sys_oper_log` VALUES (108, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"university\",\"perms\":\"system:university:list\",\"routeName\":\"university\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:20:43', 8);
INSERT INTO `sys_oper_log` VALUES (109, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"system/university/index\",\"perms\":\"system:university:list\",\"routeName\":\"university\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:28:35', 12);
INSERT INTO `sys_oper_log` VALUES (110, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"university\",\"perms\":\"system:university:list\",\"routeName\":\"\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"修改菜单\'院校管理\'失败，上级菜单不能选择自己\",\"code\":500}', 0, NULL, '2025-10-01 15:32:09', 3);
INSERT INTO `sys_oper_log` VALUES (111, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1,\"path\":\"university\",\"perms\":\"system:university:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:32:18', 13);
INSERT INTO `sys_oper_log` VALUES (112, '菜单管理', 2, 'com.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1,\"path\":\"university\",\"perms\":\"system:university:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:36:27', 10);
INSERT INTO `sys_oper_log` VALUES (113, '角色管理', 2, 'com.ruoyi.system.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":true,\"createTime\":\"2025-10-01 02:32:38\",\"dataScope\":\"1\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,2000,2001,2002,2003,2004,2005],\"params\":{},\"remark\":\"超级管理员\",\"roleId\":1,\"roleKey\":\"admin\",\"roleName\":\"超级管理员\",\"roleSort\":1,\"status\":\"0\"}', NULL, 1, '不允许操作超级管理员角色', '2025-10-01 15:38:41', 3);
INSERT INTO `sys_oper_log` VALUES (114, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 15:13:30\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":10,\"params\":{},\"parentId\":1,\"path\":\"university\",\"perms\":\"system:university:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 15:49:59', 16);
INSERT INTO `sys_oper_log` VALUES (115, '菜单管理', 3, 'com.ruoyi.system.controller.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2000', '127.0.0.1', '内网IP', '2000', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', 0, NULL, '2025-10-01 15:51:50', 3);
INSERT INTO `sys_oper_log` VALUES (116, '菜单管理', 1, 'com.ruoyi.system.controller.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/user/index\",\"createBy\":\"admin\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"院校\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":3,\"path\":\"university\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 16:14:06', 28);
INSERT INTO `sys_oper_log` VALUES (117, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 16:14:06\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"院校\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":3,\"path\":\"university\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 16:14:42', 16);
INSERT INTO `sys_oper_log` VALUES (118, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 16:14:06\",\"icon\":\"chart\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"院校\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":3,\"path\":\"university\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 16:15:29', 16);
INSERT INTO `sys_oper_log` VALUES (119, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university\"}', NULL, 0, NULL, '2025-10-01 16:18:28', 89);
INSERT INTO `sys_oper_log` VALUES (120, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"university\",\"className\":\"SysUniversity\",\"columns\":[{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校ID\",\"columnId\":1,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-10-01 15:01:44\",\"usableColumn\":false},{\"capJavaField\":\"UniversityName\",\"columnComment\":\"院校名称\",\"columnId\":2,\"columnName\":\"university_name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"universityName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-10-01 15:01:44\",\"usableColumn\":false},{\"capJavaField\":\"UniversityCode\",\"columnComment\":\"院校代码\",\"columnId\":3,\"columnName\":\"university_code\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityCode\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-10-01 15:01:44\",\"usableColumn\":false},{\"capJavaField\":\"UniversityType\",\"columnComment\":\"院校类型\",\"columnId\":4,\"columnName\":\"university_type\",\"columnType\":\"enum(\'综合\',\'理工\',\'师范\',\'财经\',\'医药\',\'农林\',\'艺术\',\'体育\',\'军事\',\'其他\')\",\"createB', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 16:18:49', 51);
INSERT INTO `sys_oper_log` VALUES (121, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"university\",\"className\":\"SysUniversity\",\"columns\":[{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校ID\",\"columnId\":1,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-10-01 16:18:49\",\"usableColumn\":false},{\"capJavaField\":\"UniversityName\",\"columnComment\":\"院校名称\",\"columnId\":2,\"columnName\":\"university_name\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"universityName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-10-01 16:18:49\",\"usableColumn\":false},{\"capJavaField\":\"UniversityCode\",\"columnComment\":\"院校代码\",\"columnId\":3,\"columnName\":\"university_code\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 14:59:44\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityCode\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-10-01 16:18:49\",\"usableColumn\":false},{\"capJavaField\":\"UniversityType\",\"columnComment\":\"院校类型\",\"columnId\":4,\"columnName\":\"university_type\",\"columnType\":\"enum(\'综合\',\'理工\',\'师范\',\'财经\',\'医药\',\'农林\',\'艺术\',\'体育\',\'军事\',\'其他\')\",\"createB', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 16:45:12', 62);
INSERT INTO `sys_oper_log` VALUES (122, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 16:14:06\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"university\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 16:47:40', 18);
INSERT INTO `sys_oper_log` VALUES (123, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 16:14:06\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"university\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 16:48:11', 15);
INSERT INTO `sys_oper_log` VALUES (124, '参数管理', 2, 'com.ruoyi.system.controller.SysConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configId\":4,\"configKey\":\"sys.account.captchaEnabled\",\"configName\":\"账号自助-验证码开关\",\"configType\":\"Y\",\"configValue\":\"false\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 02:32:41\",\"params\":{},\"remark\":\"是否开启验证码功能（true开启，false关闭）\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 18:04:34', 20);
INSERT INTO `sys_oper_log` VALUES (125, '参数管理', 2, 'com.ruoyi.system.controller.SysConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configId\":5,\"configKey\":\"sys.account.registerUser\",\"configName\":\"账号自助-是否开启用户注册功能\",\"configType\":\"Y\",\"configValue\":\"true\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 02:32:41\",\"params\":{},\"remark\":\"是否开启注册用户功能（true开启，false关闭）\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 18:05:12', 19);
INSERT INTO `sys_oper_log` VALUES (126, '参数管理', 2, 'com.ruoyi.system.controller.SysConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configId\":5,\"configKey\":\"sys.account.registerUser\",\"configName\":\"账号自助-是否开启用户注册功能\",\"configType\":\"Y\",\"configValue\":\"false\",\"createBy\":\"admin\",\"createTime\":\"2025-10-01 02:32:41\",\"params\":{},\"remark\":\"是否开启注册用户功能（true开启，false关闭）\",\"updateBy\":\"admin\",\"updateTime\":\"2025-10-01 18:05:11\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-01 18:05:44', 16);
INSERT INTO `sys_oper_log` VALUES (127, '个人信息', 2, 'com.ruoyi.system.controller.SysProfileController.updateProfile()', 'PUT', 1, 'admin', '研发部门', '/system/user/profile', '127.0.0.1', '内网IP', '{\"admin\":false,\"email\":\"ry@163.com\",\"nickName\":\"admin\",\"params\":{},\"phonenumber\":\"15888888888\",\"sex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-03 17:53:41', 17);
INSERT INTO `sys_oper_log` VALUES (128, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 16:14:06\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"院校管理\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"system/university/index\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-18 10:12:08', 17);
INSERT INTO `sys_oper_log` VALUES (129, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 16:14:06\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"university\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-18 10:13:19', 8);
INSERT INTO `sys_oper_log` VALUES (130, '菜单管理', 2, 'com.ruoyi.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/university/index\",\"createTime\":\"2025-10-01 16:14:06\",\"icon\":\"education\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2006,\"menuName\":\"院校管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"system/university\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-18 10:37:14', 11);
INSERT INTO `sys_oper_log` VALUES (131, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\ruoyi\\uploadPath\\upload\\university\\1.喀什大学2025年第三批面向社会公开招聘事业单位工作人员岗位表.xlsx (系统找不到指定的路径。)', '2025-10-19 20:19:09', 94377);
INSERT INTO `sys_oper_log` VALUES (132, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\ruoyi\\uploadPath\\upload\\university\\1.喀什大学2025年第三批面向社会公开招聘事业单位工作人员岗位表.xlsx (系统找不到指定的路径。)', '2025-10-19 20:26:45', 64503);
INSERT INTO `sys_oper_log` VALUES (133, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-19 20:28:19', 42097);
INSERT INTO `sys_oper_log` VALUES (134, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-19 23:09:57', 13);
INSERT INTO `sys_oper_log` VALUES (135, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-19 23:10:55', 4);
INSERT INTO `sys_oper_log` VALUES (136, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876898870.xlsx (系统找不到指定的路径。)', '2025-10-19 23:14:35', 13);
INSERT INTO `sys_oper_log` VALUES (137, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 00:09:45', 8);
INSERT INTO `sys_oper_log` VALUES (138, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 00:11:05', 2);
INSERT INTO `sys_oper_log` VALUES (139, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 00:22:27', 4);
INSERT INTO `sys_oper_log` VALUES (140, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 00:23:48', 6);
INSERT INTO `sys_oper_log` VALUES (141, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 00:23:59', 2);
INSERT INTO `sys_oper_log` VALUES (142, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"处理失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'id\' cannot be null\\r\\n### The error may exist in file [D:\\\\SchoolProject\\\\RuoYi-Vue\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\SysUniversityMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversityBatch-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into sys_university         (         name,         province_id,         id,         university_type,         department,         eucational_level,         professional_type,         address,         email,         phone,         web_address,         build_year,         area,         leader         )         values                        (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?   ', 0, NULL, '2025-10-20 00:29:03', 451);
INSERT INTO `sys_oper_log` VALUES (143, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"处理失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'id\' cannot be null\\r\\n### The error may exist in file [D:\\\\SchoolProject\\\\RuoYi-Vue\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\SysUniversityMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversityBatch-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into sys_university         (         name,         province_id,         id,         university_type,         department,         eucational_level,         professional_type,         address,         email,         phone,         web_address,         build_year,         area,         leader         )         values                        (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?   ', 0, NULL, '2025-10-20 00:34:31', 820);
INSERT INTO `sys_oper_log` VALUES (144, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"处理失败: \\r\\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'id\' at row 1\\r\\n### The error may exist in file [D:\\\\SchoolProject\\\\RuoYi-Vue\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\SysUniversityMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversityBatch-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into sys_university         (         name,         province_id,         id,         university_type,         department,         eucational_level,         professional_type,         address,         email,         phone,         web_address,         build_year,         area,         leader         )         values                        (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?', 0, NULL, '2025-10-20 00:37:31', 1033);
INSERT INTO `sys_oper_log` VALUES (145, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"处理失败: \\r\\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'id\' at row 1\\r\\n### The error may exist in file [D:\\\\SchoolProject\\\\RuoYi-Vue\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\SysUniversityMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversityBatch-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into sys_university         (         name,         province_id,         id,         university_type,         department,         eucational_level,         professional_type,         address,         email,         phone,         web_address,         build_year,         area,         leader         )         values                        (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?', 0, NULL, '2025-10-20 00:41:34', 698);
INSERT INTO `sys_oper_log` VALUES (146, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"成功导入 0 条记录\",\"code\":200}', 0, NULL, '2025-10-20 00:44:05', 981);
INSERT INTO `sys_oper_log` VALUES (147, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"所有记录插入失败，请检查数据格式或数据库连接\",\"code\":500}', 0, NULL, '2025-10-20 00:49:31', 1196);
INSERT INTO `sys_oper_log` VALUES (148, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"所有记录插入失败，请检查数据格式或数据库连接\",\"code\":500}', 0, NULL, '2025-10-20 00:51:16', 1365);
INSERT INTO `sys_oper_log` VALUES (149, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 00:54:56', 12);
INSERT INTO `sys_oper_log` VALUES (150, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 01:02:30', 3);
INSERT INTO `sys_oper_log` VALUES (151, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 01:05:28', 6);
INSERT INTO `sys_oper_log` VALUES (152, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 12:49:56', 858);
INSERT INTO `sys_oper_log` VALUES (153, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 12:50:10', 32);
INSERT INTO `sys_oper_log` VALUES (154, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 12:55:46', 1071);
INSERT INTO `sys_oper_log` VALUES (155, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:04:43', 1042);
INSERT INTO `sys_oper_log` VALUES (156, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 13:06:10', 7);
INSERT INTO `sys_oper_log` VALUES (157, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 13:07:46', 2);
INSERT INTO `sys_oper_log` VALUES (158, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/1', '127.0.0.1', '内网IP', '[1]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:25:30', 41);
INSERT INTO `sys_oper_log` VALUES (159, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"university_label\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:26:44', 62);
INSERT INTO `sys_oper_log` VALUES (160, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"label_info\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:26:52', 39);
INSERT INTO `sys_oper_log` VALUES (161, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:26:58', 72);
INSERT INTO `sys_oper_log` VALUES (162, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/3', '127.0.0.1', '内网IP', '[3]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:29:03', 10);
INSERT INTO `sys_oper_log` VALUES (163, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/2', '127.0.0.1', '内网IP', '[2]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:29:06', 12);
INSERT INTO `sys_oper_log` VALUES (164, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"university_label\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:29:19', 23);
INSERT INTO `sys_oper_log` VALUES (165, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"label_info\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:29:29', 34);
INSERT INTO `sys_oper_log` VALUES (166, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/6', '127.0.0.1', '内网IP', '[6]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:29:53', 14);
INSERT INTO `sys_oper_log` VALUES (167, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"label_info\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:30:06', 26);
INSERT INTO `sys_oper_log` VALUES (168, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"label\",\"className\":\"UniversityLabel\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":40,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-20 13:29:19\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"学校id\",\"columnId\":41,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-20 13:29:19\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LabelId\",\"columnComment\":\"标签id\",\"columnId\":42,\"columnName\":\"label_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-20 13:29:19\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"labelId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":false,\"functionAuthor\":\"subingbo\",\"functionName\":\"关联院校和标签\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":true,\"subTableFkName\":\"id\",\"subTableName\":\"label_info\",\"tableComment\":\"院校与标签的连接表\",\"tableId\":5,\"tableName\":\"university_label\",\"tplCategory\":\"sub\",\"tplWebT', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:31:56', 38);
INSERT INTO `sys_oper_log` VALUES (169, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"university_label\"}', NULL, 0, NULL, '2025-10-20 13:32:05', 236);
INSERT INTO `sys_oper_log` VALUES (170, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_college\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:47:53', 95);
INSERT INTO `sys_oper_log` VALUES (171, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_college\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:47:59', 91);
INSERT INTO `sys_oper_log` VALUES (172, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"college\",\"className\":\"SysUniversityCollege\",\"columns\":[{\"capJavaField\":\"CollegeId\",\"columnComment\":\"学院id\",\"columnId\":48,\"columnName\":\"college_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-20 13:47:53\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":49,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-20 13:47:53\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":false,\"functionAuthor\":\"subingbo\",\"functionName\":\"关联院校与学院\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":true,\"subTableFkName\":\"college_id\",\"subTableName\":\"sys_college\",\"tableComment\":\"学院与院校的关联表\",\"tableId\":8,\"tableName\":\"sys_university_college\",\"tplCategory\":\"sub\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-20 13:48:58', 43);
INSERT INTO `sys_oper_log` VALUES (173, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_college\"}', NULL, 0, NULL, '2025-10-20 13:49:03', 223);
INSERT INTO `sys_oper_log` VALUES (174, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"university_label\"}', NULL, 0, NULL, '2025-10-20 14:17:12', 296);
INSERT INTO `sys_oper_log` VALUES (175, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_college\"}', NULL, 0, NULL, '2025-10-20 14:17:55', 38);
INSERT INTO `sys_oper_log` VALUES (176, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'java.io.FileNotFoundException: D:\\home\\ruoyi\\uploadPath\\upload\\university\\simpleWrite1760876819725.xlsx (系统找不到指定的路径。)', '2025-10-20 14:39:07', 15);
INSERT INTO `sys_oper_log` VALUES (177, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'org.apache.tomcat.util.http.fileupload.FileUploadException: Cannot write uploaded file to disk!', '2025-10-20 14:41:56', 5);
INSERT INTO `sys_oper_log` VALUES (178, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'org.apache.tomcat.util.http.fileupload.FileUploadException: Cannot write uploaded file to disk!', '2025-10-20 14:43:40', 3);
INSERT INTO `sys_oper_log` VALUES (179, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'org.apache.tomcat.util.http.fileupload.FileUploadException: Cannot write uploaded file to disk!', '2025-10-20 15:04:27', 17);
INSERT INTO `sys_oper_log` VALUES (180, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'org.apache.tomcat.util.http.fileupload.FileUploadException: Cannot write uploaded file to disk!', '2025-10-20 15:05:53', 16);
INSERT INTO `sys_oper_log` VALUES (181, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'org.apache.tomcat.util.http.fileupload.FileUploadException: Cannot write uploaded file to disk!', '2025-10-20 15:10:51', 14);
INSERT INTO `sys_oper_log` VALUES (182, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'org.apache.tomcat.util.http.fileupload.FileUploadException: Cannot write uploaded file to disk!', '2025-10-20 15:11:03', 4);
INSERT INTO `sys_oper_log` VALUES (183, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'org.apache.tomcat.util.http.fileupload.FileUploadException: Cannot write uploaded file to disk!', '2025-10-20 15:12:01', 16);
INSERT INTO `sys_oper_log` VALUES (184, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, 'C:\\Users\\苏秉铂w\\AppData\\Local\\Temp\\tomcat.8080.5640513243551547667\\work\\Tomcat\\localhost\\ROOT\\upload_3c5e6ed5_d1d6_4429_9386_3b0f0de04d6b_00000000.tmp', '2025-10-20 15:23:39', 18);
INSERT INTO `sys_oper_log` VALUES (185, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/4', '127.0.0.1', '内网IP', '[4]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-24 12:58:08', 29);
INSERT INTO `sys_oper_log` VALUES (186, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-24 12:58:14', 103);
INSERT INTO `sys_oper_log` VALUES (187, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"university\",\"className\":\"SysUniversity\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"学校编号\",\"columnId\":60,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-24 12:58:14\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"学校名\",\"columnId\":61,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-24 12:58:14\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ProvinceId\",\"columnComment\":\"省份id\",\"columnId\":62,\"columnName\":\"province_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-24 12:58:14\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"provinceId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Department\",\"columnComment\":\"所属部位，教育部等\",\"columnId\":63,\"columnName\":\"department\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-24 12:58:14\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"jav', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-24 12:59:07', 115);
INSERT INTO `sys_oper_log` VALUES (188, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university\"}', NULL, 0, NULL, '2025-10-24 12:59:12', 184);
INSERT INTO `sys_oper_log` VALUES (189, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'2006\' for key \'sys_university.PRIMARY\'\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\SysUniversityMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversityBatch-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_university         (         name,         province_id,         id,         university_type,         department,         eucational_level,         professional_type,         address,         email,         phone,         web_address,         build_year,         area,         leader         )         values                        (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )          ,              (             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?             )     ', '2025-10-24 13:26:38', 491);
INSERT INTO `sys_oper_log` VALUES (190, '实现批量上传', 2, 'com.ruoyi.system.controller.SysUniversityController.excelUpload()', 'POST', 1, 'admin', '研发部门', '/system/university/excelUpload', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-10-24 13:29:50', 36);
INSERT INTO `sys_oper_log` VALUES (191, '校徽上传', 2, 'com.ruoyi.system.controller.SysUniversityController.uploadBadge()', 'POST', 1, 'admin', '研发部门', '/system/university/uploadBadge', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/university/badges/university_badge_1761364630339.jpeg\",\"fileName\":\"university_badge_1761364630339.jpeg\",\"code\":200,\"filePath\":\"/profile/university/badges/university_badge_1761364630339.jpeg\"}', 0, NULL, '2025-10-25 11:57:10', 19);
INSERT INTO `sys_oper_log` VALUES (192, '校徽上传', 2, 'com.ruoyi.system.controller.SysUniversityController.uploadBadge()', 'POST', 1, 'admin', '研发部门', '/system/university/uploadBadge', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile/university/badges/university_badge_1761397677533.jpeg\",\"fileName\":\"university_badge_1761397677533.jpeg\",\"code\":200,\"filePath\":\"/profile/university/badges/university_badge_1761397677533.jpeg\"}', 0, NULL, '2025-10-25 21:07:56', 15);
INSERT INTO `sys_oper_log` VALUES (193, '校徽上传', 2, 'com.ruoyi.system.controller.SysUniversityController.uploadBadge()', 'POST', 1, 'admin', '研发部门', '/system/university/uploadBadge', '127.0.0.1', '内网IP', '{\"id\":\"2099\"}', '{\"msg\":\"上传失败: \\r\\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'su.id\' in \'where clause\'\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\SysUniversityMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.updateSysUniversity-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: update sys_university          SET name = ?,             province_id = ?,             department = ?,             eucational_level = ?,             professional_type = ?,             university_type = ?,             address = ?,             email = ?,             phone = ?,             web_address = ?,             build_year = ?,             area = ?,             leader = ?,             logo = ?          where su.id = ?\\r\\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'su.id\' in \'where clause\'\\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'su.id\' in \'where clause\'\",\"code\":500}', 0, NULL, '2025-10-26 22:51:50', 228);
INSERT INTO `sys_oper_log` VALUES (194, '校徽上传', 2, 'com.ruoyi.system.controller.SysUniversityController.uploadBadge()', 'POST', 1, 'admin', '研发部门', '/system/university/uploadBadge', '127.0.0.1', '内网IP', '{\"id\":\"2099\"}', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile//2025/10/26/奶龙_20251026225354A001.jpeg\",\"fileName\":\"奶龙.jpeg\",\"code\":200,\"filePath\":\"/profile//2025/10/26/奶龙_20251026225354A001.jpeg\"}', 0, NULL, '2025-10-26 22:53:54', 177);
INSERT INTO `sys_oper_log` VALUES (195, '校徽上传', 2, 'com.ruoyi.system.controller.SysUniversityController.uploadBadge()', 'POST', 1, 'admin', '研发部门', '/system/university/uploadBadge', '127.0.0.1', '内网IP', '{\"id\":\"2098\"}', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile//2025/10/26/奶龙_20251026230209A001.jpeg\",\"fileName\":\"奶龙.jpeg\",\"code\":200,\"filePath\":\"/profile//2025/10/26/奶龙_20251026230209A001.jpeg\"}', 0, NULL, '2025-10-26 23:02:09', 129);
INSERT INTO `sys_oper_log` VALUES (196, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"department\":\"教育部\",\"id\":1,\"name\":\"广州大学\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-02 20:48:51', 70);
INSERT INTO `sys_oper_log` VALUES (197, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"labelInfo\",\"className\":\"LabelInfo\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"标签id\",\"columnId\":46,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-10-20 13:30:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Label\",\"columnComment\":\"标签，军校，保研资格，国际本科\",\"columnId\":47,\"columnName\":\"label\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-10-20 13:30:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"label\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":true,\"functionAuthor\":\"subingbo\",\"functionName\":\"查询标签信息\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":false,\"tableComment\":\"标签信息\",\"tableId\":7,\"tableName\":\"label_info\",\"tplCategory\":\"crud\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-05 13:34:22', 61);
INSERT INTO `sys_oper_log` VALUES (198, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"label_info\"}', NULL, 0, NULL, '2025-11-05 13:34:29', 183);
INSERT INTO `sys_oper_log` VALUES (199, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"university_characteristics\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-05 20:02:02', 94);
INSERT INTO `sys_oper_log` VALUES (200, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/11', '127.0.0.1', '内网IP', '[11]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-05 20:02:21', 20);
INSERT INTO `sys_oper_log` VALUES (201, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"university_characteristics\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-05 20:02:43', 20);
INSERT INTO `sys_oper_log` VALUES (202, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"characteristics\",\"className\":\"UniversityCharacteristics\",\"columns\":[{\"capJavaField\":\"CharacteristicsId\",\"columnComment\":\"院校特色，985，211，双一流，c9等的id\",\"columnId\":78,\"columnName\":\"characteristics_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-05 20:02:43\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"characteristicsId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":1,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"学校id\",\"columnId\":79,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-05 20:02:43\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":true,\"functionAuthor\":\"subingbo\",\"functionName\":\"特色和院校关联\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":false,\"tableComment\":\"特色与院校关联表\",\"tableId\":12,\"tableName\":\"university_characteristics\",\"tplCategory\":\"crud\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-05 20:03:21', 56);
INSERT INTO `sys_oper_log` VALUES (203, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"university_characteristics\"}', NULL, 0, NULL, '2025-11-05 20:03:24', 189);
INSERT INTO `sys_oper_log` VALUES (204, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"characteristics\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-05 20:06:55', 31);
INSERT INTO `sys_oper_log` VALUES (205, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"characteristics\",\"className\":\"Characteristics\",\"columns\":[{\"capJavaField\":\"Name\",\"columnComment\":\"院校特色，985，211等\",\"columnId\":80,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-05 20:06:55\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Id\",\"columnComment\":\"特色id\",\"columnId\":81,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-05 20:06:55\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":true,\"functionAuthor\":\"ruoyi\",\"functionName\":\"特色信息\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":false,\"tableComment\":\"特色信息\",\"tableId\":13,\"tableName\":\"characteristics\",\"tplCategory\":\"crud\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-05 20:07:31', 62);
INSERT INTO `sys_oper_log` VALUES (206, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"characteristics\"}', NULL, 0, NULL, '2025-11-05 20:07:34', 43);
INSERT INTO `sys_oper_log` VALUES (207, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"id\":121,\"name\":\"广中医\",\"params\":{}}', NULL, 1, 'Cannot invoke \"java.util.List.iterator()\" because \"labelIds\" is null', '2025-11-07 13:38:36', 41);
INSERT INTO `sys_oper_log` VALUES (208, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"北京市海淀区清华园1号\",\"area\":\"442.12公顷\",\"buildYear\":\"1911\",\"characteristics\":[\"985\",\"211\",\"华伍\"],\"department\":\"教育部\",\"email\":\"admission@tsinghua.edu.cn\",\"eucationalLevel\":\"本科\",\"label\":[\"保研名额\",\"双一流\",\"研究型大学\"],\"leader\":\"教育部\",\"logo\":\"https://example.com/tsinghua_logo.png\",\"name\":\"清华大学\",\"params\":{},\"phone\":\"010-62782000\",\"professionalType\":\"理工\",\"provinceId\":1,\"universityType\":\"公办\",\"webAddress\":\"https://www.tsinghua.edu.cn\"}', NULL, 1, 'Cannot invoke \"java.util.List.iterator()\" because \"labelIds\" is null', '2025-11-07 13:41:26', 1);
INSERT INTO `sys_oper_log` VALUES (209, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"北京市海淀区清华园1号\",\"area\":\"442.12公顷\",\"buildYear\":\"1911\",\"characteristics\":[\"985\",\"211\",\"华伍\"],\"department\":\"教育部\",\"email\":\"admission@tsinghua.edu.cn\",\"eucationalLevel\":\"本科\",\"label\":[\"保研名额\",\"双一流\",\"研究型大学\"],\"leader\":\"教育部\",\"logo\":\"https://example.com/tsinghua_logo.png\",\"name\":\"清华大学\",\"params\":{},\"phone\":\"010-62782000\",\"professionalType\":\"理工\",\"provinceId\":1,\"universityType\":\"公办\",\"webAddress\":\"https://www.tsinghua.edu.cn\"}', NULL, 1, 'Cannot invoke \"java.util.List.iterator()\" because \"labelIds\" is null', '2025-11-07 13:41:34', 1);
INSERT INTO `sys_oper_log` VALUES (210, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"leader\":\"教育厅\",\"logo\":\"https://example.com/logo.png\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, 'Cannot invoke \"java.util.List.iterator()\" because \"labelIds\" is null', '2025-11-07 13:42:49', 0);
INSERT INTO `sys_oper_log` VALUES (211, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"department\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"provinceId\":3}', NULL, 1, 'Cannot invoke \"java.util.List.iterator()\" because \"labelIds\" is null', '2025-11-07 13:43:37', 1);
INSERT INTO `sys_oper_log` VALUES (212, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\SysUniversityMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversity-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_university          ( name,             province_id,             department,             eucational_level,             professional_type,             university_type,             address,             email,             phone,             web_address,             build_year,             area,             leader )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLException: Field \'id\' doesn\'t have a default value\n; Field \'id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'id\' doesn\'t have a default value', '2025-11-07 13:46:49', 124);
INSERT INTO `sys_oper_log` VALUES (213, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 13:48:02', 15);
INSERT INTO `sys_oper_log` VALUES (214, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 13:51:40', 174);
INSERT INTO `sys_oper_log` VALUES (215, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, 'nested exception is org.apache.ibatis.exceptions.PersistenceException: \r\n### Error updating database.  Cause: java.lang.IllegalArgumentException: Can not set java.lang.String field com.ruoyi.system.domain.SysUniversity.createTime to java.util.Date\r\n### Cause: java.lang.IllegalArgumentException: Can not set java.lang.String field com.ruoyi.system.domain.SysUniversity.createTime to java.util.Date', '2025-11-07 13:54:38', 22);
INSERT INTO `sys_oper_log` VALUES (216, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, 'nested exception is org.apache.ibatis.exceptions.PersistenceException: \r\n### Error updating database.  Cause: java.lang.IllegalArgumentException: Can not set java.lang.String field com.ruoyi.system.domain.SysUniversity.createTime to java.util.Date\r\n### Cause: java.lang.IllegalArgumentException: Can not set java.lang.String field com.ruoyi.system.domain.SysUniversity.createTime to java.util.Date', '2025-11-07 13:54:58', 2);
INSERT INTO `sys_oper_log` VALUES (217, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 13:56:51', 96);
INSERT INTO `sys_oper_log` VALUES (218, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 14:01:23', 88);
INSERT INTO `sys_oper_log` VALUES (219, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'112\' for key \'sys_university.PRIMARY\'\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\SysUniversityMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversity-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_university          ( id,             name,             province_id,             department,             eucational_level,             professional_type,             university_type,             address,             email,             phone,             web_address,             build_year,             area,             leader )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'112\' for key \'sys_university.PRIMARY\'\n; Duplicate entry \'112\' for key \'sys_university.PRIMARY\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'112\' for key \'sys_university.PRIMARY\'', '2025-11-07 14:07:06', 206);
INSERT INTO `sys_oper_log` VALUES (220, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 14:07:31', 10);
INSERT INTO `sys_oper_log` VALUES (221, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 14:10:07', 13);
INSERT INTO `sys_oper_log` VALUES (222, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'112\' for key \'sys_university.PRIMARY\'\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\SysUniversityMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversity-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_university          ( id,             name,             province_id,             department,             eucational_level,             professional_type,             university_type,             address,             email,             phone,             web_address,             build_year,             area,             leader,                          create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                          create_time )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'112\' for key \'sys_university.PRIMARY\'\n; Duplicate entry \'112\' for key \'sys_university.PRIMARY\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'112\' for key \'sys_university.PRIMARY\'', '2025-11-07 14:17:27', 174);
INSERT INTO `sys_oper_log` VALUES (223, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 14:17:49', 12);
INSERT INTO `sys_oper_log` VALUES (224, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\'2025-11-07 14:24:46.695\' ) \n         values ( 112,\n            \'某某民办大\' at line 17\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\SysUniversityMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversity-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_university          ( id,             name,             province_id,             department,             eucational_level,             professional_type,             university_type,             address,             email,             phone,             web_address,             build_year,             area,             leader,                          ? )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ? )\r\n### Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\'2025-11-07 14:24:46.695\' ) \n         values ( 112,\n            \'某某民办大\' at line 17\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\'2025-11-07 14:24:46.695\' ) \n         values ( 112,\n            \'某某民办大\' at line 17', '2025-11-07 14:24:48', 275);
INSERT INTO `sys_oper_log` VALUES (225, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'createTime\' in \'field list\'\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\SysUniversityMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.SysUniversityMapper.insertSysUniversity-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_university          ( id,             name,             province_id,             department,             eucational_level,             professional_type,             university_type,             address,             email,             phone,             web_address,             build_year,             area,             leader,                          createTime )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ? )\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'createTime\' in \'field list\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'createTime\' in \'field list\'', '2025-11-07 14:27:23', 172);
INSERT INTO `sys_oper_log` VALUES (226, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 14:27:52', 150);
INSERT INTO `sys_oper_log` VALUES (227, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 14:31:40', 63);
INSERT INTO `sys_oper_log` VALUES (228, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'admin', '研发部门', '/system/university/add', '127.0.0.1', '内网IP', '{\"address\":\"广东省广州市天河区\",\"area\":\"100公顷\",\"buildYear\":\"1990\",\"department\":\"教育厅\",\"email\":\"admission@example.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":112,\"leader\":\"教育厅\",\"name\":\"某某民办大学\",\"params\":{},\"phone\":\"020-12345678\",\"professionalType\":\"财经\",\"provinceId\":3,\"universityType\":\"民办\",\"webAddress\":\"https://www.example.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-07 14:34:27', 179);
INSERT INTO `sys_oper_log` VALUES (229, '校徽上传', 2, 'com.ruoyi.system.controller.SysUniversityController.uploadBadge()', 'POST', 1, 'admin', '研发部门', '/system/university/uploadBadge', '127.0.0.1', '内网IP', '{\"id\":\"10248\"}', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile//2025/11/09/奶龙_20251109182438A001.jpeg\",\"fileName\":\"奶龙.jpeg\",\"code\":200,\"filePath\":\"/profile//2025/11/09/奶龙_20251109182438A001.jpeg\"}', 0, NULL, '2025-11-09 18:24:38', 208);
INSERT INTO `sys_oper_log` VALUES (230, '用户管理', 1, 'com.ruoyi.system.controller.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"123\",\"createBy\":\"admin\",\"email\":\"123@qq.com\",\"params\":{},\"phonenumber\":\"12345678901\",\"sex\":\"0\",\"userId\":101,\"userName\":\"sususu\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-14 13:28:41', 210);
INSERT INTO `sys_oper_log` VALUES (231, '用户管理', 1, 'com.ruoyi.system.controller.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"123\",\"createBy\":\"admin\",\"email\":\"123@qq.com\",\"nickName\":\"su\",\"params\":{},\"phonenumber\":\"12345678901\",\"sex\":\"0\",\"userId\":102,\"userName\":\"sususu\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-14 13:29:18', 135);
INSERT INTO `sys_oper_log` VALUES (232, '用户管理', 1, 'com.ruoyi.system.controller.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"123\",\"email\":\"123@qq.com\",\"nickName\":\"su\",\"params\":{},\"phonenumber\":\"12345678901\",\"sex\":\"0\",\"userName\":\"sususu\"}', '{\"msg\":\"新增用户\'sususu\'失败，登录账号已存在\",\"code\":500}', 0, NULL, '2025-11-14 13:29:39', 10);
INSERT INTO `sys_oper_log` VALUES (233, '用户管理', 1, 'com.ruoyi.system.controller.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"123\",\"createBy\":\"admin\",\"email\":\"123@qq.com\",\"nickName\":\"su\",\"params\":{},\"phonenumber\":\"12345678901\",\"sex\":\"0\",\"userId\":103,\"userName\":\"sususu\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-14 19:46:10', 173);
INSERT INTO `sys_oper_log` VALUES (234, '用户管理', 1, 'com.ruoyi.system.controller.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"123\",\"createBy\":\"admin\",\"email\":\"123@qq.com\",\"nickName\":\"su\",\"params\":{},\"phonenumber\":\"12345678901\",\"sex\":\"0\",\"userId\":104,\"userName\":\"sususu\",\"userType\":\"01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-14 20:44:22', 206);
INSERT INTO `sys_oper_log` VALUES (235, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/9', '127.0.0.1', '内网IP', '[9]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-14 22:05:44', 81);
INSERT INTO `sys_oper_log` VALUES (236, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_college\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-14 22:05:52', 135);
INSERT INTO `sys_oper_log` VALUES (237, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"college\",\"className\":\"SysCollege\",\"columns\":[{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":82,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-14 22:05:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeId\",\"columnComment\":\"学院id\",\"columnId\":83,\"columnName\":\"college_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-11-14 22:05:52\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeName\",\"columnComment\":\"学院名称\",\"columnId\":84,\"columnName\":\"college_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-14 22:05:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"collegeName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeEmail\",\"columnComment\":\"学院邮箱\",\"columnId\":85,\"columnName\":\"college_email\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-14 22:05:52\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"is', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-14 22:09:40', 118);
INSERT INTO `sys_oper_log` VALUES (238, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_college\"}', NULL, 0, NULL, '2025-11-14 22:09:44', 264);
INSERT INTO `sys_oper_log` VALUES (239, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_midshcool_lecture\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-18 13:29:05', 154);
INSERT INTO `sys_oper_log` VALUES (240, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_midshcool_lecture\"}', NULL, 0, NULL, '2025-11-18 13:29:09', 257);
INSERT INTO `sys_oper_log` VALUES (241, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"live_recording,live_room,live_stream\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-28 13:11:33', 268);
INSERT INTO `sys_oper_log` VALUES (242, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"recording\",\"className\":\"LiveRecording\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":104,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":1,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"RoomId\",\"columnComment\":\"直播间ID\",\"columnId\":105,\"columnName\":\"room_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"roomId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FileName\",\"columnComment\":\"文件名\",\"columnId\":106,\"columnName\":\"file_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"fileName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FileUrl\",\"columnComment\":\"文件URL\",\"columnId\":107,\"columnName\":\"file_url\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"fileUrl\",\"javaTy', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-28 13:12:48', 68);
INSERT INTO `sys_oper_log` VALUES (243, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"room\",\"className\":\"LiveRoom\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":115,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"直播标题\",\"columnId\":116,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CoverUrl\",\"columnComment\":\"封面URL\",\"columnId\":117,\"columnName\":\"cover_url\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"coverUrl\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"主播用户ID\",\"columnId\":118,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"l', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-28 13:13:21', 73);
INSERT INTO `sys_oper_log` VALUES (244, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"recording\",\"className\":\"LiveRecording\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":104,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-11-28 13:12:48\",\"usableColumn\":false},{\"capJavaField\":\"RoomId\",\"columnComment\":\"直播间ID\",\"columnId\":105,\"columnName\":\"room_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"roomId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-11-28 13:12:48\",\"usableColumn\":false},{\"capJavaField\":\"FileName\",\"columnComment\":\"文件名\",\"columnId\":106,\"columnName\":\"file_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"fileName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"updateTime\":\"2025-11-28 13:12:48\",\"usableColumn\":false},{\"capJavaField\":\"FileUrl\",\"columnComment\":\"文件URL\",\"columnId\":107,\"columnName\":\"file_url\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncremen', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-28 13:13:27', 44);
INSERT INTO `sys_oper_log` VALUES (245, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"stream\",\"className\":\"LiveStream\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":130,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"RoomId\",\"columnComment\":\"直播间ID\",\"columnId\":131,\"columnName\":\"room_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"roomId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StreamId\",\"columnComment\":\"流ID\",\"columnId\":132,\"columnName\":\"stream_id\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"streamId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Protocol\",\"columnComment\":\"协议类型\",\"columnId\":133,\"columnName\":\"protocol\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-11-28 13:11:33\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"protocol\",\"javaType\":\"Str', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-11-28 13:13:42', 35);
INSERT INTO `sys_oper_log` VALUES (246, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"live_recording\"}', NULL, 0, NULL, '2025-11-28 13:13:50', 214);
INSERT INTO `sys_oper_log` VALUES (247, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"live_room\"}', NULL, 0, NULL, '2025-11-28 13:40:05', 297);
INSERT INTO `sys_oper_log` VALUES (248, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"live_stream\"}', NULL, 0, NULL, '2025-11-28 13:42:43', 92);
INSERT INTO `sys_oper_log` VALUES (249, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover.jpg\",\"createdAt\":\"2025-11-30 21:51:25\",\"endTime\":\"2025-11-28 21:00:00\",\"flvUrl\":\"http://192.168.195.100:8080/live/65af4fef0a8a36c8695f4da65448f7b2.flv\",\"hlsUrl\":\"http://192.168.195.100:8080/live/hls/65af4fef0a8a36c8695f4da65448f7b2.m3u8\",\"id\":2,\"likeCount\":0,\"params\":{},\"startTime\":\"2025-11-28 19:00:00\",\"status\":0,\"streamKey\":\"65af4fef0a8a36c8695f4da65448f7b2\",\"streamUrl\":\"rtmp://192.168.195.100:1935/live/65af4fef0a8a36c8695f4da65448f7b2?auth_key=b905ecfd8ad628c0e99ab68a4df4c598&expire=1764597085\",\"title\":\"Spring Boot实战教学直播\",\"updatedAt\":\"2025-11-30 21:51:25\",\"userId\":1001,\"viewCount\":0}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'65af4fef0a8a36c8695f4da65448f7b2\' for key \'live_room.uk_stream_key\'\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\LiveRoomMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into live_room          ( title,             cover_url,             user_id,             stream_key,             stream_url,             hls_url,             flv_url,             status,             view_count,             like_count,             start_time,             end_time,             created_at,             updated_at )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'65af4fef0a8a36c8695f4da65448f7b2\' for key \'live_room.uk_stream_key\'\n; Duplicate entry \'65af4fef0a8a36c8695f4da65448f7b2\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'65af4fef0a8a36c8695f4da65448f7b2\' for key \'live_room.uk_stream_key\'', '2025-12-02 13:17:51', 273);
INSERT INTO `sys_oper_log` VALUES (250, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"endTime\":\"2025-12-02 12:00:00\",\"flvUrl\":\"https://example.com/live/java001.flv\",\"hlsUrl\":\"https://example.com/live/java001.m3u8\",\"id\":3,\"likeCount\":50,\"params\":{},\"startTime\":\"2025-12-02 10:00:00\",\"status\":1,\"streamKey\":\"java_live_001\",\"streamUrl\":\"\",\"title\":\"Java编程入门直播\",\"userId\":1001,\"viewCount\":150}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 13:21:24', 20);
INSERT INTO `sys_oper_log` VALUES (251, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover2.jpg\",\"endTime\":\"2025-12-02 16:00:00\",\"flvUrl\":\"https://example.com/live/spring002.flv\",\"hlsUrl\":\"https://example.com/live/spring002.m3u8\",\"id\":4,\"likeCount\":80,\"params\":{},\"startTime\":\"2025-12-02 14:00:00\",\"status\":1,\"streamKey\":\"spring_live_002\",\"streamUrl\":\"\",\"title\":\"Spring Boot实战教程\",\"userId\":1002,\"viewCount\":200}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 13:21:38', 7);
INSERT INTO `sys_oper_log` VALUES (252, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover3.jpg\",\"endTime\":\"2025-12-02 11:00:00\",\"flvUrl\":\"https://example.com/live/vue003.flv\",\"hlsUrl\":\"https://example.com/live/vue003.m3u8\",\"id\":5,\"likeCount\":65,\"params\":{},\"startTime\":\"2025-12-02 09:00:00\",\"status\":1,\"streamKey\":\"vue_live_003\",\"streamUrl\":\"\",\"title\":\"Vue.js前端开发\",\"userId\":1003,\"viewCount\":180}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 13:21:48', 12);
INSERT INTO `sys_oper_log` VALUES (253, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover4.jpg\",\"endTime\":\"2025-12-02 15:00:00\",\"flvUrl\":\"https://example.com/live/mysql004.flv\",\"hlsUrl\":\"https://example.com/live/mysql004.m3u8\",\"id\":6,\"likeCount\":45,\"params\":{},\"startTime\":\"2025-12-02 13:00:00\",\"status\":1,\"streamKey\":\"mysql_live_004\",\"streamUrl\":\"\",\"title\":\"MySQL数据库优化\",\"userId\":1004,\"viewCount\":120}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 13:21:59', 12);
INSERT INTO `sys_oper_log` VALUES (254, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover5.jpg\",\"endTime\":\"2025-12-02 18:00:00\",\"flvUrl\":\"https://example.com/live/docker005.flv\",\"hlsUrl\":\"https://example.com/live/docker005.m3u8\",\"id\":7,\"likeCount\":95,\"params\":{},\"startTime\":\"2025-12-02 16:00:00\",\"status\":1,\"streamKey\":\"docker_live_005\",\"streamUrl\":\"\",\"title\":\"Docker容器技术\",\"userId\":1005,\"viewCount\":250}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 13:22:06', 11);
INSERT INTO `sys_oper_log` VALUES (255, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover6.jpg\",\"endTime\":\"2025-12-02 13:00:00\",\"flvUrl\":\"https://example.com/live/redis006.flv\",\"hlsUrl\":\"https://example.com/live/redis006.m3u8\",\"id\":8,\"likeCount\":55,\"params\":{},\"startTime\":\"2025-12-02 11:00:00\",\"status\":1,\"streamKey\":\"redis_live_006\",\"streamUrl\":\"\",\"title\":\"Redis缓存实战\",\"userId\":1006,\"viewCount\":160}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 13:22:13', 9);
INSERT INTO `sys_oper_log` VALUES (256, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'admin', '研发部门', '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover7.jpg\",\"endTime\":\"2025-12-02 17:00:00\",\"flvUrl\":\"https://example.com/live/micro007.flv\",\"hlsUrl\":\"https://example.com/live/micro007.m3u8\",\"id\":9,\"likeCount\":120,\"params\":{},\"startTime\":\"2025-12-02 15:00:00\",\"status\":1,\"streamKey\":\"micro_live_007\",\"streamUrl\":\"\",\"title\":\"微服务架构设计\",\"userId\":1007,\"viewCount\":300}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 13:22:19', 7);
INSERT INTO `sys_oper_log` VALUES (257, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/17', '127.0.0.1', '内网IP', '[17]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:23:45', 70);
INSERT INTO `sys_oper_log` VALUES (258, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"live_room\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:23:51', 107);
INSERT INTO `sys_oper_log` VALUES (259, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/14', '127.0.0.1', '内网IP', '[14]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:23:57', 12);
INSERT INTO `sys_oper_log` VALUES (260, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_college,sys_open_college,sys_university_teacher,sys_open_day\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:24:07', 230);
INSERT INTO `sys_oper_log` VALUES (261, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"college\",\"className\":\"SysCollege\",\"columns\":[{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":160,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":1,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeId\",\"columnComment\":\"学院id\",\"columnId\":161,\"columnName\":\"college_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeName\",\"columnComment\":\"学院名称\",\"columnId\":162,\"columnName\":\"college_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"collegeName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeEmail\",\"columnComment\":\"学院邮箱\",\"columnId\":163,\"columnName\":\"college_email\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:24:33', 68);
INSERT INTO `sys_oper_log` VALUES (262, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_college\"}', NULL, 0, NULL, '2025-12-02 20:24:37', 216);
INSERT INTO `sys_oper_log` VALUES (263, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"teacher\",\"className\":\"SysUniversityTeacher\",\"columns\":[{\"capJavaField\":\"TeacherId\",\"columnComment\":\"老师id\",\"columnId\":189,\"columnName\":\"teacher_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":23,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeId\",\"columnComment\":\"学院id\",\"columnId\":190,\"columnName\":\"college_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":23,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":191,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":23,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeacherName\",\"columnComment\":\"老师名称\",\"columnId\":192,\"columnName\":\"teacher_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:27:20', 102);
INSERT INTO `sys_oper_log` VALUES (264, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_teacher\"}', NULL, 0, NULL, '2025-12-02 20:27:23', 55);
INSERT INTO `sys_oper_log` VALUES (265, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_teacher\"}', NULL, 0, NULL, '2025-12-02 20:27:28', 53);
INSERT INTO `sys_oper_log` VALUES (266, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_day\"}', NULL, 0, NULL, '2025-12-02 20:28:20', 45);
INSERT INTO `sys_oper_log` VALUES (267, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"day\",\"className\":\"SysOpenDay\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"开放日id\",\"columnId\":177,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":22,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":178,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":22,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityName\",\"columnComment\":\"院校名称\",\"columnId\":179,\"columnName\":\"university_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":22,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StartTime\",\"columnComment\":\"活动开始时间\",\"columnId\":180,\"columnName\":\"start_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:29:10', 98);
INSERT INTO `sys_oper_log` VALUES (268, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_day\"}', NULL, 0, NULL, '2025-12-02 20:29:14', 58);
INSERT INTO `sys_oper_log` VALUES (269, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"live_room\"}', NULL, 0, NULL, '2025-12-02 20:30:39', 77);
INSERT INTO `sys_oper_log` VALUES (270, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"college\",\"className\":\"SysOpenCollege\",\"columns\":[{\"capJavaField\":\"OpenDayId\",\"columnComment\":\"开放日id\",\"columnId\":175,\"columnName\":\"open_day_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"openDayId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeId\",\"columnComment\":\"学院id\",\"columnId\":176,\"columnName\":\"college_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:24:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":false,\"functionAuthor\":\"ruoyi\",\"functionName\":\"院校开放日和学院关联表\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":true,\"subTableFkName\":\"college_id\",\"subTableName\":\"sys_college\",\"tableComment\":\"院校开放日和学院关联表\",\"tableId\":21,\"tableName\":\"sys_open_college\",\"tplCategory\":\"sub\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-02 20:36:41', 83);
INSERT INTO `sys_oper_log` VALUES (271, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_college\"}', NULL, 0, NULL, '2025-12-02 20:36:44', 248);
INSERT INTO `sys_oper_log` VALUES (272, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_lecture_lives\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-17 22:40:01', 292);
INSERT INTO `sys_oper_log` VALUES (273, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"lives\",\"className\":\"SysLectureLives\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"直播id\",\"columnId\":200,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-17 22:40:01\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":24,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"MiddleSchoolId\",\"columnComment\":\"所属中学id\",\"columnId\":201,\"columnName\":\"middle_school_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-17 22:40:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"middleSchoolId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":24,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"直播院校id\",\"columnId\":202,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-17 22:40:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":24,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityName\",\"columnComment\":\"直播院校名称\",\"columnId\":203,\"columnName\":\"university_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-17 22:40:01\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-17 22:41:15', 173);
INSERT INTO `sys_oper_log` VALUES (274, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_lecture_lives\"}', NULL, 0, NULL, '2025-12-17 22:41:19', 289);
INSERT INTO `sys_oper_log` VALUES (275, '查询标签信息', 5, 'com.ruoyi.system.controller.LabelInfoController.export()', 'POST', 1, 'admin', '研发部门', '/system/labelInfo/export', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"id\":\"\",\"label\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:54', 1176);
INSERT INTO `sys_oper_log` VALUES (276, '特色信息', 5, 'com.ruoyi.system.controller.CharacteristicsController.export()', 'POST', 1, 'admin', '研发部门', '/system/characteristics/export', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"name\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"id\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:54', 58);
INSERT INTO `sys_oper_log` VALUES (277, '特色和院校关联', 5, 'com.ruoyi.system.controller.UniversityCharacteristicsController.export()', 'POST', 1, 'admin', '研发部门', '/system/universityCharacteristics/export', '127.0.0.1', '内网IP', '{\"universityId\":\"\",\"createBy\":\"\",\"characteristicsId\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"updateTime\":\"\",\"remark\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:54', 45);
INSERT INTO `sys_oper_log` VALUES (278, '中学在线咨询会信息', 5, 'com.ruoyi.system.controller.SysMidshcoolLectureController.export()', 'POST', 1, 'admin', '研发部门', '/system/lecture/export', '127.0.0.1', '内网IP', '{\"lectureTheme\":\"\",\"city\":\"\",\"nature\":\"\",\"level\":\"\",\"schoolType\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"schoolName\":\"\",\"schoolLogo\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:55', 57);
INSERT INTO `sys_oper_log` VALUES (279, '学院信息', 5, 'com.ruoyi.system.controller.SysCollegeController.export()', 'POST', 1, 'admin', '研发部门', '/system/college/export', '127.0.0.1', '内网IP', '{\"collegeLeader\":\"\",\"studentNumber\":\"\",\"collegeWebsite\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"collegeEmail\":\"\",\"universityId\":\"\",\"collegeName\":\"\",\"createBy\":\"\",\"advancedSubject\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"collegePhone\":\"\",\"collegeAddress\":\"\",\"collegeId\":\"\",\"collegeIntroduction\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:56', 35);
INSERT INTO `sys_oper_log` VALUES (280, '直播间信息', 5, 'com.ruoyi.system.controller.LiveRoomController.export()', 'POST', 1, 'admin', '研发部门', '/system/room/export', '127.0.0.1', '内网IP', '{\"streamUrl\":\"\",\"universityName\":\"\",\"flvUrl\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"likeCount\":\"\",\"title\":\"\",\"userId\":\"\",\"coverUrl\":\"\",\"streamKey\":\"\",\"createdAt\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"viewCount\":\"\",\"endTime\":\"\",\"hlsUrl\":\"\",\"status\":\"\",\"updatedAt\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:56', 49);
INSERT INTO `sys_oper_log` VALUES (281, '直播流信息', 5, 'com.ruoyi.system.controller.LiveStreamController.export()', 'POST', 1, 'admin', '研发部门', '/system/stream/export', '127.0.0.1', '内网IP', '{\"streamId\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"bitrate\":\"\",\"resolution\":\"\",\"roomId\":\"\",\"createdAt\":\"\",\"createBy\":\"\",\"protocol\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"status\":\"\",\"updatedAt\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:56', 35);
INSERT INTO `sys_oper_log` VALUES (282, '院校开放日', 5, 'com.ruoyi.system.controller.SysOpenDayController.export()', 'POST', 1, 'admin', '研发部门', '/system/day/export', '127.0.0.1', '内网IP', '{\"universityName\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"title\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"registrationDeadline\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:56', 37);
INSERT INTO `sys_oper_log` VALUES (283, '院校老师', 5, 'com.ruoyi.system.controller.SysUniversityTeacherController.export()', 'POST', 1, 'admin', '研发部门', '/system/teacher/export', '127.0.0.1', '内网IP', '{\"teacherName\":\"\",\"teacherPosition\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"teacherField\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"teacherId\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"collegeId\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:57', 55);
INSERT INTO `sys_oper_log` VALUES (284, '用户管理', 4, 'com.ruoyi.system.controller.SysUserController.insertAuthRole()', 'PUT', 1, 'admin', '研发部门', '/system/user/authRole', '127.0.0.1', '内网IP', '{\"roleIds\":\"\",\"userId\":\"\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 00:30:57', 45);
INSERT INTO `sys_oper_log` VALUES (285, '查询中学宣讲会的直播间', 5, 'com.ruoyi.system.controller.SysLectureLivesController.export()', 'POST', 1, 'admin', '研发部门', '/system/lives/export', '127.0.0.1', '内网IP', '{\"universityName\":\"\",\"liveTopic\":\"\",\"liveTitle\":\"\",\"lecturer\":\"\",\"description\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"viewerCount\":\"\",\"lineLength\":\"\",\"middleSchoolId\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"maxViewers\":\"\",\"liveUrl\":\"\",\"liveTime\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:30:57', 46);
INSERT INTO `sys_oper_log` VALUES (286, '查询标签信息', 5, 'com.ruoyi.system.controller.LabelInfoController.export()', 'POST', 1, 'admin', '研发部门', '/system/labelInfo/export', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"id\":\"\",\"label\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:48', 27);
INSERT INTO `sys_oper_log` VALUES (287, '特色信息', 5, 'com.ruoyi.system.controller.CharacteristicsController.export()', 'POST', 1, 'admin', '研发部门', '/system/characteristics/export', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"name\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"id\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:48', 32);
INSERT INTO `sys_oper_log` VALUES (288, '特色和院校关联', 5, 'com.ruoyi.system.controller.UniversityCharacteristicsController.export()', 'POST', 1, 'admin', '研发部门', '/system/universityCharacteristics/export', '127.0.0.1', '内网IP', '{\"universityId\":\"\",\"createBy\":\"\",\"characteristicsId\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"updateTime\":\"\",\"remark\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:48', 29);
INSERT INTO `sys_oper_log` VALUES (289, '中学在线咨询会信息', 5, 'com.ruoyi.system.controller.SysMidshcoolLectureController.export()', 'POST', 1, 'admin', '研发部门', '/system/lecture/export', '127.0.0.1', '内网IP', '{\"lectureTheme\":\"\",\"city\":\"\",\"nature\":\"\",\"level\":\"\",\"schoolType\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"schoolName\":\"\",\"schoolLogo\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:49', 39);
INSERT INTO `sys_oper_log` VALUES (290, '学院信息', 5, 'com.ruoyi.system.controller.SysCollegeController.export()', 'POST', 1, 'admin', '研发部门', '/system/college/export', '127.0.0.1', '内网IP', '{\"collegeLeader\":\"\",\"studentNumber\":\"\",\"collegeWebsite\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"collegeEmail\":\"\",\"universityId\":\"\",\"collegeName\":\"\",\"createBy\":\"\",\"advancedSubject\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"collegePhone\":\"\",\"collegeAddress\":\"\",\"collegeId\":\"\",\"collegeIntroduction\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:50', 37);
INSERT INTO `sys_oper_log` VALUES (291, '直播间信息', 5, 'com.ruoyi.system.controller.LiveRoomController.export()', 'POST', 1, 'admin', '研发部门', '/system/room/export', '127.0.0.1', '内网IP', '{\"streamUrl\":\"\",\"universityName\":\"\",\"flvUrl\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"likeCount\":\"\",\"title\":\"\",\"userId\":\"\",\"coverUrl\":\"\",\"streamKey\":\"\",\"createdAt\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"viewCount\":\"\",\"endTime\":\"\",\"hlsUrl\":\"\",\"status\":\"\",\"updatedAt\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:50', 36);
INSERT INTO `sys_oper_log` VALUES (292, '直播流信息', 5, 'com.ruoyi.system.controller.LiveStreamController.export()', 'POST', 1, 'admin', '研发部门', '/system/stream/export', '127.0.0.1', '内网IP', '{\"streamId\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"bitrate\":\"\",\"resolution\":\"\",\"roomId\":\"\",\"createdAt\":\"\",\"createBy\":\"\",\"protocol\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"status\":\"\",\"updatedAt\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:50', 33);
INSERT INTO `sys_oper_log` VALUES (293, '院校开放日', 5, 'com.ruoyi.system.controller.SysOpenDayController.export()', 'POST', 1, 'admin', '研发部门', '/system/day/export', '127.0.0.1', '内网IP', '{\"universityName\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"title\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"registrationDeadline\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:50', 32);
INSERT INTO `sys_oper_log` VALUES (294, '院校老师', 5, 'com.ruoyi.system.controller.SysUniversityTeacherController.export()', 'POST', 1, 'admin', '研发部门', '/system/teacher/export', '127.0.0.1', '内网IP', '{\"teacherName\":\"\",\"teacherPosition\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"teacherField\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"teacherId\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"collegeId\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:50', 35);
INSERT INTO `sys_oper_log` VALUES (295, '用户管理', 4, 'com.ruoyi.system.controller.SysUserController.insertAuthRole()', 'PUT', 1, 'admin', '研发部门', '/system/user/authRole', '127.0.0.1', '内网IP', '{\"roleIds\":\"\",\"userId\":\"\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 00:31:51', 10);
INSERT INTO `sys_oper_log` VALUES (296, '查询中学宣讲会的直播间', 5, 'com.ruoyi.system.controller.SysLectureLivesController.export()', 'POST', 1, 'admin', '研发部门', '/system/lives/export', '127.0.0.1', '内网IP', '{\"universityName\":\"\",\"liveTopic\":\"\",\"liveTitle\":\"\",\"lecturer\":\"\",\"description\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"viewerCount\":\"\",\"lineLength\":\"\",\"middleSchoolId\":\"\",\"universityId\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"params.key.key\":\"\",\"maxViewers\":\"\",\"liveUrl\":\"\",\"liveTime\":\"\",\"startTime\":\"\",\"id\":\"\",\"endTime\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-18 00:31:51', 48);
INSERT INTO `sys_oper_log` VALUES (297, '学院信息', 1, 'com.ruoyi.system.controller.SysCollegeController.add()', 'POST', 1, 'admin', '研发部门', '/system/college', '127.0.0.1', '内网IP', '{\"advancedSubject\":\"计算机科学与技术,软件工程,人工智能\",\"collegeAddress\":\"北京市海淀区大学路1号\",\"collegeEmail\":\"cs@university.edu.cn\",\"collegeId\":101,\"collegeIntroduction\":\"计算机科学与技术学院是国内领先的计算机人才培养基地，拥有国家级实验教学示范中心和多个省部级重点实验室。\",\"collegeLeader\":\"张明教授\",\"collegeName\":\"计算机科学与技术学院\",\"collegePhone\":\"010-12345678\",\"collegeWebsite\":\"https://cs.university.edu.cn\",\"createTime\":\"2025-12-18 23:28:54\",\"params\":{},\"studentNumber\":1200,\"universityId\":10001}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 23:28:55', 59);
INSERT INTO `sys_oper_log` VALUES (298, '大学信息', 2, 'com.ruoyi.system.controller.SysUniversityController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/university', '127.0.0.1', '内网IP', '{\"address\":\"北京市海淀区清华园1号\",\"area\":\"442.12公顷\",\"buildYear\":\"1911\",\"characteristics\":[\"985\",\"211\",\"双一流\"],\"department\":\"教育部\",\"email\":\"info@tsinghua.edu.cn\",\"eucationalLevel\":\"本科\",\"id\":1,\"label\":[\"保研名额\",\"军校\"],\"leader\":\"教育部\",\"logo\":\"https://example.com/logo/tsinghua.png\",\"name\":\"清华大学\",\"params\":{},\"phone\":\"010-62782051\",\"professionalType\":\"综合\",\"provinceId\":11,\"universityType\":\"公办\",\"updateBy\":\"admin\",\"updateTime\":\"2025-12-20 10:58:47\",\"webAddress\":\"https://www.tsinghua.edu.cn\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 10:58:47', 48);
INSERT INTO `sys_oper_log` VALUES (299, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_message\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:31:07', 254);
INSERT INTO `sys_oper_log` VALUES (300, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"message\",\"className\":\"SysMessage\",\"columns\":[{\"capJavaField\":\"MessageId\",\"columnComment\":\"消息id\",\"columnId\":220,\"columnName\":\"message_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 13:31:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"messageId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"消息标题\",\"columnId\":221,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 13:31:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"消息内容\",\"columnId\":222,\"columnName\":\"content\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 13:31:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"content\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":25,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"消息类型\",\"columnId\":223,\"columnName\":\"type\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 13:31:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:34:04', 157);
INSERT INTO `sys_oper_log` VALUES (301, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_message\"}', NULL, 0, NULL, '2025-12-20 13:34:08', 294);
INSERT INTO `sys_oper_log` VALUES (302, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/25', '127.0.0.1', '内网IP', '[25]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 14:06:31', 251);
INSERT INTO `sys_oper_log` VALUES (303, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_message\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 14:06:36', 282);
INSERT INTO `sys_oper_log` VALUES (304, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"message\",\"className\":\"SysMessage\",\"columns\":[{\"capJavaField\":\"MessageId\",\"columnComment\":\"消息id\",\"columnId\":237,\"columnName\":\"message_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 14:06:36\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"messageId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"消息标题\",\"columnId\":238,\"columnName\":\"title\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 14:06:36\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"消息内容\",\"columnId\":239,\"columnName\":\"content\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 14:06:36\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"content\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":26,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"消息类型\",\"columnId\":240,\"columnName\":\"type\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-20 14:06:36\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"is', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 14:07:12', 131);
INSERT INTO `sys_oper_log` VALUES (305, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_message\"}', NULL, 0, NULL, '2025-12-20 14:07:16', 283);
INSERT INTO `sys_oper_log` VALUES (306, '校徽上传', 2, 'com.ruoyi.system.controller.SysUniversityController.uploadBadge()', 'POST', 1, 'admin', '研发部门', '/system/university/uploadBadge', '127.0.0.1', '内网IP', '{\"id\":\"10246\"}', '{\"msg\":\"操作成功\",\"imgUrl\":\"/profile//2025/12/20/屏幕截图 2025-11-18 180032_20251220144846A001.png\",\"fileName\":\"屏幕截图 2025-11-18 180032.png\",\"code\":200,\"filePath\":\"/profile//2025/12/20/屏幕截图 2025-11-18 180032_20251220144846A001.png\"}', 0, NULL, '2025-12-20 14:48:45', 5989);
INSERT INTO `sys_oper_log` VALUES (307, '消息', 5, 'com.ruoyi.system.controller.SysMessageController.export()', 'POST', 1, 'admin', '研发部门', '/system/message/export', '127.0.0.1', '内网IP', '{\"toId\":\"\",\"fromUser\":\"\",\"messageId\":\"\",\"updateTime\":\"\",\"remark\":\"\",\"title\":\"\",\"type\":\"\",\"content\":\"\",\"toDept\":\"\",\"lectureId\":\"\",\"createBy\":\"\",\"createTime\":\"\",\"updateBy\":\"\",\"toName\":\"\",\"params.key.key\":\"\",\"handleStatus\":\"\",\"startTime\":\"\",\"endTime\":\"\",\"status\":\"\"}', NULL, 0, NULL, '2025-12-20 16:51:54', 1314);
INSERT INTO `sys_oper_log` VALUES (308, '直播间信息', 3, 'com.ruoyi.system.controller.LiveRoomController.remove()', 'DELETE', 1, 'sususu', '高校', '/system/room/1', '127.0.0.1', '内网IP', '[1]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 23:31:51', 85);
INSERT INTO `sys_oper_log` VALUES (309, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"live_room\"}', NULL, 0, NULL, '2025-12-20 23:43:38', 482);
INSERT INTO `sys_oper_log` VALUES (310, '直播间信息', 3, 'com.ruoyi.system.controller.LiveRoomController.remove()', 'DELETE', 1, 'sususu', '高校', '/system/room/3', '127.0.0.1', '内网IP', '[3]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 00:19:30', 65);
INSERT INTO `sys_oper_log` VALUES (311, '直播间信息', 3, 'com.ruoyi.system.controller.LiveRoomController.remove()', 'DELETE', 1, 'sususu', '高校', '/system/room/3', '127.0.0.1', '内网IP', '[3]', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-21 00:20:46', 11);
INSERT INTO `sys_oper_log` VALUES (312, '直播间信息', 3, 'com.ruoyi.system.controller.LiveRoomController.remove()', 'DELETE', 1, 'sususu', '高校', '/system/room/3,4', '127.0.0.1', '内网IP', '[3,4]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 00:23:51', 37);
INSERT INTO `sys_oper_log` VALUES (313, '直播间信息', 3, 'com.ruoyi.system.controller.LiveRoomController.remove()', 'DELETE', 1, 'sususu', '高校', '/system/room/5,6', '127.0.0.1', '内网IP', '[5,6]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 00:24:10', 22);
INSERT INTO `sys_oper_log` VALUES (314, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university\"}', NULL, 0, NULL, '2025-12-21 00:28:07', 366);
INSERT INTO `sys_oper_log` VALUES (315, '大学信息', 3, 'com.ruoyi.system.controller.SysUniversityController.remove()', 'DELETE', 1, 'sususu', '高校', '/system/university/2088', '127.0.0.1', '内网IP', '[2088]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 00:32:38', 52);
INSERT INTO `sys_oper_log` VALUES (316, '大学信息', 3, 'com.ruoyi.system.controller.SysUniversityController.remove()', 'DELETE', 1, 'sususu', '高校', '/system/university/2090', '127.0.0.1', '内网IP', '[2090]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 00:33:28', 13);
INSERT INTO `sys_oper_log` VALUES (317, '大学信息', 1, 'com.ruoyi.system.controller.SysUniversityController.add()', 'POST', 1, 'sususu', '高校', '/system/university/add', '127.0.0.1', '内网IP', '{\"id\":101010,\"name\":\"超级无敌贝利亚大学\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 01:18:38', 84);
INSERT INTO `sys_oper_log` VALUES (318, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_lecture_lives\"}', NULL, 0, NULL, '2025-12-21 14:08:24', 360);
INSERT INTO `sys_oper_log` VALUES (319, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_certification\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 15:57:00', 170);
INSERT INTO `sys_oper_log` VALUES (320, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"certification\",\"className\":\"SysCertification\",\"columns\":[{\"capJavaField\":\"CertId\",\"columnComment\":\"认证资料id\",\"columnId\":255,\"columnName\":\"cert_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 15:57:00\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"certId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":27,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"MessageId\",\"columnComment\":\"所属的消息id\",\"columnId\":256,\"columnName\":\"message_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 15:57:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"messageId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":27,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CertName\",\"columnComment\":\"资料名称\",\"columnId\":257,\"columnName\":\"cert_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 15:57:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"certName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":27,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FilePath\",\"columnComment\":\"文件存储路径\",\"columnId\":258,\"columnName\":\"file_path\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 15:57:00\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 15:58:57', 137);
INSERT INTO `sys_oper_log` VALUES (321, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_certification\"}', NULL, 0, NULL, '2025-12-21 15:59:00', 371);
INSERT INTO `sys_oper_log` VALUES (322, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_certification\"}', NULL, 0, NULL, '2025-12-21 15:59:19', 31);
INSERT INTO `sys_oper_log` VALUES (323, '认证资料', 1, 'com.ruoyi.system.controller.SysCertificationController.add()', 'POST', 1, 'sususu', NULL, '/system/certification', '127.0.0.1', '内网IP', '{\"certName\":\"\",\"messageId\":\"1\"}', '{\"msg\":\"操作成功\",\"fileName\":\"屏幕截图 2025-11-18 180032.png\",\"code\":200,\"filePath\":\"/profile/certification/2025/12/21/屏幕截图 2025-11-18 180032_20251221172732A001.png\",\"certId\":1,\"fileType\":\"png\"}', 0, NULL, '2025-12-21 17:27:31', 423);
INSERT INTO `sys_oper_log` VALUES (324, '认证资料', 1, 'com.ruoyi.system.controller.SysCertificationController.add()', 'POST', 1, 'sususu', NULL, '/system/certification', '127.0.0.1', '内网IP', '{\"certName\":\"\",\"messageId\":\"2\"}', '{\"msg\":\"上传失败: 文件[MySQL培训前置任务.md]后缀[md]不正确，请上传[bmp, gif, jpg, jpeg, png, doc, docx, xls, xlsx, ppt, pptx, html, htm, txt, rar, zip, gz, bz2, mp4, avi, rmvb, pdf]格式\",\"code\":500}', 0, NULL, '2025-12-21 17:29:55', 8);
INSERT INTO `sys_oper_log` VALUES (325, '认证资料', 1, 'com.ruoyi.system.controller.SysCertificationController.add()', 'POST', 1, 'sususu', NULL, '/system/certification', '127.0.0.1', '内网IP', '{\"certName\":\"\",\"messageId\":\"2\"}', '{\"msg\":\"上传失败: 文件[modules.xml]后缀[xml]不正确，请上传[bmp, gif, jpg, jpeg, png, doc, docx, xls, xlsx, ppt, pptx, html, htm, txt, rar, zip, gz, bz2, mp4, avi, rmvb, pdf]格式\",\"code\":500}', 0, NULL, '2025-12-21 17:30:25', 3);
INSERT INTO `sys_oper_log` VALUES (326, '认证资料', 1, 'com.ruoyi.system.controller.SysCertificationController.add()', 'POST', 1, 'sususu', NULL, '/system/certification', '127.0.0.1', '内网IP', '{\"certName\":\"\",\"messageId\":\"2\"}', '{\"msg\":\"操作成功\",\"fileName\":\"第五次作业-ch4-2.pdf\",\"code\":200,\"filePath\":\"/profile/certification/2025/12/21/第五次作业-ch4-2_20251221173201A002.pdf\",\"certId\":2,\"fileType\":\"pdf\"}', 0, NULL, '2025-12-21 17:31:59', 23);
INSERT INTO `sys_oper_log` VALUES (327, '定时任务', 1, 'com.ruoyi.quartz.controller.SysJobController.add()', 'POST', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"cronExpression\":\"0/5 * * * * ?\",\"invokeTarget\":\"Mytask.checkLiveStatusTask\",\"jobGroup\":\"DEFAULT\",\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-21 18:55:10\",\"params\":{},\"status\":\"0\"}', NULL, 1, 'No bean named \'Mytask\' available', '2025-12-21 18:55:07', 18);
INSERT INTO `sys_oper_log` VALUES (328, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/monitor/job/changeStatus', '127.0.0.1', '内网IP', '{\"jobId\":1,\"misfirePolicy\":\"0\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 18:55:21', 49);
INSERT INTO `sys_oper_log` VALUES (329, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/monitor/job/changeStatus', '127.0.0.1', '内网IP', '{\"jobId\":1,\"misfirePolicy\":\"0\",\"params\":{},\"status\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 18:55:23', 14);
INSERT INTO `sys_oper_log` VALUES (330, '定时任务', 1, 'com.ruoyi.quartz.controller.SysJobController.add()', 'POST', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"cronExpression\":\"0/5 * * * * ?\",\"invokeTarget\":\"mytask.checkLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-21 18:58:40\",\"params\":{},\"status\":\"0\"}', NULL, 1, 'No bean named \'mytask\' available', '2025-12-21 18:58:37', 22);
INSERT INTO `sys_oper_log` VALUES (331, '定时任务', 1, 'com.ruoyi.quartz.controller.SysJobController.add()', 'POST', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"cronExpression\":\"0/5 * * * * ?\",\"invokeTarget\":\"myTask.checkLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":100,\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-21 18:58:55\",\"params\":{},\"status\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 18:58:53', 36);
INSERT INTO `sys_oper_log` VALUES (332, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/monitor/job/changeStatus', '127.0.0.1', '内网IP', '{\"jobId\":100,\"misfirePolicy\":\"0\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 18:58:57', 25);
INSERT INTO `sys_oper_log` VALUES (333, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_middle_school\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 21:04:23', 164);
INSERT INTO `sys_oper_log` VALUES (334, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"school\",\"className\":\"SysMiddleSchool\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"中学id\",\"columnId\":266,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 21:04:22\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":28,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"中学名称\",\"columnId\":267,\"columnName\":\"name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 21:04:22\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":28,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Address\",\"columnComment\":\"中学地址\",\"columnId\":268,\"columnName\":\"address\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 21:04:22\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"address\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":28,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Phone\",\"columnComment\":\"中学电话\",\"columnId\":269,\"columnName\":\"phone\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 21:04:22\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"pho', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 21:04:49', 131);
INSERT INTO `sys_oper_log` VALUES (335, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_middle_school\"}', NULL, 0, NULL, '2025-12-21 21:04:53', 412);
INSERT INTO `sys_oper_log` VALUES (336, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.synchDb()', 'GET', 1, 'admin', '研发部门', '/tool/gen/synchDb/live_room', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 23:50:07', 280);
INSERT INTO `sys_oper_log` VALUES (337, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"room\",\"className\":\"LiveRoom\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"直播间id\",\"columnId\":139,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:23:51\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"updateTime\":\"2025-12-21 23:50:07\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":155,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:23:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"updateTime\":\"2025-12-21 23:50:07\",\"usableColumn\":false},{\"capJavaField\":\"UniversityName\",\"columnComment\":\"院校名称(所属单位名称)\",\"columnId\":154,\"columnName\":\"university_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-02 20:23:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"universityName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"updateTime\":\"2025-12-21 23:50:07\",\"usableColumn\":false},{\"capJavaField\":\"LiveType\",\"columnComment\":\"直播类型\",\"columnId\":281,\"columnName\":\"live_type\",\"columnType\":\"varchar(255)\",\"createBy\":\"\",\"createTime\":\"2025-12-21 23:50:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"in', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-21 23:53:37', 155);
INSERT INTO `sys_oper_log` VALUES (338, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"live_room\"}', NULL, 0, NULL, '2025-12-21 23:53:43', 257);
INSERT INTO `sys_oper_log` VALUES (339, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"desc\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":1,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'desc = \'清华大学公开课：人工智能前沿技术探讨\',\n            use\' at line 6\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\LiveRoomMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.updateLiveRoom-Inline\r\n### The error occurred while setting parameters\r\n### SQL: update live_room          SET university_id = ?,             university_name = ?,             live_type = ?,             leader = ?,             desc = ?,             user_name = ?,             user_id = ?,             title = ?,             cover_url = ?,             stream_key = ?,             stream_url = ?,             hls_url = ?,             flv_url = ?,             status = ?,             view_count = ?,             like_count = ?,             start_time = ?,             end_time = ?,             created_at = ?,             updated_at = ?          where id = ?\r\n### Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'desc = \'清华大学公开课：人工智能前沿技术探讨\',\n            use\' at line 6\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'desc = \'清华大学公开课：人工智能前沿技术探讨\',\n            use\' at line 6', '2025-12-22 00:15:43', 38);
INSERT INTO `sys_oper_log` VALUES (340, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":1,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-22 00:20:21', 49);
INSERT INTO `sys_oper_log` VALUES (341, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":1,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-22 00:20:40', 9);
INSERT INTO `sys_oper_log` VALUES (342, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":1,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-22 00:21:04', 17);
INSERT INTO `sys_oper_log` VALUES (343, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"description\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":1,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-22 00:22:57', 13);
INSERT INTO `sys_oper_log` VALUES (344, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"description\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":1,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-22 00:23:46', 9);
INSERT INTO `sys_oper_log` VALUES (345, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"description\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":1,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-22 00:24:14', 47);
INSERT INTO `sys_oper_log` VALUES (346, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"description\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2025-12-22 00:24:42', 25);
INSERT INTO `sys_oper_log` VALUES (347, '直播间信息', 2, 'com.ruoyi.system.controller.LiveRoomController.edit()', 'PUT', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"description\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":10,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-22 00:24:52', 23);
INSERT INTO `sys_oper_log` VALUES (348, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"description\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_001\",\"streamUrl\":\"rtmp://push.example.com/live/001\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_001\' for key \'live_room.uk_stream_key\'\r\n### The error may exist in file [D:\\ProjectCode\\ihavc-dev\\ihavc\\target\\classes\\mybatis\\system\\LiveRoomMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into live_room          ( university_id,             university_name,             live_type,             leader,             description,             user_name,             user_id,             title,             cover_url,             stream_key,             stream_url,             hls_url,             flv_url,             status,             view_count,             like_count,             start_time,             end_time,             created_at,             updated_at )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_001\' for key \'live_room.uk_stream_key\'\n; Duplicate entry \'stream_key_001\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_001\' for key \'live_room.uk_stream_key\'', '2025-12-22 00:26:08', 103);
INSERT INTO `sys_oper_log` VALUES (349, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"https://example.com/cover1.jpg\",\"createdAt\":\"2025-12-21 10:00:00\",\"description\":\"清华大学公开课：人工智能前沿技术探讨\",\"endTime\":\"2025-12-22 16:30:00\",\"flvUrl\":\"https://play.example.com/live/001.flv\",\"hlsUrl\":\"https://play.example.com/hls/001.m3u8\",\"id\":13,\"leader\":\"张教授\",\"likeCount\":1200,\"liveType\":\"学术讲座\",\"params\":{},\"startTime\":\"2025-12-22 14:00:00\",\"status\":1,\"streamKey\":\"stream_key_01\",\"streamUrl\":\"rtmp://push.example.com/live/01\",\"title\":\"AI技术前沿讲座\",\"universityId\":1001,\"universityName\":\"清华大学\",\"updatedAt\":\"2025-12-21 10:00:00\",\"userId\":10001,\"userName\":\"张三\",\"viewCount\":3500}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-22 00:27:27', 16);
INSERT INTO `sys_oper_log` VALUES (350, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_live_teacher\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-22 18:51:12', 66);
INSERT INTO `sys_oper_log` VALUES (351, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"teacher\",\"className\":\"SysLiveTeacher\",\"columns\":[{\"capJavaField\":\"LiveId\",\"columnComment\":\"宣讲会直播间id\",\"columnId\":285,\"columnName\":\"live_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 18:51:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"liveId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeacherId\",\"columnComment\":\"直播间老师id\",\"columnId\":286,\"columnName\":\"teacher_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 18:51:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":true,\"functionAuthor\":\"ruoyi\",\"functionName\":\"宣讲会直播间和院校老师的关联表\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":false,\"tableComment\":\"宣讲会直播间和院校老师的关联表\",\"tableId\":29,\"tableName\":\"sys_live_teacher\",\"tplCategory\":\"crud\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-22 18:52:00', 37);
INSERT INTO `sys_oper_log` VALUES (352, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"teacher\",\"className\":\"SysLiveTeacher\",\"columns\":[{\"capJavaField\":\"LiveId\",\"columnComment\":\"宣讲会直播间id\",\"columnId\":285,\"columnName\":\"live_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 18:51:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"liveId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"updateTime\":\"2025-12-22 18:52:00\",\"usableColumn\":false},{\"capJavaField\":\"TeacherId\",\"columnComment\":\"直播间老师id\",\"columnId\":286,\"columnName\":\"teacher_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 18:51:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":29,\"updateBy\":\"\",\"updateTime\":\"2025-12-22 18:52:00\",\"usableColumn\":false}],\"crud\":false,\"functionAuthor\":\"ruoyi\",\"functionName\":\"宣讲会直播间和院校老师的关联表\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":true,\"subTableFkName\":\"teacher_id\",\"subTableName\":\"sys_university_teacher\",\"tableComment\":\"宣讲会直播间和院校老师的关联表\",\"tableId\":29,\"tableName\":\"sys_live_teacher\",\"tplCategory\":\"sub\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-22 18:54:36', 13);
INSERT INTO `sys_oper_log` VALUES (353, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_live_teacher\"}', NULL, 0, NULL, '2025-12-22 18:54:40', 230);
INSERT INTO `sys_oper_log` VALUES (354, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_teacher_queue\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-22 19:21:29', 109);
INSERT INTO `sys_oper_log` VALUES (355, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"queue\",\"className\":\"SysTeacherQueue\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"队列记录ID\",\"columnId\":287,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 19:21:29\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":30,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LiveId\",\"columnComment\":\"直播间ID\",\"columnId\":288,\"columnName\":\"live_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 19:21:29\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"liveId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":30,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeacherId\",\"columnComment\":\"老师ID\",\"columnId\":289,\"columnName\":\"teacher_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 19:21:29\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"teacherId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":30,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StudentUserId\",\"columnComment\":\"学生用户ID\",\"columnId\":290,\"columnName\":\"student_user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-22 19:21:29\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-22 19:22:16', 38);
INSERT INTO `sys_oper_log` VALUES (356, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_teacher_queue\"}', NULL, 0, NULL, '2025-12-22 19:22:19', 206);
INSERT INTO `sys_oper_log` VALUES (357, '院校老师', 1, 'com.ruoyi.system.controller.SysUniversityTeacherController.addWithLives()', 'POST', 1, 'sususu', NULL, '/system/teacher/addWithLives', '127.0.0.1', '内网IP', '{\"universityId\":1,\"collegeId\":1,\"teacherName\":\"张三教授\",\"teacherPosition\":\"教授\",\"teacherField\":\"计算机科学\",\"status\":\"在线\",\"liveIds\":[1,2,3]}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"collegeId\":1,\"createTime\":\"2025-12-22 21:04:24\",\"params\":{},\"status\":\"在线\",\"teacherField\":\"计算机科学\",\"teacherId\":11,\"teacherName\":\"张三教授\",\"teacherPosition\":\"教授\",\"universityId\":1}}', 0, NULL, '2025-12-22 21:04:25', 67);
INSERT INTO `sys_oper_log` VALUES (358, '院校老师', 1, 'com.ruoyi.system.controller.SysUniversityTeacherController.addWithLives()', 'POST', 1, 'sususu', NULL, '/system/teacher/addWithLives', '127.0.0.1', '内网IP', '{\"universityId\":1,\"collegeId\":1,\"teacherName\":\"张三教授\",\"teacherPosition\":\"教授\",\"teacherField\":\"计算机科学\",\"status\":\"在线\",\"liveIds\":[1,2,3]}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"collegeId\":1,\"createTime\":\"2025-12-22 21:20:49\",\"params\":{},\"status\":\"在线\",\"teacherField\":\"计算机科学\",\"teacherId\":12,\"teacherName\":\"张三教授\",\"teacherPosition\":\"教授\",\"universityId\":1}}', 0, NULL, '2025-12-22 21:20:49', 17);
INSERT INTO `sys_oper_log` VALUES (359, '直播间信息', 3, 'com.ruoyi.system.controller.LiveRoomController.remove()', 'DELETE', 1, '清华大学', '学院', '/system/room/10', '127.0.0.1', '内网IP', '[10]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-23 00:26:28', 19);
INSERT INTO `sys_oper_log` VALUES (360, '向院校发出邀请', 1, 'com.ruoyi.system.controller.SysMidshcoolLectureController.inviteUniversity()', 'POST', 1, 'sususu', NULL, '/system/lecture/invite', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"lectureId\":\"1\"}', '{\"msg\":\"邀请已发送\",\"code\":200}', 0, NULL, '2025-12-26 14:33:36', 40);
INSERT INTO `sys_oper_log` VALUES (361, '向院校发出邀请', 1, 'com.ruoyi.system.controller.SysMidshcoolLectureController.inviteUniversity()', 'POST', 1, 'sususu', NULL, '/system/lecture/invite', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"lectureId\":\"1\"}', '{\"msg\":\"邀请已发送\",\"code\":200}', 0, NULL, '2025-12-26 14:35:10', 24);
INSERT INTO `sys_oper_log` VALUES (362, '向院校发出邀请', 1, 'com.ruoyi.system.controller.SysMidshcoolLectureController.inviteUniversity()', 'POST', 1, 'sususu', NULL, '/system/lecture/invite', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"lectureId\":\"1\"}', '{\"msg\":\"邀请已发送\",\"code\":200}', 0, NULL, '2025-12-26 14:38:59', 29);
INSERT INTO `sys_oper_log` VALUES (363, '向院校发出邀请', 1, 'com.ruoyi.system.controller.SysMidshcoolLectureController.inviteUniversity()', 'POST', 1, 'sususu', NULL, '/system/lecture/invite', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"lectureId\":\"1\"}', '{\"msg\":\"邀请已发送\",\"code\":200}', 0, NULL, '2025-12-26 14:41:00', 29);
INSERT INTO `sys_oper_log` VALUES (364, '大学报名中学宣讲会', 1, 'com.ruoyi.system.controller.SysUniversityController.signUpLecture()', 'POST', 1, 'sususu', NULL, '/system/university/signUp', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"lectureId\":\"1\"}', '{\"msg\":\"报名申请已提交\",\"code\":200}', 0, NULL, '2025-12-26 14:42:35', 10);
INSERT INTO `sys_oper_log` VALUES (365, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.edit()', 'PUT', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 18:58:53\",\"cronExpression\":\"* 0/1 * * * ?\",\"invokeTarget\":\"myTask.checkLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":100,\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-26 20:08:39\",\"params\":{},\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 20:08:38', 34);
INSERT INTO `sys_oper_log` VALUES (366, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.edit()', 'PUT', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 18:58:53\",\"cronExpression\":\"0/59 0/1 * * * ?\",\"invokeTarget\":\"myTask.checkLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":100,\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-26 20:09:59\",\"params\":{},\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 20:09:53', 48);
INSERT INTO `sys_oper_log` VALUES (367, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.edit()', 'PUT', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 18:58:53\",\"cronExpression\":\"* 0/1 * * * ?\",\"invokeTarget\":\"myTask.checkLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":100,\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-26 20:10:44\",\"params\":{},\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 20:10:43', 13);
INSERT INTO `sys_oper_log` VALUES (368, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.edit()', 'PUT', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 18:58:53\",\"cronExpression\":\"0/59 0/1 * * * ?\",\"invokeTarget\":\"myTask.checkLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":100,\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-26 20:11:59\",\"params\":{},\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 20:11:48', 10);
INSERT INTO `sys_oper_log` VALUES (369, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.edit()', 'PUT', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"createTime\":\"2025-12-21 18:58:53\",\"cronExpression\":\"0 * * * * ?\",\"invokeTarget\":\"myTask.checkLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":100,\"jobName\":\"修改直播间状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2025-12-26 20:14:00\",\"params\":{},\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-26 20:13:31', 29);
INSERT INTO `sys_oper_log` VALUES (370, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"coverUrl\":\"/profile/LiveRoomCover/2025/12/26/屏幕截图 2025-12-25 181014_20251226202842A001.png\",\"params\":{}}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'title\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( cover_url )           values ( ? )\\r\\n### Cause: java.sql.SQLException: Field \'title\' doesn\'t have a default value\\n; Field \'title\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'title\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 20:28:41', 193);
INSERT INTO `sys_oper_log` VALUES (371, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\' at line 1\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room\\r\\n### Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\' at line 1\\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\' at line 1\",\"code\":500}', 0, NULL, '2025-12-26 20:28:51', 10);
INSERT INTO `sys_oper_log` VALUES (372, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"院校ID和直播标题至少需要填写一个\",\"code\":500}', 0, NULL, '2025-12-26 20:36:54', 14);
INSERT INTO `sys_oper_log` VALUES (373, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"院校ID和直播标题至少需要填写一个\",\"code\":500}', 0, NULL, '2025-12-26 20:37:19', 0);
INSERT INTO `sys_oper_log` VALUES (374, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"院校ID和直播标题至少需要填写一个\",\"code\":500}', 0, NULL, '2025-12-26 20:39:14', 5);
INSERT INTO `sys_oper_log` VALUES (375, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"院校ID和直播标题至少需要填写一个\",\"code\":500}', 0, NULL, '2025-12-26 20:40:08', 0);
INSERT INTO `sys_oper_log` VALUES (376, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\' at line 1\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room\\r\\n### Cause: java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\' at line 1\\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near \'\' at line 1\",\"code\":500}', 0, NULL, '2025-12-26 20:40:23', 44);
INSERT INTO `sys_oper_log` VALUES (377, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"请求数据不能为空\",\"code\":500}', 0, NULL, '2025-12-26 20:42:46', 7);
INSERT INTO `sys_oper_log` VALUES (378, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"params\":{}}', '{\"msg\":\"请求数据不能为空\",\"code\":500}', 0, NULL, '2025-12-26 20:48:48', 317352);
INSERT INTO `sys_oper_log` VALUES (379, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"id\":\"1\"}', '{\"msg\":\"院校ID和直播标题至少需要填写一个\",\"code\":500}', 0, NULL, '2025-12-26 21:02:05', 4);
INSERT INTO `sys_oper_log` VALUES (380, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"universityId\":\"1\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'title\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                                        cover_url )           values ( ?,                                                                                                        ? )\\r\\n### Cause: java.sql.SQLException: Field \'title\' doesn\'t have a default value\\n; Field \'title\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'title\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:02:22', 79);
INSERT INTO `sys_oper_log` VALUES (381, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"title\":\"222\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url )           values ( ?,                                                                                           ?,             ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:02:38', 6);
INSERT INTO `sys_oper_log` VALUES (382, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"title\":\"222\"}', '{\"msg\":\"请求数据不能为空\",\"code\":500}', 0, NULL, '2025-12-26 21:10:34', 8);
INSERT INTO `sys_oper_log` VALUES (383, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '', '{\"msg\":\"请求数据不能为空\",\"code\":500}', 0, NULL, '2025-12-26 21:10:41', 0);
INSERT INTO `sys_oper_log` VALUES (384, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"universityId\":\"1\",\"title\":\"222\"}', '{\"msg\":\"请求数据不能为空\",\"code\":500}', 0, NULL, '2025-12-26 21:11:35', 0);
INSERT INTO `sys_oper_log` VALUES (385, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1001,\\\"universityName\\\":\\\"清华大学\\\",\\\"liveType\\\":\\\"学术讲座\\\",\\\"leader\\\":\\\"张教授\\\",\\\"description\\\":\\\"清华大学公开课：人工智能前沿技术探讨\\\",\\\"userName\\\":\\\"张三\\\",\\\"userId\\\":10001,\\\"title\\\":\\\"AI技术前沿讲座\\\",\\\"streamKey\\\":\\\"stream_key_01\\\",\\\"streamUrl\\\":\\\"rtmp://push.example.com/live/01\\\",\\\"hlsUrl\\\":\\\"https://play.example.com/hls/001.m3u8\\\",\\\"flvUrl\\\":\\\"https://play.example.com/live/001.flv\\\",\\\"status\\\":1,\\\"viewCount\\\":3500,\\\"likeCount\\\":1200,\\\"startTime\\\":\\\"2025-12-22 14:00:00\\\",\\\"endTime\\\":\\\"2025-12-22 16:30:00\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,             university_name,             live_type,             leader,             description,             user_name,             user_id,             title,             cover_url,             stream_key,             stream_url,             hls_url,             flv_url,             status,             view_count,             like_count,             start_time,             end_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'\\n; Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'\",\"code\":500}', 0, NULL, '2025-12-26 21:12:22', 108);
INSERT INTO `sys_oper_log` VALUES (386, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1001,\\\"universityName\\\":\\\"清华大学\\\",\\\"liveType\\\":\\\"学术讲座\\\",\\\"leader\\\":\\\"张教授\\\",\\\"description\\\":\\\"清华大学公开课：人工智能前沿技术探讨\\\",\\\"userName\\\":\\\"张三\\\",\\\"userId\\\":10001,\\\"title\\\":\\\"AI技术前沿讲座\\\",\\\"streamKey\\\":\\\"stream_key_01\\\",\\\"streamUrl\\\":\\\"rtmp://push.example.com/live/01\\\",\\\"hlsUrl\\\":\\\"https://play.example.com/hls/001.m3u8\\\",\\\"flvUrl\\\":\\\"https://play.example.com/live/001.flv\\\",\\\"status\\\":1,\\\"viewCount\\\":3500,\\\"likeCount\\\":1200,\\\"startTime\\\":\\\"2025-12-22 14:00:00\\\",\\\"endTime\\\":\\\"2025-12-22 16:30:00\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,             university_name,             live_type,             leader,             description,             user_name,             user_id,             title,             cover_url,             stream_key,             stream_url,             hls_url,             flv_url,             status,             view_count,             like_count,             start_time,             end_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'\\n; Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'stream_key_01\' for key \'live_room.uk_stream_key\'\",\"code\":500}', 0, NULL, '2025-12-26 21:12:40', 19);
INSERT INTO `sys_oper_log` VALUES (387, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url )           values ( ?,                                                                                           ?,             ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:13:44', 9);
INSERT INTO `sys_oper_log` VALUES (388, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url )           values ( ?,                                                                                           ?,             ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:15:32', 9);
INSERT INTO `sys_oper_log` VALUES (389, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url )           values ( ?,                                                                                           ?,             ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:16:48', 8);
INSERT INTO `sys_oper_log` VALUES (390, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url )           values ( ?,                                                                                           ?,             ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:17:19', 6);
INSERT INTO `sys_oper_log` VALUES (391, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"file\":\"file://C:\\\\Users\\\\苏秉铂w\\\\Pictures\\\\Screenshots\\\\屏幕截图 2025-12-26 195750.png\",\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title )           values ( ?,                                                                                           ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:18:07', 5);
INSERT INTO `sys_oper_log` VALUES (392, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url )           values ( ?,                                                                                           ?,             ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:18:14', 14);
INSERT INTO `sys_oper_log` VALUES (393, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url )           values ( ?,                                                                                           ?,             ? )\\r\\n### Cause: java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\\n; Field \'stream_key\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'stream_key\' doesn\'t have a default value\",\"code\":500}', 0, NULL, '2025-12-26 21:18:21', 9);
INSERT INTO `sys_oper_log` VALUES (394, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\",\\\"streamKey\\\":\\\"test_stream_key_001\\\"}\"}', '{\"msg\":\"新增成功\",\"coverUrl\":\"/profile/LiveRoomCover/2025/12/26/屏幕截图 2025-12-26 201943_20251226211904A009.png\",\"code\":200,\"roomId\":16}', 0, NULL, '2025-12-26 21:19:03', 19);
INSERT INTO `sys_oper_log` VALUES (395, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\",\\\"streamKey\\\":\\\"test_stream_key_001\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url,             stream_key )           values ( ?,                                                                                           ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\\n; Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\",\"code\":500}', 0, NULL, '2025-12-27 13:36:47', 209);
INSERT INTO `sys_oper_log` VALUES (396, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\",\\\"streamKey\\\":\\\"test_stream_key_001\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url,             stream_key )           values ( ?,                                                                                           ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\\n; Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\",\"code\":500}', 0, NULL, '2025-12-27 13:37:01', 15);
INSERT INTO `sys_oper_log` VALUES (397, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":2,\\\"title\\\":\\\"测试直播间\\\",\\\"streamKey\\\":\\\"test_stream_key_001\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url,             stream_key )           values ( ?,                                                                                           ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\\n; Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_001\' for key \'live_room.uk_stream_key\'\",\"code\":500}', 0, NULL, '2025-12-27 13:37:13', 12);
INSERT INTO `sys_oper_log` VALUES (398, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":2,\\\"title\\\":\\\"测试直播间\\\",\\\"streamKey\\\":\\\"test_stream_key_002\\\"}\"}', '{\"msg\":\"新增成功\",\"coverUrl\":\"/profile/LiveRoomCover/2025/12/27/屏幕截图 2025-12-26 201943_20251227133723A004.png\",\"code\":200,\"roomId\":20}', 0, NULL, '2025-12-27 13:37:20', 24);
INSERT INTO `sys_oper_log` VALUES (399, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\",\\\"streamKey\\\":\\\"test_stream_key_003\\\"}\"}', '{\"msg\":\"新增成功\",\"coverUrl\":\"/profile/LiveRoomCover/2025/12/27/屏幕截图 2025-12-26 201943_20251227133737A005.png\",\"code\":200,\"roomId\":21}', 0, NULL, '2025-12-27 13:37:34', 32);
INSERT INTO `sys_oper_log` VALUES (400, '直播间信息', 1, 'com.ruoyi.system.controller.LiveRoomController.add()', 'POST', 1, 'sususu', NULL, '/system/room', '127.0.0.1', '内网IP', '{\"data\":\"{\\\"universityId\\\":1,\\\"title\\\":\\\"测试直播间\\\",\\\"streamKey\\\":\\\"test_stream_key_003\\\"}\"}', '{\"msg\":\"新增失败: \\r\\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_003\' for key \'live_room.uk_stream_key\'\\r\\n### The error may exist in file [D:\\\\ProjectCode\\\\ihavc-dev\\\\ihavc\\\\target\\\\classes\\\\mybatis\\\\system\\\\LiveRoomMapper.xml]\\r\\n### The error may involve com.ruoyi.system.mapper.LiveRoomMapper.insertLiveRoom-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into live_room          ( university_id,                                                                                           title,             cover_url,             stream_key )           values ( ?,                                                                                           ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_003\' for key \'live_room.uk_stream_key\'\\n; Duplicate entry \'test_stream_key_003\' for key \'live_room.uk_stream_key\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'test_stream_key_003\' for key \'live_room.uk_stream_key\'\",\"code\":500}', 0, NULL, '2025-12-27 13:37:40', 36);
INSERT INTO `sys_oper_log` VALUES (401, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_lecture_status\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-27 15:31:25', 102);
INSERT INTO `sys_oper_log` VALUES (402, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"status\",\"className\":\"SysUniversityLectureStatus\",\"columns\":[{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":300,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-27 15:31:25\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LectureId\",\"columnComment\":\"中学宣讲会id\",\"columnId\":301,\"columnName\":\"lecture_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-27 15:31:25\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"lectureId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"院校报名中学宣讲会的状态(0 未报名 1 审核中 2 同意 3 拒绝)\",\"columnId\":302,\"columnName\":\"status\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-27 15:31:25\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"status\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":31,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreateTime\",\"columnComment\":\"创建时间\",\"columnId\":303,\"columnName\":\"create_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2025-12-27 15:31:25\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequir', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-27 15:32:57', 48);
INSERT INTO `sys_oper_log` VALUES (403, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_lecture_status\"}', NULL, 0, NULL, '2025-12-27 15:33:00', 179);
INSERT INTO `sys_oper_log` VALUES (404, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_midshcool_lecture\"}', NULL, 0, NULL, '2026-01-13 15:33:44', 179);
INSERT INTO `sys_oper_log` VALUES (405, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_middle_school\"}', NULL, 0, NULL, '2026-01-13 15:55:08', 89);
INSERT INTO `sys_oper_log` VALUES (406, '大学报名中学宣讲会', 1, 'com.ruoyi.system.controller.SysUniversityController.signUpLecture()', 'POST', 1, 'sususu', NULL, '/system/university/signUp', '127.0.0.1', '内网IP', '{\"description\":\"详细介绍清华大学2025年招生政策、录取标准及专业选择建议\",\"endTime\":\"2025-03-20 16:00:00\",\"lectureId\":1,\"lecturer\":\"清华大学招生办主任\",\"liveTime\":\"2025-03-20 14:00:00\",\"liveTitle\":\"清华大学2025年招生政策解读直播\",\"liveTopic\":\"招生政策\",\"liveUrl\":\"https://live.example.com/tsinghua-new-001\",\"maxViewers\":1000,\"startTime\":\"2025-03-20 14:00:00\",\"teacherId\":1,\"universityId\":1}', NULL, 1, 'nested exception is org.apache.ibatis.binding.BindingException: Parameter \'universityId\' not found. Available parameters are [arg1, arg0, param1, param2]', '2026-01-14 15:08:01', 87);
INSERT INTO `sys_oper_log` VALUES (407, '大学报名中学宣讲会', 1, 'com.ruoyi.system.controller.SysUniversityController.signUpLecture()', 'POST', 1, 'sususu', NULL, '/system/university/signUp', '127.0.0.1', '内网IP', '{\"description\":\"详细介绍清华大学2025年招生政策、录取标准及专业选择建议\",\"endTime\":\"2025-03-20 16:00:00\",\"lectureId\":1,\"lecturer\":\"清华大学招生办主任\",\"liveTime\":\"2025-03-20 14:00:00\",\"liveTitle\":\"清华大学2025年招生政策解读直播\",\"liveTopic\":\"招生政策\",\"liveUrl\":\"https://live.example.com/tsinghua-new-001\",\"maxViewers\":1000,\"startTime\":\"2025-03-20 14:00:00\",\"teacherId\":1,\"universityId\":1}', '{\"msg\":\"大学已经报名过此宣讲会\",\"code\":500}', 0, NULL, '2026-01-14 15:15:16', 81);
INSERT INTO `sys_oper_log` VALUES (408, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_certification\"}', NULL, 0, NULL, '2026-01-14 17:49:46', 311);
INSERT INTO `sys_oper_log` VALUES (409, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 16:58:06', 25);
INSERT INTO `sys_oper_log` VALUES (410, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:01:09', 5);
INSERT INTO `sys_oper_log` VALUES (411, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:01:10', 38);
INSERT INTO `sys_oper_log` VALUES (412, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:01:28', 6);
INSERT INTO `sys_oper_log` VALUES (413, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:01:57', 8);
INSERT INTO `sys_oper_log` VALUES (414, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:02:15', 6);
INSERT INTO `sys_oper_log` VALUES (415, '角色管理', 2, 'com.ruoyi.system.controller.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"dataScope\":\"1\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2006,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,2007,2008,2009,2010,2011,2012,2013,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2024,2025,2026,2027,2028,2029,2030,2031,2032,2033,2034,2035,2036,2037,2038,2039,2040,2041,2042,2043,2044,2045,2046,2047,2048,2049,2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2063,2064,2065,2066,2067,2068,2069,2070,2071,2072,2073,2074,2075,2076,2077,2078,2079,2080,2081,2082,2083,2084,2085,2086,2087,2088,2089,2090,116,1055,1056,1057,1058,1059,1060,117,1016,1017],\"params\":{},\"roleId\":6,\"roleKey\":\"admin\",\"roleName\":\"审核员\",\"roleSort\":1,\"status\":\"0\"}', '{\"msg\":\"修改角色\'审核员\'失败，角色权限已存在\",\"code\":500}', 0, NULL, '2026-01-15 17:06:38', 17);
INSERT INTO `sys_oper_log` VALUES (416, '角色管理', 2, 'com.ruoyi.system.controller.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"dataScope\":\"1\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2006,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,2007,2008,2009,2010,2011,2012,2013,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2024,2025,2026,2027,2028,2029,2030,2031,2032,2033,2034,2035,2036,2037,2038,2039,2040,2041,2042,2043,2044,2045,2046,2047,2048,2049,2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2063,2064,2065,2066,2067,2068,2069,2070,2071,2072,2073,2074,2075,2076,2077,2078,2079,2080,2081,2082,2083,2084,2085,2086,2087,2088,2089,2090,116,1055,1056,1057,1058,1059,1060,117,1016,1017],\"params\":{},\"roleId\":6,\"roleKey\":\"shenHe\",\"roleName\":\"审核员\",\"roleSort\":1,\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 17:06:53', 42);
INSERT INTO `sys_oper_log` VALUES (417, '角色管理', 4, 'com.ruoyi.system.controller.SysRoleController.selectAuthUserAll()', 'PUT', 1, 'admin', '研发部门', '/system/role/authUser/selectAll', '127.0.0.1', '内网IP', '{\"roleId\":\"6\",\"userIds\":\"129\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 17:07:45', 6);
INSERT INTO `sys_oper_log` VALUES (418, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:07:55', 14);
INSERT INTO `sys_oper_log` VALUES (419, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '12121211111212', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"updateBy\":\"12121211111212\",\"userId\":128}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 17:08:15', 11);
INSERT INTO `sys_oper_log` VALUES (420, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '审核员', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"1\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:10:12', 3);
INSERT INTO `sys_oper_log` VALUES (421, '角色管理', 4, 'com.ruoyi.system.controller.SysRoleController.selectAuthUserAll()', 'PUT', 1, 'admin', '研发部门', '/system/role/authUser/selectAll', '127.0.0.1', '内网IP', '{\"roleId\":\"6\",\"userIds\":\"130\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 17:10:20', 6);
INSERT INTO `sys_oper_log` VALUES (422, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '审核员', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"1\",\"userId\":128}', NULL, 1, '没有权限访问用户数据！', '2026-01-15 17:10:26', 5);
INSERT INTO `sys_oper_log` VALUES (423, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '审核员', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"1\",\"updateBy\":\"审核员\",\"userId\":128}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 17:10:44', 9);
INSERT INTO `sys_oper_log` VALUES (424, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/31', '127.0.0.1', '内网IP', '[31]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 20:35:56', 13);
INSERT INTO `sys_oper_log` VALUES (425, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_lecture_status\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 20:36:02', 47);
INSERT INTO `sys_oper_log` VALUES (426, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"status\",\"className\":\"SysUniversityLectureStatus\",\"columns\":[{\"capJavaField\":\"LiveId\",\"columnComment\":\"院校直播间id\",\"columnId\":307,\"columnName\":\"live_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-01-15 20:36:02\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"liveId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":32,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LectureId\",\"columnComment\":\"中学宣讲会id\",\"columnId\":308,\"columnName\":\"lecture_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-01-15 20:36:02\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"lectureId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":32,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"院校报名中学宣讲会的状态(0 未报名 1 审核中 2 同意 3 拒绝)\",\"columnId\":309,\"columnName\":\"status\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-01-15 20:36:02\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"status\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":32,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreateTime\",\"columnComment\":\"创建时间\",\"columnId\":310,\"columnName\":\"create_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2026-01-15 20:36:02\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isIncre', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-15 20:36:48', 53);
INSERT INTO `sys_oper_log` VALUES (427, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_university_lecture_status\"}', NULL, 0, NULL, '2026-01-15 20:36:51', 207);
INSERT INTO `sys_oper_log` VALUES (428, '向院校发出邀请', 1, 'com.ruoyi.system.controller.SysMidshcoolLectureController.inviteUniversity()', 'POST', 1, '清华大学', '学院', '/system/lecture/invite', '127.0.0.1', '内网IP', '{\"universityIds\":\"10248,10040\",\"lectureId\":\"7\"}', '{\"msg\":\"已向2所院校发送邀请\",\"code\":200}', 0, NULL, '2026-01-16 15:30:14', 131);
INSERT INTO `sys_oper_log` VALUES (429, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '审核员', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"1\",\"updateBy\":\"审核员\",\"userId\":128}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-16 16:31:46', 35);
INSERT INTO `sys_oper_log` VALUES (430, '用户管理', 2, 'com.ruoyi.system.controller.SysUserController.changePermission()', 'PUT', 1, '审核员', NULL, '/system/user/changePermission', '127.0.0.1', '内网IP', '{\"admin\":false,\"params\":{},\"permission\":\"0\",\"updateBy\":\"审核员\",\"userId\":128}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-16 16:34:18', 39);
INSERT INTO `sys_oper_log` VALUES (431, '定时任务', 1, 'com.ruoyi.quartz.controller.SysJobController.add()', 'POST', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"cronExpression\":\"0 * * * * ?\",\"invokeTarget\":\"lectureLiveStatusTask.checkLectureLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":101,\"jobName\":\"修改高校在线咨询会状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2026-01-31 10:34:00\",\"params\":{},\"status\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-31 10:33:44', 38);
INSERT INTO `sys_oper_log` VALUES (432, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/monitor/job/changeStatus', '127.0.0.1', '内网IP', '{\"jobId\":101,\"misfirePolicy\":\"0\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-31 10:33:49', 20);
INSERT INTO `sys_oper_log` VALUES (433, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.edit()', 'PUT', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"createTime\":\"2026-01-31 10:33:44\",\"cronExpression\":\"0 * * * * ?\",\"invokeTarget\":\"lectureLiveStatusTask.checkLectureLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":101,\"jobName\":\"修改高校在线咨询会状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2026-01-31 10:35:00\",\"params\":{},\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-31 10:33:58', 22);
INSERT INTO `sys_oper_log` VALUES (434, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.edit()', 'PUT', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"createTime\":\"2026-01-31 10:33:44\",\"cronExpression\":\"0 * * * * ?\",\"invokeTarget\":\"lectureLiveStatusTask.checkLectureLiveStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":101,\"jobName\":\"修改高校在线咨询会状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2026-01-31 10:35:00\",\"params\":{},\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-31 10:34:03', 17);
INSERT INTO `sys_oper_log` VALUES (435, '定时任务', 1, 'com.ruoyi.quartz.controller.SysJobController.add()', 'POST', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '', '{\"msg\":\"新增任务\'修改中学宣讲会状态\'失败，Cron表达式不正确\",\"code\":500}', 0, NULL, '2026-01-31 17:48:30', 9);
INSERT INTO `sys_oper_log` VALUES (436, '定时任务', 1, 'com.ruoyi.quartz.controller.SysJobController.add()', 'POST', 1, 'admin', '研发部门', '/monitor/job', '127.0.0.1', '内网IP', '{\"concurrent\":\"1\",\"createBy\":\"admin\",\"cronExpression\":\"0 * * * * ?\",\"invokeTarget\":\"midshcoolLectureTask.checkLectureStatusTask()\",\"jobGroup\":\"DEFAULT\",\"jobId\":102,\"jobName\":\"修改中学宣讲会状态\",\"misfirePolicy\":\"1\",\"nextValidTime\":\"2026-01-31 17:49:00\",\"params\":{},\"status\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-31 17:48:39', 29);
INSERT INTO `sys_oper_log` VALUES (437, '定时任务', 2, 'com.ruoyi.quartz.controller.SysJobController.changeStatus()', 'PUT', 1, 'admin', '研发部门', '/monitor/job/changeStatus', '127.0.0.1', '内网IP', '{\"jobId\":102,\"misfirePolicy\":\"0\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-31 17:48:42', 17);
INSERT INTO `sys_oper_log` VALUES (438, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/22', '127.0.0.1', '内网IP', '[22]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-01 23:57:03', 39);
INSERT INTO `sys_oper_log` VALUES (439, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_day\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-01 23:57:26', 83);
INSERT INTO `sys_oper_log` VALUES (440, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"day\",\"className\":\"SysOpenDay\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"开放日id\",\"columnId\":314,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-01 23:57:26\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":315,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-01 23:57:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityName\",\"columnComment\":\"院校名称\",\"columnId\":316,\"columnName\":\"university_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-02-01 23:57:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universityName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":33,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StartTime\",\"columnComment\":\"活动开始时间\",\"columnId\":317,\"columnName\":\"start_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2026-02-01 23:57:26\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-01 23:57:53', 81);
INSERT INTO `sys_oper_log` VALUES (441, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_day\"}', NULL, 0, NULL, '2026-02-01 23:57:56', 52);
INSERT INTO `sys_oper_log` VALUES (442, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_teacher\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-03 21:58:19', 81);
INSERT INTO `sys_oper_log` VALUES (443, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"teacher\",\"className\":\"SysOpenTeacher\",\"columns\":[{\"capJavaField\":\"OpenId\",\"columnComment\":\"开放日id\",\"columnId\":326,\"columnName\":\"open_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-03 21:58:19\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"openId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":34,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeacherId\",\"columnComment\":\"老师id\",\"columnId\":327,\"columnName\":\"teacher_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-03 21:58:19\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":34,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":true,\"functionAuthor\":\"ruoyi\",\"functionName\":\"开放日老师关联表\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"system\",\"options\":\"{\\\"parentMenuId\\\":3}\",\"packageName\":\"com.ruoyi.system\",\"params\":{\"parentMenuId\":3},\"parentMenuId\":3,\"sub\":false,\"tableComment\":\"开放日老师关联表\",\"tableId\":34,\"tableName\":\"sys_open_teacher\",\"tplCategory\":\"crud\",\"tplWebType\":\"element-plus\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-03 21:59:31', 42);
INSERT INTO `sys_oper_log` VALUES (444, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_teacher\"}', NULL, 0, NULL, '2026-02-03 21:59:35', 187);
INSERT INTO `sys_oper_log` VALUES (445, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_teacher\"}', NULL, 0, NULL, '2026-02-03 22:01:17', 87);
INSERT INTO `sys_oper_log` VALUES (446, '代码生成', 3, 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', 1, 'admin', '研发部门', '/tool/gen/20', '127.0.0.1', '内网IP', '[20]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-03 23:00:04', 46);
INSERT INTO `sys_oper_log` VALUES (447, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_college\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-03 23:00:08', 160);
INSERT INTO `sys_oper_log` VALUES (448, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"college\",\"className\":\"SysCollege\",\"columns\":[{\"capJavaField\":\"CollegeId\",\"columnComment\":\"学院id\",\"columnId\":328,\"columnName\":\"college_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-03 23:00:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":35,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":329,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-03 23:00:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"universityId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":35,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeName\",\"columnComment\":\"学院名称\",\"columnId\":330,\"columnName\":\"college_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-02-03 23:00:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"collegeName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":35,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeEmail\",\"columnComment\":\"学院邮箱\",\"columnId\":331,\"columnName\":\"college_email\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-02-03 23:00:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-03 23:00:30', 100);
INSERT INTO `sys_oper_log` VALUES (449, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_college\"}', NULL, 0, NULL, '2026-02-03 23:00:33', 261);
INSERT INTO `sys_oper_log` VALUES (450, '院校开放日和学院关联表', 3, 'com.ruoyi.system.controller.SysOpenCollegeController.removeByOpenDayAndCollege()', 'DELETE', 1, 'sususu', NULL, '/system/opendaycollege/byOpenDayAndCollege/1/1', '127.0.0.1', '内网IP', '1 1', NULL, 1, 'nested exception is org.apache.ibatis.binding.BindingException: Parameter \'openDayId\' not found. Available parameters are [arg1, arg0, param1, param2]', '2026-02-08 11:55:40', 33);
INSERT INTO `sys_oper_log` VALUES (451, '院校开放日和学院关联表', 3, 'com.ruoyi.system.controller.SysOpenCollegeController.removeByOpenDayAndCollege()', 'DELETE', 1, 'sususu', NULL, '/system/opendaycollege/byOpenDayAndCollege/1/1', '127.0.0.1', '内网IP', '1 1', '{\"msg\":\"操作失败\",\"code\":500}', 0, NULL, '2026-02-08 12:00:42', 34);
INSERT INTO `sys_oper_log` VALUES (452, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_liveRoom,sys_openLive_teacher\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-08 15:22:50', 221);
INSERT INTO `sys_oper_log` VALUES (453, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"liveRoom\",\"className\":\"SysOpenLiveroom\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"开放日学院直播间id\",\"columnId\":358,\"columnName\":\"id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":37,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeId\",\"columnComment\":\"学院id\",\"columnId\":359,\"columnName\":\"college_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":37,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CollegeName\",\"columnComment\":\"学院名称\",\"columnId\":360,\"columnName\":\"college_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"collegeName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":37,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UniversityId\",\"columnComment\":\"院校id\",\"columnId\":361,\"columnName\":\"university_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"universi', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-08 15:23:45', 118);
INSERT INTO `sys_oper_log` VALUES (454, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"teacher\",\"className\":\"SysOpenliveTeacher\",\"columns\":[{\"capJavaField\":\"OpenLiveId\",\"columnComment\":\"开放日直播id\",\"columnId\":344,\"columnName\":\"open_live_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"openLiveId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":36,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeacherId\",\"columnComment\":\"老师id\",\"columnId\":345,\"columnName\":\"teacher_id\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teacherId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":36,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LineLength\",\"columnComment\":\"排队人数\",\"columnId\":346,\"columnName\":\"line_length\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"lineLength\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":36,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LiveUrl\",\"columnComment\":\"直播链接\",\"columnId\":347,\"columnName\":\"live_url\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-02-08 15:22:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-02-08 15:26:51', 48);
INSERT INTO `sys_oper_log` VALUES (455, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_open_liveRoom\"}', NULL, 0, NULL, '2026-02-08 15:27:18', 224);
INSERT INTO `sys_oper_log` VALUES (456, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"sys_openLive_teacher\"}', NULL, 0, NULL, '2026-02-08 15:27:27', 51);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2025-10-01 02:32:38', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2025-10-01 02:32:38', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL, '普通角色');
INSERT INTO `sys_role` VALUES (3, '高校用户', 'teacher', 3, '1', 1, 1, '0', '0', 'admin', '2025-10-01 02:32:38', '', NULL, '高校用户');
INSERT INTO `sys_role` VALUES (4, '中学用户', 'middle', 4, '1', 1, 1, '0', '0', '', NULL, '', NULL, '中学用户');
INSERT INTO `sys_role` VALUES (5, '个人用户', 'people', 5, '1', 1, 1, '0', '0', '', NULL, '', NULL, '个人用户');
INSERT INTO `sys_role` VALUES (6, '审核员', 'shenHe', 1, '1', 1, 1, '0', '0', '', NULL, 'admin', '2026-01-15 17:06:53', '审核员');
INSERT INTO `sys_role` VALUES (7, '学院用户', 'college', 6, '1', 1, 1, '0', '0', '', NULL, '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);
INSERT INTO `sys_role_menu` VALUES (3, 2019);
INSERT INTO `sys_role_menu` VALUES (3, 2020);
INSERT INTO `sys_role_menu` VALUES (3, 2021);
INSERT INTO `sys_role_menu` VALUES (3, 2022);
INSERT INTO `sys_role_menu` VALUES (3, 2023);
INSERT INTO `sys_role_menu` VALUES (3, 2024);
INSERT INTO `sys_role_menu` VALUES (3, 2029);
INSERT INTO `sys_role_menu` VALUES (3, 2031);
INSERT INTO `sys_role_menu` VALUES (3, 2032);
INSERT INTO `sys_role_menu` VALUES (3, 2033);
INSERT INTO `sys_role_menu` VALUES (3, 2034);
INSERT INTO `sys_role_menu` VALUES (3, 2037);
INSERT INTO `sys_role_menu` VALUES (3, 2043);
INSERT INTO `sys_role_menu` VALUES (3, 2044);
INSERT INTO `sys_role_menu` VALUES (3, 2045);
INSERT INTO `sys_role_menu` VALUES (3, 2046);
INSERT INTO `sys_role_menu` VALUES (3, 2047);
INSERT INTO `sys_role_menu` VALUES (3, 2048);
INSERT INTO `sys_role_menu` VALUES (3, 2049);
INSERT INTO `sys_role_menu` VALUES (3, 2050);
INSERT INTO `sys_role_menu` VALUES (3, 2051);
INSERT INTO `sys_role_menu` VALUES (3, 2052);
INSERT INTO `sys_role_menu` VALUES (3, 2053);
INSERT INTO `sys_role_menu` VALUES (3, 2097);
INSERT INTO `sys_role_menu` VALUES (3, 2098);
INSERT INTO `sys_role_menu` VALUES (3, 2099);
INSERT INTO `sys_role_menu` VALUES (3, 2100);
INSERT INTO `sys_role_menu` VALUES (3, 2101);
INSERT INTO `sys_role_menu` VALUES (3, 2102);
INSERT INTO `sys_role_menu` VALUES (4, 2019);
INSERT INTO `sys_role_menu` VALUES (4, 2020);
INSERT INTO `sys_role_menu` VALUES (4, 2021);
INSERT INTO `sys_role_menu` VALUES (4, 2022);
INSERT INTO `sys_role_menu` VALUES (4, 2023);
INSERT INTO `sys_role_menu` VALUES (4, 2024);
INSERT INTO `sys_role_menu` VALUES (4, 2032);
INSERT INTO `sys_role_menu` VALUES (4, 2043);
INSERT INTO `sys_role_menu` VALUES (4, 2044);
INSERT INTO `sys_role_menu` VALUES (4, 2045);
INSERT INTO `sys_role_menu` VALUES (4, 2046);
INSERT INTO `sys_role_menu` VALUES (4, 2047);
INSERT INTO `sys_role_menu` VALUES (4, 2048);
INSERT INTO `sys_role_menu` VALUES (4, 2075);
INSERT INTO `sys_role_menu` VALUES (4, 2079);
INSERT INTO `sys_role_menu` VALUES (4, 2082);
INSERT INTO `sys_role_menu` VALUES (4, 2097);
INSERT INTO `sys_role_menu` VALUES (4, 2098);
INSERT INTO `sys_role_menu` VALUES (4, 2099);
INSERT INTO `sys_role_menu` VALUES (4, 2100);
INSERT INTO `sys_role_menu` VALUES (4, 2101);
INSERT INTO `sys_role_menu` VALUES (4, 2102);
INSERT INTO `sys_role_menu` VALUES (5, 2019);
INSERT INTO `sys_role_menu` VALUES (5, 2020);
INSERT INTO `sys_role_menu` VALUES (5, 2021);
INSERT INTO `sys_role_menu` VALUES (5, 2022);
INSERT INTO `sys_role_menu` VALUES (5, 2023);
INSERT INTO `sys_role_menu` VALUES (5, 2024);
INSERT INTO `sys_role_menu` VALUES (5, 2061);
INSERT INTO `sys_role_menu` VALUES (5, 2062);
INSERT INTO `sys_role_menu` VALUES (5, 2063);
INSERT INTO `sys_role_menu` VALUES (5, 2064);
INSERT INTO `sys_role_menu` VALUES (5, 2065);
INSERT INTO `sys_role_menu` VALUES (5, 2066);
INSERT INTO `sys_role_menu` VALUES (6, 1);
INSERT INTO `sys_role_menu` VALUES (6, 2);
INSERT INTO `sys_role_menu` VALUES (6, 3);
INSERT INTO `sys_role_menu` VALUES (6, 100);
INSERT INTO `sys_role_menu` VALUES (6, 101);
INSERT INTO `sys_role_menu` VALUES (6, 102);
INSERT INTO `sys_role_menu` VALUES (6, 105);
INSERT INTO `sys_role_menu` VALUES (6, 106);
INSERT INTO `sys_role_menu` VALUES (6, 107);
INSERT INTO `sys_role_menu` VALUES (6, 108);
INSERT INTO `sys_role_menu` VALUES (6, 109);
INSERT INTO `sys_role_menu` VALUES (6, 110);
INSERT INTO `sys_role_menu` VALUES (6, 111);
INSERT INTO `sys_role_menu` VALUES (6, 112);
INSERT INTO `sys_role_menu` VALUES (6, 113);
INSERT INTO `sys_role_menu` VALUES (6, 114);
INSERT INTO `sys_role_menu` VALUES (6, 115);
INSERT INTO `sys_role_menu` VALUES (6, 116);
INSERT INTO `sys_role_menu` VALUES (6, 117);
INSERT INTO `sys_role_menu` VALUES (6, 500);
INSERT INTO `sys_role_menu` VALUES (6, 501);
INSERT INTO `sys_role_menu` VALUES (6, 1000);
INSERT INTO `sys_role_menu` VALUES (6, 1001);
INSERT INTO `sys_role_menu` VALUES (6, 1002);
INSERT INTO `sys_role_menu` VALUES (6, 1003);
INSERT INTO `sys_role_menu` VALUES (6, 1004);
INSERT INTO `sys_role_menu` VALUES (6, 1005);
INSERT INTO `sys_role_menu` VALUES (6, 1006);
INSERT INTO `sys_role_menu` VALUES (6, 1007);
INSERT INTO `sys_role_menu` VALUES (6, 1008);
INSERT INTO `sys_role_menu` VALUES (6, 1009);
INSERT INTO `sys_role_menu` VALUES (6, 1010);
INSERT INTO `sys_role_menu` VALUES (6, 1011);
INSERT INTO `sys_role_menu` VALUES (6, 1012);
INSERT INTO `sys_role_menu` VALUES (6, 1013);
INSERT INTO `sys_role_menu` VALUES (6, 1014);
INSERT INTO `sys_role_menu` VALUES (6, 1015);
INSERT INTO `sys_role_menu` VALUES (6, 1016);
INSERT INTO `sys_role_menu` VALUES (6, 1017);
INSERT INTO `sys_role_menu` VALUES (6, 1025);
INSERT INTO `sys_role_menu` VALUES (6, 1026);
INSERT INTO `sys_role_menu` VALUES (6, 1027);
INSERT INTO `sys_role_menu` VALUES (6, 1028);
INSERT INTO `sys_role_menu` VALUES (6, 1029);
INSERT INTO `sys_role_menu` VALUES (6, 1030);
INSERT INTO `sys_role_menu` VALUES (6, 1031);
INSERT INTO `sys_role_menu` VALUES (6, 1032);
INSERT INTO `sys_role_menu` VALUES (6, 1033);
INSERT INTO `sys_role_menu` VALUES (6, 1034);
INSERT INTO `sys_role_menu` VALUES (6, 1035);
INSERT INTO `sys_role_menu` VALUES (6, 1036);
INSERT INTO `sys_role_menu` VALUES (6, 1037);
INSERT INTO `sys_role_menu` VALUES (6, 1038);
INSERT INTO `sys_role_menu` VALUES (6, 1039);
INSERT INTO `sys_role_menu` VALUES (6, 1040);
INSERT INTO `sys_role_menu` VALUES (6, 1041);
INSERT INTO `sys_role_menu` VALUES (6, 1042);
INSERT INTO `sys_role_menu` VALUES (6, 1043);
INSERT INTO `sys_role_menu` VALUES (6, 1044);
INSERT INTO `sys_role_menu` VALUES (6, 1045);
INSERT INTO `sys_role_menu` VALUES (6, 1046);
INSERT INTO `sys_role_menu` VALUES (6, 1047);
INSERT INTO `sys_role_menu` VALUES (6, 1048);
INSERT INTO `sys_role_menu` VALUES (6, 1049);
INSERT INTO `sys_role_menu` VALUES (6, 1050);
INSERT INTO `sys_role_menu` VALUES (6, 1051);
INSERT INTO `sys_role_menu` VALUES (6, 1052);
INSERT INTO `sys_role_menu` VALUES (6, 1053);
INSERT INTO `sys_role_menu` VALUES (6, 1054);
INSERT INTO `sys_role_menu` VALUES (6, 1055);
INSERT INTO `sys_role_menu` VALUES (6, 1056);
INSERT INTO `sys_role_menu` VALUES (6, 1057);
INSERT INTO `sys_role_menu` VALUES (6, 1058);
INSERT INTO `sys_role_menu` VALUES (6, 1059);
INSERT INTO `sys_role_menu` VALUES (6, 1060);
INSERT INTO `sys_role_menu` VALUES (6, 2006);
INSERT INTO `sys_role_menu` VALUES (6, 2007);
INSERT INTO `sys_role_menu` VALUES (6, 2008);
INSERT INTO `sys_role_menu` VALUES (6, 2009);
INSERT INTO `sys_role_menu` VALUES (6, 2010);
INSERT INTO `sys_role_menu` VALUES (6, 2011);
INSERT INTO `sys_role_menu` VALUES (6, 2012);
INSERT INTO `sys_role_menu` VALUES (6, 2013);
INSERT INTO `sys_role_menu` VALUES (6, 2014);
INSERT INTO `sys_role_menu` VALUES (6, 2015);
INSERT INTO `sys_role_menu` VALUES (6, 2016);
INSERT INTO `sys_role_menu` VALUES (6, 2017);
INSERT INTO `sys_role_menu` VALUES (6, 2018);
INSERT INTO `sys_role_menu` VALUES (6, 2019);
INSERT INTO `sys_role_menu` VALUES (6, 2020);
INSERT INTO `sys_role_menu` VALUES (6, 2021);
INSERT INTO `sys_role_menu` VALUES (6, 2022);
INSERT INTO `sys_role_menu` VALUES (6, 2023);
INSERT INTO `sys_role_menu` VALUES (6, 2024);
INSERT INTO `sys_role_menu` VALUES (6, 2025);
INSERT INTO `sys_role_menu` VALUES (6, 2026);
INSERT INTO `sys_role_menu` VALUES (6, 2027);
INSERT INTO `sys_role_menu` VALUES (6, 2028);
INSERT INTO `sys_role_menu` VALUES (6, 2029);
INSERT INTO `sys_role_menu` VALUES (6, 2030);
INSERT INTO `sys_role_menu` VALUES (6, 2031);
INSERT INTO `sys_role_menu` VALUES (6, 2032);
INSERT INTO `sys_role_menu` VALUES (6, 2033);
INSERT INTO `sys_role_menu` VALUES (6, 2034);
INSERT INTO `sys_role_menu` VALUES (6, 2035);
INSERT INTO `sys_role_menu` VALUES (6, 2036);
INSERT INTO `sys_role_menu` VALUES (6, 2037);
INSERT INTO `sys_role_menu` VALUES (6, 2038);
INSERT INTO `sys_role_menu` VALUES (6, 2039);
INSERT INTO `sys_role_menu` VALUES (6, 2040);
INSERT INTO `sys_role_menu` VALUES (6, 2041);
INSERT INTO `sys_role_menu` VALUES (6, 2042);
INSERT INTO `sys_role_menu` VALUES (6, 2043);
INSERT INTO `sys_role_menu` VALUES (6, 2044);
INSERT INTO `sys_role_menu` VALUES (6, 2045);
INSERT INTO `sys_role_menu` VALUES (6, 2046);
INSERT INTO `sys_role_menu` VALUES (6, 2047);
INSERT INTO `sys_role_menu` VALUES (6, 2048);
INSERT INTO `sys_role_menu` VALUES (6, 2049);
INSERT INTO `sys_role_menu` VALUES (6, 2050);
INSERT INTO `sys_role_menu` VALUES (6, 2051);
INSERT INTO `sys_role_menu` VALUES (6, 2052);
INSERT INTO `sys_role_menu` VALUES (6, 2053);
INSERT INTO `sys_role_menu` VALUES (6, 2054);
INSERT INTO `sys_role_menu` VALUES (6, 2055);
INSERT INTO `sys_role_menu` VALUES (6, 2056);
INSERT INTO `sys_role_menu` VALUES (6, 2057);
INSERT INTO `sys_role_menu` VALUES (6, 2058);
INSERT INTO `sys_role_menu` VALUES (6, 2059);
INSERT INTO `sys_role_menu` VALUES (6, 2060);
INSERT INTO `sys_role_menu` VALUES (6, 2061);
INSERT INTO `sys_role_menu` VALUES (6, 2062);
INSERT INTO `sys_role_menu` VALUES (6, 2063);
INSERT INTO `sys_role_menu` VALUES (6, 2064);
INSERT INTO `sys_role_menu` VALUES (6, 2065);
INSERT INTO `sys_role_menu` VALUES (6, 2066);
INSERT INTO `sys_role_menu` VALUES (6, 2067);
INSERT INTO `sys_role_menu` VALUES (6, 2068);
INSERT INTO `sys_role_menu` VALUES (6, 2069);
INSERT INTO `sys_role_menu` VALUES (6, 2070);
INSERT INTO `sys_role_menu` VALUES (6, 2071);
INSERT INTO `sys_role_menu` VALUES (6, 2072);
INSERT INTO `sys_role_menu` VALUES (6, 2073);
INSERT INTO `sys_role_menu` VALUES (6, 2074);
INSERT INTO `sys_role_menu` VALUES (6, 2075);
INSERT INTO `sys_role_menu` VALUES (6, 2076);
INSERT INTO `sys_role_menu` VALUES (6, 2077);
INSERT INTO `sys_role_menu` VALUES (6, 2078);
INSERT INTO `sys_role_menu` VALUES (6, 2079);
INSERT INTO `sys_role_menu` VALUES (6, 2080);
INSERT INTO `sys_role_menu` VALUES (6, 2081);
INSERT INTO `sys_role_menu` VALUES (6, 2082);
INSERT INTO `sys_role_menu` VALUES (6, 2083);
INSERT INTO `sys_role_menu` VALUES (6, 2084);
INSERT INTO `sys_role_menu` VALUES (6, 2085);
INSERT INTO `sys_role_menu` VALUES (6, 2086);
INSERT INTO `sys_role_menu` VALUES (6, 2087);
INSERT INTO `sys_role_menu` VALUES (6, 2088);
INSERT INTO `sys_role_menu` VALUES (6, 2089);
INSERT INTO `sys_role_menu` VALUES (6, 2090);
INSERT INTO `sys_role_menu` VALUES (7, 2019);
INSERT INTO `sys_role_menu` VALUES (7, 2020);
INSERT INTO `sys_role_menu` VALUES (7, 2021);
INSERT INTO `sys_role_menu` VALUES (7, 2022);
INSERT INTO `sys_role_menu` VALUES (7, 2023);
INSERT INTO `sys_role_menu` VALUES (7, 2024);
INSERT INTO `sys_role_menu` VALUES (7, 2043);
INSERT INTO `sys_role_menu` VALUES (7, 2044);
INSERT INTO `sys_role_menu` VALUES (7, 2045);
INSERT INTO `sys_role_menu` VALUES (7, 2046);
INSERT INTO `sys_role_menu` VALUES (7, 2047);
INSERT INTO `sys_role_menu` VALUES (7, 2048);
INSERT INTO `sys_role_menu` VALUES (7, 2103);
INSERT INTO `sys_role_menu` VALUES (7, 2104);
INSERT INTO `sys_role_menu` VALUES (7, 2105);
INSERT INTO `sys_role_menu` VALUES (7, 2106);
INSERT INTO `sys_role_menu` VALUES (7, 2107);
INSERT INTO `sys_role_menu` VALUES (7, 2108);

-- ----------------------------
-- Table structure for sys_teacher_queue
-- ----------------------------
DROP TABLE IF EXISTS `sys_teacher_queue`;
CREATE TABLE `sys_teacher_queue`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '队列记录ID',
  `live_id` bigint NOT NULL COMMENT '直播间ID',
  `teacher_id` bigint NOT NULL COMMENT '老师ID',
  `student_user_id` bigint NOT NULL COMMENT '学生用户ID',
  `queue_position` int NULL DEFAULT NULL COMMENT '排队位置',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'waiting' COMMENT '状态(waiting-等待中,consulting-咨询中,completed-已完成,cancelled-已取消)',
  `join_time` datetime NOT NULL COMMENT '加入排队时间',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始咨询时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束咨询时间',
  `room_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'WebRTC房间ID',
  `teacher_stream_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '老师推流密钥',
  `student_stream_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生推流密钥',
  `rtmp_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'RTMP推流地址',
  `hls_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HLS播放地址',
  `flv_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'FLV播放地址',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_live_teacher`(`live_id` ASC, `teacher_id` ASC) USING BTREE,
  INDEX `idx_student`(`student_user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '老师咨询排队表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_teacher_queue
-- ----------------------------
INSERT INTO `sys_teacher_queue` VALUES (1, 1, 6, 2, 1, 'waiting', '2025-12-22 14:30:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-22 19:44:19', NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (2, 1, 6, 100, 2, 'waiting', '2025-12-22 14:32:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-22 19:44:19', NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (3, 1, 7, 2, 1, 'consulting', '2025-12-22 14:25:00', '2025-12-22 14:35:00', NULL, 'room_abc123def456', 'teacher_key_7_1734857100000', 'student_key_2_1734857100000', 'rtmp://192.168.43.102:8002/live', 'http://192.168.43.102:8080/live/teacher_key_7_1734857100000.m3u8', 'http://192.168.43.102:8080/live/teacher_key_7_1734857100000.flv', '2025-12-22 19:44:19', NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (4, 1, 6, 101, 3, 'waiting', '2025-12-22 14:35:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-22 19:44:19', NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (5, 1, 8, 2, 1, 'completed', '2025-12-22 14:00:00', '2025-12-22 14:10:00', '2025-12-22 14:20:00', 'room_xyz789ghi012', 'teacher_key_8_1734856200000', 'student_key_2_1734856200000', 'rtmp://192.168.43.102:8002/live', 'http://192.168.43.102:8080/live/teacher_key_8_1734856200000.m3u8', 'http://192.168.43.102:8080/live/teacher_key_8_1734856200000.flv', '2025-12-22 19:44:19', '2025-12-22 19:44:19', 'admin', 'admin');

-- ----------------------------
-- Table structure for sys_university
-- ----------------------------
DROP TABLE IF EXISTS `sys_university`;
CREATE TABLE `sys_university`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '学校id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校名',
  `province_id` int NULL DEFAULT NULL COMMENT '省份id',
  `department` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所属部委，教育部等',
  `eucational_level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '办学层次，本专科，中外合作，内地与港澳台',
  `professional_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校类型，综合，理工，财经，政法等',
  `university_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '办学类型，公办或民办',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校地址',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校邮箱',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校电话',
  `web_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校官网',
  `build_year` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建时间',
  `area` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校面积',
  `leader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主管部门',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '校徽图片',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新时间',
  `rank` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '高校排名',
  PRIMARY KEY (`id` DESC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101011 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_university
-- ----------------------------
INSERT INTO `sys_university` VALUES (101010, '超级无敌贝利亚大学', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-21 01:18:39', '2025-12-21 01:18:39', 'sususu', 'sususu', NULL);
INSERT INTO `sys_university` VALUES (10248, '上海交通大学', 2, '教育部', '本科', '综合', '公办', NULL, 'zsb@sjtu.edu.cn', '021-34200000', ' https://www.sjtu.edu.cn/', '1896', '4500亩', '教育部', '/profile//2025/11/09/奶龙_20251109182438A001.jpeg', NULL, '2025-11-09 18:24:38', NULL, 'admin', NULL);
INSERT INTO `sys_university` VALUES (10246, '复旦大学', 2, '教育部', '本科', '综合', '公办', '上海市杨浦区邯郸路220号', ' admission@fudan.edu.cn', '021-65642222', 'https://www.fudan.edu.cn', '1905', '3616亩', '教育部', '/profile//2025/12/20/屏幕截图 2025-11-18 180032_20251220144846A001.png', NULL, '2025-12-20 14:48:46', NULL, 'admin', NULL);
INSERT INTO `sys_university` VALUES (10040, '外交学院', 1, '外交部', '本科', '语言类', '公办', NULL, 'zhshb@cfau.edu.cn', '010-68354353', ' https://www.cfau.edu.cn/', '1955', '517亩', '外交部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10018, '北京电子科技学院\r\n', 1, '中央办公厅', '本科', '综合', '公办', NULL, 'zhaosheng@besti.edu.cn', '010-83635284', ' https://www.besti.edu.cn/', '1947', '118亩', '中央办公厅', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10006, '北京航空航天大学', 1, '工信部', '本科', '理工类', '公办', NULL, 'zsbgs@buaa.edu.cn', '010-83429695', 'https://www.buaa.edu.cn/', '1952', '4000亩', '工信部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10004, '北京交通大学', 1, '教育部', '本科', '理工类', '公办', NULL, ' ', '010-51688441', 'https://www.bjtu.edu.cn/', '1896', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10003, '清华大学', 1, '教育部', '本科', '综合', '公办', NULL, 'zsb@tsinghua.edu.cn', '010-62770334', ' https://www.tsinghua.edu.cn', '1911', '7230亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10002, '中国人民大学', 1, '教育部', '本科', '综合', '公办', NULL, 'zsb@ruc.edu.cn', '400-012-3517', ' https://www.ruc.edu.cn', '1937', '1044亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10001, '北京大学', 1, '教育部', '本科', '综合', '公办', NULL, 'bdzsb@pku.edu.cn', '010-62751407', ' https://www.pku.edu.cn/', '1898', '4127亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2099, '测试大学99', 1099, '教育部', '本科', '综合', '公办', '测试地址99', 'test99@edu.com', '123456799', 'http://www.test99.edu.cn', '2000', '1000亩', '教育部', '/profile//2025/10/26/奶龙_20251026225354A001.jpeg', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2098, '测试大学98', 1098, '教育部', '本科', '综合', '公办', '测试地址98', 'test98@edu.com', '123456798', 'http://www.test98.edu.cn', '2000', '1000亩', '教育部', '/profile//2025/10/26/奶龙_20251026230209A001.jpeg', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2097, '测试大学97', 1097, '教育部', '本科', '综合', '公办', '测试地址97', 'test97@edu.com', '123456797', 'http://www.test97.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2096, '测试大学96', 1096, '教育部', '本科', '综合', '公办', '测试地址96', 'test96@edu.com', '123456796', 'http://www.test96.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2095, '测试大学95', 1095, '教育部', '本科', '综合', '公办', '测试地址95', 'test95@edu.com', '123456795', 'http://www.test95.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2094, '测试大学94', 1094, '教育部', '本科', '综合', '公办', '测试地址94', 'test94@edu.com', '123456794', 'http://www.test94.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2093, '测试大学93', 1093, '教育部', '本科', '综合', '公办', '测试地址93', 'test93@edu.com', '123456793', 'http://www.test93.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2092, '测试大学92', 1092, '教育部', '本科', '综合', '公办', '测试地址92', 'test92@edu.com', '123456792', 'http://www.test92.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2091, '测试大学91', 1091, '教育部', '本科', '综合', '公办', '测试地址91', 'test91@edu.com', '123456791', 'http://www.test91.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2089, '测试大学89', 1089, '教育部', '本科', '综合', '公办', '测试地址89', 'test89@edu.com', '123456789', 'http://www.test89.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2087, '测试大学87', 1087, '教育部', '本科', '综合', '公办', '测试地址87', 'test87@edu.com', '123456787', 'http://www.test87.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2086, '测试大学86', 1086, '教育部', '本科', '综合', '公办', '测试地址86', 'test86@edu.com', '123456786', 'http://www.test86.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2085, '测试大学85', 1085, '教育部', '本科', '综合', '公办', '测试地址85', 'test85@edu.com', '123456785', 'http://www.test85.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2084, '测试大学84', 1084, '教育部', '本科', '综合', '公办', '测试地址84', 'test84@edu.com', '123456784', 'http://www.test84.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2083, '测试大学83', 1083, '教育部', '本科', '综合', '公办', '测试地址83', 'test83@edu.com', '123456783', 'http://www.test83.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2082, '测试大学82', 1082, '教育部', '本科', '综合', '公办', '测试地址82', 'test82@edu.com', '123456782', 'http://www.test82.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2081, '测试大学81', 1081, '教育部', '本科', '综合', '公办', '测试地址81', 'test81@edu.com', '123456781', 'http://www.test81.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2080, '测试大学80', 1080, '教育部', '本科', '综合', '公办', '测试地址80', 'test80@edu.com', '123456780', 'http://www.test80.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2079, '测试大学79', 1079, '教育部', '本科', '综合', '公办', '测试地址79', 'test79@edu.com', '123456779', 'http://www.test79.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2078, '测试大学78', 1078, '教育部', '本科', '综合', '公办', '测试地址78', 'test78@edu.com', '123456778', 'http://www.test78.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2077, '测试大学77', 1077, '教育部', '本科', '综合', '公办', '测试地址77', 'test77@edu.com', '123456777', 'http://www.test77.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2076, '测试大学76', 1076, '教育部', '本科', '综合', '公办', '测试地址76', 'test76@edu.com', '123456776', 'http://www.test76.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2075, '测试大学75', 1075, '教育部', '本科', '综合', '公办', '测试地址75', 'test75@edu.com', '123456775', 'http://www.test75.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2074, '测试大学74', 1074, '教育部', '本科', '综合', '公办', '测试地址74', 'test74@edu.com', '123456774', 'http://www.test74.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2073, '测试大学73', 1073, '教育部', '本科', '综合', '公办', '测试地址73', 'test73@edu.com', '123456773', 'http://www.test73.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2072, '测试大学72', 1072, '教育部', '本科', '综合', '公办', '测试地址72', 'test72@edu.com', '123456772', 'http://www.test72.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2071, '测试大学71', 1071, '教育部', '本科', '综合', '公办', '测试地址71', 'test71@edu.com', '123456771', 'http://www.test71.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2070, '测试大学70', 1070, '教育部', '本科', '综合', '公办', '测试地址70', 'test70@edu.com', '123456770', 'http://www.test70.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2069, '测试大学69', 1069, '教育部', '本科', '综合', '公办', '测试地址69', 'test69@edu.com', '123456769', 'http://www.test69.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2068, '测试大学68', 1068, '教育部', '本科', '综合', '公办', '测试地址68', 'test68@edu.com', '123456768', 'http://www.test68.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2067, '测试大学67', 1067, '教育部', '本科', '综合', '公办', '测试地址67', 'test67@edu.com', '123456767', 'http://www.test67.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2066, '测试大学66', 1066, '教育部', '本科', '综合', '公办', '测试地址66', 'test66@edu.com', '123456766', 'http://www.test66.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2065, '测试大学65', 1065, '教育部', '本科', '综合', '公办', '测试地址65', 'test65@edu.com', '123456765', 'http://www.test65.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2064, '测试大学64', 1064, '教育部', '本科', '综合', '公办', '测试地址64', 'test64@edu.com', '123456764', 'http://www.test64.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2063, '测试大学63', 1063, '教育部', '本科', '综合', '公办', '测试地址63', 'test63@edu.com', '123456763', 'http://www.test63.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2062, '测试大学62', 1062, '教育部', '本科', '综合', '公办', '测试地址62', 'test62@edu.com', '123456762', 'http://www.test62.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2061, '测试大学61', 1061, '教育部', '本科', '综合', '公办', '测试地址61', 'test61@edu.com', '123456761', 'http://www.test61.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2060, '测试大学60', 1060, '教育部', '本科', '综合', '公办', '测试地址60', 'test60@edu.com', '123456760', 'http://www.test60.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2059, '测试大学59', 1059, '教育部', '本科', '综合', '公办', '测试地址59', 'test59@edu.com', '123456759', 'http://www.test59.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2058, '测试大学58', 1058, '教育部', '本科', '综合', '公办', '测试地址58', 'test58@edu.com', '123456758', 'http://www.test58.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2057, '测试大学57', 1057, '教育部', '本科', '综合', '公办', '测试地址57', 'test57@edu.com', '123456757', 'http://www.test57.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2056, '测试大学56', 1056, '教育部', '本科', '综合', '公办', '测试地址56', 'test56@edu.com', '123456756', 'http://www.test56.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2055, '测试大学55', 1055, '教育部', '本科', '综合', '公办', '测试地址55', 'test55@edu.com', '123456755', 'http://www.test55.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2054, '测试大学54', 1054, '教育部', '本科', '综合', '公办', '测试地址54', 'test54@edu.com', '123456754', 'http://www.test54.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2053, '测试大学53', 1053, '教育部', '本科', '综合', '公办', '测试地址53', 'test53@edu.com', '123456753', 'http://www.test53.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2052, '测试大学52', 1052, '教育部', '本科', '综合', '公办', '测试地址52', 'test52@edu.com', '123456752', 'http://www.test52.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2051, '测试大学51', 1051, '教育部', '本科', '综合', '公办', '测试地址51', 'test51@edu.com', '123456751', 'http://www.test51.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2050, '测试大学50', 1050, '教育部', '本科', '综合', '公办', '测试地址50', 'test50@edu.com', '123456750', 'http://www.test50.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2049, '测试大学49', 1049, '教育部', '本科', '综合', '公办', '测试地址49', 'test49@edu.com', '123456749', 'http://www.test49.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2048, '测试大学48', 1048, '教育部', '本科', '综合', '公办', '测试地址48', 'test48@edu.com', '123456748', 'http://www.test48.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2047, '测试大学47', 1047, '教育部', '本科', '综合', '公办', '测试地址47', 'test47@edu.com', '123456747', 'http://www.test47.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2046, '测试大学46', 1046, '教育部', '本科', '综合', '公办', '测试地址46', 'test46@edu.com', '123456746', 'http://www.test46.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2045, '测试大学45', 1045, '教育部', '本科', '综合', '公办', '测试地址45', 'test45@edu.com', '123456745', 'http://www.test45.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2044, '测试大学44', 1044, '教育部', '本科', '综合', '公办', '测试地址44', 'test44@edu.com', '123456744', 'http://www.test44.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2043, '测试大学43', 1043, '教育部', '本科', '综合', '公办', '测试地址43', 'test43@edu.com', '123456743', 'http://www.test43.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2042, '测试大学42', 1042, '教育部', '本科', '综合', '公办', '测试地址42', 'test42@edu.com', '123456742', 'http://www.test42.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2041, '测试大学41', 1041, '教育部', '本科', '综合', '公办', '测试地址41', 'test41@edu.com', '123456741', 'http://www.test41.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2040, '测试大学40', 1040, '教育部', '本科', '综合', '公办', '测试地址40', 'test40@edu.com', '123456740', 'http://www.test40.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2039, '测试大学39', 1039, '教育部', '本科', '综合', '公办', '测试地址39', 'test39@edu.com', '123456739', 'http://www.test39.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2038, '测试大学38', 1038, '教育部', '本科', '综合', '公办', '测试地址38', 'test38@edu.com', '123456738', 'http://www.test38.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2037, '测试大学37', 1037, '教育部', '本科', '综合', '公办', '测试地址37', 'test37@edu.com', '123456737', 'http://www.test37.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2036, '测试大学36', 1036, '教育部', '本科', '综合', '公办', '测试地址36', 'test36@edu.com', '123456736', 'http://www.test36.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2035, '测试大学35', 1035, '教育部', '本科', '综合', '公办', '测试地址35', 'test35@edu.com', '123456735', 'http://www.test35.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2034, '测试大学34', 1034, '教育部', '本科', '综合', '公办', '测试地址34', 'test34@edu.com', '123456734', 'http://www.test34.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2033, '测试大学33', 1033, '教育部', '本科', '综合', '公办', '测试地址33', 'test33@edu.com', '123456733', 'http://www.test33.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2032, '测试大学32', 1032, '教育部', '本科', '综合', '公办', '测试地址32', 'test32@edu.com', '123456732', 'http://www.test32.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2031, '测试大学31', 1031, '教育部', '本科', '综合', '公办', '测试地址31', 'test31@edu.com', '123456731', 'http://www.test31.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2030, '测试大学30', 1030, '教育部', '本科', '综合', '公办', '测试地址30', 'test30@edu.com', '123456730', 'http://www.test30.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2029, '测试大学29', 1029, '教育部', '本科', '综合', '公办', '测试地址29', 'test29@edu.com', '123456729', 'http://www.test29.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2028, '测试大学28', 1028, '教育部', '本科', '综合', '公办', '测试地址28', 'test28@edu.com', '123456728', 'http://www.test28.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2027, '测试大学27', 1027, '教育部', '本科', '综合', '公办', '测试地址27', 'test27@edu.com', '123456727', 'http://www.test27.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2026, '测试大学26', 1026, '教育部', '本科', '综合', '公办', '测试地址26', 'test26@edu.com', '123456726', 'http://www.test26.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2025, '测试大学25', 1025, '教育部', '本科', '综合', '公办', '测试地址25', 'test25@edu.com', '123456725', 'http://www.test25.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2024, '测试大学24', 1024, '教育部', '本科', '综合', '公办', '测试地址24', 'test24@edu.com', '123456724', 'http://www.test24.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2023, '测试大学23', 1023, '教育部', '本科', '综合', '公办', '测试地址23', 'test23@edu.com', '123456723', 'http://www.test23.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2022, '测试大学22', 1022, '教育部', '本科', '综合', '公办', '测试地址22', 'test22@edu.com', '123456722', 'http://www.test22.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2021, '测试大学21', 1021, '教育部', '本科', '综合', '公办', '测试地址21', 'test21@edu.com', '123456721', 'http://www.test21.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2020, '测试大学20', 1020, '教育部', '本科', '综合', '公办', '测试地址20', 'test20@edu.com', '123456720', 'http://www.test20.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2019, '测试大学19', 1019, '教育部', '本科', '综合', '公办', '测试地址19', 'test19@edu.com', '123456719', 'http://www.test19.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2018, '测试大学18', 1018, '教育部', '本科', '综合', '公办', '测试地址18', 'test18@edu.com', '123456718', 'http://www.test18.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2017, '测试大学17', 1017, '教育部', '本科', '综合', '公办', '测试地址17', 'test17@edu.com', '123456717', 'http://www.test17.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2016, '测试大学16', 1016, '教育部', '本科', '综合', '公办', '测试地址16', 'test16@edu.com', '123456716', 'http://www.test16.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2015, '测试大学15', 1015, '教育部', '本科', '综合', '公办', '测试地址15', 'test15@edu.com', '123456715', 'http://www.test15.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2014, '测试大学14', 1014, '教育部', '本科', '综合', '公办', '测试地址14', 'test14@edu.com', '123456714', 'http://www.test14.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2013, '测试大学13', 1013, '教育部', '本科', '综合', '公办', '测试地址13', 'test13@edu.com', '123456713', 'http://www.test13.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2012, '测试大学12', 1012, '教育部', '本科', '综合', '公办', '测试地址12', 'test12@edu.com', '123456712', 'http://www.test12.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2011, '测试大学11', 1011, '教育部', '本科', '综合', '公办', '测试地址11', 'test11@edu.com', '123456711', 'http://www.test11.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2010, '测试大学10', 1010, '教育部', '本科', '综合', '公办', '测试地址10', 'test10@edu.com', '123456710', 'http://www.test10.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2009, '测试大学9', 1009, '教育部', '本科', '综合', '公办', '测试地址9', 'test9@edu.com', '12345679', 'http://www.test9.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2008, '测试大学8', 1008, '教育部', '本科', '综合', '公办', '测试地址8', 'test8@edu.com', '12345678', 'http://www.test8.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2007, '测试大学7', 1007, '教育部', '本科', '综合', '公办', '测试地址7', 'test7@edu.com', '12345677', 'http://www.test7.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2006, '测试大学6', 1006, '教育部', '本科', '综合', '公办', '测试地址6', 'test6@edu.com', '12345676', 'http://www.test6.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2005, '测试大学5', 1005, '教育部', '本科', '综合', '公办', '测试地址5', 'test5@edu.com', '12345675', 'http://www.test5.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2004, '测试大学4', 1004, '教育部', '本科', '综合', '公办', '测试地址4', 'test4@edu.com', '12345674', 'http://www.test4.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2003, '测试大学3', 1003, '教育部', '本科', '综合', '公办', '测试地址3', 'test3@edu.com', '12345673', 'http://www.test3.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2002, '测试大学2', 1002, '教育部', '本科', '综合', '公办', '测试地址2', 'test2@edu.com', '12345672', 'http://www.test2.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2001, '测试大学1', 1001, '教育部', '本科', '综合', '公办', '测试地址1', 'test1@edu.com', '12345671', 'http://www.test1.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2000, '测试大学0', 1000, '教育部', '本科', '综合', '公办', '测试地址0', 'test0@edu.com', '12345670', 'http://www.test0.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (1048, '北京理工大学', 1, '教育部', '本科', '综合', '公办', NULL, 'admission@bit.edu.cn', '010-68913345', ' https://www.bit.edu.cn/', '1940', '9150亩', '教育部', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (1001, '某大学', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (112, '某某民办大学', 3, '教育厅', '本科', '财经', '民办', '广东省广州市天河区', 'admission@example.edu.cn', '020-12345678', 'https://www.example.edu.cn', '1990', '100公顷', '教育厅', NULL, '2025-11-07 14:34:26', '2025-11-07 14:34:26', 'admin', 'admin', NULL);
INSERT INTO `sys_university` VALUES (1, '清华大学', 11, '教育部', '本科', '综合', '公办', '北京市海淀区清华园1号', 'info@tsinghua.edu.cn', '010-62782051', 'https://www.tsinghua.edu.cn', '1911', '442.12公顷', '教育部', 'https://example.com/logo/tsinghua.png', NULL, '2025-12-20 10:58:48', NULL, 'admin', NULL);

-- ----------------------------
-- Table structure for sys_university_college
-- ----------------------------
DROP TABLE IF EXISTS `sys_university_college`;
CREATE TABLE `sys_university_college`  (
  `college_id` int NOT NULL COMMENT '学院id',
  `university_id` int NULL DEFAULT NULL COMMENT '院校id',
  PRIMARY KEY (`college_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_university_college
-- ----------------------------
INSERT INTO `sys_university_college` VALUES (101, 10001);
INSERT INTO `sys_university_college` VALUES (102, 10001);
INSERT INTO `sys_university_college` VALUES (103, 10002);
INSERT INTO `sys_university_college` VALUES (104, 10002);
INSERT INTO `sys_university_college` VALUES (105, 10003);
INSERT INTO `sys_university_college` VALUES (106, 10006);
INSERT INTO `sys_university_college` VALUES (107, 10006);
INSERT INTO `sys_university_college` VALUES (108, 10007);
INSERT INTO `sys_university_college` VALUES (109, 10008);
INSERT INTO `sys_university_college` VALUES (110, 10009);
INSERT INTO `sys_university_college` VALUES (111, 10010);

-- ----------------------------
-- Table structure for sys_university_lecture_status
-- ----------------------------
DROP TABLE IF EXISTS `sys_university_lecture_status`;
CREATE TABLE `sys_university_lecture_status`  (
  `live_id` int NOT NULL COMMENT '院校直播间id',
  `lecture_id` int NOT NULL COMMENT '中学宣讲会id',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校报名中学宣讲会的状态(0 未报名 1 审核中 2 同意 3 拒绝)',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`live_id`, `lecture_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_university_lecture_status
-- ----------------------------

-- ----------------------------
-- Table structure for sys_university_teacher
-- ----------------------------
DROP TABLE IF EXISTS `sys_university_teacher`;
CREATE TABLE `sys_university_teacher`  (
  `teacher_id` bigint NOT NULL AUTO_INCREMENT COMMENT '老师id',
  `college_id` int NULL DEFAULT NULL COMMENT '学院id',
  `university_id` int NULL DEFAULT NULL COMMENT '院校id',
  `teacher_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '老师名称',
  `teacher_position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '老师职位',
  `teacher_field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '老师的领域',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '老师状态（已离线，在线，忙碌）',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `update_by` datetime NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`teacher_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_university_teacher
-- ----------------------------
INSERT INTO `sys_university_teacher` VALUES (1, 101, 1, '张明教授', '招生办公室主任', '高等教育管理', '在线', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (2, 102, 1, '李华教授', '工程学院院长', '机械工程', '忙碌', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (3, 201, 1002, '王伟教授', '文学院院长', '中国语言文学', '在线', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (4, 202, 1002, '赵静教授', '医学院副院长', '临床医学', '忙碌', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (5, 301, 1003, '陈磊教授', '经济学院教授', '金融学', '在线', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (6, 302, 1003, '刘芳教授', '新闻学院副院长', '新闻传播学', '在线', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (7, 401, 1004, '孙强教授', '电子信息学院院长', '计算机科学', '忙碌', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (8, 402, 1004, '周敏教授', '船舶海洋学院教授', '海洋工程', '在线', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (9, 501, 1005, '吴刚教授', '农业与生物学院院长', '生物技术', '在线', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (10, 502, 1005, '郑秀英教授', '管理学院副院长', '工商管理', '忙碌', '2025-12-17 23:37:06', 'admin', '2025-12-17 23:37:06', '2025-12-17 23:37:06');
INSERT INTO `sys_university_teacher` VALUES (11, 1, 1, '张三教授', '教授', '计算机科学', '在线', '2025-12-22 21:04:25', NULL, NULL, NULL);
INSERT INTO `sys_university_teacher` VALUES (12, 1, 1, '张三教授', '教授', '计算机科学', '在线', '2025-12-22 21:20:49', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（0高校用户，1学院用户，2中学用户，3个人用户，4资料审核员）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '认证状态（0-未认证 1-已认证 2-审核中）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 135 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', 'admin', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '1', '0', '0', '127.0.0.1', '2026-02-08 15:22:35', '2025-10-01 02:32:38', 'admin', '2025-10-01 02:32:38', '', '2025-10-03 17:53:41', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '1', '0', '0', '127.0.0.1', '2025-10-01 02:32:38', '2025-10-01 02:32:38', 'admin', '2025-10-01 02:32:38', '', NULL, '测试员');
INSERT INTO `sys_user` VALUES (100, 1, 'university', 'uni', '00', 'university@qq.com', '15777777777', '0', '', '', '1', '0', '0', '', NULL, NULL, '', NULL, '', NULL, NULL);
INSERT INTO `sys_user` VALUES (104, 0, 'sususu', 'su', '0', '123@qq.com', '12345678901', '0', '123', '$2a$10$X/MmC16JmEPRfM1FIcP2cuzqiy.uGUvXqFUDrPsjiBAKVkyCO8iSi', '1', '0', '0', '127.0.0.1', '2026-02-08 11:55:01', NULL, 'admin', '2025-11-14 20:44:22', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (106, 3, 'zhangsa', 'zhangsa', '00', '', '', '0', '', '$2a$10$8qk2TyCEHpD2/i23w4pnru.ATnCKgtzMo0wp2rL0qwXmndFuyfmTO', '1', '0', '0', '', NULL, '2025-12-20 01:29:33', '', '2025-12-20 01:29:32', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (107, 101, 'zhangs', 'zhangs', '00', '', '', '0', '', '$2a$10$Gf/FFtaVBD5hX.NCVgPrfO4i7b5Ee94WLk02bnKj9Jm8r/449dSmW', '1', '0', '0', '', NULL, '2025-12-20 14:25:54', '', '2025-12-20 14:25:53', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (108, 1, 'zhang', 'zhang', '00', '', '', '0', '', '$2a$10$whLsROUE.Xxw/Iua4P3a6uSdzLyRa.zb7ILGciD2ceLs.kGzaX.lS', '1', '0', '0', '', NULL, '2025-12-20 14:26:48', '', '2025-12-20 14:26:47', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (110, 1, '清华大学', '清华大学', '0', '', '', '0', '', '$2a$10$TV4J3.3aB/uJ4nbHFOqTQ.SGoiAGY90f.64U3bADgF9c1hibH2Lia', '1', '0', '0', '127.0.0.1', '2026-01-16 17:13:33', '2025-12-20 17:41:39', '', '2025-12-20 17:41:38', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (111, 103, 'zhangsan', 'zhangsan', '00', '', '', '0', '', '$2a$10$F5KdWbceEIV3rNasVDGzkukbjoXe/xT07TUzuQV6Fti1vaISDIATO', '1', '0', '0', '', NULL, '2025-12-20 01:26:19', '', '2025-12-20 01:26:19', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (112, 1, '华清大学', '华清大学', '0', '', '', '0', '', '$2a$10$BnzDCoY0zJK2DdL5uLjLouNSAfRyC9DsFjUbxeDiyKMau.1qJw0kK', '1', '0', '0', '', NULL, '2025-12-21 19:22:50', '', '2025-12-21 19:22:49', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (113, 1, '华hua清大学', '华hua清大学', '0', '', '', '0', '', '$2a$10$j7sgxDEgIVXFk1pD7sjqiuDad.Nl/KpNC3CivKbwnNdFnAjyCpQNi', '1', '0', '0', '', NULL, '2025-12-21 19:23:33', '', '2025-12-21 19:23:32', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (114, 1, '华hua1清大学', '华hua1清大学', '0', '', '', '0', '', '$2a$10$e9ZDLR9wsoMsFH.N59s2eeXsvrROO4gvVkFcsVMn0XkORUd/E8keu', '1', '0', '0', '', NULL, '2025-12-21 20:52:29', '', '2025-12-21 20:52:28', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (115, NULL, '1212', '1212', '0', '', '', '0', '', '$2a$10$YTzGraqY/hGIFZAVT3EhreY.v8kLaZe.oszcgf2rjyEk9hNoZTx8K', '1', '0', '0', '', NULL, '2025-12-22 13:07:53', '', '2025-12-22 13:07:53', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (116, NULL, '12112', '12112', '0', '', '', '0', '', '$2a$10$d2WMKFoH4ypT0NVwxRjxguMRl.aGdArWsfHFONg.miwwTNzo0y06u', '1', '0', '0', '', NULL, '2025-12-22 13:08:39', '', '2025-12-22 13:08:39', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (117, NULL, '121112', '121112', '0', '', '', '0', '', '$2a$10$xpJanG3vcfTmxN0SRI6BQu7KWkl7ag2mSfAxQWz7gzVBNYqpg3sUy', '1', '0', '0', '', NULL, '2025-12-22 13:09:06', '', '2025-12-22 13:09:40', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (118, 10003, '1211112', '1211112', '0', '', '', '0', '', '$2a$10$kbqWe4PFOMXgv5ZwlwEVB./28t12M5oYNsSi1cBx4CNesNnqVlT1S', '1', '0', '0', '', NULL, '2025-12-22 13:28:46', '', '2025-12-22 13:28:46', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (119, 10003, '12111121', '12111121', '0', '', '', '0', '', '$2a$10$H.wr9jCAaxE6/P9YND2A6.AzhwYuuZA8FJhMHJtl.KZldZ0zEaNzO', '1', '0', '0', '', NULL, '2025-12-22 13:28:58', '', '2025-12-22 13:29:25', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (120, 1, '华h清大学', '华h清大学', '0', '', '', '0', '', '$2a$10$ohIFBsp4EpnxXJb9Wqr7XeofbYrQprx2CivOEL9f9gZWaDJcmjVw.', '1', '0', '0', '', NULL, '2025-12-22 19:35:27', '', '2025-12-22 19:35:27', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (121, 10003, '清华大学1', '清华大学1', '0', '', '', '0', '', '$2a$10$iPIrY5H.tHyLzLiKcFpi5OxFyL951h72fYj0UBLSzZWs7HBgPDGe2', '1', '0', '0', '', NULL, '2025-12-22 19:49:53', '', '2025-12-22 19:49:53', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (122, 10040, '121', '121', '0', '', '', '0', '', '$2a$10$dXXFJB9Ah/ql7YZhTKVScupTVOftI2zKRdptnJ1Paw.M6N7K5muyO', '1', '0', '0', '', NULL, '2025-12-22 20:25:43', '', '2025-12-22 20:25:42', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (123, 10040, '煞笔', '煞笔', '0', '', '', '0', '', '$2a$10$8jVPuJDZtSD/8Awbozlb3eC7nTSOmpCEEZkH3B7K3kWQ9/D4HnKr.', '1', '0', '0', '', NULL, '2025-12-22 20:29:40', '', '2025-12-22 20:29:39', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (124, 10003, '121212', '121212', '0', '', '', '0', '', '$2a$10$1dkbkozs5oFZ0TRJsQQh9.QqPg9jpRO1CW.jEcT4EHpoX6IkbXjRu', '1', '0', '0', '', NULL, '2025-12-23 00:24:22', '', '2025-12-23 00:24:22', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (125, 10040, '1212121212', '1212121212', '0', '', '', '0', '', '$2a$10$tcisVglCCsvTHmXATDdWjOC6uBy.JPx/LT1quj8f7Uv/am4NvxZdG', '1', '0', '0', '', NULL, '2025-12-23 19:53:55', '', '2025-12-23 19:53:54', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (127, 1, '中学', '中学', '2', '', '', '0', '', '$2a$10$RlJcv0fLxftSZymKfk3hjeFRHDTfAAgN3gfV7ZpQGR2MO8luVKnDK', '1', '0', '0', '', NULL, '2025-12-26 14:37:50', '', '2025-12-26 14:37:48', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (128, 10248, '中学1', '中学1', '0', '', '', '0', '', '$2a$10$6owKuFtA7lWAwzh7zJuKV./cK784mKrkjpDXzLhA9cXj0eXM0.ROa', '1', '0', '0', '', NULL, '2025-12-26 18:44:33', '', '2025-12-26 18:44:32', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (129, NULL, '12121211111212', '12121211111212', '3', '', '', '0', '', '$2a$10$W1TDFpiFeGBImonJyazoYeNt5lS/zpr4OpdziiwyGFMDq.U7INFou', '1', '0', '0', '127.0.0.1', '2026-02-06 11:05:00', '2026-01-15 16:56:53', '', '2026-01-15 16:56:51', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (130, NULL, '审核员', '审核员', '4', '', '', '0', '', '$2a$10$ytdMK2NV10DNdc/OslGAiOI/6N6JXx5jWo.fLiVashsjAZ96yOHW2', '1', '0', '0', '127.0.0.1', '2026-01-16 17:14:28', '2026-01-15 17:09:51', '', '2026-01-15 17:09:48', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (131, 3, '中学11', '中学11', '2', '', '', '0', '', '$2a$10$i5amD0v79u2RVUTsirbYYOZ86LX4x8VIaCUFs.s0QOt3Uyc5IBZMm', '1', '0', '0', '127.0.0.1', '2026-01-15 21:05:08', '2026-01-15 21:04:56', '', '2026-01-15 21:04:54', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (132, NULL, '北京大学', '北京大学', '0', '', '', '0', '', '$2a$10$LGAF57x8nfMhu.BkbVc/p.piM9BhGL69x6pCKARSAodA9kyMaWFb.', '1', '0', '0', '', NULL, NULL, '', '2026-02-05 19:12:01', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (133, NULL, '上海交通大学', '上海交通大学', '0', '', '', '0', '', '$2a$10$mhoDDKT7W6YN6OxbApIJ3emBwa/j.U3IC.O16uPDNfQW6XiSwGN/e', '1', '0', '0', '', NULL, NULL, '', '2026-02-05 19:15:03', '', NULL, NULL);
INSERT INTO `sys_user` VALUES (134, 10248, '11', '11', '0', '', '', '0', '', '$2a$10$MUhV0YmP3vJ1tzH8IgFqx.exRzOFbssLJYn2LaANSnNSx6mj3lfyG', '1', '0', '0', '', NULL, '2026-02-05 19:38:39', '', '2026-02-05 19:38:38', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);
INSERT INTO `sys_user_post` VALUES (1001, 4);
INSERT INTO `sys_user_post` VALUES (1002, 4);
INSERT INTO `sys_user_post` VALUES (1003, 4);
INSERT INTO `sys_user_post` VALUES (1004, 4);
INSERT INTO `sys_user_post` VALUES (1005, 4);
INSERT INTO `sys_user_post` VALUES (1006, 4);
INSERT INTO `sys_user_post` VALUES (1007, 4);
INSERT INTO `sys_user_post` VALUES (1008, 4);
INSERT INTO `sys_user_post` VALUES (1009, 4);
INSERT INTO `sys_user_post` VALUES (1010, 4);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (104, 3);
INSERT INTO `sys_user_role` VALUES (129, 6);
INSERT INTO `sys_user_role` VALUES (130, 6);
INSERT INTO `sys_user_role` VALUES (1001, 2);
INSERT INTO `sys_user_role` VALUES (1002, 2);
INSERT INTO `sys_user_role` VALUES (1003, 2);
INSERT INTO `sys_user_role` VALUES (1004, 2);
INSERT INTO `sys_user_role` VALUES (1005, 2);
INSERT INTO `sys_user_role` VALUES (1006, 2);
INSERT INTO `sys_user_role` VALUES (1007, 2);
INSERT INTO `sys_user_role` VALUES (1008, 2);
INSERT INTO `sys_user_role` VALUES (1009, 2);
INSERT INTO `sys_user_role` VALUES (1010, 2);

-- ----------------------------
-- Table structure for sys_user_type_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_type_role`;
CREATE TABLE `sys_user_type_role`  (
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户类型0高校用户，1学院用户，2中学用户，3个人用户，4资料审核员）',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_type`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户类型与角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_type_role
-- ----------------------------
INSERT INTO `sys_user_type_role` VALUES ('0', 3);
INSERT INTO `sys_user_type_role` VALUES ('1', 7);
INSERT INTO `sys_user_type_role` VALUES ('2', 4);
INSERT INTO `sys_user_type_role` VALUES ('3', 5);
INSERT INTO `sys_user_type_role` VALUES ('4', 6);

-- ----------------------------
-- Table structure for university_characteristics
-- ----------------------------
DROP TABLE IF EXISTS `university_characteristics`;
CREATE TABLE `university_characteristics`  (
  `characteristics_id` int NOT NULL COMMENT '院校特色，985，211，双一流，c9等的id',
  `university_id` int NULL DEFAULT NULL COMMENT '学校id'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of university_characteristics
-- ----------------------------
INSERT INTO `university_characteristics` VALUES (1, 1);
INSERT INTO `university_characteristics` VALUES (2, 1);
INSERT INTO `university_characteristics` VALUES (1, 10001);
INSERT INTO `university_characteristics` VALUES (2, 10001);
INSERT INTO `university_characteristics` VALUES (3, 10001);
INSERT INTO `university_characteristics` VALUES (1, 10002);
INSERT INTO `university_characteristics` VALUES (2, 10002);
INSERT INTO `university_characteristics` VALUES (3, 10002);
INSERT INTO `university_characteristics` VALUES (1, 10003);
INSERT INTO `university_characteristics` VALUES (2, 10003);
INSERT INTO `university_characteristics` VALUES (3, 10003);
INSERT INTO `university_characteristics` VALUES (1, 10004);
INSERT INTO `university_characteristics` VALUES (1, 10006);
INSERT INTO `university_characteristics` VALUES (2, 10006);
INSERT INTO `university_characteristics` VALUES (3, 10006);
INSERT INTO `university_characteristics` VALUES (1, 10007);
INSERT INTO `university_characteristics` VALUES (2, 10007);
INSERT INTO `university_characteristics` VALUES (3, 10007);
INSERT INTO `university_characteristics` VALUES (1, 10008);
INSERT INTO `university_characteristics` VALUES (2, 10008);
INSERT INTO `university_characteristics` VALUES (3, 10008);
INSERT INTO `university_characteristics` VALUES (1, 10009);
INSERT INTO `university_characteristics` VALUES (2, 10009);
INSERT INTO `university_characteristics` VALUES (3, 10009);
INSERT INTO `university_characteristics` VALUES (1, 10010);

-- ----------------------------
-- Table structure for university_data
-- ----------------------------
DROP TABLE IF EXISTS `university_data`;
CREATE TABLE `university_data`  (
  `adress` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校地址',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学校名',
  `university_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '办学类型,公办或民办',
  `department` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所属部委，教育部等',
  `eucational_level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '办学层次，本专科，中外合作，内地与港澳台',
  `professional_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校类型，综合，理工，财经，政法等',
  `province_id` int NULL DEFAULT NULL COMMENT '省份id',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学校邮箱',
  `is_deleted` tinyint NULL DEFAULT NULL COMMENT '是否删除',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '招生电话',
  `web_adress` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '官方网址',
  `build_year` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '建校时间',
  `area` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '占地面积',
  `leader` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主管部门'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of university_data
-- ----------------------------

-- ----------------------------
-- Table structure for university_label
-- ----------------------------
DROP TABLE IF EXISTS `university_label`;
CREATE TABLE `university_label`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `university_id` int NULL DEFAULT NULL COMMENT '学校id',
  `label_id` int NULL DEFAULT 0 COMMENT '标签id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of university_label
-- ----------------------------
INSERT INTO `university_label` VALUES (1, 2099, 1);

SET FOREIGN_KEY_CHECKS = 1;
