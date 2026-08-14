<template>
  <div class="live-stream-detail">
    <!-- 数据加载状态 -->
    <div v-if="loading" class="loading-container">
      <div class="loading-spinner">
        <el-icon class="loading-icon"><Loading /></el-icon>
        <div class="loading-message">正在加载直播数据...</div>
      </div>
    </div>

    <!-- 错误状态 -->
    <div v-else-if="error" class="error-container">
      <div class="error-content">
        <div class="error-icon">❌</div>
        <div class="error-message">{{ error }}</div>
        <el-button type="primary" @click="fetchLiveRoomDetail" class="retry-btn">
          重新加载
        </el-button>
        <el-button @click="router.push('/briefing-web')" class="back-btn">
          返回直播列表
        </el-button>
      </div>
    </div>

    <!-- 主要内容 -->
    <div v-else class="main-container">
      <!-- 左侧直播安排侧边栏 -->
      <div class="left-sidebar">
        <div class="schedule-section">
          <div class="schedule-header">
            <!-- <h3>直播安排</h3> -->
            <div class="institution-info">
              <img :src="streamData.logo" :alt="streamData.institution" class="institution-logo">
              <span class="institution-name">{{ streamData.institution }}</span>
              <!-- 管理按钮 -->
              <button
                v-if="isMyLivestream()"
                class="manage-livestream-btn compact"
                @click="goToLivestreamManage"
              >
                管理直播
              </button>
            </div>
          </div>

          <!-- 正在直播 -->
          <div v-if="groupedSessions.live?.length > 0" class="schedule-group">
            <div class="group-header">
              <h4>🔴 正在直播</h4>
              <span class="group-count">({{ groupedSessions.live.length }})</span>
            </div>
            <div class="schedule-cards">
              <div
                v-for="session in groupedSessions.live"
                :key="session.sessionId"
                class="schedule-card"
                :class="{
                  'current': session.sessionId === currentSession?.sessionId
                }"
                @click="switchToSession(session)"
              >
                <div class="card-thumbnail">
                  <img :src="session.coverImage || streamData.image" :alt="session.title">
                  <div class="status-badge live-badge">{{ getStatusText(session.status) }}</div>
                </div>
                <div class="card-content">
                  <h4 class="session-title">{{ session.title }}</h4>
                  <div class="session-meta">
                    <div class="session-time">
                      <el-icon><Clock /></el-icon>
                      <span>{{ session.time }}</span>
                    </div>
                    <div class="session-viewers" v-if="session.viewers && session.viewers !== '0'">
                      <el-icon><View /></el-icon>
                      <span>{{ session.viewers }}人观看</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 即将开始 -->
          <div v-if="groupedSessions.upcoming?.length > 0" class="schedule-group">
            <div class="group-header">
              <h4>🟡 即将开始</h4>
              <span class="group-count">({{ groupedSessions.upcoming.length }})</span>
            </div>
            <div class="schedule-cards">
              <div
                v-for="session in groupedSessions.upcoming"
                :key="session.sessionId"
                class="schedule-card"
                :class="{
                  'current': session.sessionId === currentSession?.sessionId
                }"
                @click="switchToSession(session)"
              >
                <div class="card-thumbnail">
                  <img :src="session.coverImage || streamData.image" :alt="session.title">
                  <div class="status-badge upcoming-badge">{{ getStatusText(session.status) }}</div>
                </div>
                <div class="card-content">
                  <h4 class="session-title">{{ session.title }}</h4>
                  <div class="session-meta">
                    <div class="session-time">
                      <el-icon><Clock /></el-icon>
                      <span>{{ session.time }}</span>
                    </div>
                    <div class="session-viewers" v-if="session.viewers && session.viewers !== '0'">
                      <el-icon><View /></el-icon>
                      <span>{{ session.viewers }}人观看</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 精彩回放 -->
          <div v-if="groupedSessions.replay?.length > 0" class="schedule-group">
            <div class="group-header">
              <h4>🟢 精彩回放</h4>
              <span class="group-count">({{ groupedSessions.replay.length }})</span>
            </div>
            <div class="schedule-cards">
              <div
                v-for="session in groupedSessions.replay"
                :key="session.sessionId"
                class="schedule-card"
                :class="{
                  'current': session.sessionId === currentSession?.sessionId
                }"
                @click="switchToSession(session)"
              >
                <div class="card-thumbnail">
                  <img :src="session.coverImage || streamData.image" :alt="session.title">
                  <div class="status-badge replay-badge">{{ getStatusText(session.status) }}</div>
                </div>
                <div class="card-content">
                  <h4 class="session-title">{{ session.title }}</h4>
                  <div class="session-meta">
                    <div class="session-time">
                      <el-icon><Clock /></el-icon>
                      <span>{{ session.time }}</span>
                    </div>
                    <div class="session-viewers" v-if="session.viewers && session.viewers !== '0'">
                      <el-icon><View /></el-icon>
                      <span>{{ session.viewers }}播放</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- 右侧主要内容区 -->
      <div class="right-section">
        <!-- 直播信息区域 -->
        <div class="stream-info">
          <h1 class="stream-title">{{ streamData.title }}</h1>
          <div class="stream-meta">
            <span class="stream-time">开播时间: {{ streamData.startTime }}</span>
          </div>

          <div v-if="canPublish" class="publish-control">
            <div class="publish-status">
              <span :class="publishing ? 'on' : 'off'">{{ publishing ? '推流中' : '未推流' }}</span>
              <span v-if="streamKey" class="stream-key">密钥 {{ streamKey }}</span>
            </div>
            <div class="publish-actions">
              <el-button
                type="primary"
                size="small"
                :loading="publishBusy && publishAction === 'camera'"
                :disabled="publishBusy || publishing"
                @click="handleStartPublish('camera')"
              >摄像头推流</el-button>
              <el-button
                type="primary"
                size="small"
                plain
                :loading="publishBusy && publishAction === 'screen'"
                :disabled="publishBusy || publishing"
                @click="handleStartPublish('screen')"
              >共享屏幕</el-button>
              <el-button
                type="danger"
                size="small"
                :loading="publishBusy && publishAction === 'stop'"
                :disabled="publishBusy || !publishing"
                @click="handleStopPublish"
              >停止推流</el-button>
            </div>
            <div v-if="streamKey" class="obs-hint">
              OBS 推流：服务器 <code>{{ rtmpServer || 'rtmp://服务器IP:1935/live' }}</code>
              密钥 <code>{{ streamKey }}</code>
              （从你的电脑推到流媒体，不是服务器替你推）
            </div>
            <video
              v-show="localPreviewActive"
              ref="localPreview"
              class="local-preview"
              autoplay
              muted
              playsinline
            ></video>
          </div>

          <!-- 直播介绍 -->
          <div class="stream-description">
            <div class="description-content">
              <p>{{ streamData.description || streamData.institution + '为您提供精彩的招生宣讲直播内容，包括专业介绍、招生政策解读、答疑解惑等环节。' }}</p>
            </div>
          </div>
        </div>

        <!-- 播放器区域 -->
        <div class="player-container" :class="{ 'fullscreen': isFullscreen }">
          <div class="video-player">
            <div class="video-header">
              <div class="live-indicator">{{ publishing ? '🔴 推流中' : (streamData.status === '直播中' ? '🔴 直播中' : '⚪ 未开播') }}</div>
              <div class="viewer-count">👥 {{ streamData.viewers }}人观看</div>
              <button class="like-btn" @click="likeStream">👍 {{ streamData.likes || 0 }}</button>
              <button class="fullscreen-btn" @click="toggleFullscreen">
                <el-icon>
                  <FullScreen v-if="!isFullscreen" />
                  <Aim v-else />
                </el-icon>
              </button>
            </div>
            <!-- 实际播放器组件 -->
            <div class="video-player-container">
              <video
                ref="videoPlayer"
                class="live-video-player"
                controls
                autoplay
                muted
                playsinline
                @error="handleVideoError"
                @loadstart="handleVideoLoadStart"
                @canplay="handleVideoCanPlay"
                @waiting="handleVideoWaiting"
                @playing="handleVideoPlaying"
              >
                您的浏览器不支持视频播放
              </video>
              <div v-if="isVideoLoading" class="video-loading-overlay">
                <div class="loading-spinner">
                  <el-icon class="loading-icon"><Loading /></el-icon>
                  <div class="loading-text">正在加载直播流...</div>
                </div>
              </div>
              <div v-if="videoError" class="video-error-overlay">
                <div class="error-content">
                  <div class="error-icon">❌</div>
                  <div class="error-message">{{ videoError }}</div>
                  <button class="retry-btn" @click="retryPlayback">重新连接</button>
                </div>
              </div>
            </div>
          </div>
          <!-- 弹幕发布区域 -->
          <div class="danmaku-input-section">
            <div class="danmaku-input-wrapper">
              <input
                v-model="danmakuText"
                @keyup.enter="sendDanmaku"
                placeholder="发个友善的弹幕见证当下~"
                class="danmaku-input"
                maxlength="50"
              />
              <button
                @click="sendDanmaku"
                :disabled="!danmakuText.trim()"
                class="danmaku-send-btn"
              >
                发送
              </button>
            </div>
          </div>
        </div>

        <!-- 标签区域 -->
