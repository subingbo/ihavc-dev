<template>
  <div class="live-stream-detail">
    <!-- 数据加载状态 -->
    <div v-if="!streamData" class="loading-container">
      <div class="loading-message">正在加载直播数据...</div>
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
                  <img :src="streamData.image" :alt="session.title">
                  <div class="status-badge live-badge">直播中</div>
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
                  <img :src="streamData.image" :alt="session.title">
                  <div class="status-badge upcoming-badge">即将开始</div>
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
                  <img :src="streamData.image" :alt="session.title">
                  <div class="status-badge replay-badge">回放</div>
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
              <div class="live-indicator">🔴 直播中</div>
              <div class="viewer-count">👥 {{ streamData.viewers }}人观看</div>
              <button class="fullscreen-btn" @click="toggleFullscreen">
                <el-icon>
                  <FullScreen v-if="!isFullscreen" />
                  <Aim v-else />
                </el-icon>
              </button>
            </div>
            <!-- 直播播放器 -->
            <div class="video-player-wrapper">
              <video
                ref="videoPlayer"
                :src="currentStreamUrl"
                controls
                autoplay
                muted
                class="live-video-player"
                @error="handleVideoError"
                @loadstart="handleVideoLoadStart"
                @canplay="handleVideoCanPlay"
              >
                您的浏览器不支持视频播放
              </video>
              <div v-if="isLoading" class="video-loading">
                <div class="loading-spinner"></div>
                <span>正在连接直播流...</span>
              </div>
              <div v-if="hasError" class="video-error">
                <div class="error-icon">⚠️</div>
                <span>{{ errorMessage }}</span>
                <button class="retry-btn" @click="retryPlay">重试</button>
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
import { FullScreen, Aim, Clock, View } from '@element-plus/icons-vue'
import RecommendedStreamCard from './RecommendedStreamCard.vue'
import streamsData from '../../data/streams.json'
import useMockUserStore from '@/store/modules/user-mock'
import Hls from 'hls.js'

const route = useRoute()
const router = useRouter()
const mockUserStore = useMockUserStore()

// 从路由参数获取直播信息
const routeParam = computed(() => route.params.id.toString())

// 解析参数：如果是 "institutionId_sessionId" 格式，则为场次详情页；否则为高校详情页
const parseRouteParam = (param) => {
  const parts = param.split('_')
  if (parts.length === 2 && !isNaN(parseInt(parts[0])) && !isNaN(parseInt(parts[1]))) {
    return {
      institutionId: parseInt(parts[0]),
      sessionId: parseInt(parts[1]),
      isSessionDetail: true
    }
  }
  return {
    institutionId: parseInt(param),
    sessionId: null,
    isSessionDetail: false
  }
}

const parsedParams = computed(() => parseRouteParam(routeParam.value))
const institutionId = computed(() => parsedParams.value.institutionId)
const sessionId = computed(() => parsedParams.value.sessionId)
const isSessionDetail = computed(() => parsedParams.value.isSessionDetail)

// 状态管理
const isFollowing = ref(false)
const isFullscreen = ref(false)

// 弹幕相关数据
const danmakuText = ref('')
const danmakuList = ref([])
const danmakuContainer = ref(null)

// 从JSON文件加载直播数据
const allStreamsData = ref(streamsData.streams)

// 直播数据（将通过loadStreamData函数动态加载）
const streamData = ref(null)

// 当前直播的场次信息
const currentSession = ref(null)

// 播放器相关数据
const videoPlayer = ref(null)
const isLoading = ref(false)
const hasError = ref(false)
const errorMessage = ref('')
const hls = ref(null)

// 当前直播流URL
const currentStreamUrl = computed(() => {
  if (!currentSession.value || !currentSession.value.streamUrl) {
    return ''
  }
  
  const streamUrl = currentSession.value.streamUrl
  console.log('当前直播流URL:', streamUrl)
  
  return streamUrl
})

// 初始化HLS播放器
const initHlsPlayer = () => {
  if (!videoPlayer.value || !currentStreamUrl.value) return
  
  // 清理之前的HLS实例
  if (hls.value) {
    hls.value.destroy()
    hls.value = null
  }
  
  const video = videoPlayer.value
  
  if (Hls.isSupported()) {
    // 使用HLS.js播放HLS流
    hls.value = new Hls({
      enableWorker: false,
      lowLatencyMode: true,
      backBufferLength: 90
    })
    
    hls.value.loadSource(currentStreamUrl.value)
    hls.value.attachMedia(video)
    
    hls.value.on(Hls.Events.MANIFEST_PARSED, () => {
      console.log('HLS流解析成功，开始播放')
      video.play().catch(err => {
        console.error('自动播放失败:', err)
        errorMessage.value = '自动播放被阻止，请手动点击播放按钮'
        hasError.value = true
      })
    })
    
    hls.value.on(Hls.Events.ERROR, (event, data) => {
      console.error('HLS错误:', data)
      if (data.fatal) {
        switch (data.type) {
          case Hls.ErrorTypes.NETWORK_ERROR:
            errorMessage.value = '网络错误，无法连接到直播服务器'
            break
          case Hls.ErrorTypes.MEDIA_ERROR:
            errorMessage.value = '媒体错误，直播流格式可能有问题'
            break
          default:
            errorMessage.value = '直播流播放错误'
        }
        hasError.value = true
        isLoading.value = false
      }
    })
  } else if (video.canPlayType('application/vnd.apple.mpegurl')) {
    // Safari等原生支持HLS的浏览器
    video.src = currentStreamUrl.value
    video.addEventListener('loadedmetadata', () => {
      video.play().catch(err => {
        console.error('自动播放失败:', err)
        errorMessage.value = '自动播放被阻止，请手动点击播放按钮'
        hasError.value = true
      })
    })
  } else {
    errorMessage.value = '您的浏览器不支持HLS直播流播放'
    hasError.value = true
  }
}

