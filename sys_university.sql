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

 Date: 19/10/2025 00:02:56
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_university
-- ----------------------------
DROP TABLE IF EXISTS `sys_university`;
CREATE TABLE `sys_university`  (
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '学校名',
  `province_id` tinyint NULL DEFAULT NULL COMMENT '省份id',
  `id` int NOT NULL COMMENT '学校编号',
  `university_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '办学类型,公办或民办',
  `department` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属部委，教育部等',
  `eucational_level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '办学层次，本专科，中外合作，内地与港澳台',
  `professional_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '院校类型，综合，理工，财经，政法等',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_university
-- ----------------------------
INSERT INTO `sys_university` VALUES ('复旦大学', 2, 1, '公办', '教育部', '本科', '综合');

SET FOREIGN_KEY_CHECKS = 1;
