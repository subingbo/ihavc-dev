package com.ruoyi.system.service.impl;

import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.core.domain.model.LoginUser;
import com.ruoyi.common.exception.ServiceException;
import com.ruoyi.common.utils.FfmpegUtil;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.system.domain.LiveRoom;
import com.ruoyi.system.mapper.LiveRoomMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Service
public class LivePublishService {

    @Autowired
    private FfmpegUtil ffmpegUtil;

    @Autowired
    private LiveRoomMapper liveRoomMapper;

    @Autowired
    private LiveStreamService liveStreamService;

    @Value("${live.srs.whip-url:http://127.0.0.1:1985/rtc/v1/whip/}")
    private String whipBaseUrl;

    @Value("${live.srs.server-url:rtmp://127.0.0.1:1935/live}")
    private String rtmpBaseUrl;

    @Value("${live.srs.api-url:http://127.0.0.1:1985/api}")
    private String srsApiUrl;

    private final RestTemplate restTemplate = new RestTemplate();

    public Map<String, Object> startPublish(Long roomId) {
        return startPublish(roomId, "browser");
    }

    /**
     * source=browser: ?????????????????????????????????????/OBS ????????
     * source=server-test: ?????????? Docker ffmpeg ????????????????????????
     */
    public Map<String, Object> startPublish(Long roomId, String source) {
        assertCanPublish();
        LiveRoom room = requireRoom(roomId);
        String streamKey = requireStreamKey(room);

        if ("server-test".equalsIgnoreCase(source)) {
            if (ffmpegUtil.isDockerPublishing(streamKey)) {
                throw new ServiceException("\u8be5\u76f4\u64ad\u95f4\u5df2\u5728\u63a8\u6d41");
            }
            try {
                ffmpegUtil.startDockerTestsrc(streamKey);
            } catch (IllegalStateException | IllegalArgumentException e) {
                throw new ServiceException(e.getMessage());
            }
        }

        try {
            if (room.getStatus() == null || room.getStatus() != 1L) {
                liveStreamService.startLiveStream(roomId);
            }
        } catch (Exception e) {
            log.warn("publish started but room status update failed: {}", e.getMessage());
        }

        LiveRoom latest = liveRoomMapper.selectLiveRoomById(roomId);
        liveStreamService.applyPlaybackUrls(latest);
        return toStatus(latest, isPublishing(latest));
    }

    public Map<String, Object> stopPublish(Long roomId) {
        assertCanPublish();
        LiveRoom room = requireRoom(roomId);
        String streamKey = requireStreamKey(room);
        try {
            ffmpegUtil.stopDockerTestsrc(streamKey);
        } catch (IllegalArgumentException e) {
            throw new ServiceException(e.getMessage());
        }
        LiveRoom latest = liveRoomMapper.selectLiveRoomById(roomId);
        liveStreamService.applyPlaybackUrls(latest);
        return toStatus(latest, isPublishing(latest));
    }

    public Map<String, Object> getPublishStatus(Long roomId) {
        LiveRoom room = requireRoom(roomId);
        liveStreamService.applyPlaybackUrls(room);
        return toStatus(room, isPublishing(room));
    }

    public List<Map<String, Object>> listRooms() {
        assertCanPublish();
        List<LiveRoom> rooms = liveRoomMapper.selectLiveRoomList(new LiveRoom());
        List<Map<String, Object>> result = new ArrayList<>();
        if (rooms == null) {
            return result;
        }
        for (LiveRoom room : rooms) {
            liveStreamService.applyPlaybackUrls(room);
            result.add(toStatus(room, isPublishing(room)));
        }
        return result;
    }

    private Map<String, Object> toStatus(LiveRoom room, boolean publishing) {
        Map<String, Object> data = new HashMap<>();
        data.put("id", room.getId());
        data.put("roomId", room.getId());
        data.put("streamKey", room.getStreamKey());
        data.put("publishing", publishing);
        data.put("status", room.getStatus());
        data.put("title", room.getTitle());
        data.put("flvUrl", room.getFlvUrl());
        data.put("hlsUrl", room.getHlsUrl());
        data.put("streamUrl", room.getStreamUrl());
        data.put("universityName", room.getUniversityName());
        data.put("universityLogo", room.getUniversityLogo());
        data.put("coverUrl", room.getCoverUrl());
        data.put("whipUrl", buildWhipUrl(room.getStreamKey()));
        data.put("rtmpServer", trimSlash(rtmpBaseUrl));
        data.put("rtmpUrl", trimSlash(rtmpBaseUrl) + "/" + room.getStreamKey());
        return data;
    }