<!--        <div class="tags-section">-->
<!--          <h3>相关标签</h3>-->
<!--          <div class="tags-container">-->
<!--            <span-->
<!--              v-for="tag in streamData.tags"-->
<!--              :key="tag"-->
<!--              class="tag"-->
<!--              @click="searchByTag(tag)"-->
<!--            >-->
<!--              {{ tag }}-->
<!--            </span>-->
<!--          </div>-->
<!--        </div>-->

        <!-- 弹幕展示区域 -->
        <div class="danmaku-section">
          <div class="danmaku-header">
            <h3>弹幕互动</h3>
            <span class="danmaku-count">共 {{ danmakuList.length }} 条弹幕</span>
          </div>
          <div class="danmaku-container" ref="danmakuContainer">
            <div class="danmaku-list">
              <div
                v-for="danmaku in danmakuList"
                :key="danmaku.id"
                class="danmaku-item"
              >
                <div class="danmaku-avatar">
                  <img :src="danmaku.avatar" :alt="danmaku.username" />
                </div>
                <div class="danmaku-content">
                  <div class="danmaku-user">{{ danmaku.username }}</div>
                  <div class="danmaku-text">{{ danmaku.content }}</div>
                  <div class="danmaku-time">{{ formatTime(danmaku.timestamp) }}</div>
                </div>
              </div>
              <div v-if="danmakuList.length === 0" class="no-danmaku">
                还没有弹幕，快来发第一条弹幕吧！
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- 右侧边栏 -->
<!--      <div class="right-section">-->
<!--        &lt;!&ndash; 主播信息 &ndash;&gt;-->
<!--        <div class="host-info-card">-->
<!--          <div class="host-avatar">-->
<!--            <img :src="streamData.hostAvatar || '/default-avatar.png'" :alt="streamData.hostName">-->
<!--          </div>-->
<!--          <div class="host-details">-->
<!--            <h4 class="host-name">{{ streamData.hostName || streamData.institution }}</h4>-->
<!--            <p class="host-description">{{ streamData.hostDescription || '官方直播间' }}</p>-->
<!--            <div class="host-stats">-->
<!--              <span>粉丝: {{ streamData.followers || '8.6万' }}</span>-->
<!--            </div>-->
<!--          </div>-->
<!--          <button class="follow-btn" :class="{ following: isFollowing }" @click="toggleFollow">-->
<!--            {{ isFollowing ? '已关注' : '关注' }}-->
<!--          </button>-->
<!--        </div>-->

<!--        &lt;!&ndash; 相关推荐 &ndash;&gt;-->
<!--        <div class="related-streams">-->
<!--          <h3>相关推荐</h3>-->
<!--          <div class="related-list">-->
<!--            <RecommendedStreamCard-->
<!--              v-for="stream in relatedStreams"-->
<!--              :key="stream.id"-->
<!--              :stream="stream"-->
<!--              @click="handleRelatedStreamClick"-->
<!--            />-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, watch, nextTick } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { FullScreen, Aim, Clock, View, Loading } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'
import RecommendedStreamCard from './RecommendedStreamCard.vue'
import useUserStore from '@/store/modules/user'
import { getToken } from '@/utils/auth'
import { getLiveRoomDetail } from '@/api/public/live'
import { getUniversityLiveRooms } from '@/api/university/liveRooms'
import { getLivePublishStatus, startLivePublish, stopLivePublish } from '@/api/system/livePublish'
import { buildWhipUrl, startWhipPublish, stopWhipPublish } from '@/utils/whipPublish'
import Hls from 'hls.js'
import flvjs from 'flv.js'

const route = useRoute()
const router = useRouter()
const mockUserStore = useUserStore()

const publishing = ref(false)
const publishBusy = ref(false)
const publishAction = ref('')
const streamKey = ref('')
const rtmpServer = ref('')
const localPreview = ref(null)
const localPreviewActive = ref(false)
let publishTimer = null
let whipSession = null

// 直播间 WebSocket（聊天/点赞/状态推送）
let liveSocket = null
let wsReconnectTimer = null
let wsClosedManually = false
let wsReconnectDelay = 1000
let wsReconnectAttempts = 0

const canPublish = computed(() => {
  if (!getToken() && !mockUserStore.token) return false
  if (mockUserStore.identity === 'ordinary' || mockUserStore.userType === '3') return false
  return true
})

// 加载状态
const loading = ref(true)
const error = ref(null)

// 从路由参数获取直播间ID
const roomId = computed(() => {
  const id = route.params.id
  // 如果是 "institutionId_sessionId" 格式，取sessionId作为roomId
  if (typeof id === 'string' && id.includes('_')) {
    const parts = id.split('_')
    return parseInt(parts[1]) || parseInt(parts[0])
  }
  return parseInt(id)
})

// 状态管理
const isFollowing = ref(false)
const isFullscreen = ref(false)

// 弹幕相关数据
const danmakuText = ref('')
const danmakuList = ref([])
const danmakuContainer = ref(null)

// 直播数据（将通过API动态加载）
const streamData = ref(null)

// 当前直播的场次信息
const currentSession = ref(null)

// 院校的所有直播间列表
const universityLiveRooms = ref([])

// 状态映射函数：将后端状态映射为前端状态
const mapStatusFromBackend = (status) => {
  // 后端状态：0-即将开始, 1-直播中, 2-已结束
  if (status === 1) return 'live'
  if (status === 0) return 'upcoming'
  if (status === 2) return 'ended'
  return 'upcoming'
}

// 状态映射为中文显示
const getStatusText = (status) => {
  if (status === 'live') return '直播中'
  if (status === 'upcoming') return '即将开始'
  if (status === 'ended') return '已结束'
  return '即将开始'
}

// 视频播放相关状态
const videoPlayer = ref(null)
const isVideoPlaying = ref(false)
const videoError = ref(null)
const isVideoLoading = ref(false)
const hls = ref(null)
const flvPlayer = ref(null)

const currentStreamUrl = ref('')

