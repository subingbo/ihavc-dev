-- ----------------------------
-- Table structure for sys_user_type_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_type_role`;
CREATE TABLE `sys_user_type_role`  (
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户类型',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_type`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户类型与角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_type_role
-- ----------------------------
-- 示例数据，实际使用时需要根据业务需求配置
-- INSERT INTO `sys_user_type_role` VALUES ('00', 1);  -- 系统用户关联超级管理员角色
-- INSERT INTO `sys_user_type_role` VALUES ('01', 2);  -- 普通用户关联普通角色