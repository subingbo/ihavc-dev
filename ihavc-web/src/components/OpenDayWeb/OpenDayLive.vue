<template>
  <div class="live-container">
    <!-- 错误状态 -->
    <div v-if="!collegeInfo" class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到学院信息</h2>
      <p>抱歉，我们无法找到ID为 {{ collegeId }} 的学院信息。</p>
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
            <span>返回开放日详情</span>
          </div>
          <div class="title-info" v-if="data">
            <h1 class="page-title">{{ data.sessionInfo.title }}</h1>
            <span class="subtitle">{{ data.universityInfo.name }} - {{ data.collegeInfo.name }}</span>
            <span class="viewers">{{ data.sessionInfo.viewerCount || viewerCount }}人观看</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 功能选项卡 -->
    <div class="live-main">
      <!-- 选项卡导航 -->
      <div class="mode-selection">
        <div class="mode-tabs">
          <button
            class="tab-btn"
            :class="{ active: activeMode === 'video' }"
            @click="setActiveMode('video')"
          >
            <el-icon><VideoPlay /></el-icon>
            <span>视频直播</span>
          </button>
          <button
            class="tab-btn"
            :class="{ active: activeMode === 'chat' }"
            @click="setActiveMode('chat')"
          >
            <el-icon><ChatDotRound /></el-icon>
            <span>在线聊天</span>
          </button>
          <button
            class="tab-btn"
            :class="{ active: activeMode === 'voice' }"
            @click="setActiveMode('voice')"
          >
            <el-icon><Microphone /></el-icon>
            <span>语音讲座</span>
          </button>
        </div>
      </div>

      <!-- 内容展示区域 -->
      <div class="content-area">
        <!-- 视频直播模式 -->
        <div v-if="activeMode === 'video'" class="video-mode">
          <div class="video-section">
            <div class="video-container">
              <!-- 模拟视频播放器 -->
              <div class="video-player" :class="{ 'live-active': isLive }">
                <!-- 视频背景或封面 -->
                <div class="video-background" v-if="data">
                  <img v-if="!isLive" :src="defaultCover" :alt="data.sessionInfo.title" />
                </div>

                <!-- 播放控制按钮 -->
                <div class="video-controls">
                  <button v-if="!isLive" class="play-button" @click="startLive">
                    <el-icon><VideoPlay /></el-icon>
                    <span>立即观看</span>
                  </button>
                  <div v-else class="live-indicator">
                    <div class="live-dot"></div>
                    <span>正在直播</span>
                  </div>
                </div>
              </div>

              <!-- 视频信息栏 -->
              <div class="video-info-bar">
                <div class="video-info" v-if="data">
                  <h3>{{ data.sessionInfo.title }}</h3>
                  <p class="video-description">{{ data.sessionInfo.description }}</p>
                </div>
                <div class="video-stats" v-if="data">
                  <div class="stat-item">
                    <el-icon><View /></el-icon>
                    <span>{{ data.sessionInfo.viewerCount || viewerCount }}</span>
                  </div>
                  <div class="stat-item">
                    <el-icon><Star /></el-icon>
                    <span>{{ data.sessionInfo.likeCount || likeCount }}</span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 实时聊天 -->
          <div class="chat-panel">
            <div class="chat-header">
              <h4>实时互动</h4>
              <div class="online-users">
                <div class="online-indicator"></div>
                <span>{{ onlineUserCount }}人在线</span>
              </div>
            </div>
            <div class="chat-messages" ref="chatMessagesRef">
              <div
                v-for="(message, index) in chatMessages"
                :key="index"
                class="chat-message"
                :class="{ 'system-message': message.type === 'system' }"
              >
                <div v-if="message.type !== 'system'" class="user-avatar">
                  <el-avatar :size="32" :src="message.avatar" />
                </div>
                <div class="message-content">
                  <div v-if="message.type !== 'system'" class="message-header">
                    <span class="username">{{ message.username }}</span>
                    <span class="timestamp">{{ formatTime(message.timestamp) }}</span>
                  </div>
                  <div class="message-text">{{ message.content }}</div>
                </div>
              </div>
            </div>
            <div class="chat-input-area">
              <div class="input-container">
                <el-input
                  v-model="messageInput"
                  type="textarea"
                  :rows="2"
                  placeholder="说点什么..."
                  class="message-input"
                  @keyup.ctrl.enter="sendMessage"
                />
                <div class="input-actions">
                  <button class="send-button" @click="sendMessage" :disabled="!messageInput.trim()">
                    发送
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 在线聊天模式 -->
        <div v-else-if="activeMode === 'chat'" class="chat-mode">
          <div class="chat-interface">
            <div class="online-users">
              <h4>在线用户 ({{ onlineUserCount }})</h4>
              <div class="user-list">
                <div
                  v-for="user in onlineUserList"
                  :key="user.id"
                  class="user-item"
                  :class="{ active: user.isOnline }"
                >
                  <div class="user-avatar">
                    <el-icon><User /></el-icon>
                  </div>
                  <div class="user-info">
                    <span class="user-name">{{ user.name }}</span>
                    <span class="user-role">{{ user.role }}</span>
                  </div>
                  <div class="user-status" :class="{ online: user.isOnline }"></div>
                </div>
              </div>
            </div>

            <div class="chat-main">
              <div class="chat-messages" ref="chatMessagesRef">
                <div
                  v-for="(message, index) in chatMessages"
                  :key="index"
                  class="chat-message"
                  :class="{ 'system-message': message.type === 'system' }"
                >
                  <div v-if="message.type !== 'system'" class="user-avatar">
                    <el-avatar :size="32" :src="message.avatar" />
                  </div>
                  <div class="message-content">
                    <div v-if="message.type !== 'system'" class="message-header">
                      <span class="username">{{ message.username }}</span>
                      <span class="timestamp">{{ formatTime(message.timestamp) }}</span>
                    </div>
                    <div class="message-text">{{ message.content }}</div>
                  </div>
                </div>
              </div>
              <div class="chat-input-area">
                <div class="input-container">
                  <el-input
                    v-model="messageInput"
                    type="textarea"
                    :rows="2"
                    placeholder="说点什么..."
                    class="message-input"
                    @keyup.ctrl.enter="sendMessage"
                  />
                  <div class="input-actions">
                    <button class="send-button" @click="sendMessage" :disabled="!messageInput.trim()">
                      发送
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 语音讲座模式 -->
        <div v-else-if="activeMode === 'voice'" class="voice-mode">
          <div class="voice-container">
            <div class="audio-player">
              <audio
                ref="audioRef"
                :src="audioUrl"
                controls
                autoplay
                @play="handleAudioPlay"
                @pause="handleAudioPause"
              />
            </div>
            <div class="voice-info">
              <h3>正在播放：{{ data ? data.sessionInfo.title : '开放日语音讲座' }}</h3>
              <div class="voice-stats">
                <span class="listeners">{{ onlineUserCount }} 人收听</span>
                <span class="duration">{{ formatDuration(currentTime) }} / {{ formatDuration(duration) }}</span>
              </div>
            </div>
          </div>

          <!-- 语音聊天 -->
          <div class="voice-chat">
            <div class="voice-messages">
              <div
                v-for="message in voiceMessages"
                :key="message.id"
                class="voice-message"
              >
                <div class="message-header">
                  <span class="user">{{ message.user }}</span>
                  <span class="time">{{ message.time }}</span>
                </div>
                <div class="message-content">{{ message.content }}</div>
              </div>
            </div>
            <div class="voice-input">
              <el-input
                v-model="voiceMessageInput"
                placeholder="输入文字消息或点击录音..."
                @keyup.enter="sendVoiceMessage"
              >
                <template #append>
                  <el-button
                    :type="isRecording ? 'danger' : 'primary'"
                    @click="toggleRecording"
                  >
                    <el-icon><Microphone /></el-icon>
                    {{ isRecording ? '停止录音' : '录音' }}
                  </el-button>
                </template>
              </el-input>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 学院信息展示 -->
    <div class="college-info-section">
      <div class="container">
        <div class="info-grid">
          <div class="info-card" v-if="data">
            <div class="info-icon">
              <el-icon><School /></el-icon>
            </div>
            <div class="info-content">
              <h4>学院名称</h4>
              <p>{{ data.collegeInfo.name }}</p>
            </div>
          </div>

          <div class="info-card" v-if="data">
            <div class="info-icon">
              <el-icon><User /></el-icon>
            </div>
            <div class="info-content">
              <h4>院长</h4>
              <p>{{ data.collegeInfo.dean }}</p>
            </div>
          </div>

          <div class="info-card" v-if="data">
            <div class="info-icon">
              <el-icon><UserFilled /></el-icon>
            </div>
            <div class="info-content">
              <h4>学生人数</h4>
              <p>{{ data.collegeInfo.studentCount }}</p>
            </div>
          </div>

          <div class="info-card" v-if="data">
            <div class="info-icon">
              <el-icon><Star /></el-icon>
            </div>
            <div class="info-content">
              <h4>优势专业</h4>
              <p>{{ data.collegeInfo.topMajors }}</p>
            </div>
          </div>
        </div>

        <div class="description-card" v-if="data">
          <h3>学院介绍</h3>
          <p>{{ data.collegeInfo.fullDescription }}</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, onUnmounted, nextTick } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  ArrowLeft,
  Warning,
  VideoPlay,
  ChatDotRound,
  Microphone,
  View,
  Star,
  School,
  User,
  UserFilled
} from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