// 获取直播间详情数据
const fetchLiveRoomDetail = async () => {
  if (!roomId.value) {
    error.value = '无效的直播间ID'
    loading.value = false
    // console.log("找不到直播ID"+roomId.value)
    return
  }

  // 切换/重载房间时先断开旧连接
  closeLiveSocket()

  try {
    loading.value = true
    error.value = null

    // console.log("准备调用API，roomId:", roomId.value);

    const response = await getLiveRoomDetail(roomId.value)

    // console.log('API调用成功，响应:', response)

    // 简化数据处理逻辑
    const data = response.data || response
    // console.log('提取的业务数据:', data)

    if (!data || data.id === undefined) {
      throw new Error('响应数据格式不正确或缺少必要字段')
    }

    // 将后端数据映射到前端期望的格式
    streamData.value = {
      id: data.id,
      institution: data.universityName || '未知院校',
      title: data.title || '暂无标题',
      logo: data.universityLogo || 'https://static-data.gaokao.cn/upload/logo/default.jpg',
      image: data.coverUrl || 'https://static-data.gaokao.cn/upload/logo/default.jpg',
      startTime: data.startTime || '未知时间',
      viewers: data.viewCount || 0,
      likes: data.likeCount || 0,
      status: data.status === 1 ? '直播中' : data.status === 0 ? '即将开始' : '已结束',
      statusCode: mapStatusFromBackend(data.status), // 添加状态码用于分组
      description: data.description || '暂无描述',
      hlsUrl: data.hlsUrl || '',
      flvUrl: data.flvUrl || '',
      universityId: data.universityId,
      userId: data.userId
    }
    streamKey.value = data.streamKey || ''

    // 设置当前场次信息
    currentSession.value = {
      sessionId: data.id,
      title: data.title || '暂无标题',
      time: data.startTime || '未知时间',
      status: mapStatusFromBackend(data.status), // 使用状态码
      viewers: data.viewCount || 0,
      duration: '',
      url: data.flvUrl || data.hlsUrl || '',
      coverImage: data.coverUrl || 'https://static-data.gaokao.cn/upload/logo/default.jpg',
      universityId: data.universityId,
      universityName: data.universityName
    }

    currentStreamUrl.value = toPlayableUrl(data.flvUrl || data.hlsUrl || '')
    nextTick(() => initLivePlayer())

    console.log('成功获取直播间详情:', streamData.value.title)

    // 直播中才建立 WebSocket 连接（聊天/点赞/状态推送）
    if (data.status === 1) {
      connectLiveSocket()
    } else {
      closeLiveSocket()
    }

  } catch (err) {
    console.error('获取直播间详情失败:', err)
    console.log('错误信息:', err)
    error.value = '加载直播间详情失败，请稍后重试'
    streamData.value = null
    currentSession.value = null
  } finally {
    loading.value = false
  }
}

// 当前登录用户身份（弹幕/点赞用）
const getDanmakuUsername = () => {
  if (mockUserStore.nickName) return mockUserStore.nickName
  if (mockUserStore.name) return mockUserStore.name
  if (mockUserStore.username) return mockUserStore.username
  return '游客' + Math.floor(Math.random() * 10000)
}

const getDanmakuAvatar = () => {
  if (mockUserStore.avatar) return mockUserStore.avatar
  return 'https://api.dicebear.com/7.x/avataaars/svg?seed=' + Math.random()
}

const closeLiveSocket = () => {
  wsClosedManually = true
  if (wsReconnectTimer) {
    clearTimeout(wsReconnectTimer)
    wsReconnectTimer = null
  }
  if (liveSocket) {
    liveSocket.close()
    liveSocket = null
  }
}

const scheduleReconnect = () => {
  if (wsReconnectTimer) return
  if (wsReconnectAttempts >= 5) return
  wsReconnectAttempts += 1
  wsReconnectTimer = setTimeout(() => {
    wsReconnectTimer = null
    connectLiveSocket()
  }, wsReconnectDelay)
  wsReconnectDelay = Math.min(wsReconnectDelay * 2, 15000)
}

const scrollDanmakuToBottom = () => {
  nextTick(() => {
    if (danmakuContainer.value) {
      const listEl = danmakuContainer.value.querySelector('.danmaku-list')
      if (listEl) listEl.scrollTop = listEl.scrollHeight
    }
  })
}

const handleStatusMessage = (msg) => {
  if (msg.status === 2) {
    ElMessage.info('直播已结束')
    if (streamData.value) {
      streamData.value.status = '已结束'
      streamData.value.statusCode = 'ended'
    }
    destroyLivePlayer()
    closeLiveSocket()
  } else if (msg.status === 1) {
    if (streamData.value) {
      streamData.value.status = '直播中'
      streamData.value.statusCode = 'live'
    }
  }
}

const handleWsMessage = (raw) => {
  let msg
  try {
    msg = JSON.parse(raw)
  } catch (e) {
    return // 忽略纯文本回执（如「连接直播间成功」）
  }

  switch (msg.type) {
    case 'history':
      danmakuList.value = (msg.messages || []).map(m => ({
        ...m,
        id: m.id || (Date.now() + Math.random())
      }))
      if (streamData.value && msg.likeCount != null) streamData.value.likes = msg.likeCount
      scrollDanmakuToBottom()
      break
    case 'chat':
      danmakuList.value.push({
        ...msg,
        id: msg.id || (Date.now() + Math.random())
      })
      scrollDanmakuToBottom()
      break
    case 'like':
      if (streamData.value && msg.likeCount != null) streamData.value.likes = msg.likeCount
      break
    case 'status':
      handleStatusMessage(msg)
      break
  }
}

const connectLiveSocket = () => {
  if (!roomId.value) return
  if (liveSocket && (liveSocket.readyState === WebSocket.OPEN || liveSocket.readyState === WebSocket.CONNECTING)) return

  const proto = location.protocol === 'https:' ? 'wss://' : 'ws://'
  const url = `${proto}${location.host}/websocket/live/${roomId.value}`
  wsClosedManually = false
  liveSocket = new WebSocket(url)

  liveSocket.onopen = () => {
    wsReconnectDelay = 1000
    wsReconnectAttempts = 0
  }

  liveSocket.onmessage = (event) => {
    handleWsMessage(event.data)
  }

  liveSocket.onerror = () => {
    // 错误统一由 onclose 处理重连
  }

  liveSocket.onclose = () => {
    liveSocket = null
    if (wsClosedManually) return
    // 房间已结束则不重连
    if (streamData.value?.statusCode === 'ended') return
    scheduleReconnect()
  }
}

// 获取该院校的所有直播间列表
const fetchUniversityLiveRooms = async () => {
  if (!streamData.value?.universityId) {
    console.log('无法获取院校ID，跳过获取直播间列表')
    return
  }

  try {
    console.log('正在获取院校直播间列表，院校ID:', streamData.value.universityId)
    const res = await getUniversityLiveRooms(streamData.value.universityId)
    console.log('获取院校直播间列表成功:', res)

    if (res.code === 200 && res.rows) {
      // 映射后端数据到前端格式
      universityLiveRooms.value = res.rows.map(room => ({
        sessionId: room.id || room.liveRoomId,
        title: room.title,
        time: room.startTime,
        status: mapStatusFromBackend(room.status),
        viewers: room.viewerCount || 0,
        duration: '',
        url: room.hlsUrl || room.flvUrl || '',
        universityId: room.universityId,
        universityName: room.universityName,
        coverImage: room.coverUrl || 'https://static-data.gaokao.cn/upload/logo/default.jpg'
      }))

      console.log('院校直播间列表映射完成，共', universityLiveRooms.value.length, '个直播间')
    } else {
      universityLiveRooms.value = []
      console.log('未获取到院校直播间数据')
    }
  } catch (err) {
    console.error('获取院校直播间列表失败:', err)
    universityLiveRooms.value = []
  }
}

// 简化版本的场次数据（使用院校的所有直播间列表）
const institutionSessions = computed(() => {
  // 如果有API返回的院校直播间列表，使用API数据
  if (universityLiveRooms.value.length > 0) {
    return universityLiveRooms.value
  }

  // 否则，如果没有API数据，至少显示当前直播间
  if (!currentSession.value) return []

  return [currentSession.value]
})

// 按状态分组的直播场次
const groupedSessions = computed(() => {
  if (!institutionSessions.value.length) return {}

  const groups = {
    live: [],
    upcoming: [],
    replay: [] // replay 对应已结束的直播
  }

  institutionSessions.value.forEach(session => {
    if (session.status === 'live') {
      groups.live.push(session)
    } else if (session.status === 'upcoming') {
      groups.upcoming.push(session)
    } else if (session.status === 'ended') {
      groups.replay.push(session)
    }
  })

  return groups
})

// 相关推荐数据（暂时简化，因为API返回单个直播间详情）
const relatedStreams = computed(() => {
  // 这里可以后续调用获取同院校其他直播间的接口
  // 目前返回空数组，或者可以从当前直播间的院校信息推断
  return []
})

