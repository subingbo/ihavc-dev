package com.ruoyi.system.websocket;

import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.socket.*;
import org.springframework.web.socket.handler.TextWebSocketHandler;

import java.io.IOException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * WebRTC信令服务器
 * 负责转发offer/answer/ice-candidate等信令消息
 */
@Slf4j
@Component
public class WebRTCSignalingHandler extends TextWebSocketHandler {

    private final ObjectMapper objectMapper = new ObjectMapper();
    
    // 房间ID -> WebSocket会话映射
    private final Map<String, Map<String, WebSocketSession>> rooms = new ConcurrentHashMap<>();
    
    // 会话ID -> 房间ID映射
    private final Map<String, String> sessionToRoom = new ConcurrentHashMap<>();

    @Override
    public void afterConnectionEstablished(WebSocketSession session) throws Exception {
        log.info("WebRTC信令连接建立: {}", session.getId());
    }

    @Override
    protected void handleTextMessage(WebSocketSession session, TextMessage message) throws Exception {
        try {
            Map<String, Object> msg = objectMapper.readValue(message.getPayload(), Map.class);
            String type = (String) msg.get("type");
            String roomId = (String) msg.get("roomId");
            String role = (String) msg.get("role"); // teacher or student

            log.info("收到信令消息 - 类型: {}, 房间: {}, 角色: {}", type, roomId, role);

            switch (type) {
                case "join":
                    handleJoin(session, roomId, role);
                    break;
                case "offer":
                case "answer":
                case "ice-candidate":
                    handleSignaling(session, roomId, msg);
                    break;
                case "leave":
                    handleLeave(session, roomId);
                    break;
                default:
                    log.warn("未知的信令类型: {}", type);
            }
        } catch (Exception e) {
            log.error("处理WebRTC信令消息失败", e);
            sendError(session, "处理信令消息失败: " + e.getMessage());
        }
    }

    /**
     * 处理加入房间
     */
    private void handleJoin(WebSocketSession session, String roomId, String role) throws IOException {
        // 创建房间（如果不存在）
        rooms.putIfAbsent(roomId, new ConcurrentHashMap<>());
        
        Map<String, WebSocketSession> room = rooms.get(roomId);
        room.put(role, session);
        sessionToRoom.put(session.getId(), roomId);

        // 通知对方有新用户加入
        Map<String, Object> joinMsg = Map.of(
            "type", "user-joined",
            "role", role,
            "roomId", roomId
        );
        
        broadcastToRoom(roomId, session, joinMsg);
        
        // 回复加入成功
        sendMessage(session, Map.of(
            "type", "joined",
            "roomId", roomId,
            "role", role
        ));
        
        log.info("用户加入房间 - 房间: {}, 角色: {}, 当前人数: {}", roomId, role, room.size());
    }

    /**
     * 处理信令转发（offer/answer/ice-candidate）
     */
    private void handleSignaling(WebSocketSession session, String roomId, Map<String, Object> msg) throws IOException {
        broadcastToRoom(roomId, session, msg);
    }

    /**
     * 处理离开房间
     */
    private void handleLeave(WebSocketSession session, String roomId) throws IOException {
        Map<String, WebSocketSession> room = rooms.get(roomId);
        if (room != null) {
            room.values().remove(session);
            sessionToRoom.remove(session.getId());

            // 通知其他用户
            Map<String, Object> leaveMsg = Map.of(
                "type", "user-left",
                "roomId", roomId
            );
            broadcastToRoom(roomId, session, leaveMsg);

            // 如果房间为空，删除房间
            if (room.isEmpty()) {
                rooms.remove(roomId);
                log.info("房间已清空并删除: {}", roomId);
            }
        }
    }

    @Override
    public void afterConnectionClosed(WebSocketSession session, CloseStatus status) throws Exception {
        String roomId = sessionToRoom.remove(session.getId());
        if (roomId != null) {
            handleLeave(session, roomId);
        }
        log.info("WebRTC信令连接关闭: {}, 状态: {}", session.getId(), status);
    }

    @Override
    public void handleTransportError(WebSocketSession session, Throwable exception) throws Exception {
        log.error("WebRTC信令传输错误: {}", session.getId(), exception);
    }

    /**
     * 向房间内其他用户广播消息
     */
    private void broadcastToRoom(String roomId, WebSocketSession sender, Map<String, Object> msg) throws IOException {
        Map<String, WebSocketSession> room = rooms.get(roomId);
        if (room == null) {
            return;
        }

        for (WebSocketSession session : room.values()) {
            if (!session.getId().equals(sender.getId()) && session.isOpen()) {
                sendMessage(session, msg);
            }
        }
    }

    /**
     * 发送消息
     */
    private void sendMessage(WebSocketSession session, Map<String, Object> msg) throws IOException {
        if (session.isOpen()) {
            String json = objectMapper.writeValueAsString(msg);
            session.sendMessage(new TextMessage(json));
        }
    }

    /**
     * 发送错误消息
     */
    private void sendError(WebSocketSession session, String error) throws IOException {
        sendMessage(session, Map.of("type", "error", "message", error));
    }
}

