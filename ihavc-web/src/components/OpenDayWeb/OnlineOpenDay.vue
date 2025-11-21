<template>
  <div class="online-open-day">
    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <div class="loading-spinner"></div>
      <p>正在加载线上开放日...</p>
    </div>

    <!-- 主要内容 -->
    <div v-else class="container">
      <!-- 学院信息头部 -->
      <div class="college-header">
        <div class="college-info">
          <h1 class="college-name">{{ collegeData.name }}</h1>
          <p class="college-major">{{ collegeData.majorDirection }}</p>
          <div class="college-details">
            <div class="detail-item">
              <el-icon><User /></el-icon>
              <span>院长：{{ collegeData.dean }}</span>
            </div>
            <div class="detail-item">
              <el-icon><UserFilled /></el-icon>
              <span>学生人数：{{ collegeData.studentCount }}</span>
            </div>
            <div class="detail-item">
              <el-icon><Star /></el-icon>
              <span>优势专业：{{ collegeData.topMajors }}</span>
            </div>
          </div>
        </div>
        <div class="college-status">
          <span class="status-badge" :class="collegeData.statusClass">
            {{ collegeData.status }}
          </span>
        </div>
      </div>

      <!-- 线上开放日模式选择 -->
      <div class="mode-selection">
        <div class="mode-tabs">
          <button
            class="tab-btn"
            :class="{ active: activeMode === 'video' }"
            @click="setActiveMode('video')"
          >
            <el-icon><VideoPlay /></el-icon>
            <span>视频讲座</span>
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
        <!-- 视频讲座模式 -->
        <div v-if="activeMode === 'video'" class="video-mode">
          <div class="video-container">
            <div class="video-player">
              <video
                ref="videoRef"
                :src="videoUrl"
                controls
                autoplay
                @play="handlePlay"
                @pause="handlePause"
                poster="/images/video-poster.jpg"
              />
            </div>
            <div class="video-info">
              <h3>正在播放：{{ collegeData.name }}开放日视频</h3>
              <div class="video-stats">
                <span class="viewers">{{ onlineUsers }} 人在线</span>
                <span class="likes">{{ likes }} 赞</span>
              </div>
            </div>
          </div>

          <!-- 实时聊天 -->
          <div class="chat-panel">
            <div class="chat-header">
              <h4>实时互动</h4>
            </div>
            <div class="chat-messages" ref="chatMessagesRef">
              <div
                v-for="message in messages"
                :key="message.id"
                class="message"
                :class="message.type"
              >
                <span class="user">{{ message.user }}:</span>
                <span class="content">{{ message.content }}</span>
                <span class="time">{{ message.time }}</span>
              </div>
            </div>
            <div class="chat-input">
              <el-input
                v-model="messageInput"
                placeholder="输入消息..."
                @keyup.enter="sendMessage"
              >
                <template #append>
                  <el-button @click="sendMessage">发送</el-button>
                </template>
              </el-input>
            </div>
          </div>
        </div>

        <!-- 在线聊天模式 -->
        <div v-else-if="activeMode === 'chat'" class="chat-mode">
          <div class="chat-interface">
            <div class="online-users">
              <h4>在线用户 ({{ onlineUsers }})</h4>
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
                  v-for="message in messages"
                  :key="message.id"
                  class="message"
                  :class="message.type"
                >
                  <div class="message-header">
                    <span class="user">{{ message.user }}</span>
                    <span class="role">{{ message.role }}</span>
                    <span class="time">{{ message.time }}</span>
                  </div>
                  <div class="message-content">{{ message.content }}</div>
                </div>
              </div>
              <div class="chat-input">
                <el-input
                  v-model="messageInput"
                  placeholder="输入消息..."
                  @keyup.enter="sendMessage"
                >
                  <template #append>
                    <el-button @click="sendMessage">发送</el-button>
                  </template>
                </el-input>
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
              <h3>正在播放：{{ collegeData.name }}开放日音频</h3>
              <div class="voice-stats">
                <span class="listeners">{{ onlineUsers }} 人收听</span>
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

      <!-- 预约信息 -->
      <div class="appointment-info">
        <h3>预约参观信息</h3>
        <div class="appointment-details">
          <div class="detail-item">
            <el-icon><Calendar /></el-icon>
            <span>开放时间：{{ collegeData.openDayTime || '周末全天' }}</span>
          </div>
          <!-- <div class="detail-item">
            <el-icon><LocationInformation /></el-icon>
            <span>地点：{{ collegeData.location || '线上开放日' }}</span>
          </div> -->
          <div class="detail-item">
            <el-icon><User /></el-icon>
            <span>联系人：{{ collegeData.contact || '招生办' }}</span>
          </div>
        </div>
        <button
          class="appointment-btn"
          :class="{ registered: isRegistered }"
          @click="handleAppointment"
        >
          {{ isRegistered ? '已预约' : '立即预约' }}
        </button>
      </div>
    </div>

    <!-- 错误状态 -->
    <div v-else class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到学院信息</h2>
      <p>抱歉，我们无法找到该学院的开放日信息。</p>
      <el-button type="primary" @click="router.back()">
        返回上一页
      </el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  User,
  UserFilled,
  Star,
  VideoPlay,
  ChatDotRound,
  Microphone,
  Calendar,
  LocationInformation,
  Warning
} from '@element-plus/icons-vue'

