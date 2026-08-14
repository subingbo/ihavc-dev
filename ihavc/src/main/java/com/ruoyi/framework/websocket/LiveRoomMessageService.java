package com.ruoyi.framework.websocket;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.mapper.LiveRoomMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import javax.websocket.Session;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ThreadLocalRandom;
import java.util.concurrent.TimeUnit;

/**
 * 直播间消息服务：集中处理聊天 / 点赞 / 状态推送的 Redis 写入与发布。
 *
 * <p>由 {@link LiveWebSocketServer}（JSR-356，非 Spring 管理实例）通过 static 桥接调用，
 * 因此本类保持 Spring 单例即可，所有实例方法均可正常注入依赖。</p>
 */
@Slf4j
@Service
public class LiveRoomMessageService {

    /** 聊天历史保留条数 */
    private static final int HISTORY_LIMIT = 50;
    /** 历史兜底过期时间（2h），防止 endLiveStream 未触发导致泄漏 */
    private static final long HISTORY_TTL_SECONDS = 2 * 60 * 60;

    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Autowired
    private LiveRoomMapper liveRoomMapper;

    private static String onlineKey(Long roomId) {
        return "live:room:" + roomId + ":online";
    }

    private static String historyKey(Long roomId) {
        return "live:room:" + roomId + ":chat_history";
    }

    private static String likeKey(Long roomId) {
        return "live:room:" + roomId + ":likeCount";
    }

    private static String channel(Long roomId) {
        return "ws:room:" + roomId;
    }

    /**
     * 新连接建立：登记在线集合，并把最近的历史弹幕发给该用户。
     */
    public void onConnect(Long roomId, Session session) {
        redisTemplate.opsForSet().add(onlineKey(roomId), session.getId());

        // 历史消息按「最新在前」存储，取回后反转成「旧→新」
        List<String> history = redisTemplate.opsForList().range(historyKey(roomId), 0, -1);
        List<JsonNode> messages = new ArrayList<>();
        if (history != null) {
            for (int i = history.size() - 1; i >= 0; i--) {
                try {
                    messages.add(OBJECT_MAPPER.readTree(history.get(i)));
                } catch (Exception e) {
                    log.warn("解析历史消息失败: {}", history.get(i), e);
                }
            }
        }

        Map<String, Object> msg = new LinkedHashMap<>();
        msg.put("type", "history");
        msg.put("roomId", roomId);
        msg.put("likeCount", getLikeCount(roomId));
        msg.put("messages", messages);

        WebSocketUtil.sendMessage(session, WebSocketUtil.convertToJson(msg));
    }

    /**
     * 连接断开：从在线集合移除。
     */
    public void onDisconnect(Long roomId, String sessionId) {
        redisTemplate.opsForSet().remove(onlineKey(roomId), sessionId);
    }

    /**
     * 处理聊天消息：补服务端 id / timestamp，写历史，发布广播。
     */
    public void handleChat(Long roomId, JsonNode jsonNode) {
        if (!isLive(roomId)) {
            return;
        }

        String content = jsonNode.hasNonNull("content") ? jsonNode.get("content").asText() : "";
        if (content.trim().isEmpty()) {
            return;
        }
        if (content.length() > 200) {
            content = content.substring(0, 200);
        }
        String username = jsonNode.hasNonNull("username") ? jsonNode.get("username").asText() : "游客";
        String userId = jsonNode.hasNonNull("userId") ? jsonNode.get("userId").asText() : "";
        String avatar = jsonNode.hasNonNull("avatar") ? jsonNode.get("avatar").asText() : "";

        Map<String, Object> chat = new LinkedHashMap<>();
        chat.put("type", "chat");
        chat.put("id", generateId());
        chat.put("roomId", roomId);
        chat.put("username", username);
        chat.put("userId", userId);
        chat.put("avatar", avatar);
        chat.put("content", content);
        chat.put("timestamp", System.currentTimeMillis());

        String json = WebSocketUtil.convertToJson(chat);

        // 写历史（最新在前，裁剪到 50 条）
        redisTemplate.opsForList().leftPush(historyKey(roomId), json);
        redisTemplate.opsForList().trim(historyKey(roomId), 0, HISTORY_LIMIT - 1);
        redisTemplate.expire(historyKey(roomId), HISTORY_TTL_SECONDS, TimeUnit.SECONDS);

        // 发布广播（由订阅器回环投递给本节点 + 其它节点的连接）
        redisTemplate.convertAndSend(channel(roomId), json);
    }

    /**
     * 处理点赞消息：递增计数并发布广播。
     */
    public void handleLike(Long roomId, JsonNode jsonNode) {
        if (!isLive(roomId)) {
            return;
        }

        String username = jsonNode.hasNonNull("username") ? jsonNode.get("username").asText() : "";
        String userId = jsonNode.hasNonNull("userId") ? jsonNode.get("userId").asText() : "";
        Long likeCount = redisTemplate.opsForValue().increment(likeKey(roomId));

        Map<String, Object> like = new LinkedHashMap<>();
        like.put("type", "like");
        like.put("roomId", roomId);
        like.put("username", username);
        like.put("userId", userId);
        like.put("likeCount", likeCount);
        like.put("timestamp", System.currentTimeMillis());

        redisTemplate.convertAndSend(channel(roomId), WebSocketUtil.convertToJson(like));
    }

    /**
     * 发布直播间状态变更（1=直播中，2=已结束）。直播结束时清场历史与在线集合。
     */
    public void publishStatus(Long roomId, int status) {
        Map<String, Object> msg = new LinkedHashMap<>();
        msg.put("type", "status");
        msg.put("roomId", roomId);
        msg.put("status", status);
        msg.put("timestamp", System.currentTimeMillis());

        redisTemplate.convertAndSend(channel(roomId), WebSocketUtil.convertToJson(msg));

        if (status != 1) {
            redisTemplate.delete(onlineKey(roomId));
            redisTemplate.delete(historyKey(roomId));
        }
    }

    private boolean isLive(Long roomId) {
        LiveRoom liveRoom = liveRoomMapper.selectLiveRoomById(roomId);
        return liveRoom != null && liveRoom.getStatus() != null && liveRoom.getStatus() == 1L;
    }

    private long getLikeCount(Long roomId) {
        String value = redisTemplate.opsForValue().get(likeKey(roomId));
        try {
            return value == null ? 0L : Long.parseLong(value);
        } catch (NumberFormatException e) {
            return 0L;
        }
    }

    private String generateId() {
        return System.currentTimeMillis() + "-" + Integer.toHexString(ThreadLocalRandom.current().nextInt(0x100000));
    }
}
