package com.ruoyi.framework.websocket;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ruoyi.system.domain.SysLectureLives;
import com.ruoyi.system.domain.vo.SysLectureLiveVo;
import com.ruoyi.system.domain.SysLiveTeacher;
import com.ruoyi.system.domain.SysUniversityTeacher;
import com.ruoyi.system.mapper.SysLectureLivesMapper;
import com.ruoyi.system.mapper.SysLiveTeacherMapper;
import com.ruoyi.system.mapper.SysUniversityTeacherMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import javax.websocket.*;
import javax.websocket.server.PathParam;
import javax.websocket.server.ServerEndpoint;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Semaphore;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * 老师直播间 WebSocket 服务
 * 路径: /websocket/lecture/teacher/{liveId}/{teacherId}
 * 
 * @author ruoyi
 */
@Component
@ServerEndpoint("/websocket/lecture/teacher/{liveId}/{teacherId}")
public class TeacherLiveWebSocketServer {

    private static final Logger LOGGER = LoggerFactory.getLogger(TeacherLiveWebSocketServer.class);
    public static int socketMaxOnlineCount = 1000; // 最大并发限制
    private static Semaphore socketSemaphore = new Semaphore(socketMaxOnlineCount);

    // 存储老师直播间和用户的映射关系：Key = "liveId:teacherId", Value = Map<sessionId, Session>
    private static Map<String, Map<String, Session>> teacherRoomSessions = new ConcurrentHashMap<>();

    @Autowired
    private SysLectureLivesMapper sysLectureLivesMapper;

    @Autowired
    private SysUniversityTeacherMapper sysUniversityTeacherMapper;

    @Autowired
    private SysLiveTeacherMapper sysLiveTeacherMapper;

    @Autowired
    private RedisTemplate<Object, Object> redisTemplate;

    // 解决 Spring 注入问题
    private static SysLectureLivesMapper staticLectureLivesMapper;
    private static SysUniversityTeacherMapper staticUniversityTeacherMapper;
    private static SysLiveTeacherMapper staticLiveTeacherMapper;
    private static RedisTemplate<Object, Object> staticRedisTemplate;

    @PostConstruct
    public void init() {
        staticLectureLivesMapper = this.sysLectureLivesMapper;
        staticUniversityTeacherMapper = this.sysUniversityTeacherMapper;
        staticLiveTeacherMapper = this.sysLiveTeacherMapper;
        staticRedisTemplate = this.redisTemplate;
    }

    @OnOpen
    public void onOpen(Session session, @PathParam("liveId") Long liveId, @PathParam("teacherId") Long teacherId) throws Exception {
        // 限流控制
        boolean semaphoreFlag = SemaphoreUtils.tryAcquire(socketSemaphore);
        if (!semaphoreFlag) {
            sendMessage(session, "当前在线人数超过限制数：" + socketMaxOnlineCount);
            session.close();
            return;
        }

        // 验证宣讲会是否存在
        SysLectureLiveVo lectureLive = staticLectureLivesMapper.selectSysLectureLivesById(liveId);
        if (lectureLive == null) {
            sendMessage(session, "宣讲会不存在");
            session.close();
            SemaphoreUtils.release(socketSemaphore);
            return;
        }

        // 验证老师是否存在
        SysUniversityTeacher teacher = staticUniversityTeacherMapper.selectSysUniversityTeacherByTeacherId(teacherId);
        if (teacher == null) {
            sendMessage(session, "老师不存在");
            session.close();
            SemaphoreUtils.release(socketSemaphore);
            return;
        }

        // 验证老师是否关联到该宣讲会
        SysLiveTeacher liveTeacher = new SysLiveTeacher();
        liveTeacher.setLiveId(liveId);
        liveTeacher.setTeacherId(teacherId);
        if (!isTeacherInLive(liveId, teacherId)) {
            sendMessage(session, "该老师不在此宣讲会中");
            session.close();
            SemaphoreUtils.release(socketSemaphore);
            return;
        }

        // 构建房间唯一标识
        String roomKey = getRoomKey(liveId, teacherId);

        // 存储用户会话
        teacherRoomSessions.computeIfAbsent(roomKey, k -> new ConcurrentHashMap<>())
                .put(session.getId(), session);

        WebSocketUsers.put(session.getId(), session);
        LOGGER.info("用户加入老师直播间 liveId={}, teacherId={}, sessionId={}", liveId, teacherId, session.getId());

        // 发送连接成功消息
        Map<String, Object> connectMessage = new HashMap<>();
        connectMessage.put("type", "connect");
        connectMessage.put("message", "连接老师直播间成功");
        connectMessage.put("liveId", liveId);
        connectMessage.put("teacherId", teacherId);
        connectMessage.put("teacherName", teacher.getTeacherName());
        connectMessage.put("timestamp", LocalDateTime.now().toString());
        sendMessage(session, convertToJson(connectMessage));
    }

