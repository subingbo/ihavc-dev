package com.ruoyi.framework.manager.factory;

import com.ruoyi.system.service.StreamEngine;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Map;

/**
 * 推流引擎工厂
 * 根据类型返回对应的推流引擎
 */
@Component
public class StreamEngineFactory {

    private final Map<String, StreamEngine> engines;

    @Autowired
    public StreamEngineFactory(Map<String, StreamEngine> engines) {
        this.engines = engines;
    }

    /**
     * 获取推流引擎
     */
    public StreamEngine getEngine(String engineType) {
        String beanName = engineType + "Engine";
        StreamEngine engine = engines.get(beanName);

        if (engine == null) {
            throw new IllegalArgumentException("不支持的推流引擎类型: " + engineType);
        }

        return engine;
    }

    /**
     * 获取所有可用的引擎类型
     */
    public String[] getAvailableEngines() {
        return engines.keySet().stream()
                .map(name -> name.replace("Engine", ""))
                .toArray(String[]::new);
    }
}