// 高校所有直播场次（用于左侧边栏）
const institutionSessions = computed(() => {
  if (!streamData.value) return []

  // 找到同一高校的所有场次
  const sameInstitution = allStreamsData.value.find(stream => stream.id === institutionId.value)
  if (!sameInstitution || !sameInstitution.liveSessions) return []

  return sameInstitution.liveSessions.sort((a, b) => {
    // 按时间排序，正在直播的排在最前面
    if (a.status === '直播中' && b.status !== '直播中') return -1
    if (b.status === '直播中' && a.status !== '直播中') return 1
    if (a.status === '即将开始' && b.status === '回放') return -1
    if (b.status === '即将开始' && a.status === '回放') return 1
    return 0
  })
})

// 按状态分组的直播场次
const groupedSessions = computed(() => {
  if (!institutionSessions.value.length) return {}

  const groups = {
    live: [],
    upcoming: [],
    replay: []
  }

  institutionSessions.value.forEach(session => {
    if (session.status === '直播中') {
      groups.live.push(session)
    } else if (session.status === '即将开始') {
      groups.upcoming.push(session)
    } else if (session.status === '回放') {
      groups.replay.push(session)
    }
  })

  return groups
})

// 相关推荐数据（动态计算）- 同一高校的其他直播场次
const relatedStreams = computed(() => {
  if (!streamData.value || !currentSession.value) return []

  return institutionSessions.value
    .filter(session => session.sessionId !== currentSession.value.sessionId)
    .slice(0, 6) // 最多显示6个相关直播
    .map(session => ({
      id: `${institutionId.value}_${session.sessionId}`, // 格式：institutionId_sessionId
      institutionId: institutionId.value,
      sessionId: session.sessionId,
      title: session.title,
      institution: streamData.value.institution,
      image: streamData.value.image,
      status: session.status,
      statusText: session.status,
      viewers: session.viewers,
      time: session.time
    }))
})

// 检查当前用户是否可以管理该直播间
const isMyLivestream = () => {
  if (!streamData.value) return false

  // 调试信息
  console.log('=== 管理权限调试信息 ===')
  console.log('当前直播机构:', streamData.value.institution)
  console.log('用户登录状态:', mockUserStore.isLoggedIn)
  console.log('用户类型:', mockUserStore.userType)
  console.log('是否高校相关用户:', mockUserStore.isUniversityRelated)
  console.log('高校信息:', mockUserStore.universityInfo)
  console.log('学院信息:', mockUserStore.collegeInfo)

  // 检查用户是否已登录且是高校相关用户
  if (!mockUserStore.isLoggedIn || !mockUserStore.isUniversityRelated) {
    console.log('❌ 用户未登录或不是高校相关用户')
    return false
  }

  // 如果用户有高校信息，检查是否匹配
  if (mockUserStore.universityInfo) {
    // 尝试不同的字段名
    const universityName = mockUserStore.universityInfo.universityName ||
                          mockUserStore.universityInfo.name ||
                          mockUserStore.universityInfo.schoolName

    if (universityName) {
      const isMatch = streamData.value.institution === universityName
      console.log('高校匹配结果:', streamData.value.institution, '===', universityName, '?', isMatch)
      if (isMatch) {
        console.log('✅ 高校用户可以管理该直播间')
        return true
      }
    }
  }

  // 如果用户有学院信息，检查是否匹配
  if (mockUserStore.collegeInfo) {
    const collegeName = mockUserStore.collegeInfo.collegeName ||
                       mockUserStore.collegeInfo.name ||
                       mockUserStore.collegeInfo.schoolName

    if (collegeName) {
      const isMatch = streamData.value.institution === collegeName
      console.log('学院匹配结果:', streamData.value.institution, '===', collegeName, '?', isMatch)
      if (isMatch) {
        console.log('✅ 学院用户可以管理该直播间')
        return true
      }
    }
  }

  console.log('❌ 权限检查失败，无法管理该直播间')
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
  console.log('点赞直播:', streamData.value.title)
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
      id: `${institutionId.value}_${session.sessionId}`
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
  console.log('点击相关推荐直播:', stream.title)
  // 跳转到对应直播详情页
  router.push({
    name: 'LiveStreamDetail',
    params: {
      id: stream.id
    }
  })
}

