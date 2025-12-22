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
  `room_id` varchar(64) NULL DEFAULT NULL COMMENT 'WebRTC房间ID',
  `teacher_stream_key` varchar(64) NULL DEFAULT NULL COMMENT '老师推流密钥',
  `student_stream_key` varchar(64) NULL DEFAULT NULL COMMENT '学生推流密钥',
  `rtmp_url` varchar(255) NULL DEFAULT NULL COMMENT 'RTMP推流地址',
  `hls_url` varchar(255) NULL DEFAULT NULL COMMENT 'HLS播放地址',
  `flv_url` varchar(255) NULL DEFAULT NULL COMMENT 'FLV播放地址',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_live_teacher`(`live_id` ASC, `teacher_id` ASC) USING BTREE,
  INDEX `idx_student`(`student_user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '老师咨询排队表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_teacher_queue
-- ----------------------------
INSERT INTO `sys_teacher_queue` VALUES (1, 1, 6, 2, 1, 'waiting', '2025-12-22 14:30:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NOW(), NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (2, 1, 6, 100, 2, 'waiting', '2025-12-22 14:32:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NOW(), NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (3, 1, 7, 2, 1, 'consulting', '2025-12-22 14:25:00', '2025-12-22 14:35:00', NULL, 'room_abc123def456', 'teacher_key_7_1734857100000', 'student_key_2_1734857100000', 'rtmp://192.168.43.102:8002/live', 'http://192.168.43.102:8080/live/teacher_key_7_1734857100000.m3u8', 'http://192.168.43.102:8080/live/teacher_key_7_1734857100000.flv', NOW(), NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (4, 1, 6, 101, 3, 'waiting', '2025-12-22 14:35:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NOW(), NULL, 'admin', '');
INSERT INTO `sys_teacher_queue` VALUES (5, 1, 8, 2, 1, 'completed', '2025-12-22 14:00:00', '2025-12-22 14:10:00', '2025-12-22 14:20:00', 'room_xyz789ghi012', 'teacher_key_8_1734856200000', 'student_key_2_1734856200000', 'rtmp://192.168.43.102:8002/live', 'http://192.168.43.102:8080/live/teacher_key_8_1734856200000.m3u8', 'http://192.168.43.102:8080/live/teacher_key_8_1734856200000.flv', NOW(), NOW(), 'admin', 'admin');
