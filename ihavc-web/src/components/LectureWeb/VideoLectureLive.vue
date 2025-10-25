<template>
  <div class="live-container">
    <!-- 错误状态 -->
    <div v-if="!lectureInfo" class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到宣讲信息</h2>
      <p>抱歉，我们无法找到ID为 {{ lectureId }} 的宣讲信息。</p>
      <el-button type="primary" @click="goBack">
        返回上一页
      </el-button>
    </div>

    <!-- 主要内容 -->
    <div v-else>
      <!-- 直播页面标题 -->
      <div class="live-page-title">
      <div class="title-content">
        <div class="back-button" @click="goBack">
          <el-icon><ArrowLeft /></el-icon>
          <span>返回宣讲详情</span>
        </div>
        <div class="title-info">
          <h1 class="page-title">{{ lectureData.title }}</h1>
          <span class="subtitle">{{ lectureData.universityName }}</span>
          <span class="viewers">{{ viewerCount }}人观看</span>
        </div>
      </div>
    </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="live-main">
      <!-- 视频播放区域 -->
      <div class="video-section">
        <div class="video-container">
          <!-- 模拟视频播放器 -->
          <div class="video-player" :class="{ 'live-active': isLive }">
            <!-- 视频背景或封面 -->
            <div class="video-background">
              <img v-if="!isLive" :src="lectureData.coverImage || defaultCover" :alt="lectureData.title" />
            </div>

            <!-- 播放控制按钮 -->
            <div class="video-controls">
              <button v-if="!isLive" class="play-button" @click="startLive">
                <el-icon><VideoPlay /></el-icon>
                <span>立即观看</span>
              </button>
              <div v-else class="live-indicator">
                <div class="live-dot"></div>
                <span>直播中</span>
                <button class="quality-btn" @click="showQualityPanel = !showQualityPanel">
                  <span>超清</span>
                  <el-icon><ArrowDown /></el-icon>
                </button>
              </div>
            </div>

            <!-- 观看人数浮动显示 -->
            <div class="viewer-count" v-if="isLive">
              <el-icon><User /></el-icon>
              <span>{{ formatNumber(viewerCount) }}</span>
            </div>

            <!-- 全屏按钮 -->
            <button class="fullscreen-btn" @click="toggleFullscreen">
              <el-icon><FullScreen /></el-icon>
            </button>
          </div>

          <!-- 清晰度选择面板 -->
          <div v-if="showQualityPanel" class="quality-panel">
            <div class="quality-item" :class="{ active: selectedQuality === quality }"
                 v-for="quality in qualities" :key="quality" @click="selectQuality(quality)">
              <span>{{ quality }}</span>
              <el-icon v-if="selectedQuality === quality"><Check /></el-icon>
            </div>
          </div>
        </div>

        <!-- 视频下方信息栏 -->
        <div class="video-info-bar">
          <div class="info-left">
            <h3 class="video-title">{{ lectureData.title }}</h3>
            <div class="video-meta">
              <span class="speaker">主讲人：{{ lectureData.speaker }}</span>
              <span class="time">{{ lectureData.time }}</span>
            </div>
          </div>
          <div class="info-right">
            <button class="action-btn" :class="{ active: isFollowing }" @click="toggleFollow">
              <el-icon><Star /></el-icon>
              <span>{{ isFollowing ? '已关注' : '关注' }}</span>
            </button>
            <button class="action-btn" @click="shareLive">
              <el-icon><Share /></el-icon>
              <span>分享</span>
            </button>
          </div>
        </div>
      </div>

      <!-- 互动区域 -->
      <div class="interaction-section">
        <!-- 聊天评论区 -->
        <div class="chat-section">
          <div class="chat-header">
            <h3>互动讨论</h3>
            <div class="chat-tools">
              <button class="tool-btn" @click="clearChat">
                <el-icon><Delete /></el-icon>
              </button>
              <button class="tool-btn" @click="toggleSettings">
                <el-icon><Setting /></el-icon>
              </button>
            </div>
          </div>

          <!-- 聊天消息列表 -->
          <div class="chat-messages" ref="chatContainer">
            <div v-for="message in chatMessages" :key="message.id" class="chat-message" :class="message.type">
              <!-- 系统消息 -->
              <div v-if="message.type === 'system'" class="system-message">
                <span>{{ message.content }}</span>
              </div>

              <!-- 普通消息 -->
              <div v-else class="user-message">
                <div class="user-avatar">
                  <img :src="message.avatar" :alt="message.username" />
                </div>
                <div class="message-content">
                  <div class="user-info">
                    <span class="username" :style="{ color: message.color }">{{ message.username }}</span>
                    <span class="timestamp">{{ formatTime(message.time) }}</span>
                  </div>
                  <div class="message-text">{{ message.content }}</div>
                </div>
              </div>
            </div>
          </div>

          <!-- 发送消息输入框 -->
          <div class="chat-input-area">
            <div class="emoji-panel" v-if="showEmojiPanel">
              <div class="emoji-grid">
                <span v-for="emoji in emojis" :key="emoji" class="emoji-item"
                      @click="insertEmoji(emoji)">{{ emoji }}</span>
              </div>
            </div>
            <div class="input-container">
              <button class="emoji-btn" @click="showEmojiPanel = !showEmojiPanel">
                <span>😊</span>
              </button>
              <input
                v-model="messageInput"
                @keyup.enter="sendMessage"
                placeholder="说点什么..."
                class="message-input"
                maxlength="200"
              />
              <button class="send-btn" :disabled="!messageInput.trim()" @click="sendMessage">
                <el-icon><Promotion /></el-icon>
              </button>
            </div>
          </div>
        </div>

        <!-- 直播信息侧栏 -->
        <div class="sidebar">
          <!-- 主播信息卡片 -->
          <div class="host-card">
            <div class="host-avatar">
              <img :src="lectureData.universityLogo" :alt="lectureData.universityName" />
            </div>
            <div class="host-info">
              <h4>{{ lectureData.universityName }}</h4>
              <p class="host-desc">{{ lectureData.description }}</p>
              <button class="follow-btn" :class="{ active: isFollowing }" @click="toggleFollow">
                {{ isFollowing ? '已关注' : '+ 关注' }}
              </button>
            </div>
          </div>

          <!-- 直播数据统计 -->
          <div class="stats-card">
            <h4>直播数据</h4>
            <div class="stats-grid">
              <div class="stat-item">
                <div class="stat-number">{{ formatNumber(viewerCount) }}</div>
                <div class="stat-label">观看人数</div>
              </div>
              <div class="stat-item">
                <div class="stat-number">{{ formatNumber(likeCount) }}</div>
                <div class="stat-label">点赞数</div>
              </div>
              <div class="stat-item">
                <div class="stat-number">{{ formatNumber(chatMessages.length) }}</div>
                <div class="stat-label">讨论消息</div>
              </div>
            </div>
          </div>

          <!-- 相关推荐 -->
          <div class="recommend-card">
            <h4>相关宣讲</h4>
            <div class="recommend-list">
              <div v-for="item in recommendedLectures" :key="item.id" class="recommend-item" @click="goToLecture(item.id)">
                <img :src="item.coverImage" :alt="item.title" class="recommend-cover" />
                <div class="recommend-info">
                  <h5>{{ item.title }}</h5>
                  <p>{{ item.universityName }}</p>
                  <span class="recommend-status" :class="item.statusClass">{{ item.status }}</span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  ArrowLeft, VideoPlay, User, FullScreen, Check, ArrowDown,
  Star, Share, Delete, Setting, Promotion, Close, Warning
} from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