// 检查当前用户是否可以管理该直播间
const isMyLivestream = () => {
  if (!streamData.value) return false

  // 调试信息
  // console.log('=== 管理权限调试信息 ===')
  // console.log('当前直播机构:', streamData.value.institution)
  // console.log('用户登录状态:', !!mockUserStore.token)
  // console.log('用户身份:', mockUserStore.identity)
  // console.log('高校ID:', mockUserStore.universityId)
  // console.log('直播间高校ID:', streamData.value.universityId)
  // console.log('直播间用户ID:', streamData.value.userId)

  // 检查用户是否已登录且是高校相关用户
  const isLoggedIn = !!mockUserStore.token
  const isUniversityRelated = mockUserStore.identity === 'university' || mockUserStore.identity === 'college'

  if (!isLoggedIn || !isUniversityRelated) {
    // console.log('❌ 用户未登录或不是高校相关用户')
    return false
  }

  // 如果是高校用户，检查高校ID或用户ID是否匹配
  if (mockUserStore.identity === 'university') {
    // 通过高校ID匹配
    if (streamData.value.universityId && mockUserStore.universityId) {
      const isMatch = streamData.value.universityId === mockUserStore.universityId
      // console.log('高校ID匹配结果:', streamData.value.universityId, '===', mockUserStore.universityId, '?', isMatch)
      if (isMatch) {
        // console.log('✅ 高校用户可以管理该直播间')
        return true
      }
    }

    // 通过用户ID匹配（创建者）
    if (streamData.value.userId && mockUserStore.id) {
      const isMatch = streamData.value.userId === mockUserStore.id
      // console.log('用户ID匹配结果:', streamData.value.userId, '===', mockUserStore.id, '?', isMatch)
      if (isMatch) {
        // console.log('✅ 创建者可以管理该直播间')
        return true
      }
    }
  }

  // 如果是学院用户，也可以通过用户ID匹配
  if (streamData.value.userId && mockUserStore.id) {
    const isMatch = streamData.value.userId === mockUserStore.id
    // console.log('用户ID匹配结果:', streamData.value.userId, '===', mockUserStore.id, '?', isMatch)
    if (isMatch) {
      // console.log('✅ 创建者可以管理该直播间')
      return true
    }
  }

  // console.log('❌ 权限检查失败，无法管理该直播间')
  return false
}

// 跳转到直播管理页面
const goToLivestreamManage = () => {
  router.push({
    name: 'UniversityProfile',
    query: { activeMenu: 'livestream' }
  }).catch(err => {
    console.error('跳转失败:', err)
  })
}

// 方法
const joinStream = () => {
  console.log('加入直播:', streamData.value.title)
  // 这里可以添加打开播放器的逻辑
}

// 全屏切换函数
const toggleFullscreen = () => {
  isFullscreen.value = !isFullscreen.value

  if (isFullscreen.value) {
    // 进入全屏
    const playerContainer = document.querySelector('.player-container')
    if (playerContainer.requestFullscreen) {
      playerContainer.requestFullscreen()
    } else if (playerContainer.webkitRequestFullscreen) { /* Safari */
      playerContainer.webkitRequestFullscreen()
    } else if (playerContainer.msRequestFullscreen) { /* IE11 */
      playerContainer.msRequestFullscreen()
    }
  } else {
    // 退出全屏
    if (document.exitFullscreen) {
      document.exitFullscreen()
    } else if (document.webkitExitFullscreen) { /* Safari */
      document.webkitExitFullscreen()
    } else if (document.msExitFullscreen) { /* IE11 */
      document.msExitFullscreen()
    }
  }
}

const likeStream = () => {
  if (!liveSocket || liveSocket.readyState !== WebSocket.OPEN) {
    ElMessage.warning('连接已断开，请稍后重试')
    return
  }
  liveSocket.send(JSON.stringify({
    type: 'like',
    username: getDanmakuUsername(),
    userId: mockUserStore.id || ''
  }))
}

const shareStream = () => {
  console.log('分享直播:', streamData.value.title)
  // 可以添加复制链接等分享逻辑
}

const bookmarkStream = () => {
  console.log('收藏直播:', streamData.value.title)
}

const toggleFollow = () => {
  isFollowing.value = !isFollowing.value
  console.log(isFollowing.value ? '已关注' : '取消关注')
}

// 状态样式方法
const getStatusClass = (status) => {
  if (status === '直播中') return 'status-live'
  if (status === '即将开始' || status === '预约中') return 'status-upcoming'
  if (status === '回放') return 'status-replay'
  return 'status-live'
}

const switchStream = (stream) => {
  console.log('切换到直播:', stream.title)
  // 可以添加路由跳转或更新数据的逻辑
}

// 切换到指定场次
const switchToSession = (session) => {
  console.log('切换到场次:', session.title)
  // 更新当前场次
  currentSession.value = session

  // 跳转到场次详情页
  router.push({
    name: 'LiveStreamDetail',
    params: {
      id: session.sessionId
    }
  })
}

const searchByTag = (tag) => {
  console.log('按标签搜索:', tag)
  // 可以添加搜索逻辑
}

// 处理相关直播卡片点击事件
const goToRelatedStream = (relatedStream) => {
  console.log('点击相关直播:', relatedStream.title)
  // 跳转到具体的场次详情页
  router.push({
    name: 'LiveStreamDetail',
    params: {
      id: relatedStream.id // 使用 institutionId_sessionId 格式
    }
  })
}

// 处理相关推荐直播卡片点击事件
const handleRelatedStreamClick = (stream) => {
  // console.log('点击相关推荐直播:', stream.title)
  // 跳转到对应直播详情页
  router.push({
    name: 'LiveStreamDetail',
    params: {
      id: stream.id
    }
  })
}

// 弹幕发送方法
const sendDanmaku = () => {
  const text = danmakuText.value.trim()
  if (!text) return

  if (!liveSocket || liveSocket.readyState !== WebSocket.OPEN) {
    ElMessage.warning('连接已断开，请稍后重试')
    return
  }

  liveSocket.send(JSON.stringify({
    type: 'chat',
    content: text,
    username: getDanmakuUsername(),
    userId: mockUserStore.id || '',
    avatar: getDanmakuAvatar()
  }))
  danmakuText.value = ''
}

// 格式化时间
const formatTime = (timestamp) => {
  const now = new Date()
  const time = new Date(timestamp)
  const diff = now - time

  if (diff < 60000) { // 1分钟内
    return '刚刚'
  } else if (diff < 3600000) { // 1小时内
    return `${Math.floor(diff / 60000)}分钟前`
  } else if (diff < 86400000) { // 24小时内
    return `${Math.floor(diff / 3600000)}小时前`
  } else {
    return time.toLocaleDateString() + ' ' + time.toLocaleTimeString().slice(0, 5)
  }
}

// 格式化数字显示
const formatNumber = (num) => {
  if (!num) return '0'

  // 如果是字符串形式的数字（如 '5.2万'），直接返回
  if (typeof num === 'string') {
    if (num.includes('万')) {
      return num
    } else if (num === '0') {
      return '暂无观看'
    }
  }

  const number = parseInt(num)

  if (number >= 10000) {
    return (number / 10000).toFixed(1) + '万'
  } else if (number >= 1000) {
    return (number / 1000).toFixed(1) + 'k'
  } else if (number === 0) {
    return '暂无观看'
  } else {
    return number.toString()
  }
}