// 播放器相关方法
const handleVideoLoadStart = () => {
  isLoading.value = true
  hasError.value = false
  console.log('开始加载视频流...', currentStreamUrl.value)
}

const handleVideoCanPlay = () => {
  isLoading.value = false
  hasError.value = false
  console.log('视频流可以播放')
}

const handleVideoError = (event) => {
  isLoading.value = false
  hasError.value = true
  
  const video = event.target
  const error = video.error
  
  if (error) {
    switch (error.code) {
      case error.MEDIA_ERR_ABORTED:
        errorMessage.value = '视频加载被中止'
        break
      case error.MEDIA_ERR_NETWORK:
        errorMessage.value = '网络错误，请检查网络连接'
        break
      case error.MEDIA_ERR_DECODE:
        errorMessage.value = '视频解码错误'
        break
      case error.MEDIA_ERR_SRC_NOT_SUPPORTED:
        errorMessage.value = '视频格式不支持或文件损坏'
        break
      default:
        errorMessage.value = '视频播放错误'
    }
  } else {
    errorMessage.value = '无法连接到直播流，请检查直播服务器是否正常运行'
  }
  
  console.error('视频播放错误:', errorMessage.value, 'URL:', currentStreamUrl.value)
}

const retryPlay = () => {
  if (videoPlayer.value) {
    isLoading.value = true
    hasError.value = false
    initHlsPlayer()
  }
}

// 弹幕发送方法
const sendDanmaku = () => {
  const text = danmakuText.value.trim()
  if (!text) return

  const newDanmaku = {
    id: Date.now(),
    username: '用户' + Math.floor(Math.random() * 10000),
    avatar: `https://api.dicebear.com/7.x/avataaars/svg?seed=${Math.random()}`,
    content: text,
    timestamp: new Date()
  }

  danmakuList.value.push(newDanmaku)
  danmakuText.value = ''

  // 滚动到最新弹幕
  nextTick(() => {
    if (danmakuContainer.value) {
      const danmakuListEl = danmakuContainer.value.querySelector('.danmaku-list')
      danmakuListEl.scrollTop = danmakuListEl.scrollHeight
    }
  })

  console.log('发送弹幕:', text)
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

    console.log('已加载直播数据:', pageTitle)
    console.log('当前场次:', targetSession ? targetSession.title : '无场次')
  } else {
    console.error('未找到对应的直播数据，ID:', institutionId.value)
    // 可以跳转到404页面或返回列表页
    router.push('/briefing-web')
  }
}

// 监听路由参数变化
watch(routeParam, (newRouteParam) => {
  if (newRouteParam) {
    console.log('路由参数变化，重新加载数据:', newRouteParam)
    loadStreamData()
  }
}, { immediate: true })

// 监听当前场次变化
watch(currentSession, (newSession) => {
  if (newSession) {
    console.log('切换到直播场次:', newSession.title)
    // 重新初始化播放器
    nextTick(() => {
      initHlsPlayer()
    })
  }
})

// 监听播放器元素变化
watch(videoPlayer, (newPlayer) => {
  if (newPlayer && currentStreamUrl.value) {
    console.log('播放器元素已挂载，初始化HLS播放器')
    initHlsPlayer()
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
  // 添加全屏变化监听器
  document.addEventListener('fullscreenchange', handleFullscreenChange)
  document.addEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.addEventListener('msfullscreenchange', handleFullscreenChange)
})

// 组件卸载时清理监听器
onUnmounted(() => {
  document.removeEventListener('fullscreenchange', handleFullscreenChange)
  document.removeEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.removeEventListener('msfullscreenchange', handleFullscreenChange)
})

onMounted(() => {
  console.log('直播详情页已加载，路由参数ID:', routeParam.value)
  loadStreamData()
})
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

.loading-message {
  background: rgba(255, 255, 255, 0.9);
  padding: 20px 40px;
  border-radius: 15px;
  font-size: 16px;
  color: #ff6d00;
  backdrop-filter: blur(10px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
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

/* 播放器样式 */
.video-player-wrapper {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: #000;
}

.live-video-player {
  width: 100%;
  height: 100%;
  object-fit: contain;
  background: #000;
}

.video-loading {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
  color: white;
  z-index: 10;
}

.loading-spinner {
  width: 40px;
  height: 40px;
  border: 4px solid rgba(255, 255, 255, 0.3);
  border-left: 4px solid #ff6d00;
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

.video-error {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
  color: white;
  text-align: center;
  z-index: 10;
}

.error-icon {
  font-size: 48px;
  margin-bottom: 10px;
}

.retry-btn {
  background: #ff6d00;
  border: none;
  color: white;
  padding: 10px 20px;
  border-radius: 20px;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.retry-btn:hover {
  background: #ff8c00;
  transform: scale(1.05);
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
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