const router = useRouter()
const route = useRoute()

// 响应式数据
const isLive = ref(false)
const isFullscreen = ref(false)
const viewerCount = ref(1285)
const likeCount = ref(3421)
const isFollowing = ref(false)
const messageInput = ref('')
const showEmojiPanel = ref(false)
const showQualityPanel = ref(false)
const selectedQuality = ref('超清')
const chatContainer = ref(null)

// 清晰度选项
const qualities = ['4K', '超清', '高清', '标清']

// 表情符号
const emojis = ['😊', '😂', '❤️', '👍', '🎉', '🔥', '💪', '🎓', '📚', '✨']

// 从路由参数获取宣讲ID
const lectureId = parseInt(route.params.lectureId)

// 从JSON数据中查找对应的宣讲
const findLectureById = (id) => {
  for (const school of lectureDataJson.schools) {
    const allLectures = [
      ...(school.lectures?.videoLectures || []),
      ...(school.lectures?.chatLectures || [])
    ]
    const lecture = allLectures.find(l => l.id === id)
    if (lecture) {
      return {
        ...lecture,
        schoolName: school.name,
        schoolLocation: school.location
      }
    }
  }
  return null
}

// 获取宣讲数据
const lectureInfo = findLectureById(lectureId)

// 宣讲数据
const lectureData = ref({
  id: lectureId,
  title: lectureInfo?.title || '未知宣讲',
  universityName: lectureInfo?.universityName || '未知大学',
  universityLogo: lectureInfo?.universityLogo || '',
  speaker: lectureInfo?.speaker || '未知主讲人',
  description: lectureInfo?.description || '暂无描述',
  time: lectureInfo?.time || '',
  coverImage: `https://via.placeholder.com/800x450/FF7800/FFFFFF?text=${lectureInfo?.universityName || '宣讲'}`,
  schoolName: lectureInfo?.schoolName || '未知中学',
  schoolLocation: lectureInfo?.schoolLocation || ''
})

