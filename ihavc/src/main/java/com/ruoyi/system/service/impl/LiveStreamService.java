package com.ruoyi.system.service.impl;

import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import com.ruoyi.common.utils.PageUtils;
import com.ruoyi.framework.websocket.LiveRoomMessageService;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.domain.LiveStream;
import com.ruoyi.system.mapper.LiveRoomMapper;
import com.ruoyi.system.mapper.LiveStreamMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.DigestUtils;
import org.springframework.web.client.RestTemplate;

@Service
@Slf4j
public class LiveStreamService {

    @Autowired
    private LiveRoomMapper liveRoomMapper;

    @Autowired
    private LiveStreamMapper liveStreamMapper;

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Autowired
    private LiveRoomMessageService liveRoomMessageService;

    @Value("${live.srs.server-url}")
    private String srsServerUrl;

    @Value("${live.srs.api-url}")
    private String srsApiUrl;

    @Value("${live.srs.http-flv-url}")
    private String httpFlvUrl;

    @Value("${live.srs.hls-url}")
    private String hlsUrl;

    @Value("${live.push.key-check-enabled}")
    private boolean keyCheckEnabled;

    @Value("${live.push.auth-expire}")
    private long authExpire;

    @Value("${live.push.auth-key}")
    private String authKey;

    private RestTemplate restTemplate = new RestTemplate();

    /**
     * 创建直播间
     */
    @Transactional
    public LiveRoom createLiveRoom(LiveRoom liveRoom) {
        // 生成推流密钥
        String streamKey = generateStreamKey(liveRoom.getUserId());
        liveRoom.setStreamKey(streamKey);

        applyPlaybackUrls(liveRoom);

        // 设置初始状态
        liveRoom.setStatus(0L);
        liveRoom.setViewCount(0L);
        liveRoom.setLikeCount(0L);
        liveRoom.setCreatedAt(LocalDateTime.now());
        liveRoom.setUpdatedAt(LocalDateTime.now());

        // 保存到数据库
        liveRoomMapper.insertLiveRoom(liveRoom);

        return liveRoom;
    }

    /**
     * 按当前 SRS 配置覆盖推流/播放地址，避免库里残留旧局域网 IP。
     */
    public void applyPlaybackUrls(LiveRoom liveRoom) {
        if (liveRoom == null || liveRoom.getStreamKey() == null || liveRoom.getStreamKey().isEmpty()) {
            return;
        }
        String streamKey = liveRoom.getStreamKey();
        liveRoom.setStreamUrl(buildPushUrl(streamKey));
        liveRoom.setHlsUrl(trimSlash(hlsUrl) + "/" + streamKey + ".m3u8");
        liveRoom.setFlvUrl(trimSlash(httpFlvUrl) + "/" + streamKey + ".flv");
    }

    public void applyPlaybackUrls(List<LiveRoom> rooms) {
        if (rooms == null) {
            return;
        }
        for (LiveRoom room : rooms) {
            applyPlaybackUrls(room);
        }
    }

    private String trimSlash(String url) {
        if (url == null) {
            return "";
        }
        return url.endsWith("/") ? url.substring(0, url.length() - 1) : url;
    }

    /**
     * 生成推流密钥
     */
    private String generateStreamKey(Long userId) {
        // 生成基于用户ID和时间戳的唯一密钥
        String baseKey = userId + "_" + System.currentTimeMillis();
        return DigestUtils.md5DigestAsHex(baseKey.getBytes());
    }

    /**
     * 构建推流地址
     */
    private String buildPushUrl(String streamKey) {
        StringBuilder sb = new StringBuilder(srsServerUrl);
        sb.append("/").append(streamKey);

        // 如果启用了推流验证
        if (keyCheckEnabled) {
            long expireTimestamp = System.currentTimeMillis() / 1000 + authExpire;
            String authString = streamKey + "-" + expireTimestamp + "-" + authKey;
            String authToken = DigestUtils.md5DigestAsHex(authString.getBytes());

            sb.append("?auth_key=").append(authToken)
                    .append("&expire=").append(expireTimestamp);
        }

        return sb.toString();
    }