const router = useRouter()
const route = useRoute()

// Props
const collegeId = computed(() => route.params.collegeId)

// 响应式数据
const activeMode = ref('video')
const isLive = ref(false)
const viewerCount = ref(1234)
const likeCount = ref(567)
const onlineUserCount = ref(89)
const messageInput = ref('')
const voiceMessageInput = ref('')
const isRecording = ref(false)
const currentTime = ref(0)
const duration = ref(0)
const chatMessagesRef = ref(null)
const audioRef = ref(null)

// 学院数据
const collegeInfo = ref(null)

// 从JSON获取学院和直播数据
const findCollegeAndSession = () => {
  for (const university of lectureDataJson.universities) {
    for (const college of university.colleges || []) {
      for (const session of college.liveSessions || []) {
        if (session.id == collegeId.value) {
          return {
            collegeInfo: college,
            sessionInfo: session,
            universityInfo: university
          }
        }
      }
    }
  }
  return null
}

const data = ref(findCollegeAndSession())

const defaultCover = 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg'
const audioUrl = ref('https://example.com/college-intro.mp3')

// 聊天消息
const chatMessages = ref([])

const voiceMessages = ref([
  {
    id: 1,
    user: '主持人',
    content: '欢迎来到我们的线上开放日活动，今天为大家介绍学院的各个专业情况。',
    time: '14:00'
  },
  {
    id: 2,
    user: '招生老师',
    content: '如果大家有任何问题，可以在聊天区留言，我们会及时回复。',
    time: '14:02'
  }
])