// 动态生成聊天消息
const chatMessages = ref([])
const recommendedLectures = ref([])

// 初始化聊天消息和推荐列表
const initializeData = () => {
  if (!lectureInfo) {
    chatMessages.value = []
    recommendedLectures.value = []
    return
  }

  // 初始化聊天消息
  const messages = [
    {
      id: 1,
      type: 'system',
      content: `欢迎来到${lectureInfo.universityName}宣讲直播间！`,
      time: Date.now() - 300000
    }
  ]

  // 根据宣讲类型生成相关问题
  if (lectureInfo.title.includes('专业介绍') || lectureInfo.title.includes('招生')) {
    messages.push({
      id: 2,
      type: 'user',
      username: '小明同学',
      avatar: `https://via.placeholder.com/40x40/FF7800/FFFFFF?text=明`,
      content: `请问${lectureInfo.universityName}的录取分数线大概多少？`,
      color: '#FF7800',
      time: Date.now() - 240000
    })
  }

  if (lectureInfo.title.includes('医学院')) {
    messages.push({
      id: 3,
      type: 'user',
      username: '张同学家长',
      avatar: `https://via.placeholder.com/40x40/4CAF50/FFFFFF?text=张`,
      content: '想了解下医学院的招生情况',
      color: '#4CAF50',
      time: Date.now() - 180000
    })
  }

  if (lectureInfo.title.includes('工科') || lectureInfo.title.includes('工程')) {
    messages.push({
      id: 4,
      type: 'user',
      username: '李同学',
      avatar: `https://via.placeholder.com/40x40/2196F3/FFFFFF?text=李`,
      content: '请问工科专业的就业前景如何？',
      color: '#2196F3',
      time: Date.now() - 120000
    })
  }

  chatMessages.value = messages

  // 生成相关推荐宣讲
  const recommendations = []
  const usedIds = new Set([lectureId])

  // 从JSON中获取其他宣讲作为推荐
  for (const school of lectureDataJson.schools) {
    const allLectures = [
      ...(school.lectures?.videoLectures || []),
      ...(school.lectures?.chatLectures || [])
    ]

    for (const lecture of allLectures) {
      if (!usedIds.has(lecture.id) && recommendations.length < 3) {
        recommendations.push({
          id: lecture.id,
          title: lecture.title,
          universityName: lecture.universityName,
          coverImage: `https://via.placeholder.com/160x90/FF7800/FFFFFF?text=${lecture.universityName.slice(0, 2)}`,
          status: lecture.status,
          statusClass: lecture.statusClass
        })
        usedIds.add(lecture.id)
      }
    }
  }

  recommendedLectures.value = recommendations
}