// 加载数据的函数
const loadStreamData = () => {
  const institutionData = allStreamsData.value.find(stream => stream.id === institutionId.value)
  if (institutionData) {
    let targetSession = null

    if (isSessionDetail.value && sessionId.value) {
      // 场次详情页：找到指定的场次
      targetSession = institutionData.liveSessions && institutionData.liveSessions.length > 0
        ? institutionData.liveSessions.find(session => session.sessionId === sessionId.value)
        : null
    } else {
      // 高校详情页：找到第一个场次
      targetSession = institutionData.liveSessions && institutionData.liveSessions.length > 0
        ? institutionData.liveSessions[0]
        : null
    }

    if (targetSession) {
      currentSession.value = targetSession
    }

    // 扩展数据以包含详情页需要的额外字段
    streamData.value = {
      ...institutionData,
      title: targetSession ? targetSession.title : institutionData.institution + '直播间',
      startTime: targetSession ? targetSession.time : '2025-06-25 20:15',
      viewers: targetSession ? targetSession.viewers : '1.2万',
      likes: targetSession ? targetSession.viewers : '10万',
      tags: ['招生政策', '专业介绍', '答疑解惑', institutionData.institution, '高考'],
      hostName: institutionData.institution + '招生办',
      hostDescription: '官方直播间',
      hostAvatar: institutionData.logo || '/default-avatar.png',
      followers: '8.6万'
    }

    const pageTitle = isSessionDetail.value
      ? `${institutionData.institution} - ${targetSession?.title || '直播间'}`
      : institutionData.institution + '直播间'

    // console.log('已加载直播数据:', pageTitle)
    // console.log('当前场次:', targetSession ? targetSession.title : '无场次')
  } else {
    // console.error('未找到对应的直播数据，ID:', institutionId.value)
    // 可以跳转到404页面或返回列表页
    router.push('/briefing-web')
  }
}

// 监听路由参数变化
watch(roomId, (newRoomId) => {
  if (newRoomId) {
    // console.log('路由参数变化，重新加载数据:', newRoomId)
    fetchLiveRoomDetail()
  }
}, { immediate: true })

// 监听streamData变化，获取院校直播间列表
watch(streamData, (newStreamData) => {
  if (newStreamData && newStreamData.universityId) {
    fetchUniversityLiveRooms()
  }
})

// 监听全屏状态变化
const handleFullscreenChange = () => {
  const isElementFullscreen = document.fullscreenElement ||
                             document.webkitFullscreenElement ||
                             document.msFullscreenElement

  if (!isElementFullscreen && isFullscreen.value) {
    // 用户通过ESC键或其他方式退出了全屏
    isFullscreen.value = false
  }
}

onMounted(() => {
  document.addEventListener('fullscreenchange', handleFullscreenChange)
  document.addEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.addEventListener('msfullscreenchange', handleFullscreenChange)
  refreshPublishStatus()
  publishTimer = setInterval(() => {
    if (!publishBusy.value) refreshPublishStatus()
  }, 5000)
})

const applyPublishStatus = (data, attachPlayer = false) => {
  if (!data) return
  publishing.value = !!data.publishing
  if (data.streamKey) streamKey.value = data.streamKey
  if (data.rtmpServer) rtmpServer.value = data.rtmpServer
  if (data.flvUrl || data.hlsUrl) {
    currentStreamUrl.value = toPlayableUrl(data.flvUrl || data.hlsUrl)
  }
  if (attachPlayer) {
    nextTick(() => initLivePlayer())
  }
}

const refreshPublishStatus = async () => {
  if (!getToken() || !roomId.value) return
  try {
    const res = await getLivePublishStatus(roomId.value)
    applyPublishStatus(res.data || {})
  } catch (e) {
    // 未登录或无权时忽略
  }
}

const handleStartPublish = async (kind = 'camera') => {
  if (!roomId.value) return
  publishBusy.value = true
  publishAction.value = kind
  try {
    if (kind === 'server-test') {
      const res = await startLivePublish(roomId.value, 'server-test')
      applyPublishStatus(res.data || {}, false)
      ElMessage.success('服务器测试流已开始')
      setTimeout(() => {
        applyPublishStatus(res.data || {}, true)
      }, 2000)
      return
    }
    const statusRes = await getLivePublishStatus(roomId.value)
    const key = (statusRes.data || {}).streamKey
    if (!key) {
      ElMessage.error('直播间没有推流密钥')
      return
    }
    let mediaStream
    if (kind === 'screen') {
      try {
        mediaStream = await navigator.mediaDevices.getDisplayMedia({ video: true, audio: true })
      } catch (e) {
        mediaStream = await navigator.mediaDevices.getDisplayMedia({ video: true })
      }
    } else {
      mediaStream = await navigator.mediaDevices.getUserMedia({
        video: { facingMode: 'user' },
        audio: true
      })
    }
    whipSession = await startWhipPublish(buildWhipUrl(key), mediaStream)
    localPreviewActive.value = true
    await nextTick()
    if (localPreview.value) {
      localPreview.value.srcObject = mediaStream
    }
    const res = await startLivePublish(roomId.value, 'browser')
    applyPublishStatus(res.data || {}, false)
    publishing.value = true
    ElMessage.success('已从本机开始推流')
    setTimeout(() => {
      initLivePlayer()
    }, 2000)
  } catch (e) {
    stopWhipPublish(whipSession)
    whipSession = null
    localPreviewActive.value = false
    if (e && e.name === 'NotAllowedError') {
      ElMessage.error('请允许浏览器使用摄像头、麦克风或屏幕')
    } else if (e && e.message) {
      ElMessage.error(e.message)
    }
  } finally {
    publishBusy.value = false
    publishAction.value = ''
  }
}

const handleStopPublish = async () => {
  if (!roomId.value) return
  publishBusy.value = true
  publishAction.value = 'stop'
  try {
    stopWhipPublish(whipSession)
    whipSession = null
    localPreviewActive.value = false
    if (localPreview.value) {
      localPreview.value.srcObject = null
    }
    const res = await stopLivePublish(roomId.value)
    applyPublishStatus(res.data || {}, false)
    destroyLivePlayer()
    ElMessage.success('已停止推流')
  } catch (e) {
    // 错误提示由 request 拦截器展示
  } finally {
    publishBusy.value = false
    publishAction.value = ''
  }
}

const toPlayableUrl = (url) => {
  if (!url) return ''
  try {
    const parsed = new URL(url, window.location.origin)
    if (parsed.pathname.startsWith('/live/')) {
      return parsed.pathname + parsed.search
    }
  } catch (e) {
    // keep original
  }
  return url
}

const destroyLivePlayer = () => {
  if (hls.value) {
    hls.value.destroy()
    hls.value = null
  }
  if (flvPlayer.value) {
    try {
      flvPlayer.value.pause()
      flvPlayer.value.unload()
      flvPlayer.value.detachMediaElement()
      flvPlayer.value.destroy()
    } catch (e) {
      console.warn('销毁 FLV 播放器失败:', e)
    }
    flvPlayer.value = null
  }
  if (videoPlayer.value) {
    videoPlayer.value.removeAttribute('src')
    videoPlayer.value.load()
  }
}

const initLivePlayer = () => {
  if (!videoPlayer.value || !currentStreamUrl.value) {
    return
  }
  destroyLivePlayer()
  videoError.value = null
  isVideoLoading.value = true
  const url = currentStreamUrl.value

  if (url.includes('.flv') && flvjs.isSupported()) {
    flvPlayer.value = flvjs.createPlayer(
      { type: 'flv', url, isLive: true, hasAudio: true, hasVideo: true },
      { enableStashBuffer: false, stashInitialSize: 128 }
    )
    flvPlayer.value.attachMediaElement(videoPlayer.value)
    flvPlayer.value.load()
    flvPlayer.value.play().catch(err => {
      console.error('FLV 自动播放失败:', err)
      videoError.value = '自动播放被阻止，请手动点击播放'
    })
    return
  }

  initHlsPlayer()
}

const initHlsPlayer = () => {
  if (!videoPlayer.value || !currentStreamUrl.value) return

  if (videoPlayer.value.canPlayType('application/vnd.apple.mpegurl')) {
    videoPlayer.value.src = currentStreamUrl.value
    return
  }

  if (Hls.isSupported()) {
    hls.value = new Hls({
      enableWorker: false,
      lowLatencyMode: true,
      backBufferLength: 90
    })

    hls.value.loadSource(currentStreamUrl.value)
    hls.value.attachMedia(videoPlayer.value)

    hls.value.on(Hls.Events.MANIFEST_PARSED, () => {
      videoPlayer.value.play().catch(err => {
        console.error('自动播放失败:', err)
        videoError.value = '自动播放被阻止，请手动点击播放'
      })
    })

    hls.value.on(Hls.Events.ERROR, (event, data) => {
      console.error('HLS播放错误:', data)
      if (data.fatal) {
        switch (data.type) {
          case Hls.ErrorTypes.NETWORK_ERROR:
            videoError.value = '网络错误，请检查网络连接'
            hls.value.startLoad()
            break
          case Hls.ErrorTypes.MEDIA_ERROR:
            videoError.value = '媒体错误，尝试重新加载'
            hls.value.recoverMediaError()
            break
          default:
            videoError.value = '播放器错误，请刷新页面重试'
            hls.value.destroy()
            break
        }
      }
    })
  } else {
    videoError.value = '您的浏览器不支持当前直播流格式'
  }
}

