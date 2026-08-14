package com.ruoyi.framework.websocket;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.redis.connection.Message;
import org.springframework.data.redis.connection.MessageListener;
import org.springframework.stereotype.Component;

import java.nio.charset.StandardCharsets;

/**
 * 订阅直播间消息 channel（ws:room:*），收到消息后广播给本节点该房间的连接。
 *
 * <p>直接实现 {@link MessageListener} 读取原始字节，避免 {@code MessageListenerAdapter}
 * 默认 JDK 序列化带来的反序列化坑。</p>
 */
@Component
public class LiveRoomRedisSubscriber implements MessageListener {

    private static final Logger LOGGER = LoggerFactory.getLogger(LiveRoomRedisSubscriber.class);
    private static final String CHANNEL_PREFIX = "ws:room:";

    @Override
    public void onMessage(Message message, byte[] pattern) {
        try {
            String channel = new String(message.getChannel(), StandardCharsets.UTF_8);
            if (!channel.startsWith(CHANNEL_PREFIX)) {
                return;
            }
            Long roomId = Long.parseLong(channel.substring(CHANNEL_PREFIX.length()));
            String body = new String(message.getBody(), StandardCharsets.UTF_8);
            LiveWebSocketServer.broadcastLocal(roomId, body);
        } catch (Exception e) {
            LOGGER.error("处理直播间消息异常", e);
        }
    }
}