const onlineUserList = ref([
  { id: 1, name: '张同学', role: '高中生', isOnline: true },
  { id: 2, name: '李教授', role: '教师', isOnline: true },
  { id: 3, name: '王家长', role: '家长', isOnline: false },
  { id: 4, name: '招生办', role: '官方', isOnline: true }
])

// 方法
const setActiveMode = (mode) => {
  activeMode.value = mode
}

const goBack = () => {
  router.back()
}

const startLive = () => {
  isLive.value = true
  ElMessage.success('直播开始')
  addSystemMessage('直播已开始，欢迎观看！')
}

const sendMessage = () => {
  if (!messageInput.value.trim()) return

  const message = {
    username: '用户' + Math.floor(Math.random() * 1000),
    content: messageInput.value.trim(),
    timestamp: Date.now(),
    avatar: `https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png`,
    type: 'user'
  }

  chatMessages.value.push(message)
  messageInput.value = ''
  scrollToBottom()
}

const addSystemMessage = (content) => {
  const message = {
    content,
    timestamp: Date.now(),
    type: 'system'
  }
  chatMessages.value.push(message)
  scrollToBottom()
}

const formatTime = (timestamp) => {
  return new Date(timestamp).toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit'
  })
}

const scrollToBottom = () => {
  nextTick(() => {
    if (chatMessagesRef.value) {
      chatMessagesRef.value.scrollTop = chatMessagesRef.value.scrollHeight
    }
  })
}