// 默认封面图
const defaultCover = 'https://via.placeholder.com/800x450/CCCCCC/666666?text=直播封面'

// 计算属性
const liveStatus = computed(() => isLive.value ? '直播中' : '未开始')
const liveStatusClass = computed(() => isLive.value ? 'live' : 'offline')

// 方法
const goBack = () => {
  router.go(-1)
}

const startLive = () => {
  isLive.value = true
  ElMessage.success('已进入直播间')
  // 模拟观看人数增长
  startViewerCountSimulation()
  startChatSimulation()
}

const toggleFullscreen = () => {
  const videoContainer = document.querySelector('.video-container')

  if (!isFullscreen.value) {
    // 进入全屏
    if (videoContainer?.requestFullscreen) {
      videoContainer.requestFullscreen()
    } else if (videoContainer?.webkitRequestFullscreen) {
      videoContainer.webkitRequestFullscreen()
    } else if (videoContainer?.mozRequestFullScreen) {
      videoContainer.mozRequestFullScreen()
    } else if (videoContainer?.msRequestFullscreen) {
      videoContainer.msRequestFullscreen()
    }
  } else {
    // 退出全屏
    if (document.exitFullscreen) {
      document.exitFullscreen()
    } else if (document.webkitExitFullscreen) {
      document.webkitExitFullscreen()
    } else if (document.mozCancelFullScreen) {
      document.mozCancelFullScreen()
    } else if (document.msExitFullscreen) {
      document.msExitFullscreen()
    }
  }
}

// 监听全屏状态变化
const handleFullscreenChange = () => {
  isFullscreen.value = !!(
    document.fullscreenElement ||
    document.webkitFullscreenElement ||
    document.mozFullScreenElement ||
    document.msFullscreenElement
  )
}

// 监听ESC键退出全屏
const handleEscapeKey = (event) => {
  if (event.key === 'Escape' && isFullscreen.value) {
    // ESC键自动退出全屏，只需要清理状态
    isFullscreen.value = false
  }
}

const toggleFollow = () => {
  isFollowing.value = !isFollowing.value
  ElMessage.success(isFollowing.value ? '已关注' : '已取消关注')
}

const shareLive = () => {
  const url = window.location.href
  navigator.clipboard.writeText(url)
  ElMessage.success('链接已复制到剪贴板')
}

const selectQuality = (quality) => {
  selectedQuality.value = quality
  showQualityPanel.value = false
  ElMessage.success(`已切换到${quality}`)
}

const sendMessage = () => {
  if (!messageInput.value.trim()) return

  const message = {
    id: Date.now(),
    type: 'user',
    username: '我',
    avatar: 'https://via.placeholder.com/40x40/2196F3/FFFFFF?text=我',
    content: messageInput.value,
    color: '#2196F3',
    time: Date.now()
  }

  chatMessages.value.push(message)
  messageInput.value = ''
  showEmojiPanel.value = false

  // 滚动到底部
  nextTick(() => {
    if (chatContainer.value) {
      chatContainer.value.scrollTop = chatContainer.value.scrollHeight
    }
  })
}

const insertEmoji = (emoji) => {
  messageInput.value += emoji
}

const clearChat = () => {
  chatMessages.value = [chatMessages.value[0]] // 保留欢迎消息
  ElMessage.success('已清空聊天记录')
}

const toggleSettings = () => {
  ElMessage.info('设置功能开发中...')
}

const goToLecture = (lectureId) => {
  router.push(`/lecture/detail/${lectureId}`)
}

// 工具函数
const formatNumber = (num) => {
  if (num >= 10000) {
    return (num / 10000).toFixed(1) + 'w'
  }
  return num.toString()
}

const formatTime = (timestamp) => {
  const date = new Date(timestamp)
  const hours = date.getHours().toString().padStart(2, '0')
  const minutes = date.getMinutes().toString().padStart(2, '0')
  return `${hours}:${minutes}`
}

