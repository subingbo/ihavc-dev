package com.ruoyi.framework.sse;

import org.junit.Test;

import static org.junit.Assert.*;

public class QueueCountSseEmitterServiceTest {

    private QueueCountSseEmitterService service = new QueueCountSseEmitterService();

    @Test
    public void testCreateMultipleSseEmitters() throws Exception {
        // 测试创建多个SSE连接不会相互覆盖
        Long liveId = 1L;
        Long teacherId = 1L;
        
        // 创建第一个连接
        var emitter1 = service.createSseEmitter(liveId, teacherId);
        assertNotNull("第一个SSE发射器不应为null", emitter1);
        
        // 创建第二个连接
        var emitter2 = service.createSseEmitter(liveId, teacherId);
        assertNotNull("第二个SSE发射器不应为null", emitter2);
        
        // 两个连接应该是不同的实例
        assertNotSame("两个SSE连接应该是不同的实例", emitter1, emitter2);
        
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
        
        assertNotEquals("不同客户端应该生成不同的键", key1, key2);
        assertTrue("键应该包含客户端ID", key1.contains(clientId1));
        assertTrue("键应该包含客户端ID", key2.contains(clientId2));
    }
}