package com.ruoyi.framework.config;

import org.springframework.context.annotation.Configuration;

/**
 * Redis 配置已禁用：项目改为使用进程内内存缓存（RedisCache），无需启动 Redis 服务。
 *
 * 如需恢复 Redis，请还原本类与 RedisCache 的原始实现，并移除 application.yml 中的
 * spring.autoconfigure.exclude 配置。
 *
 * @author ruoyi
 */
@Configuration
public class RedisConfig
{
}
