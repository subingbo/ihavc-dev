package com.ruoyi.system.service.impl;

import com.ruoyi.system.service.StreamEngine;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import org.springframework.web.socket.client.WebSocketClient;
import org.springframework.web.socket.client.standard.StandardWebSocketClient;
import org.springframework.web.socket.handler.TextWebSocketHandler;

import java.io.IOException;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@Service("obsEngine")
public class OBSStreamEngine implements StreamEngine {

    private final ConcurrentHashMap<String, WebSocketSession> obsSessions = new ConcurrentHashMap<>();

    @Value("${obs.websocket.url:ws://localhost:4455}")
    private String obsWebSocketUrl;

    @Value("${obs.websocket.password:}")
    private String obsPassword;

    @Value("${nginx.rtmp.url:rtmp://localhost:1935/live}")
    private String nginxRtmpUrl;

    @Override
    public boolean startStream(String streamKey, String videoSource, String resolution) {
        try {
            // 连接OBS WebSocket
            WebSocketClient client = new StandardWebSocketClient();
            WebSocketSession session = client.doHandshake(new OBSWebSocketHandler(), obsWebSocketUrl).get();

            // OBS认证（如果需要密码）
            if (!obsPassword.isEmpty()) {
                String authMessage = String.format(
                        "{\"request-type\":\"Authenticate\",\"auth\":\"%s\"}",
                        obsPassword
                );
                session.sendMessage(new TextMessage(authMessage));
            }

            // 设置推流地址
            String outputUrl = nginxRtmpUrl + "/" + streamKey;
            String streamMessage = String.format(
                    "{\"request-type\":\"SetCurrentProfile\",\"profile-name\":\"LiveStream\"}"
            );
            session.sendMessage(new TextMessage(streamMessage));

            // 开始推流
            String startMessage = "{\"request-type\":\"StartStreaming\"}";
            session.sendMessage(new TextMessage(startMessage));

            obsSessions.put(streamKey, session);
            log.info("OBS开始推流: {}", streamKey);
            return true;

        } catch (Exception e) {
            log.error("OBS推流失败", e);
            return false;
        }
    }

    @Override
    public boolean stopStream(String streamKey) {
        try {
            WebSocketSession session = obsSessions.get(streamKey);
            if (session != null && session.isOpen()) {
                String stopMessage = "{\"request-type\":\"StopStreaming\"}";
                session.sendMessage(new TextMessage(stopMessage));
                session.close();
                obsSessions.remove(streamKey);
                log.info("OBS停止推流: {}", streamKey);
                return true;
            }
            return false;
        } catch (Exception e) {
            log.error("OBS停止推流失败", e);
            return false;
        }
    }

    @Override
    public boolean isStreaming(String streamKey) {
        WebSocketSession session = obsSessions.get(streamKey);
        return session != null && session.isOpen();
    }

    @Override
    public String getEngineType() {
        return "obs";
    }

    // OBS WebSocket消息处理器
    private static class OBSWebSocketHandler extends TextWebSocketHandler {
        @Override
        public void handleTextMessage(WebSocketSession session, TextMessage message) {
            log.debug("OBS WebSocket消息: {}", message.getPayload());
        }
    }
}