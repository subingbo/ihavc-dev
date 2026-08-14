package com.ruoyi.framework.websocket;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.redis.connection.RedisConnectionFactory;
import org.springframework.data.redis.listener.PatternTopic;
import org.springframework.data.redis.listener.RedisMessageListenerContainer;

/**
 * 直播间消息的 Redis Pub/Sub 订阅配置。
 */
@Configuration
public class LiveWsRedisConfig {

    @Bean
    public RedisMessageListenerContainer liveRoomMessageListenerContainer(
            RedisConnectionFactory connectionFactory, LiveRoomRedisSubscriber subscriber) {
        RedisMessageListenerContainer container = new RedisMessageListenerContainer();
        container.setConnectionFactory(connectionFactory);
        container.addMessageListener(subscriber, new PatternTopic("ws:room:*"));
        return container;
    }
}