// 模拟数据更新
const startViewerCountSimulation = () => {
  const interval = setInterval(() => {
    const change = Math.floor(Math.random() * 20) - 10
    viewerCount.value = Math.max(100, viewerCount.value + change)
  }, 5000)

  onUnmounted(() => clearInterval(interval))
}

const startChatSimulation = () => {
  // 根据宣讲内容生成相关的模拟消息
  const generateContextualMessages = () => {
    const baseMessages = []

    if (lectureInfo) {
      // 基于大学名称的通用问题
      baseMessages.push(
        { username: '学生小李', content: `老师好！请问${lectureInfo.universityName}的录取分数线大概多少？` }
      )

      // 基于宣讲标题的具体问题
      if (lectureInfo.title.includes('工科')) {
        baseMessages.push(
          { username: '家长王先生', content: '想知道工科专业的就业情况如何' }
        )
        baseMessages.push(
          { username: '高三学生', content: '请问工科专业对数学要求高吗？' }
        )
      }

      if (lectureInfo.title.includes('医学院') || lectureInfo.title.includes('医学')) {
        baseMessages.push(
          { username: '学生小张', content: '医学院的专业课程设置怎么样？' }
        )
        baseMessages.push(
          { username: '家长李女士', content: '想了解一下医学专业的就业前景' }
        )
      }

      if (lectureInfo.title.includes('文科') || lectureInfo.title.includes('人文社科')) {
        baseMessages.push(
          { username: '文科生小王', content: '文科专业的考研率高吗？' }
        )
      }

      if (lectureInfo.title.includes('国际项目')) {
        baseMessages.push(
          { username: '学生小陈', content: '国际交流项目的费用大概是多少？' }
        )
      }

      // 通用问题
      baseMessages.push(
        { username: '赵同学', content: `${lectureInfo.universityName}的校园环境怎么样？` }
      )
    } else {
      // 默认消息（当找不到宣讲信息时）
      baseMessages.push(
        { username: '学生小李', content: '老师好！请问录取要求是什么？' },
        { username: '家长王先生', content: '想知道专业的就业情况' }
      )
    }

    return baseMessages
  }

  const sampleMessages = generateContextualMessages()
  const colors = ['#FF7800', '#4CAF50', '#2196F3', '#9C27B0', '#FF5722']

  const interval = setInterval(() => {
    if (Math.random() < 0.3) { // 30%概率有新消息
      const msg = sampleMessages[Math.floor(Math.random() * sampleMessages.length)]
      const message = {
        id: Date.now(),
        type: 'user',
        username: msg.username,
        avatar: `https://via.placeholder.com/40x40/${colors[Math.floor(Math.random() * colors.length)]}/FFFFFF?text=${msg.username[0]}`,
        content: msg.content,
        color: colors[Math.floor(Math.random() * colors.length)],
        time: Date.now()
      }
      chatMessages.value.push(message)

      nextTick(() => {
        if (chatContainer.value) {
          chatContainer.value.scrollTop = chatContainer.value.scrollHeight
        }
      })
    }
  }, 8000)

  onUnmounted(() => clearInterval(interval))
}

// 生命周期
onMounted(() => {
  // 初始化数据
  initializeData()

  // 初始化页面
  console.log('直播间已加载:', lectureData.value.title)

  // 添加全屏事件监听
  document.addEventListener('fullscreenchange', handleFullscreenChange)
  document.addEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.addEventListener('mozfullscreenchange', handleFullscreenChange)
  document.addEventListener('MSFullscreenChange', handleFullscreenChange)

  // 添加键盘事件监听
  document.addEventListener('keydown', handleEscapeKey)
})

onUnmounted(() => {
  // 清理事件监听
  document.removeEventListener('fullscreenchange', handleFullscreenChange)
  document.removeEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.removeEventListener('mozfullscreenchange', handleFullscreenChange)
  document.removeEventListener('MSFullscreenChange', handleFullscreenChange)
  document.removeEventListener('keydown', handleEscapeKey)
})
</script>

