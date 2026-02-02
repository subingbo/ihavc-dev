package com.ruoyi.framework.sse;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 排队人数SSE推送服务
 * 
 * @author ruoyi
 */
@Service
public class QueueCountSseEmitterService {

    // 存储每个直播间和老师的SSE连接
    private final Map<String, SseEmitter> sseEmitters = new ConcurrentHashMap<>();
    
    // 记录发射器数量，用于生成唯一ID
    private final AtomicInteger emitterCounter = new AtomicInteger(0);

    /**
     * 创建SSE连接
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return SseEmitter SSE发射器
     */
    public SseEmitter createSseEmitter(Long liveId, Long teacherId) {
        // 设置超时时间为24小时（Long polling）
        SseEmitter emitter = new SseEmitter(24 * 60 * 60 * 1000L);
        
        String key = generateKey(liveId, teacherId);
        sseEmitters.put(key, emitter);
        
        // 移除连接断开的发射器
        emitter.onCompletion(() -> sseEmitters.remove(key));
        emitter.onTimeout(() -> sseEmitters.remove(key));
        emitter.onError((ex) -> sseEmitters.remove(key));
        
        return emitter;
    }

    /**
     * 向指定直播间和老师的客户端推送排队人数
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @param queueCount 排队人数
     */
    public void sendQueueCount(Long liveId, Long teacherId, Integer queueCount) {
        String key = generateKey(liveId, teacherId);
        SseEmitter emitter = sseEmitters.get(key);
        
        if (emitter != null) {
            try {
                // 构建消息数据
                QueueCountData data = new QueueCountData();
                data.setLiveId(liveId);
                data.setTeacherId(teacherId);
                data.setQueueCount(queueCount);
                data.setTimestamp(System.currentTimeMillis());
                
                ObjectMapper objectMapper = new ObjectMapper();
                String jsonData = objectMapper.writeValueAsString(data);
                
                emitter.send(SseEmitter.event()
                    .name("queueCountUpdate")
                    .data(jsonData));
            } catch (IOException e) {
                // 发送失败，移除发射器
                sseEmitters.remove(key);
            }
        }
    }

    /**
     * 关闭指定直播间和老师的SSE连接
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     */
    public void closeSseEmitter(Long liveId, Long teacherId) {
        String key = generateKey(liveId, teacherId);
        SseEmitter emitter = sseEmitters.remove(key);
        
        if (emitter != null) {
            try {
                emitter.complete();
            } catch (Exception e) {
                // 忽略关闭异常
            }
        }
    }

    /**
     * 生成唯一标识符
     * 
     * @param liveId 直播间ID
     * @param teacherId 老师ID
     * @return 唯一标识符
     */
    private String generateKey(Long liveId, Long teacherId) {
        return liveId + "_" + teacherId;
    }

    /**
     * 排队人数数据传输对象
     */
    public static class QueueCountData {
        private Long liveId;
        private Long teacherId;
        private Integer queueCount;
        private Long timestamp;

        public Long getLiveId() {
            return liveId;
        }

        public void setLiveId(Long liveId) {
            this.liveId = liveId;
        }

        public Long getTeacherId() {
            return teacherId;
        }

        public void setTeacherId(Long teacherId) {
            this.teacherId = teacherId;
        }

        public Integer getQueueCount() {
            return queueCount;
        }

        public void setQueueCount(Integer queueCount) {
            this.queueCount = queueCount;
        }

        public Long getTimestamp() {
            return timestamp;
        }

        public void setTimestamp(Long timestamp) {
            this.timestamp = timestamp;
        }
    }
}