    @OnClose
    public void onClose(Session session, @PathParam("liveId") Long liveId, @PathParam("teacherId") Long teacherId) {
        String roomKey = getRoomKey(liveId, teacherId);
        removeSessionFromRoom(roomKey, session.getId());
        WebSocketUsers.remove(session.getId());
        SemaphoreUtils.release(socketSemaphore);
        LOGGER.info("用户离开老师直播间 liveId={}, teacherId={}, sessionId={}", liveId, teacherId, session.getId());
    }

    @OnError
    public void onError(Session session, Throwable exception, @PathParam("liveId") Long liveId, @PathParam("teacherId") Long teacherId) {
        String roomKey = getRoomKey(liveId, teacherId);
        removeSessionFromRoom(roomKey, session.getId());
        WebSocketUsers.remove(session.getId());
        SemaphoreUtils.release(socketSemaphore);
        LOGGER.error("老师直播间连接异常 liveId={}, teacherId={}, sessionId={}", liveId, teacherId, session.getId(), exception);
    }

    @OnMessage
    public void onMessage(String message, Session session, @PathParam("liveId") Long liveId, @PathParam("teacherId") Long teacherId) {
        try {
            // 解析消息类型
            JsonNode jsonNode = new ObjectMapper().readTree(message);
            String type = jsonNode.get("type").asText();

            switch (type) {
                case "chat":
                    handleChatMessage(liveId, teacherId, session, jsonNode);
                    break;
                case "like":
                    handleLikeMessage(liveId, teacherId, session, jsonNode);
                    break;
                default:
                    sendMessage(session, "未知消息类型");
            }
        } catch (Exception e) {
            LOGGER.error("消息处理异常", e);
            sendMessage(session, "消息格式错误");
        }
    }

    /**
     * 处理聊天消息
     */
    private void handleChatMessage(Long liveId, Long teacherId, Session session, JsonNode jsonNode) {
        // 验证宣讲会状态
        SysLectureLiveVo lectureLive = staticLectureLivesMapper.selectSysLectureLivesById(liveId);
        if (lectureLive == null) {
            sendMessage(session, "宣讲会不存在");
            return;
        }

        // 构建聊天消息
        Map<String, Object> chatMessage = new HashMap<>();
        chatMessage.put("type", "chat");
        chatMessage.put("username", jsonNode.get("username").asText());
        chatMessage.put("userId", jsonNode.get("userId").asText());
        chatMessage.put("content", jsonNode.get("content").asText());
        chatMessage.put("avatar", jsonNode.has("avatar") ? jsonNode.get("avatar").asText() : "");
        chatMessage.put("liveId", liveId);
        chatMessage.put("teacherId", teacherId);
        chatMessage.put("timestamp", LocalDateTime.now().toString());

        // 广播到该老师直播间所有用户
        String roomKey = getRoomKey(liveId, teacherId);
        broadcastToRoom(roomKey, chatMessage);
    }

    /**
     * 处理点赞消息
     */
    private void handleLikeMessage(Long liveId, Long teacherId, Session session, JsonNode jsonNode) {
        SysLectureLiveVo lectureLive = staticLectureLivesMapper.selectSysLectureLivesById(liveId);
        if (lectureLive == null) {
            sendMessage(session, "宣讲会不存在");
            return;
        }

        // 增加点赞计数（使用 Redis）
        Long likeCount = getCurrentLikeCount(liveId, teacherId);

        Map<String, Object> likeMessage = new HashMap<>();
        likeMessage.put("type", "like");
        likeMessage.put("username", jsonNode.get("username").asText());
        likeMessage.put("userId", jsonNode.get("userId").asText());
        likeMessage.put("likeCount", likeCount);
        likeMessage.put("liveId", liveId);
        likeMessage.put("teacherId", teacherId);
        likeMessage.put("timestamp", LocalDateTime.now().toString());

        String roomKey = getRoomKey(liveId, teacherId);
        broadcastToRoom(roomKey, likeMessage);
    }