const handleAudioPlay = () => {
  console.log('音频开始播放')
}

const handleAudioPause = () => {
  console.log('音频暂停')
}

const sendVoiceMessage = () => {
  if (!voiceMessageInput.value.trim()) return

  const newMessage = {
    id: voiceMessages.value.length + 1,
    user: '我',
    content: voiceMessageInput.value,
    time: new Date().toLocaleTimeString('zh-CN', { hour: '2-digit', minute: '2-digit' })
  }

  voiceMessages.value.push(newMessage)
  voiceMessageInput.value = ''

  ElMessage.success('消息发送成功')
}

const toggleRecording = () => {
  isRecording.value = !isRecording.value

  if (isRecording.value) {
    ElMessage.info('开始录音...')
  } else {
    ElMessage.success('录音结束，处理中...')
  }
}

const formatDuration = (seconds) => {
  const mins = Math.floor(seconds / 60)
  const secs = Math.floor(seconds % 60)
  return `${mins}:${secs.toString().padStart(2, '0')}`
}


// 根据学院ID获取学院信息
const findCollegeById = (id) => {
  const result = findCollegeAndSession()
  if (result) {
    collegeInfo.value = {
      id: result.collegeInfo.id,
      name: result.collegeInfo.name,
      university: result.universityInfo.name
    }
  }
}

// 生命周期
onMounted(() => {
  findCollegeById(collegeId.value)

  // 添加欢迎消息
  if (data.value) {
    addSystemMessage(`欢迎来到${data.value.universityInfo.name} ${data.value.collegeInfo.name}开放日直播间！`)
  }
})
</script>

<style scoped>
.live-container {
  background-color: #F8F8F8;
  min-height: 100vh;
}

/* 错误状态 */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 50vh;
  text-align: center;
}

.error-icon {
  font-size: 64px;
  color: #FF7800;
  margin-bottom: 16px;
}

.error-container h2 {
  color: #333333;
  font-size: 24px;
  margin-bottom: 12px;
}

.error-container p {
  color: #666666;
  font-size: 16px;
  margin-bottom: 24px;
}

/* 直播页面标题 */
.live-page-title {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  padding: 20px 0;
  color: white;
}

.title-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.back-button {
  display: flex;
  align-items: center;
  gap: 8px;
  color: rgba(255, 255, 255, 0.9);
  cursor: pointer;
  margin-bottom: 12px;
  font-size: 14px;
  transition: color 0.3s;
}

.back-button:hover {
  color: white;
}

.title-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.page-title {
  font-size: 24px;
  font-weight: bold;
  margin: 0;
}

.subtitle {
  font-size: 16px;
  opacity: 0.9;
}

.viewers {
  background: rgba(255, 255, 255, 0.2);
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  white-space: nowrap;
}

/* 主要内容区域 */
.live-main {
  max-width: 1200px;
  margin: 20px auto;
  padding: 0 20px;
}