// 视频播放相关方法
const handleVideoError = (event) => {
  console.error('视频播放错误:', event)
  videoError.value = '视频播放失败，请检查网络连接或直播流状态'
  isVideoPlaying.value = false
  isVideoLoading.value = false
}

const handleVideoLoadStart = () => {
  console.log('开始加载视频流...')
  isVideoLoading.value = true
  videoError.value = null
}

const handleVideoCanPlay = () => {
  console.log('视频可以播放了')
  isVideoPlaying.value = true
  isVideoLoading.value = false
  videoError.value = null
}

const handleVideoPlaying = () => {
  console.log('视频开始播放')
  isVideoPlaying.value = true
  isVideoLoading.value = false
  videoError.value = null
}

const handleVideoWaiting = () => {
  console.log('视频缓冲中...')
  isVideoLoading.value = true
}

const retryPlayback = () => {
  videoError.value = null
  isVideoLoading.value = true
  nextTick(() => {
    initLivePlayer()
  })
}

onUnmounted(() => {
  closeLiveSocket()
  destroyLivePlayer()
  stopWhipPublish(whipSession)
  whipSession = null
  if (publishTimer) clearInterval(publishTimer)
  document.removeEventListener('fullscreenchange', handleFullscreenChange)
  document.removeEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.removeEventListener('msfullscreenchange', handleFullscreenChange)
})

// onMounted 不需要再调用，因为 watch 已经设置了 immediate: true
</script>

<style scoped>
.live-stream-detail {
  min-height: 100vh;
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  padding: 20px;
}

.loading-container {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 50vh;
}

