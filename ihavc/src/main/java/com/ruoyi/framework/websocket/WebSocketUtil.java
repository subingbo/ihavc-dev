package com.ruoyi.framework.websocket;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import javax.websocket.Session;
import java.io.IOException;

/**
 * WebSocket工具类
 * 提供WebSocket相关的通用功能，便于在项目各处复用
 * 
 * @author ruoyi
 */
@Component
public class WebSocketUtil {
    
    private static final Logger LOGGER = LoggerFactory.getLogger(WebSocketUtil.class);
    
    private static final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 发送消息到指定会话
     * 
     * @param session WebSocket会话
     * @param message 消息内容
     */
    public static void sendMessage(Session session, String message) {
        if (session == null || !session.isOpen()) {
            LOGGER.warn("WebSocket会话为空或已关闭");
            return;
        }
        
        try {
            session.getBasicRemote().sendText(message);
        } catch (IOException e) {
            LOGGER.error("发送WebSocket消息异常: {}", message, e);
        }
    }

    /**
     * 对象转JSON字符串
     * 
     * @param obj 待转换的对象
     * @return JSON字符串
     */
    public static String convertToJson(Object obj) {
        try {
            return objectMapper.writeValueAsString(obj);
        } catch (Exception e) {
            LOGGER.error("对象转JSON异常", e);
            return "{}";
        }
    }

    /**
     * JSON字符串转对象
     * 
     * @param json JSON字符串
     * @param clazz 目标类型
     * @param <T> 泛型类型
     * @return 转换后的对象
     */
    public static <T> T convertFromJson(String json, Class<T> clazz) {
        try {
            return objectMapper.readValue(json, clazz);
        } catch (Exception e) {
            LOGGER.error("JSON转对象异常: {}", json, e);
            return null;
        }
    }

    /**
     * 构建标准WebSocket响应消息
     * 
     * @param type 消息类型
     * @param data 消息数据
     * @param message 消息描述
     * @return 格式化的JSON消息
     */
    public static String buildResponseMessage(String type, Object data, String message) {
        ResponseMessage response = new ResponseMessage();
        response.setType(type);
        response.setData(data);
        response.setMessage(message);
        response.setTimestamp(System.currentTimeMillis());
        return convertToJson(response);
    }

    /**
     * WebSocket响应消息内部类
     */
    public static class ResponseMessage {
        private String type;
        private Object data;
        private String message;
        private Long timestamp;

        // getters and setters
        public String getType() { return type; }
        public void setType(String type) { this.type = type; }
        
        public Object getData() { return data; }
        public void setData(Object data) { this.data = data; }
        
        public String getMessage() { return message; }
        public void setMessage(String message) { this.message = message; }
        
        public Long getTimestamp() { return timestamp; }
        public void setTimestamp(Long timestamp) { this.timestamp = timestamp; }
    }
}