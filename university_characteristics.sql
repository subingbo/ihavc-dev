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

 Date: 19/10/2025 00:05:07
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for university_characteristics
-- ----------------------------
DROP TABLE IF EXISTS `university_characteristics`;
CREATE TABLE `university_characteristics`  (
  `characteristics_id` int NOT NULL COMMENT '院校特色，985，211，双一流，c9等的id',
  `university_id` int NULL DEFAULT NULL COMMENT '学校id',
  `is_deleted` tinyint NULL DEFAULT NULL COMMENT '是否删除',
  `id` int NOT NULL COMMENT '主键',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of university_characteristics
-- ----------------------------
INSERT INTO `university_characteristics` VALUES (1, 1, 0, 1);
INSERT INTO `university_characteristics` VALUES (2, 1, 0, 2);

SET FOREIGN_KEY_CHECKS = 1;