<style scoped>
.live-container {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  background: #F5F5F7;
}

/* 直播页面标题 */
.live-page-title {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  padding: 16px 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  box-shadow: 0 2px 12px rgba(255, 120, 0, 0.15);
}

.title-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
  max-width: 1400px;
  margin: 0 auto;
}

.back-button {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: rgba(255,255,255,0.2);
  border: none;
  cursor: pointer;
  border-radius: 6px;
  transition: all 0.2s;
  color: white;
}

.back-button:hover {
  background: rgba(255,255,255,0.3);
  transform: translateX(-2px);
}

.title-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.page-title {
  font-size: 20px;
  font-weight: 700;
  margin: 0;
  color: white;
}

.subtitle {
  font-size: 14px;
  opacity: 0.9;
  font-weight: 500;
}

.viewers {
  background: rgba(255,255,255,0.2);
  padding: 4px 12px;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
}

.back-button {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: transparent;
  border: none;
  cursor: pointer;
  border-radius: 6px;
  transition: background 0.2s;
}

.back-button:hover {
  background: #F5F5F7;
}

.live-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.university-logo img {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #FF7800;
}

.lecture-info h2 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
}

.lecture-meta {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #666;
}

.separator {
  color: #DDD;
}

.status.live {
  color: #FF4D4F;
  font-weight: 600;
}

.status.offline {
  color: #999;
}

/* 主要内容 */
.live-main {
  margin-top: 64px;
  display: flex;
  gap: 20px;
  max-width: 1400px;
  padding: 20px;
  margin-left: auto;
  margin-right: auto;
  flex: 1;
  transition: margin-top 0.3s ease;
}

/* 全屏模式下的样式调整 */
.live-container:fullscreen .live-main {
  margin-top: 0;
  padding: 0;
  max-width: 100%;
  height: 100vh;
  gap: 0;
}

.live-container:fullscreen .live-page-title {
  display: none;
}

.live-container:fullscreen .video-section {
  height: 100vh;
}

.live-container:fullscreen .video-player {
  height: 100vh;
  padding-bottom: 0;
}

.live-container:fullscreen .video-background {
  background: #000;
}

.live-container:fullscreen .interaction-section {
  position: fixed;
  bottom: 0;
  right: 0;
  width: 320px;
  height: 60vh;
  background: rgba(255,255,255,0.95);
  backdrop-filter: blur(10px);
}

.live-container:fullscreen .sidebar {
  position: fixed;
  bottom: 0;
  right: 0;
  width: 320px;
  height: 60vh;
  background: rgba(255,255,255,0.95);
  backdrop-filter: blur(10px);
}

.live-container:-webkit-full-screen .live-main,
.live-container:-moz-full-screen .live-main,
.live-container:-ms-fullscreen .live-main {
  margin-top: 0;
  padding: 0;
  max-width: 100%;
  height: 100vh;
}

.live-container:-webkit-full-screen .page-title-bar,
.live-container:-moz-full-screen .page-title-bar,
.live-container:-ms-fullscreen .page-title-bar {
  display: none;
}

.live-container:-webkit-full-screen .live-header,
.live-container:-moz-full-screen .live-header,
.live-container:-ms-fullscreen .live-header {
  position: fixed;
  top: 0;
  background: rgba(0,0,0,0.9);
}

/* 视频区域 */
.video-section {
  flex: 1;
  min-width: 0;
}

.video-container {
  position: relative;
  background: black;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 8px 32px rgba(0,0,0,0.12);
}

.video-player {
  position: relative;
  width: 100%;
  padding-bottom: 56.25%; /* 16:9 宽高比 */
  background: #000;
}

.video-background {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  display: flex;
  align-items: center;
  justify-content: center;
}

.video-background img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  opacity: 0.8;
}

.video-controls {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  text-align: center;
}

.play-button {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px 32px;
  background: rgba(0,0,0,0.8);
  color: white;
  border: none;
  border-radius: 50px;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.3s;
}

