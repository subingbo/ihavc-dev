package com.ruoyi.framework.websocket;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.mapper.LiveRoomMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;
import java.util.concurrent.Semaphore;
import javax.websocket.OnClose;
import javax.websocket.OnError;
import javax.websocket.OnMessage;
import javax.websocket.OnOpen;
import javax.websocket.Session;
import javax.websocket.server.ServerEndpoint;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.annotation.PostConstruct;

import javax.websocket.server.PathParam;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Component
@ServerEndpoint("/websocket/live/{roomId}")
public class LiveWebSocketServer {

    private static final Logger LOGGER = LoggerFactory.getLogger(LiveWebSocketServer.class);
    public static int socketMaxOnlineCount = 1000; // 提高并发限制
    private static Semaphore socketSemaphore = new Semaphore(socketMaxOnlineCount);

    // 存储直播间和用户的映射关系
    private static Map<Long, Map<String, Session>> roomSessions = new ConcurrentHashMap<>();

    @Autowired
    private LiveRoomMapper liveRoomMapper;

    // 解决 Spring 注入问题
    private static LiveRoomMapper staticLiveRoomMapper;

    @Autowired
    private RedisTemplate<Object, Object> redisTemplate;
    private static RedisTemplate<Object, Object> staticRedisTemplate; // 添加静态RedisTemplate

    @PostConstruct
    public void init() {
        staticLiveRoomMapper = this.liveRoomMapper;
        staticRedisTemplate = this.redisTemplate; // 初始化静态RedisTemplate
    }

    @OnOpen
    public void onOpen(Session session, @PathParam("roomId") Long roomId) throws Exception {
        boolean semaphoreFlag = SemaphoreUtils.tryAcquire(socketSemaphore);
        if (!semaphoreFlag) {
            LOGGER.info("直播间不存在或已关闭");
//            LOGGER.info("当前在线人数超过限制数：" + socketMaxOnlineCount);
            sendMessage(session, "当前在线人数超过限制数：" + socketMaxOnlineCount);
            session.close();
            return;
        }

        // 验证直播间的状态
        LiveRoom liveRoom = staticLiveRoomMapper.selectLiveRoomById(roomId);
        if (liveRoom == null || liveRoom.getStatus() != 1) {
            LOGGER.info("直播间不存在或已关闭");
            sendMessage(session, "直播间不存在或已关闭");
            session.close();
            SemaphoreUtils.release(socketSemaphore);
            return;
        }

        // 存储用户会话
        roomSessions.computeIfAbsent(roomId, k -> new ConcurrentHashMap<>())
                .put(session.getId(), session);

        WebSocketUsers.put(session.getId(), session);
        LOGGER.info("用户加入直播间 {} - {}", roomId, session.getId());

        sendMessage(session, "连接直播间成功");
    }

    @OnClose
    public void onClose(Session session, @PathParam("roomId") Long roomId) {
        removeSessionFromRoom(roomId, session.getId());
        WebSocketUsers.remove(session.getId());
        SemaphoreUtils.release(socketSemaphore);
        LOGGER.info("用户离开直播间 {} - {}", roomId, session.getId());
    }

    @OnError
    public void onError(Session session, Throwable exception, @PathParam("roomId") Long roomId) {
        removeSessionFromRoom(roomId, session.getId());
        WebSocketUsers.remove(session.getId());
        SemaphoreUtils.release(socketSemaphore);
        LOGGER.error("直播间 {} 连接异常 - {}", roomId, session.getId(), exception);
    }

