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

 Date: 19/10/2025 00:03:06
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for university_label
-- ----------------------------
DROP TABLE IF EXISTS `university_label`;
CREATE TABLE `university_label`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `university_id` int NULL DEFAULT NULL COMMENT '学校id',
  `is_deleted` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '是否删除',
  `label_id` int NULL DEFAULT 0 COMMENT '标签id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of university_label
-- ----------------------------
INSERT INTO `university_label` VALUES (1, 1, 0, 1);

SET FOREIGN_KEY_CHECKS = 1;