.play-button:hover {
  background: rgba(255,120,0,0.9);
  transform: scale(1.05);
}

.live-indicator {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: rgba(255,255,255,0.9);
  border-radius: 20px;
  font-size: 14px;
  font-weight: 600;
}

.live-dot {
  width: 8px;
  height: 8px;
  background: #FF4D4F;
  border-radius: 50%;
  animation: pulse 1.5s infinite;
}

@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

.quality-btn {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 4px 8px;
  background: #FF7800;
  color: white;
  border: none;
  border-radius: 12px;
  font-size: 12px;
  cursor: pointer;
  margin-left: 12px;
}

.viewer-count {
  position: absolute;
  top: 20px;
  right: 20px;
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  background: rgba(0,0,0,0.6);
  color: white;
  border-radius: 16px;
  font-size: 12px;
}

.fullscreen-btn {
  position: absolute;
  bottom: 20px;
  right: 20px;
  width: 40px;
  height: 40px;
  background: rgba(0,0,0,0.6);
  color: white;
  border: none;
  border-radius: 50%;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
}

.quality-panel {
  position: absolute;
  top: 50%;
  right: 20px;
  transform: translateY(-50%);
  background: white;
  border-radius: 8px;
  box-shadow: 0 4px 16px rgba(0,0,0,0.15);
  z-index: 100;
}

.quality-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 16px;
  cursor: pointer;
  transition: background 0.2s;
}

.quality-item:hover {
  background: #F5F5F7;
}

.quality-item.active {
  background: #FFF4E6;
  color: #FF7800;
}

/* 视频信息栏 */
.video-info-bar {
  background: white;
  padding: 16px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 12px;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.info-left h3 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
}

.video-meta {
  font-size: 14px;
  color: #666;
}

.info-right {
  display: flex;
  gap: 12px;
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: white;
  border: 1px solid #E5E5E5;
  border-radius: 20px;
  color: #666;
  cursor: pointer;
  transition: all 0.3s;
}

.action-btn:hover {
  border-color: #FF7800;
  color: #FF7800;
}

.action-btn.active {
  background: #FF7800;
  color: white;
  border-color: #FF7800;
}

/* 互动区域 */
.interaction-section {
  display: flex;
  gap: 20px;
  flex: 1;
  min-width: 0;
}

.chat-section {
  flex: 1;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  display: flex;
  flex-direction: column;
  height: 600px;
}