    /**
     * 开始直播
     */
    @Transactional
    public LiveRoom startLiveStream(Long roomId) {
        LiveRoom liveRoom = liveRoomMapper.selectLiveRoomById(roomId);
        if (liveRoom == null) {
            throw new IllegalArgumentException("直播间不存在");
        }

        // 更新直播间状态为直播中
        liveRoom.setStatus(1L);
        liveRoom.setStartTime(LocalDateTime.now());
        liveRoomMapper.updateLiveRoom(liveRoom);

        // 创建直播流记录
        LiveStream liveStream = new LiveStream();
        liveStream.setRoomId(roomId);
        liveStream.setStreamId(liveRoom.getStreamKey());
        liveStream.setProtocol("rtmp");
        liveStream.setStatus(1L);
        liveStream.setCreatedAt(LocalDateTime.now());
        liveStream.setUpdatedAt(LocalDateTime.now());
        liveStreamMapper.insertLiveStream(liveStream);

        // 更新Redis缓存中的活跃直播间
        redisTemplate.opsForSet().add("live:active_rooms", String.valueOf(roomId));

        // 推送直播状态给在线观众
        liveRoomMessageService.publishStatus(roomId, 1);

        log.info("直播开始成功: roomId={}, streamId={}", roomId, liveRoom.getStreamKey());

        return liveRoom;
    }

    /**
     * 结束直播
     */
    @Transactional
    public LiveRoom endLiveStream(Long roomId) {
        LiveRoom liveRoom = liveRoomMapper.selectLiveRoomById(roomId);
        if (liveRoom == null || liveRoom.getStatus() != 1) {
            throw new IllegalArgumentException("直播间不存在或未开播");
        }

        // 更新直播间状态为已结束
        liveRoom.setStatus(2L);
        liveRoom.setEndTime(LocalDateTime.now());
        liveRoomMapper.updateLiveRoom(liveRoom);

//        // 更新直播流状态
//        QueryWrapper<LiveStream> queryWrapper = new QueryWrapper<>();
//        queryWrapper.eq("room_id", roomId).eq("status", 1);
//
//        LiveStream liveStream = liveStreamMapper.selectOne(queryWrapper);
//        if (liveStream != null) {
//            liveStream.setStatus(2L);
//            liveStream.setUpdatedAt(LocalDateTime.now());
//            liveStreamMapper.updateLiveStream(liveStream);
//        }
//
//        // 从Redis中移除活跃直播间
//        redisTemplate.opsForSet().remove("live:active_rooms", String.valueOf(roomId));
//
//        return liveRoom;

        // 更新直播流状态 - 原版MyBatis实现
        LiveStream query = new LiveStream();
        query.setRoomId(roomId);
        query.setStatus(1L);

        List<LiveStream> activeStreams = liveStreamMapper.selectLiveStreamList(query);
        if (activeStreams != null && !activeStreams.isEmpty()) {
            for (LiveStream stream : activeStreams) {
                LiveStream updateStream = new LiveStream();
                updateStream.setId(stream.getId());
                updateStream.setStatus(2L);
                updateStream.setUpdatedAt(LocalDateTime.now());
                liveStreamMapper.updateLiveStream(updateStream);
            }
        }

        // 从Redis中移除活跃直播间
        redisTemplate.opsForSet().remove("live:active_rooms", String.valueOf(roomId));

        // 推送直播结束状态给在线观众，并清场历史与在线集合
        liveRoomMessageService.publishStatus(roomId, 2);

        log.info("直播结束成功: roomId={}", roomId);
        return liveRoom;
    }

    /**
     * 获取当前活跃的直播间列表
     */
    public List<LiveRoom> getActiveLiveRooms(int page, int size) {

        PageUtils.startPage(page, size);

//        Page<LiveRoom> pageParam = new Page<>(page, size);
//        QueryWrapper<LiveRoom> queryWrapper = new QueryWrapper<>();
//        queryWrapper.eq("status", 1).orderByDesc("view_count");
//
//        return liveRoomMapper.selectPage(pageParam, queryWrapper).getRecords();

        // 创建查询对象
        LiveRoom query = new LiveRoom();
        query.setStatus(1L);

        // 查询数据（PageUtils会自动拦截并分页）
        List<LiveRoom> allActiveRooms = liveRoomMapper.selectLiveRoomList(query);
        applyPlaybackUrls(allActiveRooms);
        return allActiveRooms;

    }

    /**
     * 获取热门直播间
     */
    public List<LiveRoom> getHotLiveRooms(int limit) {
//        return liveRoomMapper.findHotLiveRooms(limit);\

        // 创建查询对象
        LiveRoom query = new LiveRoom();
        query.setStatus(1L);

        // 查询所有活跃直播间
        List<LiveRoom> allActiveRooms = liveRoomMapper.selectLiveRoomList(query);
        applyPlaybackUrls(allActiveRooms);

        // 按观看人数排序并限制数量
        return allActiveRooms.stream()
                .sorted((r1, r2) -> Long.compare(
                        r2.getViewCount() == null ? 0L : r2.getViewCount(),
                        r1.getViewCount() == null ? 0L : r1.getViewCount()))
                .limit(limit)
                .collect(Collectors.toList());
    }

