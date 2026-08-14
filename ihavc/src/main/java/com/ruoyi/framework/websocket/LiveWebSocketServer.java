package com.ruoyi.framework.websocket;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.mapper.LiveRoomMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import javax.websocket.OnClose;
import javax.websocket.OnError;
import javax.websocket.OnMessage;
import javax.websocket.OnOpen;
import javax.websocket.Session;
import javax.websocket.server.PathParam;
import javax.websocket.server.ServerEndpoint;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Semaphore;

/**
 * 直播间 WebSocket 服务端。
 *
 * <p>本类是 {@code @Component} + {@code @ServerEndpoint} 双身份：Spring 容器只实例化一个 bean
 * （用于在 {@link #init()} 里填充 static 字段），JSR-356 容器为每个连接 new 一个实例（不经过
 * Spring DI），因此所有 Spring 依赖只能通过 static 字段桥接。</p>
 *
 * <p>消息广播统一走 Redis Pub/Sub（由 {@link LiveRoomRedisSubscriber} 订阅后回环调用
 * {@link #broadcastLocal}），本地只保留本节点连接引用。</p>
 */
@Component
@ServerEndpoint("/websocket/live/{roomId}")
public class LiveWebSocketServer {

    private static final Logger LOGGER = LoggerFactory.getLogger(LiveWebSocketServer.class);
    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();

    public static int socketMaxOnlineCount = 1000;
    private static Semaphore socketSemaphore = new Semaphore(socketMaxOnlineCount);

    // 直播间 -> (sessionId -> session)，只存本节点连接引用
    private static Map<Long, Map<String, Session>> roomSessions = new ConcurrentHashMap<>();

    @Autowired
    private LiveRoomMapper liveRoomMapper;
    private static LiveRoomMapper staticLiveRoomMapper;

    @Autowired
    private LiveRoomMessageService messageService;
    private static LiveRoomMessageService staticMessageService;

    @PostConstruct
    public void init() {
        staticLiveRoomMapper = this.liveRoomMapper;
        staticMessageService = this.messageService;
    }

    @OnOpen
    public void onOpen(Session session, @PathParam("roomId") Long roomId) {
        boolean semaphoreFlag = SemaphoreUtils.tryAcquire(socketSemaphore);
        if (!semaphoreFlag) {
            LOGGER.info("当前在线人数超过限制数：{}", socketMaxOnlineCount);
            WebSocketUtil.sendMessage(session, "当前在线人数超过限制数：" + socketMaxOnlineCount);
            close(session);
            return;
        }

        LiveRoom liveRoom = staticLiveRoomMapper.selectLiveRoomById(roomId);
        if (liveRoom == null || liveRoom.getStatus() == null || liveRoom.getStatus() != 1L) {
            LOGGER.info("直播间不存在或已关闭");
            WebSocketUtil.sendMessage(session, "直播间不存在或已关闭");
            close(session);
            SemaphoreUtils.release(socketSemaphore);
            return;
        }

        roomSessions.computeIfAbsent(roomId, k -> new ConcurrentHashMap<>())
                .put(session.getId(), session);
        WebSocketUsers.put(session.getId(), session);

        // 登记在线集合 + 拉取历史弹幕发送给新用户
        staticMessageService.onConnect(roomId, session);
        LOGGER.info("用户加入直播间 {} - {}", roomId, session.getId());
    }

    @OnClose
    public void onClose(Session session, @PathParam("roomId") Long roomId) {
        removeSessionFromRoom(roomId, session.getId());
        WebSocketUsers.remove(session.getId());
        SemaphoreUtils.release(socketSemaphore);
        staticMessageService.onDisconnect(roomId, session.getId());
        LOGGER.info("用户离开直播间 {} - {}", roomId, session.getId());
    }

    @OnError
    public void onError(Session session, Throwable exception, @PathParam("roomId") Long roomId) {
        removeSessionFromRoom(roomId, session.getId());
        WebSocketUsers.remove(session.getId());
        SemaphoreUtils.release(socketSemaphore);
        staticMessageService.onDisconnect(roomId, session.getId());
        LOGGER.error("直播间 {} 连接异常 - {}", roomId, session.getId(), exception);
    }

    @OnMessage
    public void onMessage(String message, Session session, @PathParam("roomId") Long roomId) {
        try {
            JsonNode jsonNode = OBJECT_MAPPER.readTree(message);
            String type = jsonNode.path("type").asText();
            if ("chat".equals(type)) {
                staticMessageService.handleChat(roomId, jsonNode);
            } else if ("like".equals(type)) {
                staticMessageService.handleLike(roomId, jsonNode);
            } else {
                LOGGER.debug("未知消息类型: {}", type);
            }
        } catch (Exception e) {
            LOGGER.error("消息处理异常", e);
        }
    }

    /**
     * 向本节点该房间的所有连接广播（由 Redis 订阅器回环调用）。
     */
    public static void broadcastLocal(Long roomId, String json) {
        Map<String, Session> sessions = roomSessions.get(roomId);
        if (sessions != null) {
            sessions.values().forEach(session -> WebSocketUtil.sendMessage(session, json));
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

    private void close(Session session) {
        try {
            session.close();
        } catch (Exception e) {
            LOGGER.error("关闭连接异常", e);
        }
    }
}
