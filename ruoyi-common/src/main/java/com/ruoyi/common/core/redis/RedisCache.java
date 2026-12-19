package com.ruoyi.common.core.redis;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;
import jakarta.annotation.PreDestroy;
import org.springframework.data.redis.core.BoundSetOperations;
import org.springframework.stereotype.Component;

/**
 * 本地内存缓存（无 Redis 版本）
 *
 * 为保持与原有 RuoYi 代码兼容，保留 RedisCache 类名和全部方法签名，
 * 底层改为基于 ConcurrentHashMap 的进程内缓存，支持过期时间。
 *
 * @author ruoyi
 **/
@SuppressWarnings(value = { "unchecked", "rawtypes" })
@Component
public class RedisCache
{
    /** 缓存条目，expireAt <= 0 表示永不过期 */
    private static class CacheEntry
    {
        volatile Object value;
        volatile long expireAt;

        CacheEntry(Object value, long expireAt)
        {
            this.value = value;
            this.expireAt = expireAt;
        }

        boolean isExpired()
        {
            return expireAt > 0 && System.currentTimeMillis() > expireAt;
        }
    }

    private final ConcurrentHashMap<String, CacheEntry> store = new ConcurrentHashMap<>();

    /** 定期清理过期 key，避免长期运行内存泄漏 */
    private final ScheduledExecutorService cleaner = Executors.newSingleThreadScheduledExecutor(r -> {
        Thread t = new Thread(r, "local-cache-cleaner");
        t.setDaemon(true);
        return t;
    });

    public RedisCache()
    {
        cleaner.scheduleAtFixedRate(() -> store.entrySet().removeIf(e -> e.getValue().isExpired()),
                60, 60, TimeUnit.SECONDS);
    }

    @PreDestroy
    public void destroy()
    {
        cleaner.shutdownNow();
    }

    private CacheEntry getEntry(String key)
    {
        if (key == null)
        {
            return null;
        }
        CacheEntry entry = store.get(key);
        if (entry != null && entry.isExpired())
        {
            store.remove(key, entry);
            return null;
        }
        return entry;
    }

    /**
     * 缓存基本的对象，Integer、String、实体类等
     *
     * @param key 缓存的键值
     * @param value 缓存的值
     */
    public <T> void setCacheObject(final String key, final T value)
    {
        store.put(key, new CacheEntry(value, 0));
    }

    /**
     * 缓存基本的对象，Integer、String、实体类等
     *
     * @param key 缓存的键值
     * @param value 缓存的值
     * @param timeout 时间
     * @param timeUnit 时间颗粒度
     */
    public <T> void setCacheObject(final String key, final T value, final Integer timeout, final TimeUnit timeUnit)
    {
        long expireAt = timeout == null || timeUnit == null ? 0 : System.currentTimeMillis() + timeUnit.toMillis(timeout);
        store.put(key, new CacheEntry(value, expireAt));
    }

    /**
     * 设置有效时间
     *
     * @param key Redis键
     * @param timeout 超时时间
     * @return true=设置成功；false=设置失败
     */
    public boolean expire(final String key, final long timeout)
    {
        return expire(key, timeout, TimeUnit.SECONDS);
    }

    /**
     * 设置有效时间
     *
     * @param key Redis键
     * @param timeout 超时时间
     * @param unit 时间单位
     * @return true=设置成功；false=设置失败
     */
    public boolean expire(final String key, final long timeout, final TimeUnit unit)
    {
        CacheEntry entry = getEntry(key);
        if (entry == null)
        {
            return false;
        }
        entry.expireAt = unit.toMillis(timeout) <= 0 ? 0 : System.currentTimeMillis() + unit.toMillis(timeout);
        return true;
    }

    /**
     * 获取有效时间
     *
     * @param key Redis键
     * @return 有效时间（秒），-1 表示永久，-2 表示 key 不存在
     */
    public long getExpire(final String key)
    {
        CacheEntry entry = getEntry(key);
        if (entry == null)
        {
            return -2;
        }
        if (entry.expireAt <= 0)
        {
            return -1;
        }
        return Math.max(0, (entry.expireAt - System.currentTimeMillis()) / 1000);
    }

    /**
     * 判断 key是否存在
     *
     * @param key 键
     * @return true 存在 false不存在
     */
    public Boolean hasKey(String key)
    {
        return getEntry(key) != null;
    }

    /**
     * 获得缓存的基本对象。
     *
     * @param key 缓存键值
     * @return 缓存键值对应的数据
     */
    public <T> T getCacheObject(final String key)
    {
        CacheEntry entry = getEntry(key);
        return entry == null ? null : (T) entry.value;
    }

    /**
     * 删除单个对象
     *
     * @param key
     */
    public boolean deleteObject(final String key)
    {
        return key != null && store.remove(key) != null;
    }

    /**
     * 删除集合对象
     *
     * @param collection 多个对象
     * @return
     */
    public boolean deleteObject(final Collection collection)
    {
        if (collection == null || collection.isEmpty())
        {
            return false;
        }
        boolean removed = false;
        for (Object key : collection)
        {
            if (key != null)
            {
                removed |= store.remove(key.toString()) != null;
            }
        }
        return removed;
    }