    private boolean isPublishing(LiveRoom room) {
        if (room == null || room.getStreamKey() == null) {
            return false;
        }
        try {
            if (ffmpegUtil.isDockerPublishing(room.getStreamKey())) {
                return true;
            }
        } catch (Exception e) {
            log.debug("query docker publish status failed: {}", e.getMessage());
        }
        return isSrsStreamActive(room.getStreamKey()) || (room.getStatus() != null && room.getStatus() == 1L);
    }

    @SuppressWarnings("unchecked")
    private boolean isSrsStreamActive(String streamKey) {
        try {
            String url = trimSlash(srsApiUrl) + "/v1/streams/";
            ResponseEntity<Map> resp = restTemplate.getForEntity(url, Map.class);
            Map body = resp.getBody();
            if (body == null) {
                return false;
            }
            Object streams = body.get("streams");
            if (!(streams instanceof List)) {
                return false;
            }
            for (Object item : (List<Object>) streams) {
                if (!(item instanceof Map)) {
                    continue;
                }
                Map stream = (Map) item;
                if (!streamKey.equals(String.valueOf(stream.get("name")))) {
                    continue;
                }
                Object publish = stream.get("publish");
                if (publish instanceof Map) {
                    Object active = ((Map) publish).get("active");
                    return Boolean.TRUE.equals(active) || "true".equals(String.valueOf(active));
                }
                return true;
            }
        } catch (Exception e) {
            log.debug("query SRS streams failed: {}", e.getMessage());
        }
        return false;
    }

    private String buildWhipUrl(String streamKey) {
        if (streamKey == null || streamKey.isEmpty()) {
            return "";
        }
        String base = trimSlash(whipBaseUrl);
        return base + "/?app=live&stream=" + streamKey;
    }

    private String trimSlash(String url) {
        if (url == null) {
            return "";
        }
        return url.endsWith("/") ? url.substring(0, url.length() - 1) : url;
    }

    private LiveRoom requireRoom(Long roomId) {
        LiveRoom room = liveRoomMapper.selectLiveRoomById(roomId);
        if (room == null) {
            throw new ServiceException("\u76f4\u64ad\u95f4\u4e0d\u5b58\u5728");
        }
        return room;
    }

    private String requireStreamKey(LiveRoom room) {
        if (room.getStreamKey() == null || room.getStreamKey().isEmpty()) {
            throw new ServiceException("\u8be5\u76f4\u64ad\u95f4\u6ca1\u6709 streamKey\uff0c\u65e0\u6cd5\u63a8\u6d41");
        }
        return room.getStreamKey();
    }

    private void assertCanPublish() {
        LoginUser loginUser;
        try {
            loginUser = SecurityUtils.getLoginUser();
        } catch (Exception e) {
            throw new ServiceException("\u8bf7\u5148\u767b\u5f55\u518d\u63a8\u6d41");
        }
        if (loginUser == null || loginUser.getUser() == null) {
            throw new ServiceException("\u8bf7\u5148\u767b\u5f55\u518d\u63a8\u6d41");
        }
        SysUser user = loginUser.getUser();
        String userType = user.getUserType();
        if ("3".equals(userType)) {
            throw new ServiceException("\u5b66\u751f\u8d26\u53f7\u4e0d\u5141\u8bb8\u63a8\u6d41");
        }
        if (SecurityUtils.isAdmin(user.getUserId())) {
            return;
        }
        if (userType == null || userType.isEmpty() || "00".equals(userType)
                || "0".equals(userType) || "1".equals(userType) || "2".equals(userType) || "4".equals(userType)) {
            return;
        }
        throw new ServiceException("\u5f53\u524d\u8d26\u53f7\u65e0\u6743\u63a8\u6d41");
    }
}