    /**
     * 增加直播间观看人数
     */
    public void incrementViewCount(Long roomId) {
        // 使用Redis进行计数
        String key = "live:room:" + roomId + ":view_count";
        redisTemplate.opsForValue().increment(key);

        // 定期同步到数据库
        if (Math.random() < 0.1) {  // 10%概率同步，减少数据库压力
            String countStr = redisTemplate.opsForValue().get(key);
            if (countStr != null) {
                long count = Long.parseLong(countStr);

                LiveRoom room = new LiveRoom();
                room.setId(roomId);
                room.setViewCount(count);
                liveRoomMapper.updateLiveRoom(room);
            }
        }
    }

    /**
     * 校验推流密钥
     */
    public boolean validateStreamKey(String streamKey, String token, String expire) {
        if (!keyCheckEnabled) {
            return true;
        }

        try {
            long expireTimestamp = Long.parseLong(expire);
            long currentTime = System.currentTimeMillis() / 1000;

            // 检查是否过期
            if (currentTime > expireTimestamp) {
                return false;
            }

            // 验证token
            String authString = streamKey + "-" + expire + "-" + authKey;
            String calculatedToken = DigestUtils.md5DigestAsHex(authString.getBytes());

            return calculatedToken.equals(token);

        } catch (Exception e) {
            log.error("验证推流密钥异常", e);
            return false;
        }
    }

    /**
     * 处理SRS回调 - 流发布
     */
    public void handleStreamPublish(String app, String stream) {
        try {
//            // 查找对应的直播间
//            QueryWrapper<LiveRoom> queryWrapper = new QueryWrapper<>();
//            queryWrapper.eq("stream_key", stream);

            // 查找对应的直播间
            LiveRoom query = new LiveRoom();
            query.setStreamKey(stream);
            List<LiveRoom> rooms = liveRoomMapper.selectLiveRoomList(query);

//            LiveRoom liveRoom = liveRoomMapper.selectOne(queryWrapper);
//            if (liveRoom != null && liveRoom.getStatus() == 0) {
//                // 更新直播间状态
//                startLiveStream(liveRoom.getId());
//
//                log.info("直播流发布成功: app={}, stream={}, roomId={}", app, stream, liveRoom.getId());
//            }
            if (rooms != null && !rooms.isEmpty()) {
                LiveRoom liveRoom = rooms.get(0);  // 取第一个匹配的
                if (liveRoom.getStatus() == null || liveRoom.getStatus() != 1L) {
                    startLiveStream(liveRoom.getId());
                    log.info("直播流发布成功: app={}, stream={}, roomId={}", app, stream, liveRoom.getId());
                }
            }
        } catch (Exception e) {
            log.error("处理流发布回调异常", e);
        }
    }

    /**
     * 处理SRS回调 - 流关闭
     */
    public void handleStreamClose(String app, String stream) {
        try {
//            // 查找对应的直播间
//            QueryWrapper<LiveRoom> queryWrapper = new QueryWrapper<>();
//            queryWrapper.eq("stream_key", stream);
//
//            LiveRoom liveRoom = liveRoomMapper.selectOne(queryWrapper);
//            if (liveRoom != null && liveRoom.getStatus() == 1) {
//                // 更新直播间状态
//                endLiveStream(liveRoom.getId());
//
//                log.info("直播流关闭: app={}, stream={}, roomId={}", app, stream, liveRoom.getId());
//            }

            // 查找对应的直播间
            LiveRoom query = new LiveRoom();
            query.setStreamKey(stream);
            List<LiveRoom> rooms = liveRoomMapper.selectLiveRoomList(query);

            if (rooms != null && !rooms.isEmpty()) {
                LiveRoom liveRoom = rooms.get(0);
                if (liveRoom.getStatus() == 1) {
                    // 结束直播
                    endLiveStream(liveRoom.getId());
                    log.info("直播流关闭: app={}, stream={}, roomId={}", app, stream, liveRoom.getId());
                }
            }

        } catch (Exception e) {
            log.error("处理流关闭回调异常", e);
        }
    }

    /**
     * 获取SRS服务器信息
     */
    public Map<String, Object> getSrsServerInfo() {
        try {
            String url = srsApiUrl + "/v1/summaries";
            ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
            return response.getBody();
        } catch (Exception e) {
            log.error("获取SRS服务器信息异常", e);
            return Collections.emptyMap();
        }
    }
}