.loading-spinner {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  background: rgba(255, 255, 255, 0.9);
  padding: 40px 60px;
  border-radius: 15px;
  backdrop-filter: blur(10px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.loading-icon {
  font-size: 40px;
  color: #ff6d00;
  animation: rotating 2s linear infinite;
}

@keyframes rotating {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.loading-message {
  font-size: 16px;
  color: #ff6d00;
  font-weight: 500;
}

/* 错误状态样式 */
.error-container {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 50vh;
}

.error-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 20px;
  background: rgba(255, 255, 255, 0.9);
  padding: 40px 60px;
  border-radius: 15px;
  backdrop-filter: blur(10px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  text-align: center;
}

.error-icon {
  font-size: 48px;
}

.error-message {
  font-size: 16px;
  color: #666;
  margin-bottom: 10px;
}

.retry-btn {
  background: linear-gradient(45deg, #ff6d00, #ff8f00);
  border: none;
  color: white;
  padding: 12px 24px;
  border-radius: 8px;
  font-weight: 500;
}

.retry-btn:hover {
  background: linear-gradient(45deg, #e65100, #f57c00);
}

.back-btn {
  background: transparent;
  border: 1px solid #ddd;
  color: #666;
  padding: 12px 24px;
  border-radius: 8px;
}

.back-btn:hover {
  background: #f5f5f5;
  color: #333;
}

#app .main-container {
  margin-left: 0;
}

.main-container {
  width: 100%;
  max-width: 1400px;
  margin: 0 auto;
  display: flex;
  gap: 20px;
  align-items: stretch;
}

/* 左侧边栏 */
.left-sidebar {
  width: 300px;
  flex-shrink: 0;
  display: flex;
  flex-direction: column;
}

/* 右侧主要内容区 */
.right-section {
  flex: 1;
  min-width: 0;
}

/* 播放器区域 */
.player-container {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  overflow: hidden;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 25px;
  width: 100%;
}

.video-player {
  position: relative;
  width: 100%;
  padding-bottom: 56.25%; /* 16:9 比例 */
  background: #000;
}

.video-header {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  background: linear-gradient(to bottom, rgba(0,0,0,0.7), transparent);
  z-index: 20;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.video-player:hover .video-header {
  opacity: 1;
}

.fullscreen-btn {
  background: rgba(0, 0, 0, 0.6);
  border: none;
  color: white;
  width: 36px;
  height: 36px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
  backdrop-filter: blur(10px);
}

.fullscreen-btn:hover {
  background: rgba(255, 120, 0, 0.8);
  transform: scale(1.1);
}

.stream-thumbnail {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.live-indicator {
  background: linear-gradient(45deg, #ff4444, #ff6666);
  color: white;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: bold;
  animation: pulse 2s infinite;
  box-shadow: 0 2px 10px rgba(255, 68, 68, 0.4);
}

.viewer-count {
  background: rgba(0, 0, 0, 0.8);
  color: white;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  backdrop-filter: blur(10px);
}

.like-btn {
  background: rgba(0, 0, 0, 0.8);
  color: white;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  border: none;
  cursor: pointer;
  backdrop-filter: blur(10px);
  transition: transform 0.2s ease;
}

.like-btn:hover {
  transform: scale(1.08);
}

.play-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(0, 0, 0, 0.3);
  cursor: pointer;
  transition: background 0.3s ease;
}

.play-overlay:hover {
  background: rgba(0, 0, 0, 0.5);
}

.play-btn {
  background: rgba(255, 109, 0, 0.9);
  border: none;
  color: white;
  padding: 15px 30px;
  border-radius: 30px;
  font-size: 18px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 20px rgba(255, 109, 0, 0.4);
}

.play-btn:hover {
  background: rgba(255, 109, 0, 1);
  transform: scale(1.05);
}

/* 视频播放器容器 */
.video-player-container {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  overflow: hidden;
}

.live-video-player {
  width: 100%;
  height: 100%;
  object-fit: contain;
  background: #000;
}

/* 视频加载状态覆盖层 */
.video-loading-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 10;
}

.video-loading-overlay .loading-spinner {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  color: white;
}

.video-loading-overlay .loading-icon {
  font-size: 32px;
  color: #ff6d00;
  animation: rotating 2s linear infinite;
}

.video-loading-overlay .loading-text {
  font-size: 14px;
  color: white;
}

/* 视频错误状态覆盖层 */
.video-error-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.8);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 10;
}

.video-error-overlay .error-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  color: white;
  text-align: center;
  max-width: 80%;
}

.video-error-overlay .error-icon {
  font-size: 48px;
}

.video-error-overlay .error-message {
  font-size: 14px;
  color: #ff6d00;
}

.video-error-overlay .retry-btn {
  background: #ff6d00;
  border: none;
  color: white;
  padding: 10px 20px;
  border-radius: 6px;
  font-size: 14px;
  cursor: pointer;
  transition: background 0.3s ease;
}

.video-error-overlay .retry-btn:hover {
  background: #e65100;
}

@keyframes pulse {
  0% { opacity: 1; transform: scale(1); }
  50% { opacity: 0.8; transform: scale(1.05); }
  100% { opacity: 1; transform: scale(1); }
}

/* 直播信息区域 */
.stream-info {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px 25px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 25px;
  width: 100%;
}

.stream-title {
  font-size: 22px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 12px;
  line-height: 1.3;
}

.stream-meta {
  display: flex;
  gap: 15px;
  margin-bottom: 20px;
  flex-wrap: wrap;
}


.stream-time {
  color: rgba(33, 37, 41, 0.7);
  font-size: 14px;
}

.publish-control {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
  margin-bottom: 16px;
  padding: 12px 14px;
  background: #fff7e6;
  border: 1px solid #ffd591;
  border-radius: 8px;
}

.publish-status {
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 14px;
}

.publish-status .on {
  color: #d4380d;
  font-weight: 600;
}

.publish-status .off {
  color: #8c8c8c;
}

.publish-status .stream-key {
  color: #666;
}

.publish-actions {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.obs-hint {
  width: 100%;
  font-size: 12px;
  color: #8c8c8c;
}

.obs-hint code {
  background: #fff;
  padding: 1px 6px;
  border-radius: 4px;
  color: #595959;
}

.local-preview {
  width: 180px;
  height: 102px;
  object-fit: cover;
  border-radius: 6px;
  background: #000;
}

.stream-stats {
  display: flex;
  gap: 30px;
  margin-bottom: 25px;
  padding: 20px 0;
  border-top: 1px solid rgba(0, 0, 0, 0.1);
  border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.stat-item {
  text-align: center;
}

.stat-number {
  display: block;
  font-size: 20px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 5px;
}

.stat-label {
  font-size: 12px;
  color: rgba(33, 37, 41, 0.6);
}

.stream-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  border-radius: 25px;
  border: 1px solid rgba(0, 0, 0, 0.1);
  background: rgba(255, 255, 255, 0.8);
  color: rgba(33, 37, 41, 0.8);
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  transition: all 0.3s ease;
  backdrop-filter: blur(10px);
}

.action-btn:hover {
  background: rgba(255, 255, 255, 1);
  color: #212529;
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.primary-btn {
  background: linear-gradient(45deg, #ff6d00, #ff8f00);
  color: white;
  border: none;
  box-shadow: 0 4px 15px rgba(255, 109, 0, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(45deg, #e65100, #f57c00);
  box-shadow: 0 6px 20px rgba(255, 109, 0, 0.6);
}

.btn-icon {
  font-size: 16px;
}

/* 标签区域 */
.tags-section {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px 25px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}

.tags-section h3 {
  font-size: 16px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 15px;
}

.tags-container {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}

.tag {
  background: rgba(255, 109, 0, 0.1);
  color: #ff6d00;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  border: 1px solid rgba(255, 109, 0, 0.3);
  cursor: pointer;
  transition: all 0.3s ease;
}

.tag:hover {
  background: rgba(255, 109, 0, 0.2);
  transform: translateY(-1px);
}

/* 直播介绍样式（在stream-info内部） */
.stream-description {
  margin-top: 15px;
}

.stream-description .description-content {
  line-height: 1.5;
  color: rgba(33, 37, 41, 0.7);
  font-size: 13px;
}


.manage-livestream-btn {
  background: linear-gradient(45deg, #ff6d00, #ff8f00);
  color: white;
  border: none;
  padding: 12px 28px;
  border-radius: 25px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(255, 109, 0, 0.4);
  display: inline-flex;
  align-items: center;
  gap: 8px;
  white-space: nowrap;
}

.manage-livestream-btn:hover {
  background: linear-gradient(45deg, #e65100, #f57c00);
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(255, 109, 0, 0.6);
}

.manage-livestream-btn::before {
  content: "⚙️";
  font-size: 16px;
}

/* 紧凑版管理按钮样式 */
.manage-livestream-btn.compact {
  padding: 8px 16px;
  font-size: 12px;
  border-radius: 15px;
  flex-shrink: 0;
}

.manage-livestream-btn.compact::before {
  font-size: 14px;
}

/* 直播安排板块 */
.schedule-section {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  width: 100%;
  flex: 1;
  overflow-y: auto;
}

.schedule-header {
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 2px solid #ff6d00;
}

.schedule-header h3 {
  font-size: 18px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 12px;
}

.institution-info {
  display: flex;
  align-items: center;
  gap: 10px;
  justify-content: space-between;
}

.institution-logo {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #f0f0f0;
}

.institution-name {
  font-size: 15px;
  font-weight: 600;
  color: #ff6d00;
}

/* 分组标题 */
.schedule-group {
  margin-bottom: 20px;
}

.schedule-group:last-child {
  margin-bottom: 0;
}

.group-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 12px;
  padding-bottom: 8px;
  border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.group-header h4 {
  font-size: 15px;
  font-weight: 600;
  color: #212529;
  margin: 0;
}

.group-count {
  font-size: 13px;
  color: #666;
  font-weight: 500;
}

.schedule-cards {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.schedule-card {
  padding: 10px;
  border-radius: 8px;
  border: 1px solid rgba(0, 0, 0, 0.1);
  background: white;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
  display: flex;
  gap: 10px;
  align-items: center;
}

.schedule-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.schedule-card.current {
  border-color: #ff6d00;
  background: rgba(255, 109, 0, 0.05);
  box-shadow: 0 4px 16px rgba(255, 109, 0, 0.15);
}

/* 封面图片样式 */
.card-thumbnail {
  width: 80px;
  height: 60px;
  border-radius: 6px;
  overflow: hidden;
  position: relative;
  flex-shrink: 0;
}

.card-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.schedule-card:hover .card-thumbnail img {
  transform: scale(1.05);
}

.status-badge {
  position: absolute;
  top: 6px;
  left: 6px;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 11px;
  font-weight: 600;
  color: white;
  backdrop-filter: blur(10px);
}

.live-badge {
  background: linear-gradient(45deg, #ff4d4f, #ff6666);
}

.upcoming-badge {
  background: linear-gradient(45deg, #fa8c16, #ffa940);
}

.replay-badge {
  background: linear-gradient(45deg, #52c41a, #73d13d);
}

/* 卡片内容 */
.card-content {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.session-title {
  font-size: 14px;
  font-weight: 600;
  color: #212529;
  line-height: 1.3;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  text-overflow: ellipsis;
  margin: 0;
}

.schedule-card.current .session-title {
  color: #ff6d00;
}

.session-meta {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.session-time {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #666;
}

.session-viewers {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #ff6d00;
  font-weight: 500;
}

.related-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border: 1px solid rgba(0, 0, 0, 0.05);
}

.related-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
  border-color: #ff6d00;
}

.related-thumbnail {
  position: relative;
  width: 100%;
  height: 200px;
  overflow: hidden;
}

.related-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.related-card:hover .related-thumbnail img {
  transform: scale(1.05);
}


.related-info {
  padding: 15px;
}

.related-title {
  font-size: 14px;
  font-weight: 600;
  color: #212529;
  margin-bottom: 8px;
  line-height: 1.3;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  text-overflow: ellipsis;
}

.related-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 12px;
  color: #666;
}

.related-time {
  flex: 1;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.related-viewers {
  flex-shrink: 0;
  color: #ff6d00;
  font-weight: 500;
}

/* 状态样式 */
.status-live {
  background: linear-gradient(45deg, #ff4d4f, #ff6666) !important;
}

.status-upcoming {
  background: linear-gradient(45deg, #fa8c16, #ffa940) !important;
}

.status-replay {
  background: linear-gradient(45deg, #52c41a, #73d13d) !important;
}

/* 右侧边栏 */
.host-info-card {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
  display: flex;
  gap: 15px;
  align-items: center;
}

.host-avatar {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  overflow: hidden;
  flex-shrink: 0;
}

.host-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.host-details {
  flex: 1;
  min-width: 0;
}

.host-name {
  font-size: 16px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 5px;
}

.host-description {
  font-size: 12px;
  color: rgba(33, 37, 41, 0.6);
  margin-bottom: 8px;
}

.host-stats {
  font-size: 12px;
  color: rgba(33, 37, 41, 0.6);
}

.follow-btn {
  padding: 8px 16px;
  border-radius: 20px;
  border: 1px solid #ff6d00;
  background: transparent;
  color: #ff6d00;
  font-size: 12px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  flex-shrink: 0;
}

.follow-btn:hover {
  background: rgba(255, 109, 0, 0.1);
}

.follow-btn.following {
  background: #ff6d00;
  color: white;
}

/* 相关推荐 */
.related-streams {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.related-streams h3 {
  font-size: 16px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 15px;
  padding-bottom: 10px;
  border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.related-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.related-item {
  display: flex;
  gap: 12px;
  cursor: pointer;
  padding: 10px;
  border-radius: 10px;
  transition: all 0.3s ease;
}

.related-item:hover {
  background: rgba(255, 109, 0, 0.1);
}

/* .related-thumbnail {
  width: 80px;
  height: 60px;
  border-radius: 8px;
  overflow: hidden;
  position: relative;
  flex-shrink: 0;
} */

.related-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.related-status {
  position: absolute;
  bottom: 4px;
  right: 4px;
  background: rgba(0, 0, 0, 0.9);
  color: white;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 10px;
  font-weight: 500;
}

.status-live {
  background: rgba(255, 68, 68, 0.9);
}

.status-upcoming {
  background: rgba(255, 109, 0, 0.9);
}

.status-replay {
  background: rgba(108, 117, 125, 0.9);
}

.related-info {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.related-title {
  font-size: 14px;
  font-weight: 600;
  color: #212529;
  margin-bottom: 5px;
  line-height: 1.3;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.related-institution {
  font-size: 12px;
  color: #ff6d00;
  margin-bottom: 5px;
  font-weight: 500;
}

.related-stats {
  font-size: 11px;
  color: rgba(33, 37, 41, 0.6);
}

/* 响应式设计 */
@media (max-width: 1200px) {
  .main-container {
    max-width: 100%;
    padding: 0 20px;
  }

  .left-sidebar {
    width: 280px;
  }
}

@media (max-width: 1024px) {
  .main-container {
    flex-direction: column;
    padding: 0 10px;
  }

  .left-sidebar {
    width: 100%;
    order: 2;
  }

  .right-section {
    order: 1;
  }

  .schedule-section {
    position: static;
    margin-bottom: 20px;
  }

  .host-info-card {
    flex-direction: column;
    text-align: center;
  }

  .stream-stats {
    justify-content: space-around;
  }

  .schedule-card {
    flex-direction: row;
    align-items: center;
    gap: 12px;
  }

  .card-thumbnail {
    width: 120px;
    height: 80px;
  }

  .session-meta {
    width: 100%;
    justify-content: space-between;
  }
}

@media (max-width: 768px) {
  .live-stream-detail {
    padding: 10px;
  }

  .schedule-section {
    padding: 20px;
  }

  .schedule-header h3 {
    font-size: 16px;
  }

  .schedule-card {
    padding: 15px;
  }

  .session-title {
    font-size: 14px;
  }

  .stream-title {
    font-size: 20px;
  }

  .stream-actions {
    justify-content: center;
  }

  .action-btn {
    flex: 1;
    justify-content: center;
    min-width: 120px;
  }
}

@media (max-width: 480px) {
  .schedule-section {
    padding: 15px;
  }

  .schedule-header {
    margin-bottom: 15px;
  }

  .schedule-card {
    padding: 12px;
  }

  .session-title {
    font-size: 13px;
  }

  .status-text {
    font-size: 12px;
  }

  .session-time {
    font-size: 12px;
  }

  .session-viewers {
    font-size: 12px;
  }

  .stream-stats {
    gap: 15px;
  }

  .stat-number {
    font-size: 16px;
  }

  .play-btn {
    padding: 12px 24px;
    font-size: 16px;
  }

  .card-thumbnail {
    height: 140px;
  }

  .session-meta {
    flex-direction: column;
    gap: 8px;
    align-items: flex-start;
  }
}

/* 全屏样式 */
.player-container.fullscreen {
  position: fixed !important;
  top: 0 !important;
  left: 0 !important;
  right: 0 !important;
  bottom: 0 !important;
  width: 100vw !important;
  height: 100vh !important;
  z-index: 9999 !important;
  margin: 0 !important;
  border-radius: 0 !important;
  background: #000 !important;
}

.player-container.fullscreen .video-player {
  height: 100% !important;
  padding-bottom: 0 !important;
}

.player-container.fullscreen .stream-thumbnail {
  width: 100% !important;
  height: 100% !important;
  object-fit: contain !important;
}

.player-container.fullscreen .video-header {
  opacity: 1 !important;
}

.player-container.fullscreen .fullscreen-btn {
  width: 48px !important;
  height: 48px !important;
  font-size: 18px !important;
}

/* 全屏模式下的播放覆盖层 */
.player-container.fullscreen .play-overlay {
  display: flex !important;
}

/* 弹幕输入区域样式 */
.danmaku-input-section {
  background: rgba(255, 255, 255, 0.95);
  padding: 12px;
  border-top: 1px solid rgba(0, 0, 0, 0.1);
  backdrop-filter: blur(10px);
}

.danmaku-input-wrapper {
  display: flex;
  gap: 12px;
  align-items: center;
  background: rgba(248, 249, 250, 0.8);
  padding:5px;
  border-radius: 12px;
  border: 2px solid rgba(255, 109, 0, 0.2);
  transition: all 0.3s ease;
}

.danmaku-input-wrapper:focus-within {
  border-color: #ff6d00;
  background: white;
  box-shadow: 0 4px 20px rgba(255, 109, 0, 0.15);
}

.danmaku-input {
  flex: 1;
  background: transparent;
  border: none;
  color: #212529;
  font-size: 15px;
  outline: none;
  padding: 0;
}

.danmaku-input::placeholder {
  color: rgba(33, 37, 41, 0.5);
}

.danmaku-send-btn {
  background: linear-gradient(45deg, #ff6d00, #ff8f00);
  border: none;
  color: white;
  padding: 10px 24px;
  border-radius: 12px;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  white-space: nowrap;
  box-shadow: 0 2px 10px rgba(255, 109, 0, 0.3);
}

.danmaku-send-btn:hover:not(:disabled) {
  background: linear-gradient(45deg, #e65100, #f57c00);
  transform: translateY(-2px);
  box-shadow: 0 4px 20px rgba(255, 109, 0, 0.4);
}

.danmaku-send-btn:disabled {
  background: rgba(206, 212, 218, 0.8);
  cursor: not-allowed;
  transform: none;
  box-shadow: none;
}

/* 弹幕展示区域样式 */
.danmaku-section {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 25px 30px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-top: 25px;
  width: 100%;
}

.danmaku-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 2px solid #ff6d00;
}

.danmaku-header h3 {
  font-size: 18px;
  font-weight: bold;
  color: #212529;
  margin: 0;
}

.danmaku-count {
  font-size: 14px;
  color: rgba(33, 37, 41, 0.6);
  font-weight: 500;
}

.danmaku-container {
  max-height: 400px;
  overflow-y: auto;
  border-radius: 10px;
  background: rgba(248, 249, 250, 0.5);
  border: 1px solid rgba(0, 0, 0, 0.05);
}

.danmaku-list {
  padding: 15px;
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.danmaku-item {
  display: flex;
  gap: 12px;
  padding: 15px;
  background: white;
  border-radius: 12px;
  border: 1px solid rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
  animation: slideInUp 0.3s ease;
}

.danmaku-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  border-color: rgba(255, 109, 0, 0.2);
}

.danmaku-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  overflow: hidden;
  flex-shrink: 0;
  border: 2px solid #f0f0f0;
}

.danmaku-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.danmaku-content {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.danmaku-user {
  font-size: 13px;
  font-weight: 600;
  color: #ff6d00;
}

.danmaku-text {
  font-size: 14px;
  color: #212529;
  line-height: 1.4;
  word-wrap: break-word;
}

.danmaku-time {
  font-size: 12px;
  color: rgba(33, 37, 41, 0.5);
  align-self: flex-start;
}

.no-danmaku {
  text-align: center;
  padding: 40px 20px;
  color: rgba(33, 37, 41, 0.5);
  font-size: 14px;
  font-style: italic;
}

/* 弹幕滚动条样式 */
.danmaku-container::-webkit-scrollbar {
  width: 6px;
}

.danmaku-container::-webkit-scrollbar-track {
  background: rgba(0, 0, 0, 0.05);
  border-radius: 3px;
}

.danmaku-container::-webkit-scrollbar-thumb {
  background: rgba(255, 109, 0, 0.3);
  border-radius: 3px;
  transition: background 0.3s ease;
}

.danmaku-container::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 109, 0, 0.5);
}

/* 弹幕进入动画 */
@keyframes slideInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 全屏模式下隐藏弹幕输入区域 */
.player-container.fullscreen .danmaku-input-section {
  display: none;
}
</style>