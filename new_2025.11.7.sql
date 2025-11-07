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

 Date: 07/11/2025 14:36:00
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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of characteristics
-- ----------------------------
INSERT INTO `characteristics` VALUES ('985', 1);
INSERT INTO `characteristics` VALUES ('211', 2);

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
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (5, 'university_label', '院校与标签的连接表', 'label_info', 'id', 'UniversityLabel', 'sub', 'element-plus', 'com.ruoyi.system', 'system', 'label', '关联院校和标签', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-20 13:29:19', '', '2025-10-20 13:31:56', NULL);
INSERT INTO `gen_table` VALUES (7, 'label_info', '标签信息', NULL, NULL, 'LabelInfo', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'labelInfo', '查询标签信息', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-20 13:30:06', '', '2025-11-05 13:34:22', NULL);
INSERT INTO `gen_table` VALUES (8, 'sys_university_college', '学院与院校的关联表', 'sys_college', 'college_id', 'SysUniversityCollege', 'sub', 'element-plus', 'com.ruoyi.system', 'system', 'college', '关联院校与学院', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-20 13:47:53', '', '2025-10-20 13:48:58', NULL);
INSERT INTO `gen_table` VALUES (9, 'sys_college', '', NULL, NULL, 'SysCollege', 'crud', '', 'com.ruoyi.system', 'system', 'college', NULL, 'ruoyi', '0', '/', NULL, 'admin', '2025-10-20 13:47:59', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (10, 'sys_university', '大学信息', NULL, NULL, 'SysUniversity', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'university', '大学信息', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-10-24 12:58:14', '', '2025-10-24 12:59:07', NULL);
INSERT INTO `gen_table` VALUES (12, 'university_characteristics', '特色与院校关联表', NULL, NULL, 'UniversityCharacteristics', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'characteristics', '特色和院校关联', 'subingbo', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-11-05 20:02:43', '', '2025-11-05 20:03:21', NULL);
INSERT INTO `gen_table` VALUES (13, 'characteristics', '特色信息', NULL, NULL, 'Characteristics', 'crud', 'element-plus', 'com.ruoyi.system', 'system', 'characteristics', '特色信息', 'ruoyi', '0', '/', '{\"parentMenuId\":3}', 'admin', '2025-11-05 20:06:55', '', '2025-11-05 20:07:31', NULL);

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
) ENGINE = InnoDB AUTO_INCREMENT = 82 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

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
INSERT INTO `gen_table_column` VALUES (50, 9, 'college_id', '学院id', 'int', 'Long', 'collegeId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (51, 9, 'college_name', '学院名称', 'varchar(255)', 'String', 'collegeName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (52, 9, 'college_email', '学院邮箱', 'varchar(255)', 'String', 'collegeEmail', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (53, 9, 'college_phone', '学院电话', 'varchar(255)', 'String', 'collegePhone', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (54, 9, 'college_address', '学院地址', 'varchar(255)', 'String', 'collegeAddress', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (55, 9, 'college_website', '学院官网', 'varchar(255)', 'String', 'collegeWebsite', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (56, 9, 'create_by', '信息创建来源', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (57, 9, 'create_time', '信息创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (58, 9, 'update_by', '信息更新来源', 'datetime', 'Date', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2025-10-20 13:47:59', '', NULL);
INSERT INTO `gen_table_column` VALUES (59, 9, 'update_time', '信息更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-10-20 13:47:59', '', NULL);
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

-- ----------------------------
-- Table structure for label_info
-- ----------------------------
DROP TABLE IF EXISTS `label_info`;
CREATE TABLE `label_info`  (
  `id` int NOT NULL,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签，军校，保研资格，国际本科',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of label_info
-- ----------------------------
INSERT INTO `label_info` VALUES (1, '保研资格');
INSERT INTO `label_info` VALUES (2, '国外本科');

-- ----------------------------
-- Table structure for province
-- ----------------------------
DROP TABLE IF EXISTS `province`;
CREATE TABLE `province`  (
  `id` int NOT NULL COMMENT '省份id',
  `province` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of province
-- ----------------------------
INSERT INTO `province` VALUES (1, '北京');
INSERT INTO `province` VALUES (2, '上海');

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
-- Table structure for sys_college
-- ----------------------------
DROP TABLE IF EXISTS `sys_college`;
CREATE TABLE `sys_college`  (
  `college_id` int NOT NULL COMMENT '学院id',
  `college_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院名称',
  `college_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院邮箱',
  `college_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院电话',
  `college_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院地址',
  `college_website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学院官网',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '信息创建来源',
  `create_time` datetime NULL DEFAULT NULL COMMENT '信息创建时间',
  `update_by` datetime NULL DEFAULT NULL COMMENT '信息更新来源',
  `update_time` datetime NULL DEFAULT NULL COMMENT '信息更新时间',
  PRIMARY KEY (`college_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_college
-- ----------------------------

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
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2025-10-01 02:32:41', 'admin', '2025-10-01 18:05:44', '是否开启注册用户功能（true开启，false关闭）');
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
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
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
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-10-01 02:32:41', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-10-01 02:32:41', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-10-01 02:32:41', '', NULL, '');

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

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
) ENGINE = InnoDB AUTO_INCREMENT = 161 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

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
) ENGINE = InnoDB AUTO_INCREMENT = 2019 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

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

-- ----------------------------
-- Table structure for sys_middle_school
-- ----------------------------
DROP TABLE IF EXISTS `sys_middle_school`;
CREATE TABLE `sys_middle_school`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '中学id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学名称',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学地址',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学邮箱',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '中学校徽',
  `build_year` int NULL DEFAULT NULL COMMENT '中学创建时间',
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '广东省内地级市',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_middle_school
-- ----------------------------
INSERT INTO `sys_middle_school` VALUES (1, '广州市第八十九中学', ' 广东省广州市天河区天源路1219号', '020-37217550', 'GZ89405@163.com‌', NULL, 1919, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (2, '华南师范大学附属中学', '广东省广州市天河区中山大道西1号', '020-38630511', ' ‌public@hsfz.net.cn‌', NULL, 1888, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (3, '真光中学', ' 广东省广州市荔湾区培真路17号', '020-81698283', NULL, NULL, 1872, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (4, '广州中学', '广东省广州市天河区贤韵街5号', '020-87595728', 'gdgzzx@vip.163.com', NULL, 1963, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (5, '广州大学附属中学', '广东省广州市番禺区国医西路31号', '\r\n020-83801104', 'gdfzedu@163.com', NULL, 1948, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (6, '广东省实验中学', '广州市荔湾区龙溪大道省实路1号', '020-81505108', 'gdsyzxn@126.com', NULL, 1872, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (7, '广州市第十六中学', '广东省广州市越秀区中山二路37号', '\r\n020-37633227', 'gz16zhong@vip.163.com', NULL, 1934, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (8, '广州市第八十六中学', '广州市黄埔区大沙西路5号', '\r\n020-82277650', ' ‌13710827226@hotmail.com‌', NULL, 1956, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (9, '广东广雅中学', '广州市荔湾区广雅路1号', '81261232', 'gdgyzx@163.com ', NULL, 1888, '广州', NULL, NULL, NULL, NULL);
INSERT INTO `sys_middle_school` VALUES (10, '广州市第二中学', '广州市黄埔区水西路11号', '\r\n020-83563810', 'gzoffice@vip.163.com‌', NULL, 1930, '广州', NULL, NULL, NULL, NULL);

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
) ENGINE = InnoDB AUTO_INCREMENT = 229 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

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

-- ----------------------------
-- Table structure for sys_university
-- ----------------------------
DROP TABLE IF EXISTS `sys_university`;
CREATE TABLE `sys_university`  (
  `id` int NOT NULL COMMENT '学校编号',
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
  `update_time` datetime NULL DEFAULT NULL,
  `create_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `update_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id` DESC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_university
-- ----------------------------
INSERT INTO `sys_university` VALUES (10248, '上海交通大学', 2, '教育部', '本科', '综合', '公办', NULL, 'zsb@sjtu.edu.cn', '021-34200000', ' https://www.sjtu.edu.cn/', '1896', '4500亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10246, '复旦大学', 2, '教育部', '本科', '综合', '公办', '上海市杨浦区邯郸路220号', ' admission@fudan.edu.cn', '021-65642222', 'https://www.fudan.edu.cn', '1905', '3616亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10040, '外交学院', 1, '外交部', '本科', '语言类', '公办', NULL, 'zhshb@cfau.edu.cn', '010-68354353', ' https://www.cfau.edu.cn/', '1955', '517亩', '外交部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10018, '北京电子科技学院\r\n', 1, '中央办公厅', '本科', '综合', '公办', NULL, 'zhaosheng@besti.edu.cn', '010-83635284', ' https://www.besti.edu.cn/', '1947', '118亩', '中央办公厅', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10006, '北京航空航天大学', 1, '工信部', '本科', '理工类', '公办', NULL, 'zsbgs@buaa.edu.cn', '010-83429695', 'https://www.buaa.edu.cn/', '1952', '4000亩', '工信部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10004, '北京交通大学', 1, '教育部', '本科', '理工类', '公办', NULL, ' ', '010-51688441', 'https://www.bjtu.edu.cn/', '1896', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10003, '清华大学', 1, '教育部', '本科', '综合', '公办', NULL, 'zsb@tsinghua.edu.cn', '010-62770334', ' https://www.tsinghua.edu.cn', '1911', '7230亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10002, '中国人民大学', 1, '教育部', '本科', '综合', '公办', NULL, 'zsb@ruc.edu.cn', '400-012-3517', ' https://www.ruc.edu.cn', '1937', '1044亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (10001, '北京大学', 1, '教育部', '本科', '综合', '公办', NULL, 'bdzsb@pku.edu.cn', '010-62751407', ' https://www.pku.edu.cn/', '1898', '4127亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2099, '测试大学99', 1099, '教育部', '本科', '综合', '公办', '测试地址99', 'test99@edu.com', '123456799', 'http://www.test99.edu.cn', '2000', '1000亩', '教育部', '/profile//2025/10/26/奶龙_20251026225354A001.jpeg', NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2098, '测试大学98', 1098, '教育部', '本科', '综合', '公办', '测试地址98', 'test98@edu.com', '123456798', 'http://www.test98.edu.cn', '2000', '1000亩', '教育部', '/profile//2025/10/26/奶龙_20251026230209A001.jpeg', NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2097, '测试大学97', 1097, '教育部', '本科', '综合', '公办', '测试地址97', 'test97@edu.com', '123456797', 'http://www.test97.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2096, '测试大学96', 1096, '教育部', '本科', '综合', '公办', '测试地址96', 'test96@edu.com', '123456796', 'http://www.test96.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2095, '测试大学95', 1095, '教育部', '本科', '综合', '公办', '测试地址95', 'test95@edu.com', '123456795', 'http://www.test95.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2094, '测试大学94', 1094, '教育部', '本科', '综合', '公办', '测试地址94', 'test94@edu.com', '123456794', 'http://www.test94.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2093, '测试大学93', 1093, '教育部', '本科', '综合', '公办', '测试地址93', 'test93@edu.com', '123456793', 'http://www.test93.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2092, '测试大学92', 1092, '教育部', '本科', '综合', '公办', '测试地址92', 'test92@edu.com', '123456792', 'http://www.test92.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2091, '测试大学91', 1091, '教育部', '本科', '综合', '公办', '测试地址91', 'test91@edu.com', '123456791', 'http://www.test91.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2090, '测试大学90', 1090, '教育部', '本科', '综合', '公办', '测试地址90', 'test90@edu.com', '123456790', 'http://www.test90.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2089, '测试大学89', 1089, '教育部', '本科', '综合', '公办', '测试地址89', 'test89@edu.com', '123456789', 'http://www.test89.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2088, '测试大学88', 1088, '教育部', '本科', '综合', '公办', '测试地址88', 'test88@edu.com', '123456788', 'http://www.test88.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2087, '测试大学87', 1087, '教育部', '本科', '综合', '公办', '测试地址87', 'test87@edu.com', '123456787', 'http://www.test87.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2086, '测试大学86', 1086, '教育部', '本科', '综合', '公办', '测试地址86', 'test86@edu.com', '123456786', 'http://www.test86.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2085, '测试大学85', 1085, '教育部', '本科', '综合', '公办', '测试地址85', 'test85@edu.com', '123456785', 'http://www.test85.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2084, '测试大学84', 1084, '教育部', '本科', '综合', '公办', '测试地址84', 'test84@edu.com', '123456784', 'http://www.test84.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2083, '测试大学83', 1083, '教育部', '本科', '综合', '公办', '测试地址83', 'test83@edu.com', '123456783', 'http://www.test83.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2082, '测试大学82', 1082, '教育部', '本科', '综合', '公办', '测试地址82', 'test82@edu.com', '123456782', 'http://www.test82.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2081, '测试大学81', 1081, '教育部', '本科', '综合', '公办', '测试地址81', 'test81@edu.com', '123456781', 'http://www.test81.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2080, '测试大学80', 1080, '教育部', '本科', '综合', '公办', '测试地址80', 'test80@edu.com', '123456780', 'http://www.test80.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2079, '测试大学79', 1079, '教育部', '本科', '综合', '公办', '测试地址79', 'test79@edu.com', '123456779', 'http://www.test79.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2078, '测试大学78', 1078, '教育部', '本科', '综合', '公办', '测试地址78', 'test78@edu.com', '123456778', 'http://www.test78.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2077, '测试大学77', 1077, '教育部', '本科', '综合', '公办', '测试地址77', 'test77@edu.com', '123456777', 'http://www.test77.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2076, '测试大学76', 1076, '教育部', '本科', '综合', '公办', '测试地址76', 'test76@edu.com', '123456776', 'http://www.test76.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2075, '测试大学75', 1075, '教育部', '本科', '综合', '公办', '测试地址75', 'test75@edu.com', '123456775', 'http://www.test75.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2074, '测试大学74', 1074, '教育部', '本科', '综合', '公办', '测试地址74', 'test74@edu.com', '123456774', 'http://www.test74.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2073, '测试大学73', 1073, '教育部', '本科', '综合', '公办', '测试地址73', 'test73@edu.com', '123456773', 'http://www.test73.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2072, '测试大学72', 1072, '教育部', '本科', '综合', '公办', '测试地址72', 'test72@edu.com', '123456772', 'http://www.test72.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2071, '测试大学71', 1071, '教育部', '本科', '综合', '公办', '测试地址71', 'test71@edu.com', '123456771', 'http://www.test71.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2070, '测试大学70', 1070, '教育部', '本科', '综合', '公办', '测试地址70', 'test70@edu.com', '123456770', 'http://www.test70.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2069, '测试大学69', 1069, '教育部', '本科', '综合', '公办', '测试地址69', 'test69@edu.com', '123456769', 'http://www.test69.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2068, '测试大学68', 1068, '教育部', '本科', '综合', '公办', '测试地址68', 'test68@edu.com', '123456768', 'http://www.test68.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2067, '测试大学67', 1067, '教育部', '本科', '综合', '公办', '测试地址67', 'test67@edu.com', '123456767', 'http://www.test67.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2066, '测试大学66', 1066, '教育部', '本科', '综合', '公办', '测试地址66', 'test66@edu.com', '123456766', 'http://www.test66.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2065, '测试大学65', 1065, '教育部', '本科', '综合', '公办', '测试地址65', 'test65@edu.com', '123456765', 'http://www.test65.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2064, '测试大学64', 1064, '教育部', '本科', '综合', '公办', '测试地址64', 'test64@edu.com', '123456764', 'http://www.test64.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2063, '测试大学63', 1063, '教育部', '本科', '综合', '公办', '测试地址63', 'test63@edu.com', '123456763', 'http://www.test63.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2062, '测试大学62', 1062, '教育部', '本科', '综合', '公办', '测试地址62', 'test62@edu.com', '123456762', 'http://www.test62.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2061, '测试大学61', 1061, '教育部', '本科', '综合', '公办', '测试地址61', 'test61@edu.com', '123456761', 'http://www.test61.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2060, '测试大学60', 1060, '教育部', '本科', '综合', '公办', '测试地址60', 'test60@edu.com', '123456760', 'http://www.test60.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2059, '测试大学59', 1059, '教育部', '本科', '综合', '公办', '测试地址59', 'test59@edu.com', '123456759', 'http://www.test59.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2058, '测试大学58', 1058, '教育部', '本科', '综合', '公办', '测试地址58', 'test58@edu.com', '123456758', 'http://www.test58.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2057, '测试大学57', 1057, '教育部', '本科', '综合', '公办', '测试地址57', 'test57@edu.com', '123456757', 'http://www.test57.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2056, '测试大学56', 1056, '教育部', '本科', '综合', '公办', '测试地址56', 'test56@edu.com', '123456756', 'http://www.test56.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2055, '测试大学55', 1055, '教育部', '本科', '综合', '公办', '测试地址55', 'test55@edu.com', '123456755', 'http://www.test55.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2054, '测试大学54', 1054, '教育部', '本科', '综合', '公办', '测试地址54', 'test54@edu.com', '123456754', 'http://www.test54.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2053, '测试大学53', 1053, '教育部', '本科', '综合', '公办', '测试地址53', 'test53@edu.com', '123456753', 'http://www.test53.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2052, '测试大学52', 1052, '教育部', '本科', '综合', '公办', '测试地址52', 'test52@edu.com', '123456752', 'http://www.test52.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2051, '测试大学51', 1051, '教育部', '本科', '综合', '公办', '测试地址51', 'test51@edu.com', '123456751', 'http://www.test51.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2050, '测试大学50', 1050, '教育部', '本科', '综合', '公办', '测试地址50', 'test50@edu.com', '123456750', 'http://www.test50.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2049, '测试大学49', 1049, '教育部', '本科', '综合', '公办', '测试地址49', 'test49@edu.com', '123456749', 'http://www.test49.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2048, '测试大学48', 1048, '教育部', '本科', '综合', '公办', '测试地址48', 'test48@edu.com', '123456748', 'http://www.test48.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2047, '测试大学47', 1047, '教育部', '本科', '综合', '公办', '测试地址47', 'test47@edu.com', '123456747', 'http://www.test47.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2046, '测试大学46', 1046, '教育部', '本科', '综合', '公办', '测试地址46', 'test46@edu.com', '123456746', 'http://www.test46.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2045, '测试大学45', 1045, '教育部', '本科', '综合', '公办', '测试地址45', 'test45@edu.com', '123456745', 'http://www.test45.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2044, '测试大学44', 1044, '教育部', '本科', '综合', '公办', '测试地址44', 'test44@edu.com', '123456744', 'http://www.test44.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2043, '测试大学43', 1043, '教育部', '本科', '综合', '公办', '测试地址43', 'test43@edu.com', '123456743', 'http://www.test43.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2042, '测试大学42', 1042, '教育部', '本科', '综合', '公办', '测试地址42', 'test42@edu.com', '123456742', 'http://www.test42.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2041, '测试大学41', 1041, '教育部', '本科', '综合', '公办', '测试地址41', 'test41@edu.com', '123456741', 'http://www.test41.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2040, '测试大学40', 1040, '教育部', '本科', '综合', '公办', '测试地址40', 'test40@edu.com', '123456740', 'http://www.test40.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2039, '测试大学39', 1039, '教育部', '本科', '综合', '公办', '测试地址39', 'test39@edu.com', '123456739', 'http://www.test39.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2038, '测试大学38', 1038, '教育部', '本科', '综合', '公办', '测试地址38', 'test38@edu.com', '123456738', 'http://www.test38.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2037, '测试大学37', 1037, '教育部', '本科', '综合', '公办', '测试地址37', 'test37@edu.com', '123456737', 'http://www.test37.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2036, '测试大学36', 1036, '教育部', '本科', '综合', '公办', '测试地址36', 'test36@edu.com', '123456736', 'http://www.test36.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2035, '测试大学35', 1035, '教育部', '本科', '综合', '公办', '测试地址35', 'test35@edu.com', '123456735', 'http://www.test35.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2034, '测试大学34', 1034, '教育部', '本科', '综合', '公办', '测试地址34', 'test34@edu.com', '123456734', 'http://www.test34.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2033, '测试大学33', 1033, '教育部', '本科', '综合', '公办', '测试地址33', 'test33@edu.com', '123456733', 'http://www.test33.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2032, '测试大学32', 1032, '教育部', '本科', '综合', '公办', '测试地址32', 'test32@edu.com', '123456732', 'http://www.test32.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2031, '测试大学31', 1031, '教育部', '本科', '综合', '公办', '测试地址31', 'test31@edu.com', '123456731', 'http://www.test31.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2030, '测试大学30', 1030, '教育部', '本科', '综合', '公办', '测试地址30', 'test30@edu.com', '123456730', 'http://www.test30.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2029, '测试大学29', 1029, '教育部', '本科', '综合', '公办', '测试地址29', 'test29@edu.com', '123456729', 'http://www.test29.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2028, '测试大学28', 1028, '教育部', '本科', '综合', '公办', '测试地址28', 'test28@edu.com', '123456728', 'http://www.test28.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2027, '测试大学27', 1027, '教育部', '本科', '综合', '公办', '测试地址27', 'test27@edu.com', '123456727', 'http://www.test27.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2026, '测试大学26', 1026, '教育部', '本科', '综合', '公办', '测试地址26', 'test26@edu.com', '123456726', 'http://www.test26.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2025, '测试大学25', 1025, '教育部', '本科', '综合', '公办', '测试地址25', 'test25@edu.com', '123456725', 'http://www.test25.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2024, '测试大学24', 1024, '教育部', '本科', '综合', '公办', '测试地址24', 'test24@edu.com', '123456724', 'http://www.test24.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2023, '测试大学23', 1023, '教育部', '本科', '综合', '公办', '测试地址23', 'test23@edu.com', '123456723', 'http://www.test23.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2022, '测试大学22', 1022, '教育部', '本科', '综合', '公办', '测试地址22', 'test22@edu.com', '123456722', 'http://www.test22.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2021, '测试大学21', 1021, '教育部', '本科', '综合', '公办', '测试地址21', 'test21@edu.com', '123456721', 'http://www.test21.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2020, '测试大学20', 1020, '教育部', '本科', '综合', '公办', '测试地址20', 'test20@edu.com', '123456720', 'http://www.test20.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2019, '测试大学19', 1019, '教育部', '本科', '综合', '公办', '测试地址19', 'test19@edu.com', '123456719', 'http://www.test19.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2018, '测试大学18', 1018, '教育部', '本科', '综合', '公办', '测试地址18', 'test18@edu.com', '123456718', 'http://www.test18.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2017, '测试大学17', 1017, '教育部', '本科', '综合', '公办', '测试地址17', 'test17@edu.com', '123456717', 'http://www.test17.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2016, '测试大学16', 1016, '教育部', '本科', '综合', '公办', '测试地址16', 'test16@edu.com', '123456716', 'http://www.test16.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2015, '测试大学15', 1015, '教育部', '本科', '综合', '公办', '测试地址15', 'test15@edu.com', '123456715', 'http://www.test15.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2014, '测试大学14', 1014, '教育部', '本科', '综合', '公办', '测试地址14', 'test14@edu.com', '123456714', 'http://www.test14.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2013, '测试大学13', 1013, '教育部', '本科', '综合', '公办', '测试地址13', 'test13@edu.com', '123456713', 'http://www.test13.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2012, '测试大学12', 1012, '教育部', '本科', '综合', '公办', '测试地址12', 'test12@edu.com', '123456712', 'http://www.test12.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2011, '测试大学11', 1011, '教育部', '本科', '综合', '公办', '测试地址11', 'test11@edu.com', '123456711', 'http://www.test11.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2010, '测试大学10', 1010, '教育部', '本科', '综合', '公办', '测试地址10', 'test10@edu.com', '123456710', 'http://www.test10.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2009, '测试大学9', 1009, '教育部', '本科', '综合', '公办', '测试地址9', 'test9@edu.com', '12345679', 'http://www.test9.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2008, '测试大学8', 1008, '教育部', '本科', '综合', '公办', '测试地址8', 'test8@edu.com', '12345678', 'http://www.test8.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2007, '测试大学7', 1007, '教育部', '本科', '综合', '公办', '测试地址7', 'test7@edu.com', '12345677', 'http://www.test7.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2006, '测试大学6', 1006, '教育部', '本科', '综合', '公办', '测试地址6', 'test6@edu.com', '12345676', 'http://www.test6.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2005, '测试大学5', 1005, '教育部', '本科', '综合', '公办', '测试地址5', 'test5@edu.com', '12345675', 'http://www.test5.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2004, '测试大学4', 1004, '教育部', '本科', '综合', '公办', '测试地址4', 'test4@edu.com', '12345674', 'http://www.test4.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2003, '测试大学3', 1003, '教育部', '本科', '综合', '公办', '测试地址3', 'test3@edu.com', '12345673', 'http://www.test3.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2002, '测试大学2', 1002, '教育部', '本科', '综合', '公办', '测试地址2', 'test2@edu.com', '12345672', 'http://www.test2.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2001, '测试大学1', 1001, '教育部', '本科', '综合', '公办', '测试地址1', 'test1@edu.com', '12345671', 'http://www.test1.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (2000, '测试大学0', 1000, '教育部', '本科', '综合', '公办', '测试地址0', 'test0@edu.com', '12345670', 'http://www.test0.edu.cn', '2000', '1000亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (1048, '北京理工大学', 1, '教育部', '本科', '综合', '公办', NULL, 'admission@bit.edu.cn', '010-68913345', ' https://www.bit.edu.cn/', '1940', '9150亩', '教育部', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_university` VALUES (112, '某某民办大学', 3, '教育厅', '本科', '财经', '民办', '广东省广州市天河区', 'admission@example.edu.cn', '020-12345678', 'https://www.example.edu.cn', '1990', '100公顷', '教育厅', NULL, '2025-11-07 14:34:26', '2025-11-07 14:34:26', 'admin', 'admin');
INSERT INTO `sys_university` VALUES (1, '广州大学', NULL, '教育部', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_university_college
-- ----------------------------
DROP TABLE IF EXISTS `sys_university_college`;
CREATE TABLE `sys_university_college`  (
  `college_id` int NOT NULL COMMENT '学院id',
  `university_id` int NULL DEFAULT NULL COMMENT '院校id',
  PRIMARY KEY (`college_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_university_college
-- ----------------------------

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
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
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', 'admin', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-11-07 13:32:46', '2025-10-01 02:32:38', 'admin', '2025-10-01 02:32:38', '', '2025-10-03 17:53:41', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-10-01 02:32:38', '2025-10-01 02:32:38', 'admin', '2025-10-01 02:32:38', '', NULL, '测试员');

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

-- ----------------------------
-- Table structure for university_characteristics
-- ----------------------------
DROP TABLE IF EXISTS `university_characteristics`;
CREATE TABLE `university_characteristics`  (
  `characteristics_id` int NOT NULL COMMENT '院校特色，985，211，双一流，c9等的id',
  `university_id` int NULL DEFAULT NULL COMMENT '学校id'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of university_characteristics
-- ----------------------------
INSERT INTO `university_characteristics` VALUES (1, 1);
INSERT INTO `university_characteristics` VALUES (2, 1);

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of university_label
-- ----------------------------
INSERT INTO `university_label` VALUES (1, 2099, 1);

SET FOREIGN_KEY_CHECKS = 1;