/* 模式选择 */
.mode-selection {
  background: white;
  border-radius: 12px;
  padding: 24px;
  margin-bottom: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.mode-tabs {
  display: flex;
  background: #F8F8F8;
  border-radius: 8px;
  padding: 4px;
  gap: 4px;
}

.tab-btn {
  flex: 1;
  padding: 16px 24px;
  border: none;
  background: transparent;
  border-radius: 6px;
  font-size: 16px;
  font-weight: 500;
  color: #666666;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

.tab-btn:hover {
  color: #FF7800;
}

.tab-btn.active {
  background: white;
  color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.2);
}

.tab-btn .el-icon {
  font-size: 20px;
}

/* 内容区域 */
.content-area {
  background: white;
  border-radius: 12px;
  padding: 32px;
  margin-bottom: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  min-height: 500px;
}

/* 视频模式 */
.video-mode {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 24px;
}

.video-container {
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.video-player {
  position: relative;
  width: 100%;
  padding-bottom: 56.25%; /* 16:9 比例 */
  background: #000;
}

.video-background {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.video-background img {
  width: 100%;
  height: 100%;
  object-fit: cover;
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
  gap: 8px;
  background: rgba(255, 120, 0, 0.9);
  color: white;
  border: none;
  padding: 12px 24px;
  border-radius: 25px;
  font-size: 16px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s;
}

.play-button:hover {
  background: rgba(255, 120, 0, 1);
  transform: scale(1.05);
}

.live-indicator {
  display: flex;
  align-items: center;
  gap: 8px;
  background: rgba(255, 255, 255, 0.95);
  color: #FF4D4F;
  padding: 8px 16px;
  border-radius: 20px;
  font-weight: 500;
}

.live-dot {
  width: 8px;
  height: 8px;
  background: #FF4D4F;
  border-radius: 50%;
  animation: pulse 1.5s infinite;
}

@keyframes pulse {
  0% { opacity: 1; }
  50% { opacity: 0.5; }
  100% { opacity: 1; }
}

/* 视频信息栏 */
.video-info-bar {
  padding: 16px;
  border-top: 1px solid #F0F0F0;
}

.video-info h3 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
}

.video-description {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
  margin-bottom: 12px;
}

.video-stats {
  display: flex;
  gap: 20px;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  color: #666;
}

.chat-panel {
  background: #FAFAFA;
  border-radius: 8px;
  padding: 16px;
  display: flex;
  flex-direction: column;
  height: 400px;
}

.chat-header {
  padding: 16px;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.chat-header h3 {
  margin: 0;
  font-size: 16px;
  font-weight: 600;
}

.online-users {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  color: #52C41A;
}

.online-indicator {
  width: 6px;
  height: 6px;
  background: #52C41A;
  border-radius: 50%;
}

.chat-messages {
  flex: 1;
  padding: 16px;
  overflow-y: auto;
  max-height: 250px;
}

.chat-message {
  display: flex;
  gap: 8px;
  margin-bottom: 12px;
}

.chat-message.system-message {
  justify-content: center;
}

.chat-message.system-message .message-text {
  background: #F0F0F0;
  color: #666;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
}

.message-content {
  flex: 1;
}

.message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.username {
  font-weight: 500;
  color: #333;
  font-size: 12px;
}

.timestamp {
  font-size: 11px;
  color: #999;
}

.message-text {
  background: #F4F4F4;
  padding: 8px 12px;
  border-radius: 8px;
  font-size: 13px;
  line-height: 1.4;
  word-wrap: break-word;
}

/* 聊天输入区域 */
.chat-input-area {
  padding: 16px;
  border-top: 1px solid #F0F0F0;
}

.input-container {
  display: flex;
  gap: 8px;
  align-items: flex-end;
}

.message-input {
  flex: 1;
}

.input-actions {
  display: flex;
  gap: 8px;
}

.send-button {
  background: #FF7800;
  color: white;
  border: none;
  padding: 8px 16px;
  border-radius: 4px;
  cursor: pointer;
  transition: background 0.3s;
  height: 32px;
}

.send-button:hover:not(:disabled) {
  background: #E65C00;
}

.send-button:disabled {
  background: #D9D9D9;
  cursor: not-allowed;
}

/* 学院信息展示 */
.college-info-section {
  margin-top: 40px;
  padding: 40px 20px;
  background: white;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-bottom: 40px;
}

.info-card {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 20px;
  background: #FAFAFA;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
}

.info-icon {
  width: 48px;
  height: 48px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 20px;
  flex-shrink: 0;
}

.info-content h4 {
  margin: 0 0 4px 0;
  color: #333;
  font-size: 14px;
  font-weight: 600;
}

.info-content p {
  margin: 0;
  color: #666;
  font-size: 13px;
  line-height: 1.4;
}

.description-card {
  background: #FAFAFA;
  padding: 24px;
  border-radius: 8px;
}

.description-card h3 {
  margin: 0 0 16px 0;
  color: #333;
  font-size: 18px;
  font-weight: 600;
}

.description-card p {
  margin: 0;
  color: #666;
  font-size: 14px;
  line-height: 1.8;
}

/* 聊天模式 */
.chat-mode {
  display: flex;
  gap: 24px;
  height: 500px;
}

.chat-interface {
  display: flex;
  gap: 24px;
  width: 100%;
  height: 100%;
}

.online-users {
  background: #FAFAFA;
  border-radius: 8px;
  padding: 16px;
  width: 300px;
  flex-shrink: 0;
  overflow-y: auto;
}

.online-users h4 {
  margin: 0 0 16px 0;
  color: #333333;
  font-size: 16px;
  font-weight: 600;
}

.user-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.user-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px;
  background: white;
  border-radius: 6px;
  transition: all 0.3s ease;
  cursor: pointer;
}

.user-item:hover {
  background: #F0F8FF;
}

.user-item.active {
  border-left: 3px solid #52C41A;
  background: #F6FFED;
}

.user-avatar {
  width: 32px;
  height: 32px;
  background: #FF7800;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 14px;
}

.user-info {
  flex: 1;
  min-width: 0;
}

.user-name {
  display: block;
  font-weight: 600;
  font-size: 14px;
  color: #333333;
  margin-bottom: 2px;
}

.user-role {
  display: block;
  font-size: 12px;
  color: #999999;
}

.user-status {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #D9D9D9;
  flex-shrink: 0;
}

.user-status.online {
  background: #52C41A;
}

.chat-main {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-width: 0;
}

.chat-main .chat-messages {
  flex: 1;
  background: #FAFAFA;
  border-radius: 8px;
  padding: 16px;
  overflow-y: auto;
  margin-bottom: 16px;
}

.chat-main .chat-message {
  margin-bottom: 16px;
}

.chat-main .chat-message:last-child {
  margin-bottom: 0;
}

.chat-main .message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.chat-main .message-header .user {
  font-weight: 600;
  color: #333333;
  font-size: 14px;
}

.chat-main .message-header .role {
  font-size: 12px;
  color: #999999;
  background: #F0F0F0;
  padding: 2px 6px;
  border-radius: 4px;
}

.chat-main .message-content {
  color: #666666;
  line-height: 1.6;
  font-size: 14px;
  word-wrap: break-word;
}

.message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.message-header .user {
  font-weight: 600;
  color: #333333;
}

.message-header .role {
  font-size: 12px;
  color: #999999;
  background: #F0F0F0;
  padding: 2px 6px;
  border-radius: 4px;
}

.message-content {
  color: #666666;
  line-height: 1.6;
}

/* 语音模式 */
.voice-mode {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.voice-container {
  background: #FAFAFA;
  border-radius: 8px;
  padding: 24px;
  text-align: center;
}

.audio-player {
  margin-bottom: 16px;
}

.audio-player audio {
  width: 100%;
  max-width: 600px;
}

.voice-info h3 {
  margin-bottom: 12px;
  color: #333333;
}

.voice-stats {
  display: flex;
  justify-content: center;
  gap: 24px;
  font-size: 14px;
  color: #666666;
}

.voice-chat {
  background: #FAFAFA;
  border-radius: 8px;
  padding: 16px;
}

.voice-messages {
  height: 200px;
  overflow-y: auto;
  margin-bottom: 16px;
}

.voice-message {
  margin-bottom: 12px;
  padding: 8px 12px;
  background: white;
  border-radius: 6px;
}

.voice-message .message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.voice-message .user {
  font-weight: 600;
  color: #333333;
}

.voice-message .time {
  font-size: 12px;
  color: #999999;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .live-main {
    padding: 0 16px;
  }

  .mode-tabs {
    flex-direction: column;
  }

  .video-mode {
    grid-template-columns: 1fr;
  }

  .chat-mode {
    flex-direction: column;
    height: auto;
  }

  .chat-interface {
    flex-direction: column;
    gap: 16px;
  }

  .online-users {
    width: 100%;
    max-height: 200px;
  }

  .chat-container {
    height: 300px;
  }

  .chat-messages {
    max-height: 200px;
  }

  .title-info {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .info-grid {
    grid-template-columns: 1fr;
  }

  .college-info-section {
    padding: 20px 16px;
  }
}
</style>