const router = useRouter()
const route = useRoute()

// Props
const props = defineProps({
  collegeId: {
    type: [String, Number],
    required: true
  }
})

// 响应式数据
const loading = ref(true)
const activeMode = ref('video')
const collegeData = ref({})
const isRegistered = ref(false)
const onlineUsers = ref(156)
const likes = ref(89)
const messageInput = ref('')
const voiceMessageInput = ref('')
const isRecording = ref(false)
const currentTime = ref(0)
const duration = ref(0)

// 媒体引用
const videoRef = ref(null)
const audioRef = ref(null)
const chatMessagesRef = ref(null)

// 模拟数据
const messages = ref([
  {
    id: 1,
    user: '张同学',
    type: 'student',
    content: '请问这个专业的录取分数线是多少？',
    time: '14:25'
  },
  {
    id: 2,
    user: '李教授',
    type: 'teacher',
    content: '您好，去年录取分数线大约在580分左右，具体要看今年的情况。',
    time: '14:26'
  },
  {
    id: 3,
    user: '王家长',
    type: 'parent',
    content: '就业情况怎么样？',
    time: '14:28'
  }
])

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

const videoUrl = ref('https://example.com/college-intro.mp4')
const audioUrl = ref('https://example.com/college-intro.mp3')

// 方法
const findCollegeData = () => {
  // 模拟获取学院数据
  return {
    id: props.collegeId,
    name: route.query.college || '计算机科学与技术学院',
    majorDirection: '计算机科学、软件工程、人工智能',
    dean: '张教授',
    studentCount: '1200+',
    topMajors: '计算机科学与技术、软件工程',
    status: '进行中',
    statusClass: 'status-active',
    description: '我院致力于培养高水平的计算机专业人才...',
    openDayTime: '2024年3月20日 09:00-17:00',
    location: '线上直播',
    contact: '张老师 138-0000-0000'
  }
}

const setActiveMode = (mode) => {
  activeMode.value = mode
}

const handlePlay = () => {
  console.log('视频开始播放')
}

const handlePause = () => {
  console.log('视频暂停')
}

const handleAudioPlay = () => {
  console.log('音频开始播放')
}

const handleAudioPause = () => {
  console.log('音频暂停')
}

const sendMessage = () => {
  if (!messageInput.value.trim()) return

  const newMessage = {
    id: messages.value.length + 1,
    user: '我',
    type: 'student',
    content: messageInput.value,
    time: new Date().toLocaleTimeString('zh-CN', { hour: '2-digit', minute: '2-digit' })
  }

  messages.value.push(newMessage)
  messageInput.value = ''

  // 滚动到底部
  nextTick(() => {
    if (chatMessagesRef.value) {
      chatMessagesRef.value.scrollTop = chatMessagesRef.value.scrollHeight
    }
  })

  ElMessage.success('消息发送成功')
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

const handleAppointment = () => {
  isRegistered.value = !isRegistered.value
  ElMessage.success(isRegistered.value ? '预约成功！' : '取消预约')
}

// 模拟实时数据更新
let updateInterval = null

// 生命周期
onMounted(() => {
  setTimeout(() => {
    collegeData.value = findCollegeData()
    loading.value = false
  }, 800)

  // 模拟实时数据更新
  updateInterval = setInterval(() => {
    onlineUsers.value = Math.max(100, onlineUsers.value + Math.floor(Math.random() * 11) - 5)
    likes.value = Math.max(50, likes.value + Math.floor(Math.random() * 5))
  }, 5000)
})

onUnmounted(() => {
  if (updateInterval) {
    clearInterval(updateInterval)
  }
})
</script>

<style scoped>
.online-open-day {
  background-color: #F8F8F8;
  min-height: 100vh;
  padding: 24px 0;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
}

/* 加载状态 */
.loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 400px;
}