    /**
     * 向指定老师直播间广播消息
     */
    private static void broadcastToRoom(String roomKey, Object message) {
        Map<String, Session> sessions = teacherRoomSessions.get(roomKey);
        if (sessions != null && !sessions.isEmpty()) {
            String messageJson = convertToJson(message);
            sessions.values().forEach(session -> sendMessage(session, messageJson));
        }
    }

    /**
     * 通知老师直播间状态变更
     * 
     * @param liveId 宣讲会ID
     * @param teacherId 老师ID
     * @param status 状态
     */
    public static void notifyTeacherRoomStatusChange(Long liveId, Long teacherId, String status) {
        Map<String, Object> statusMessage = new HashMap<>();
        statusMessage.put("type", "status");
        statusMessage.put("liveId", liveId);
        statusMessage.put("teacherId", teacherId);
        statusMessage.put("status", status);
        statusMessage.put("timestamp", LocalDateTime.now().toString());

        String roomKey = getRoomKey(liveId, teacherId);
        broadcastToRoom(roomKey, statusMessage);

        // 如果直播间关闭，清理所有连接
        if ("已结束".equals(status) || "已关闭".equals(status)) {
            closeTeacherRoom(liveId, teacherId);
        }
    }

    /**
     * 关闭老师直播间的所有连接
     */
    public static void closeTeacherRoom(Long liveId, Long teacherId) {
        String roomKey = getRoomKey(liveId, teacherId);
        Map<String, Session> sessions = teacherRoomSessions.get(roomKey);
        if (sessions != null) {
            sessions.values().forEach(session -> {
                try {
                    session.close();
                } catch (IOException e) {
                    LOGGER.error("关闭连接异常", e);
                }
            });
            teacherRoomSessions.remove(roomKey);
        }
    }

    /**
     * 构建房间唯一标识
     */
    private static String getRoomKey(Long liveId, Long teacherId) {
        return liveId + ":" + teacherId;
    }

    /**
     * 从房间移除会话
     */
    private void removeSessionFromRoom(String roomKey, String sessionId) {
        Map<String, Session> sessions = teacherRoomSessions.get(roomKey);
        if (sessions != null) {
            sessions.remove(sessionId);
            if (sessions.isEmpty()) {
                teacherRoomSessions.remove(roomKey);
            }
        }
    }

    /**
     * 发送消息到指定会话
     */
    private static void sendMessage(Session session, String message) {
        try {
            session.getBasicRemote().sendText(message);
        } catch (IOException e) {
            LOGGER.error("发送消息异常", e);
        }
    }

    /**
     * 对象转 JSON
     */
    private static String convertToJson(Object obj) {
        try {
            return new ObjectMapper().writeValueAsString(obj);
        } catch (Exception e) {
            LOGGER.error("JSON转换异常", e);
            return "{}";
        }
    }

    /**
     * 获取当前点赞数（使用 Redis）
     */
    private Long getCurrentLikeCount(Long liveId, Long teacherId) {
        String redisKey = "lecture:teacher:room:" + liveId + ":" + teacherId + ":likeCount";
        Long likeCount = staticRedisTemplate.opsForValue().increment(redisKey, 1);
        return likeCount != null ? likeCount : 1L;
    }

    /**
     * 验证老师是否在该宣讲会中
     */
    private boolean isTeacherInLive(Long liveId, Long teacherId) {
        SysLiveTeacher query = new SysLiveTeacher();
        query.setLiveId(liveId);
        query.setTeacherId(teacherId);
        return !staticLiveTeacherMapper.selectSysLiveTeacherList(query).isEmpty();
    }

    /**
     * 获取老师直播间当前在线人数
     */
    public static int getOnlineCount(Long liveId, Long teacherId) {
        String roomKey = getRoomKey(liveId, teacherId);
        Map<String, Session> sessions = teacherRoomSessions.get(roomKey);
        return sessions != null ? sessions.size() : 0;
    }
}
