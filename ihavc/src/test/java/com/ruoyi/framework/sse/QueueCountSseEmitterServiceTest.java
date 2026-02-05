package com.ruoyi.framework.sse;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
@SpringJUnitConfig
public class QueueCountSseEmitterServiceTest {

    private QueueCountSseEmitterService service = new QueueCountSseEmitterService();

    @Test
    public void testCreateMultipleSseEmitters() {
        // 测试创建多个SSE连接不会相互覆盖
        Long liveId = 1L;
        Long teacherId = 1L;
        
        // 创建第一个连接
        var emitter1 = service.createSseEmitter(liveId, teacherId);
        assertNotNull(emitter1, "第一个SSE发射器不应为null");
        
        // 创建第二个连接
        var emitter2 = service.createSseEmitter(liveId, teacherId);
        assertNotNull(emitter2, "第二个SSE发射器不应为null");
        
        // 两个连接应该是不同的实例
        assertNotSame(emitter1, emitter2, "两个SSE连接应该是不同的实例");
        
        // 发送消息应该能到达所有连接
        service.sendQueueCount(liveId, teacherId, 5);
        
        // 关闭连接
        service.closeSseEmitter(liveId, teacherId);
    }

    @Test
    public void testGenerateUniqueKeys() throws Exception {
        // 测试生成的键是唯一的
        Long liveId = 1L;
        Long teacherId = 1L;
        
        // 使用反射访问私有方法进行测试
        var generateKeyMethod = QueueCountSseEmitterService.class.getDeclaredMethod(
            "generateKey", Long.class, Long.class, String.class);
        generateKeyMethod.setAccessible(true);
        
        String clientId1 = "client1";
        String clientId2 = "client2";
        
        String key1 = (String) generateKeyMethod.invoke(service, liveId, teacherId, clientId1);
        String key2 = (String) generateKeyMethod.invoke(service, liveId, teacherId, clientId2);
        
        assertNotEquals(key1, key2, "不同客户端应该生成不同的键");
        assertTrue(key1.contains(clientId1), "键应该包含客户端ID");
        assertTrue(key2.contains(clientId2), "键应该包含客户端ID");
    }
}