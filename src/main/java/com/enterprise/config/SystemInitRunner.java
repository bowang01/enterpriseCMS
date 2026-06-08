package com.enterprise.config;

import com.enterprise.cache.FrontCache;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;

@Component
public class SystemInitRunner {

    private static final Logger log = LoggerFactory.getLogger(SystemInitRunner.class);

    @Autowired
    private FrontCache frontCache;

    @EventListener(ApplicationReadyEvent.class)
    public void onApplicationReady() {
        try {
            log.info("开始加载前台缓存...");
            frontCache.loadAllCache();
            log.info("前台缓存加载完成");
        } catch (Exception e) {
            throw new IllegalStateException("系统初始化失败", e);
        }
    }
}