.chat-header {
  padding: 16px;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.chat-header h3 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.chat-tools {
  display: flex;
  gap: 8px;
}

.tool-btn {
  width: 32px;
  height: 32px;
  background: transparent;
  border: none;
  color: #666;
  cursor: pointer;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s;
}

.tool-btn:hover {
  background: #F5F5F7;
  color: #333;
}

.chat-messages {
  flex: 1;
  padding: 16px;
  overflow-y: auto;
  scroll-behavior: smooth;
}

.chat-message {
  margin-bottom: 12px;
}

.system-message {
  text-align: center;
  color: #999;
  font-size: 12px;
  padding: 4px 0;
}

.user-message {
  display: flex;
  gap: 8px;
}

.user-avatar img {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  object-fit: cover;
}

.message-content {
  flex: 1;
  min-width: 0;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.username {
  font-size: 12px;
  font-weight: 600;
}

.timestamp {
  font-size: 11px;
  color: #999;
}

.message-text {
  font-size: 14px;
  color: #333;
  line-height: 1.4;
  word-wrap: break-word;
}

/* 输入区域 */
.chat-input-area {
  padding: 16px;
  border-top: 1px solid #F0F0F0;
}

.emoji-panel {
  margin-bottom: 8px;
  padding: 8px;
  background: #F8F8F8;
  border-radius: 8px;
}

.emoji-grid {
  display: grid;
  grid-template-columns: repeat(10, 1fr);
  gap: 4px;
}

.emoji-item {
  text-align: center;
  padding: 4px;
  cursor: pointer;
  border-radius: 4px;
  transition: background 0.2s;
}

.emoji-item:hover {
  background: #E8E8E8;
}

.input-container {
  display: flex;
  align-items: center;
  gap: 8px;
}

.emoji-btn {
  width: 32px;
  height: 32px;
  background: #F5F5F7;
  border: none;
  border-radius: 50%;
  font-size: 16px;
  cursor: pointer;
}

.message-input {
  flex: 1;
  padding: 8px 12px;
  border: 1px solid #E5E5E5;
  border-radius: 16px;
  outline: none;
  font-size: 14px;
  transition: border-color 0.3s;
}

.message-input:focus {
  border-color: #FF7800;
}

.send-btn {
  width: 32px;
  height: 32px;
  background: #FF7800;
  border: none;
  border-radius: 50%;
  color: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s;
}

.send-btn:disabled {
  background: #CCC;
  cursor: not-allowed;
}

/* 侧栏 */
.sidebar {
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.host-card, .stats-card, .recommend-card {
  background: white;
  border-radius: 8px;
  padding: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.host-avatar img {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  object-fit: cover;
  margin-bottom: 12px;
  border: 2px solid #FF7800;
}

.host-info h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 8px 0;
}

.host-desc {
  font-size: 13px;
  color: #666;
  line-height: 1.4;
  margin: 0 0 12px 0;
}

.follow-btn {
  width: 100%;
  padding: 8px;
  background: white;
  border: 1px solid #FF7800;
  color: #FF7800;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 600;
  transition: all 0.3s;
}

.follow-btn.active {
  background: #FF7800;
  color: white;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
  margin-top: 12px;
}

.stat-item {
  text-align: center;
}

.stat-number {
  font-size: 18px;
  font-weight: 700;
  color: #333;
}

.stat-label {
  font-size: 12px;
  color: #666;
  margin-top: 2px;
}

.recommend-item {
  display: flex;
  gap: 8px;
  padding: 8px 0;
  cursor: pointer;
  transition: background 0.2s;
  border-radius: 4px;
}

.recommend-item:hover {
  background: #F5F5F7;
}

.recommend-cover {
  width: 80px;
  height: 60px;
  border-radius: 6px;
  object-fit: cover;
}

.recommend-info {
  flex: 1;
  min-width: 0;
}

.recommend-info h5 {
  font-size: 13px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
  line-height: 1.3;
}

.recommend-info p {
  font-size: 12px;
  color: #666;
  margin: 0 0 4px 0;
}

.recommend-status {
  font-size: 11px;
  padding: 2px 6px;
  border-radius: 10px;
}

.recommend-status.upcoming {
  background: #FFF1F0;
  color: #FF4D4F;
}

.recommend-status.registering {
  background: #F6FFED;
  color: #52C41A;
}


/* 响应式设计 */
@media (max-width: 1200px) {
  .live-main {
    flex-direction: column;
  }

  .sidebar {
    width: 100%;
    flex-direction: row;
    overflow-x: auto;
  }

  .host-card, .stats-card, .recommend-card {
    min-width: 280px;
  }
}

@media (max-width: 768px) {
  .header-content {
    padding: 0 12px;
  }

  .live-main {
    padding: 12px;
    gap: 12px;
  }

  .interaction-section {
    flex-direction: column;
  }

  .chat-section {
    height: 400px;
  }

  .sidebar {
    width: 100%;
    flex-direction: column;
  }

  .lecture-info h2 {
    font-size: 16px;
  }

  .emoji-grid {
    grid-template-columns: repeat(6, 1fr);
  }
}

/* 错误状态样式 */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
  min-height: 400px;
  background-color: #f5f5f7;
}

.error-icon {
  font-size: 64px;
  color: #FF7800;
  margin-bottom: 20px;
}

.error-container h2 {
  color: #333333;
  margin: 0 0 12px 0;
  font-size: 24px;
  font-weight: 600;
}

.error-container p {
  color: #666666;
  margin: 0 0 24px 0;
  font-size: 16px;
  line-height: 1.5;
}
</style>