    @OnMessage
    public void onMessage(String message, Session session, @PathParam("roomId") Long roomId) {
        try {
            // 解析消息类型
            JsonNode jsonNode = new ObjectMapper().readTree(message);
            String type = jsonNode.get("type").asText();

            switch (type) {
                case "chat":
                    handleChatMessage(roomId, session, jsonNode);
                    break;
                case "like":
                    handleLikeMessage(roomId, session, jsonNode);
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
    private void handleChatMessage(Long roomId, Session session, JsonNode jsonNode) {
        // 验证直播间的状态
        LiveRoom liveRoom = staticLiveRoomMapper.selectLiveRoomById(roomId);
        if (liveRoom == null || liveRoom.getStatus() != 1) {
            sendMessage(session, "直播间已关闭");
            return;
        }

        // 构建聊天消息
        Map<String, Object> chatMessage = new HashMap<>();
        chatMessage.put("type", "chat");
        chatMessage.put("username", jsonNode.get("username").asText());
        chatMessage.put("userId", jsonNode.get("userId").asText());
        chatMessage.put("content", jsonNode.get("content").asText());
        chatMessage.put("avatar", jsonNode.get("avatar").asText());
        chatMessage.put("timestamp", LocalDateTime.now().toString());

        // 广播到直播间所有用户
        broadcastToRoom(roomId, chatMessage);
    }

    /**
     * 处理点赞消息
     */
    private void handleLikeMessage(Long roomId, Session session, JsonNode jsonNode) {
        LiveRoom liveRoom = staticLiveRoomMapper.selectLiveRoomById(roomId);
        if (liveRoom == null || liveRoom.getStatus() != 1) {
            sendMessage(session, "直播间已关闭");
            return;
        }

        // 这里可以集成 Redis 点赞计数
        Map<String, Object> likeMessage = new HashMap<>();
        likeMessage.put("type", "like");
        likeMessage.put("username", jsonNode.get("username").asText());
        likeMessage.put("userId", jsonNode.get("userId").asText());
        likeMessage.put("likeCount", getCurrentLikeCount(roomId)); // 获取当前点赞数
        likeMessage.put("timestamp", LocalDateTime.now().toString());

        broadcastToRoom(roomId, likeMessage);
    }

    /**
     * 向直播间广播消息
     */
    private static void broadcastToRoom(Long roomId, Object message) {
        Map<String, Session> sessions = roomSessions.get(roomId);
        if (sessions != null) {
            String messageJson = convertToJson(message);
            sessions.values().forEach(session -> sendMessage(session, messageJson));
        }
    }

    /**
     * 发送状态变更通知
     */
    public static void notifyRoomStatusChange(Long roomId, int status) {
        Map<String, Object> statusMessage = new HashMap<>();
        statusMessage.put("type", "status");
        statusMessage.put("roomId", roomId);
        statusMessage.put("status", status);
        statusMessage.put("timestamp", LocalDateTime.now().toString());

        broadcastToRoom(roomId, statusMessage);

        // 如果直播间关闭，清理所有连接
        if (status != 1) {
            Map<String, Session> sessions = roomSessions.get(roomId);
            if (sessions != null) {
                sessions.values().forEach(session -> {
                    try {
                        session.close();
                    } catch (IOException e) {
                        LOGGER.error("关闭连接异常", e);
                    }
                });
                roomSessions.remove(roomId);
            }
        }
    }

    private void removeSessionFromRoom(Long roomId, String sessionId) {
        Map<String, Session> sessions = roomSessions.get(roomId);
        if (sessions != null) {
            sessions.remove(sessionId);
            if (sessions.isEmpty()) {
                roomSessions.remove(roomId);
            }
        }
    }

    private static void sendMessage(Session session, String message) {
        try {
            session.getBasicRemote().sendText(message);
        } catch (IOException e) {
            LOGGER.error("发送消息异常", e);
        }
    }

    private static String convertToJson(Object obj) {
        try {
            return new ObjectMapper().writeValueAsString(obj);
        } catch (Exception e) {
            LOGGER.error("JSON转换异常", e);
            return "{}";
        }
    }

    private Long getCurrentLikeCount(Long roomId) {
        // 这里实现 Redis 点赞计数逻辑
        String redisKey = "live:room:" + roomId + ":likeCount";
        Long likeCount = staticRedisTemplate.opsForValue().increment(redisKey, 1);
        return likeCount != null ? likeCount : 1L;
    }
}