.loading-spinner {
  width: 50px;
  height: 50px;
  border: 3px solid #f3f3f3;
  border-top: 3px solid #FF7800;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-bottom: 16px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

/* 学院信息头部 */
.college-header {
  background: white;
  border-radius: 12px;
  padding: 32px;
  margin-bottom: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
}

.college-info h1 {
  font-size: 28px;
  font-weight: bold;
  color: #333333;
  margin-bottom: 8px;
}

.college-major {
  font-size: 18px;
  color: #666666;
  margin-bottom: 16px;
}

.college-details {
  display: flex;
  gap: 24px;
  flex-wrap: wrap;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #666666;
}

.detail-item .el-icon {
  color: #FF7800;
}

.status-badge {
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 14px;
  font-weight: 600;
  white-space: nowrap;
}

.status-active {
  background: linear-gradient(135deg, #52C41A, #73D13D);
  color: white;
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
  background: #000;
  border-radius: 8px;
  overflow: hidden;
  position: relative;
}

.video-player video {
  width: 100%;
  height: 400px;
  object-fit: cover;
}

.video-info {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  background: linear-gradient(transparent, rgba(0,0,0,0.8));
  color: white;
  padding: 20px;
}

.video-info h3 {
  margin-bottom: 8px;
}

.video-stats {
  display: flex;
  gap: 16px;
  font-size: 14px;
}

.chat-panel {
  background: #FAFAFA;
  border-radius: 8px;
  padding: 16px;
  display: flex;
  flex-direction: column;
  height: 400px;
}

.chat-header h4 {
  margin: 0 0 16px 0;
  color: #333333;
}

.chat-messages {
  flex: 1;
  overflow-y: auto;
  margin-bottom: 16px;
}

.message {
  margin-bottom: 12px;
  padding: 8px 12px;
  background: white;
  border-radius: 6px;
  font-size: 14px;
}

.message.user {
  background: #E6F7FF;
  margin-left: 20px;
}

.message.teacher {
  background: #F6FFED;
  border-left: 3px solid #52C41A;
}

.message .user {
  font-weight: 600;
  color: #FF7800;
  margin-right: 8px;
}

.message .content {
  color: #333333;
}

.message .time {
  font-size: 12px;
  color: #999999;
  margin-left: 8px;
}

/* 聊天模式 */
.chat-mode {
  display: grid;
  grid-template-columns: 300px 1fr;
  gap: 24px;
  height: 500px;
}

.online-users {
  background: #FAFAFA;
  border-radius: 8px;
  padding: 16px;
}

.online-users h4 {
  margin: 0 0 16px 0;
  color: #333333;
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
}

.user-item.active {
  border-left: 3px solid #52C41A;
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
}

.user-info {
  flex: 1;
}

.user-name {
  display: block;
  font-weight: 600;
  font-size: 14px;
  color: #333333;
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
}

.user-status.online {
  background: #52C41A;
}

.chat-main {
  display: flex;
  flex-direction: column;
  height: 100%;
}

.chat-main .chat-messages {
  flex: 1;
  background: #FAFAFA;
  border-radius: 8px;
  padding: 16px;
  overflow-y: auto;
  margin-bottom: 16px;
}

.chat-main .message {
  margin-bottom: 16px;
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

/* 预约信息 */
.appointment-info {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.appointment-info h3 {
  margin-bottom: 16px;
  color: #333333;
}

.appointment-details {
  display: flex;
  flex-wrap: wrap;
  gap: 24px;
  margin-bottom: 24px;
}

.appointment-btn {
  padding: 12px 32px;
  border: none;
  border-radius: 6px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  background: #FF7800;
  color: white;
}

.appointment-btn:hover {
  background: #FF6B00;
}

.appointment-btn.registered {
  background: #F0F0F0;
  color: #999999;
  cursor: not-allowed;
}

/* 错误状态 */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 400px;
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

/* 响应式设计 */
@media (max-width: 768px) {
  .container {
    padding: 0 12px;
  }

  .college-header {
    flex-direction: column;
    gap: 16px;
  }

  .mode-tabs {
    flex-direction: column;
  }

  .video-mode {
    grid-template-columns: 1fr;
  }

  .chat-mode {
    grid-template-columns: 1fr;
  }

  .college-details {
    flex-direction: column;
    gap: 12px;
  }

  .appointment-details {
    flex-direction: column;
    gap: 12px;
  }
}
</style>