    /**
     * 缓存List数据
     *
     * @param key 缓存的键值
     * @param dataList 待缓存的List数据
     * @return 缓存的对象
     */
    public <T> long setCacheList(final String key, final List<T> dataList)
    {
        List<T> list = dataList == null ? new ArrayList<>() : new ArrayList<>(dataList);
        store.put(key, new CacheEntry(list, 0));
        return list.size();
    }

    /**
     * 获得缓存的list对象
     *
     * @param key 缓存的键值
     * @return 缓存键值对应的数据
     */
    public <T> List<T> getCacheList(final String key)
    {
        CacheEntry entry = getEntry(key);
        if (entry == null || !(entry.value instanceof List))
        {
            return new ArrayList<>();
        }
        return new ArrayList<>((List<T>) entry.value);
    }

    /**
     * 缓存Set
     *
     * @param key 缓存的键值
     * @param dataSet 缓存的数据
     * @return 缓存数据的对象
     */
    public <T> BoundSetOperations<String, T> setCacheSet(final String key, final Set<T> dataSet)
    {
        Set<T> set = dataSet == null ? new LinkedHashSet<>() : new LinkedHashSet<>(dataSet);
        store.put(key, new CacheEntry(set, 0));
        return null;
    }

    /**
     * 获得缓存的set
     *
     * @param key
     * @return
     */
    public <T> Set<T> getCacheSet(final String key)
    {
        CacheEntry entry = getEntry(key);
        if (entry == null || !(entry.value instanceof Set))
        {
            return new LinkedHashSet<>();
        }
        return new LinkedHashSet<>((Set<T>) entry.value);
    }

    /**
     * 缓存Map
     *
     * @param key
     * @param dataMap
     */
    public <T> void setCacheMap(final String key, final Map<String, T> dataMap)
    {
        if (dataMap != null)
        {
            store.put(key, new CacheEntry(new ConcurrentHashMap<>(dataMap), 0));
        }
    }

    /**
     * 获得缓存的Map
     *
     * @param key
     * @return
     */
    public <T> Map<String, T> getCacheMap(final String key)
    {
        CacheEntry entry = getEntry(key);
        if (entry == null || !(entry.value instanceof Map))
        {
            return new LinkedHashMap<>();
        }
        return new LinkedHashMap<>((Map<String, T>) entry.value);
    }

    private Map<String, Object> getOrCreateMap(String key)
    {
        CacheEntry entry = store.compute(key, (k, old) -> {
            if (old != null && old.isExpired())
            {
                old = null;
            }
            if (old == null || !(old.value instanceof Map))
            {
                return new CacheEntry(new ConcurrentHashMap<String, Object>(), 0);
            }
            return old;
        });
        return (Map<String, Object>) entry.value;
    }

    /**
     * 往Hash中存入数据
     *
     * @param key Redis键
     * @param hKey Hash键
     * @param value 值
     */
    public <T> void setCacheMapValue(final String key, final String hKey, final T value)
    {
        getOrCreateMap(key).put(hKey, value);
    }

    /**
     * 获取Hash中的数据
     *
     * @param key Redis键
     * @param hKey Hash键
     * @return Hash中的对象
     */
    public <T> T getCacheMapValue(final String key, final String hKey)
    {
        Map<String, Object> map = getOrCreateMap(key);
        return (T) map.get(hKey);
    }

    /**
     * 获取多个Hash中的数据
     *
     * @param key Redis键
     * @param hKeys Hash键集合
     * @return Hash对象集合
     */
    public <T> List<T> getMultiCacheMapValue(final String key, final Collection<Object> hKeys)
    {
        Map<String, Object> map = getOrCreateMap(key);
        List<T> result = new ArrayList<>();
        if (hKeys != null)
        {
            for (Object hKey : hKeys)
            {
                result.add((T) map.get(String.valueOf(hKey)));
            }
        }
        return result;
    }

    /**
     * 删除Hash中的某条数据
     *
     * @param key Redis键
     * @param hKey Hash键
     * @return 是否成功
     */
    public boolean deleteCacheMapValue(final String key, final String hKey)
    {
        CacheEntry entry = getEntry(key);
        if (entry == null || !(entry.value instanceof Map))
        {
            return false;
        }
        return ((Map<String, Object>) entry.value).remove(hKey) != null;
    }

    /**
     * 获得缓存的基本对象列表
     *
     * @param pattern 字符串前缀/通配符
     * @return 对象列表
     */
    public Collection<String> keys(final String pattern)
    {
        if (pattern == null)
        {
            return Collections.emptySet();
        }
        Pattern regex = globToRegex(pattern);
        Set<String> matched = new LinkedHashSet<>();
        for (Map.Entry<String, CacheEntry> e : store.entrySet())
        {
            if (e.getValue().isExpired())
            {
                store.remove(e.getKey(), e.getValue());
                continue;
            }
            if (regex.matcher(e.getKey()).matches())
            {
                matched.add(e.getKey());
            }
        }
        return matched;
    }

    private static Pattern globToRegex(String glob)
    {
        StringBuilder sb = new StringBuilder("^");
        for (char c : glob.toCharArray())
        {
            switch (c)
            {
                case '*':
                    sb.append(".*");
                    break;
                case '?':
                    sb.append('.');
                    break;
                default:
                    if ("\\[]{}()+^$|.".indexOf(c) >= 0)
                    {
                        sb.append('\\');
                    }
                    sb.append(c);
            }
        }
        sb.append('$');
        return Pattern.compile(sb.toString());
    }
}
