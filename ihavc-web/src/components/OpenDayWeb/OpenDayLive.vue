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
            <div class="university-info">
              <img
                class="university-logo"
                :src="data.universityInfo.logo"
                :alt="data.universityInfo.name + '校徽'"
                @error="handleLogoError"
              />
              <div class="university-details">
                <h1 class="page-title">{{ data.sessionInfo.title }}</h1>
                <span class="subtitle">{{ data.universityInfo.name }} - {{ data.collegeInfo.name }}</span>
              </div>
            </div>
            <span class="viewers">{{ data.sessionInfo.viewerCount || viewerCount }}人观看</span>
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

        <!-- 顶部内容区域：主内容 + FAQ -->
        <div class="top-content-area">
          <!-- 内容展示区域 -->
          <div class="content-area">
            <!-- 视频直播模式 -->
            <div v-if="activeMode === 'video'" class="video-mode-new">
              <!-- 视频播放区域 -->
              <div class="video-player-section">
                <div class="video-wrapper-new">
                  <!-- 视频播放器 -->
                  <div class="video-player-new" :class="{ 'live-active': isLive }">
                    <!-- 视频背景 -->
                    <div class="video-background-new" v-if="data">
                      <img v-if="!isLive" :src="defaultCover" :alt="data.sessionInfo.title" />
                      <div v-else class="live-background">
                        <div class="live-overlay"></div>
                      </div>
                    </div>

                    <!-- 播放控制 -->
                    <div class="video-controls-new">
                      <button v-if="!isLive && !isQueued" class="play-btn-new" @click="startLive">
                        <div class="play-icon">
                          <el-icon><VideoPlay /></el-icon>
                        </div>
                        <span>立即观看</span>
                      </button>

                      <button v-else-if="!isLive && isQueued" class="queue-btn-new" @click="leaveQueue">
                        <div class="queue-content">
                          <div class="queue-icon">
                            <el-icon><User /></el-icon>
                          </div>
                          <div class="queue-text">
                            <div class="queue-title">排队中...</div>
                            <div class="queue-subtitle">前面还有 {{ queueCount }} 人</div>
                          </div>
                        </div>
                        <div class="queue-actions">
                          <button class="exit-queue-btn">退出排队</button>
                        </div>
                      </button>

                      <div v-else class="live-indicator-new">
                        <div class="live-dot-new"></div>
                        <span>正在直播</span>
                        <div class="live-controls">
                          <button class="control-btn">
                            <el-icon><Setting /></el-icon>
                          </button>
                          <button class="control-btn">
                            <el-icon><FullScreen /></el-icon>
                          </button>
                        </div>
                      </div>
                    </div>

                    <!-- 浮动信息 -->
                    <div class="floating-info">
                      <!-- 排队人数 -->
                      <div class="info-badge queue-badge-new" v-if="!isLive && queueCount > 0">
                        <el-icon><User /></el-icon>
                        <span>{{ queueCount }} 人排队</span>
                      </div>

                      <!-- 观看人数 -->
                      <div class="info-badge viewer-badge-new" v-if="isLive">
                        <el-icon><View /></el-icon>
                        <span>{{ formatNumber(viewerCount) }}</span>
                      </div>

                      <!-- 直播状态 -->
                      <div class="live-status-badge" v-if="isLive">
                        <div class="live-pulse"></div>
                        <span>LIVE</span>
                      </div>
                    </div>
                  </div>

                  <!-- 视频信息卡片 -->
                  <div class="video-info-card" v-if="data">
                    <div class="video-header-info">
                      <h3 class="video-title">{{ data.sessionInfo.title }}</h3>
                      <p class="video-desc">{{ data.sessionInfo.description }}</p>
                    </div>

                    <div class="video-stats-actions">
                      <div class="stats-row">
                        <div class="stat-item-new">
                          <el-icon><View /></el-icon>
                          <span>{{ formatNumber(data.sessionInfo.viewerCount || viewerCount) }}</span>
                        </div>
                        <div class="stat-item-new">
                          <el-icon><Star /></el-icon>
                          <span>{{ formatNumber(data.sessionInfo.likeCount || likeCount) }}</span>
                        </div>
                        <div class="stat-item-new">
                          <el-icon><ChatDotRound /></el-icon>
                          <span>{{ chatMessages.length }}</span>
                        </div>
                      </div>

                      <div class="action-row">
                        <button v-if="!isLive && !isQueued" class="primary-action-btn" @click="joinQueue">
                          <el-icon><User /></el-icon>
                          <span>加入排队</span>
                          <span class="action-badge" v-if="queueCount > 0">{{ queueCount }}</span>
                        </button>
                        <button v-else-if="!isLive && isQueued" class="secondary-action-btn" @click="leaveQueue">
                          <el-icon><Close /></el-icon>
                          <span>退出排队</span>
                        </button>
                        <button v-else class="share-btn">
                          <el-icon><Share /></el-icon>
                          <span>分享</span>
                        </button>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 下方互动区域 -->
              <div class="interaction-area-bottom">
                <div class="interaction-grid">
                  <!-- 排队状态卡片 -->
                  <div class="queue-status-card" v-if="!isLive">
                    <div class="card-header">
                      <h4>排队状态</h4>
                    </div>
                    <div class="queue-progress">
                      <div class="queue-circle">
                        <div class="queue-number">{{ queueCount }}</div>
                        <div class="queue-label">人排队中</div>
                      </div>
                      <div class="queue-timeline">
                        <div class="timeline-item active">
                          <div class="timeline-dot"></div>
                          <span>等待中</span>
                        </div>
                        <div class="timeline-item">
                          <div class="timeline-dot"></div>
                          <span>即将开始</span>
                        </div>
                        <div class="timeline-item">
                          <div class="timeline-dot"></div>
                          <span>直播中</span>
                        </div>
                      </div>
                    </div>
                  </div>

                  <!-- 聊天互动区域 -->
                  <div class="chat-card">
                    <div class="card-header">
                      <h4>实时互动</h4>
                      <div class="header-stats">
                        <div class="online-indicator-new"></div>
                        <span>{{ onlineUserCount }}人在线</span>
                      </div>
                    </div>

                    <div class="chat-messages-new" ref="chatMessagesRef">
                      <div v-for="(message, index) in chatMessages" :key="index"
                           class="chat-message-new"
                           :class="{ 'system-message-new': message.type === 'system' }">
                        <div v-if="message.type !== 'system'" class="message-avatar-new">
                          <el-avatar :size="36" :src="message.avatar" />
                        </div>
                        <div class="message-content-new">
                          <div v-if="message.type !== 'system'" class="message-meta">
                            <span class="username-new">{{ message.username }}</span>
                            <span class="timestamp-new">{{ formatTime(message.timestamp) }}</span>
                          </div>
                          <div class="message-text-new">{{ message.content }}</div>
                        </div>
                      </div>
                    </div>

                    <div class="chat-input-new">
                      <div class="input-wrapper">
                        <el-input
                          v-model="messageInput"
                          type="textarea"
                          :rows="2"
                          placeholder="分享你的想法..."
                          class="chat-input-field"
                          @keyup.ctrl.enter="sendMessage"
                          resize="none"
                        />
                        <button class="send-btn-new" @click="sendMessage" :disabled="!messageInput.trim()">
                          <el-icon><Promotion /></el-icon>
                        </button>
                      </div>
                    </div>
                  </div>

                  <!-- 附加信息卡片（直播时显示其他信息） -->
                  <div class="extra-info-card" v-if="isLive">
                    <div class="card-header">
                      <h4>直播信息</h4>
                    </div>
                    <div class="live-info-content">
                      <div class="info-item">
                        <span class="info-label">直播时长</span>
                        <span class="info-value">32:15</span>
                      </div>
                      <div class="info-item">
                        <span class="info-label">网络状态</span>
                        <span class="info-value status-good">良好</span>
                      </div>
                      <div class="info-item">
                        <span class="info-label">清晰度</span>
                        <span class="info-value">超清</span>
                      </div>
                      <div class="info-item">
                        <span class="info-label">互动数</span>
                        <span class="info-value">{{ chatMessages.length }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- 在线聊天模式 -->
            <div v-else-if="activeMode === 'chat'" class="chat-mode-new">
              <!-- 头部状态区域 -->
              <div class="chat-header-new">
                <div class="session-info" v-if="data">
                  <div class="session-university-info">
                    <img
                      class="session-university-logo"
                      :src="data.universityInfo.logo"
                      :alt="data.universityInfo.name + '校徽'"
                      @error="handleLogoError"
                    />
                    <div class="session-details">
                      <h2 class="session-title">{{ data.sessionInfo.title }}</h2>
                      <div class="session-meta">
                        <span class="university-name">{{ data.universityInfo.name }}</span>
                        <span class="separator">•</span>
                        <span class="college-name">{{ data.collegeInfo.name }}</span>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- 排队状态 -->
                <div class="queue-section" v-if="!isLive">
                  <div class="queue-widget">
                    <div class="queue-display-new">
                      <div class="queue-icon-wrapper">
                        <el-icon class="queue-icon-main"><User /></el-icon>
                      </div>
                      <div class="queue-details">
                        <div class="queue-number-large">{{ queueCount }}</div>
                        <div class="queue-status-text">人正在排队</div>
                      </div>
                    </div>
                    <button v-if="!isQueued" class="join-queue-new" @click="joinQueue">
                      <el-icon><User /></el-icon>
                      <span>加入排队</span>
                    </button>
                    <button v-else class="leave-queue-new" @click="leaveQueue">
                      <el-icon><Close /></el-icon>
                      <span>退出排队</span>
                    </button>
                  </div>
                </div>

                <!-- 在线状态 -->
                <div class="online-status-new">
                  <div class="status-indicators">
                    <div class="indicator-item">
                      <div class="online-dot"></div>
                      <span>{{ onlineUserCount }} 人在线</span>
                    </div>
                    <div class="indicator-item" v-if="!isLive && queueCount > 0">
                      <el-icon><User /></el-icon>
                      <span>{{ queueCount }} 人排队</span>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 主要聊天区域 -->
              <div class="chat-main-new">
                <!-- 左侧用户列表 -->
                <div class="users-sidebar">
                  <div class="sidebar-header">
                    <h3>在线用户</h3>
                    <div class="user-count">{{ onlineUserList.filter(u => u.isOnline).length }} 人</div>
                  </div>

                  <div class="users-list-new">
                    <div v-for="user in onlineUserList" :key="user.id"
                         class="user-item-new"
                         :class="{ 'online': user.isOnline, 'offline': !user.isOnline }">
                      <div class="user-avatar-new">
                        <el-avatar :size="40" :src="user.avatar">
                          <el-icon><User /></el-icon>
                        </el-avatar>
                        <div class="status-dot" :class="{ 'active': user.isOnline }"></div>
                      </div>
                      <div class="user-details">
                        <div class="user-name-new">{{ user.name }}</div>
                        <div class="user-role-new">{{ user.role }}</div>
                      </div>
                      <div class="user-actions">
                        <button class="action-icon">
                          <el-icon><ChatDotRound /></el-icon>
                        </button>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- 右侧聊天区域 -->
                <div class="chat-content-new">
                  <!-- 聊天头部 -->
                  <div class="chat-room-header">
                    <div class="room-title">
                      <h3>聊天室</h3>
                      <div class="room-tags">
                        <span class="tag" v-if="isLive">
                          <div class="live-dot-small"></div>
                          直播中
                        </span>
                        <span class="tag queue-tag" v-else>
                          排队中
                        </span>
                      </div>
                    </div>
                  </div>

                  <!-- 消息列表 -->
                  <div class="messages-container-new" ref="chatMessagesRef">
                    <!-- 系统消息 -->
                    <div v-for="message in chatMessages.filter(m => m.type === 'system')"
                         :key="message.id"
                         class="system-message-new">
                      <div class="system-content">{{ message.content }}</div>
                    </div>

                    <!-- 用户消息 -->
                    <div v-for="message in chatMessages.filter(m => m.type !== 'system')"
                         :key="message.id"
                         class="user-message-new">
                      <div class="message-avatar-main">
                        <el-avatar :size="42" :src="message.avatar">
                          <el-icon><User /></el-icon>
                        </el-avatar>
                      </div>
                      <div class="message-bubble">
                        <div class="message-header-new">
                          <span class="message-user">{{ message.username }}</span>
                          <span class="message-time">{{ formatTime(message.timestamp) }}</span>
                        </div>
                        <div class="message-body">{{ message.content }}</div>
                      </div>
                    </div>
                  </div>

                  <!-- 输入区域 -->
                  <div class="chat-input-section">
                    <div class="input-container-new">
                      <div class="input-tools">
                        <button class="tool-button">
                          <el-icon><ChatDotRound /></el-icon>
                        </button>
                        <button class="tool-button">
                          <el-icon><Microphone /></el-icon>
                        </button>
                      </div>
                      <el-input
                        v-model="messageInput"
                        type="textarea"
                        :rows="3"
                        placeholder="输入消息，按 Ctrl+Enter 发送..."
                        class="message-input-new"
                        @keyup.ctrl.enter="sendMessage"
                        resize="none"
                      />
                      <button class="send-button-new" @click="sendMessage"
                              :disabled="!messageInput.trim()">
                        <el-icon><Promotion /></el-icon>
                      </button>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- 语音讲座模式 -->
            <div v-else-if="activeMode === 'voice'" class="voice-mode">
              <div class="voice-container">
                <!-- 排队状态 -->
                <div class="queue-card" v-if="!isLive">
                  <h4>收听状态</h4>
                  <div class="queue-status-info">
                    <div class="queue-display">
                      <el-icon><User /></el-icon>
                      <span class="queue-number">{{ queueCount }}</span>
                      <span class="queue-label">人正在等待</span>
                    </div>
                    <button v-if="!isQueued" class="join-queue-btn" @click="joinQueue">
                      加入收听队列
                    </button>
                    <button v-else class="leave-queue-btn" @click="leaveQueue">
                      退出队列
                    </button>
                  </div>
                </div>

                <div class="audio-player">
                  <audio
                    ref="audioRef"
                    :src="audioUrl"
                    controls
                    :autoplay="isLive"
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
                <div class="voice-chat-header">
                  <h4>语音互动</h4>
                  <div class="voice-chat-subtitle">参与讨论，提出问题</div>
                </div>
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

          <!-- 右侧常见问题板块 -->
          <div class="faq-sidebar">
            <div class="faq-header">
              <h4>常见问题</h4>
              <div class="faq-subtitle">观众可能关心的问题</div>
            </div>
            <div class="faq-list">
              <div
                v-for="(faq, index) in faqList"
                :key="index"
                class="faq-item"
                @click="toggleFaq(index)"
              >
                <div class="faq-question">
                  <div class="question-text">{{ faq.question }}</div>
                  <div class="question-icon" :class="{ expanded: faq.expanded }">
                    <el-icon><ArrowDown /></el-icon>
                  </div>
                </div>
                <div class="faq-answer" :class="{ expanded: faq.expanded }">
                  {{ faq.answer }}
                </div>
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
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, onUnmounted, nextTick } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  ArrowLeft,
  ArrowDown,
  Warning,
  VideoPlay,
  ChatDotRound,
  Microphone,
  View,
  Star,
  School,
  User,
  UserFilled,
  Setting,
  FullScreen,
  Close,
  Share,
  Promotion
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
const queueCount = ref(0)
const isQueued = ref(false)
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

// 常见问题数据
const faqList = ref([
  {
    question: '如何申请该学院的专业？',
    answer: '可以通过高考志愿填报系统申请该学院的各个专业。建议关注学院官网的招生简章，了解各专业的具体录取要求和分数线。',
    expanded: false
  },
  {
    question: '该学院的就业情况如何？',
    answer: '学院毕业生就业率连续多年保持在95%以上，大部分学生都能在毕业前找到满意的工作。学院与多家知名企业建立了合作关系，为学生提供实习和就业机会。',
    expanded: false
  },
  {
    question: '学院有哪些奖学金和助学金？',
    answer: '学院设有国家奖学金、学院奖学金、企业赞助奖学金等多种类型的奖学金。同时为家庭经济困难的学生提供助学金和勤工俭学岗位，具体标准请咨询招生办。',
    expanded: false
  },
  {
    question: '校园住宿条件怎么样？',
    answer: '学院拥有现代化的学生公寓，4-6人/间，配备空调、独立卫浴、网络等基本设施。学校食堂提供多样化的餐饮选择，能够满足不同地区学生的口味需求。',
    expanded: false
  },
  {
    question: '如何联系学院的招生办公室？',
    answer: '可以通过电话、邮件或直接访问学院招生办公室。招生办电话：010-12345678，邮箱：admission@university.edu.cn，地址：学院行政楼一楼。',
    expanded: false
  }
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
  // 如果已经在排队，移除排队
  if (isQueued.value) {
    queueCount.value = Math.max(0, queueCount.value - 1)
    isQueued.value = false
  }
  ElMessage.success('直播开始')
  addSystemMessage('直播已开始，欢迎观看！')
  // 模拟观看人数增长
  startViewerCountSimulation()
}

const joinQueue = () => {
  if (!isQueued.value && !isLive.value) {
    isQueued.value = true
    queueCount.value += 1
    ElMessage.success('已加入排队，请等待直播开始')
    // 模拟排队处理
    setTimeout(() => {
      if (isQueued.value && Math.random() < 0.3) { // 30%概率被处理
        isQueued.value = false
        queueCount.value = Math.max(0, queueCount.value - 1)
        ElMessage.info('排队完成，可以进入直播间了')
      }
    }, Math.random() * 10000 + 5000) // 5-15秒随机等待
  } else if (isLive.value) {
    ElMessage.warning('直播间已开放，请直接进入')
  } else if (isQueued.value) {
    ElMessage.info('您已经在排队中')
  }
}

const leaveQueue = () => {
  if (isQueued.value) {
    isQueued.value = false
    queueCount.value = Math.max(0, queueCount.value - 1)
    ElMessage.info('已退出排队')
  }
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

// FAQ切换方法
const toggleFaq = (index) => {
  faqList.value[index].expanded = !faqList.value[index].expanded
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

// 模拟数据更新
const startViewerCountSimulation = () => {
  const interval = setInterval(() => {
    const change = Math.floor(Math.random() * 20) - 10
    viewerCount.value = Math.max(100, viewerCount.value + change)
  }, 5000)

  onUnmounted(() => clearInterval(interval))
}

// 模拟排队人数变化
const startQueueSimulation = () => {
  const interval = setInterval(() => {
    if (!isLive.value) {
      // 随机有人加入或离开排队
      const change = Math.floor(Math.random() * 3) - 1 // -1, 0, 1
      queueCount.value = Math.max(0, queueCount.value + change)
    }
  }, 8000) // 每8秒更新一次

  onUnmounted(() => clearInterval(interval))
}

// 工具函数
const formatNumber = (num) => {
  if (num >= 10000) {
    return (num / 10000).toFixed(1) + 'w'
  }
  return num.toString()
}

// 处理校徽加载错误
const handleLogoError = (event) => {
  // 设置默认校徽图片
  event.target.src = 'https://static-data.gaokao.cn/upload/logo/default.jpg'
}

// 生命周期
onMounted(() => {
  findCollegeById(collegeId.value)

  // 初始化排队人数
  queueCount.value = Math.floor(Math.random() * 100) + 50

  // 添加欢迎消息
  if (data.value) {
    addSystemMessage(`欢迎来到${data.value.universityInfo.name} ${data.value.collegeInfo.name}开放日直播间！当前排队人数：${queueCount.value}人`)
  }

  // 启动排队人数模拟
  startQueueSimulation()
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
  justify-content: space-between;
  gap: 16px;
}

.university-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.university-logo {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid rgba(255, 255, 255, 0.9);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  background: white;
}

.university-details {
  display: flex;
  flex-direction: column;
  gap: 4px;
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
  flex: 1;
  background: linear-gradient(135deg, #f8f9fa, #ffffff);
  border-radius: 16px;
  padding: 24px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.08);
  min-height: 600px;
}

/* 视频直播新样式 */
.video-mode-new {
  display: flex;
  flex-direction: column;
  gap: 24px;
  height: 100%;
}

.video-player-section {
  flex-shrink: 0;
}

.video-wrapper-new {
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
}

.interaction-area-bottom {
  flex: 1;
  min-height: 0;
}

.interaction-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
  gap: 24px;
  height: 100%;
}

.queue-status-card, .chat-card, .extra-info-card {
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  display: flex;
  flex-direction: column;
  height: 100%;
}

.chat-card {
  min-height: 400px;
}

.extra-info-card {
  min-height: 200px;
}

.video-player-new {
  position: relative;
  width: 100%;
  aspect-ratio: 16/9;
  background: #000;
  overflow: hidden;
}

.video-background-new {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.video-background-new img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.live-background {
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, #1a1a1a, #2d2d2d);
  display: flex;
  align-items: center;
  justify-content: center;
}

.live-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: radial-gradient(circle at center, transparent 30%, rgba(0,0,0,0.4) 100%);
}

.video-controls-new {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  z-index: 10;
}

.play-btn-new {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  padding: 24px 48px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 60px;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 8px 32px rgba(255, 120, 0, 0.4);
}

/* .play-btn-new:hover {
  transform: translate(-50%, -50%) scale(1.05);
  box-shadow: 0 12px 48px rgba(255, 120, 0, 0.6);
} */

.play-icon {
  width: 64px;
  height: 64px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 28px;
}

.queue-btn-new {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 20px 32px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 20px;
  cursor: pointer;
  transition: all 0.4s ease;
  min-width: 320px;
  box-shadow: 0 8px 32px rgba(255, 120, 0, 0.3);
}

.queue-btn-new:hover {
  transform: translate(-50%, -50%) scale(1.02);
  box-shadow: 0 12px 48px rgba(255, 120, 0, 0.5);
}

.queue-content {
  display: flex;
  align-items: center;
  gap: 16px;
}

.queue-icon {
  width: 48px;
  height: 48px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
}

.queue-title {
  font-size: 16px;
  font-weight: 600;
  margin-bottom: 4px;
}

.queue-subtitle {
  font-size: 13px;
  opacity: 0.9;
}

.exit-queue-btn {
  padding: 8px 16px;
  background: rgba(255, 255, 255, 0.2);
  border: 1px solid rgba(255, 255, 255, 0.4);
  border-radius: 12px;
  color: white;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.2s;
}

.exit-queue-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

.live-indicator-new {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 24px;
  background: rgba(255, 255, 255, 0.95);
  border-radius: 30px;
  font-weight: 600;
  color: #FF4D4F;
  backdrop-filter: blur(10px);
}

.live-dot-new {
  width: 12px;
  height: 12px;
  background: #FF4D4F;
  border-radius: 50%;
  animation: pulse 1.5s infinite;
}

.live-controls {
  display: flex;
  gap: 8px;
}

.play-btn-new

.control-btn {
  width: 32px;
  height: 32px;
  background: rgba(0, 0, 0, 0.1);
  border: none;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.2s;
}

.control-btn:hover {
  background: rgba(0, 0, 0, 0.2);
}

.floating-info {
  position: absolute;
  top: 20px;
  left: 20px;
  right: 20px;
  display: flex;
  justify-content: space-between;
  pointer-events: none;
  z-index: 5;
}

.info-badge {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 13px;
  font-weight: 600;
  backdrop-filter: blur(10px);
  pointer-events: auto;
}

.queue-badge-new {
  background: rgba(255, 120, 0, 0.9);
  color: white;
}

.viewer-badge-new {
  background: rgba(0, 0, 0, 0.7);
  color: white;
}

.live-status-badge {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  background: #FF4D4F;
  color: white;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 700;
  text-transform: uppercase;
}

.live-pulse {
  width: 8px;
  height: 8px;
  background: white;
  border-radius: 50%;
  animation: pulse 1.5s infinite;
}

.video-info-card {
  padding: 24px;
  background: white;
}

.video-header-info {
  margin-bottom: 20px;
}

.video-title {
  font-size: 20px;
  font-weight: 700;
  color: #1a1a1a;
  margin-bottom: 8px;
  line-height: 1.3;
}

.video-desc {
  color: #666;
  font-size: 14px;
  line-height: 1.6;
  margin: 0;
}

.video-stats-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
}

.stats-row {
  display: flex;
  gap: 16px;
}

.stat-item-new {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 12px;
  background: #f8f9fa;
  border-radius: 12px;
  font-size: 13px;
  color: #666;
}

.stat-item-new .el-icon {
  font-size: 16px;
  color: #FF7800;
}

.action-row {
  display: flex;
  gap: 12px;
}

.primary-action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
}

.primary-action-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255, 120, 0, 0.3);
}

.action-badge {
  background: rgba(255, 255, 255, 0.3);
  padding: 2px 6px;
  border-radius: 8px;
  font-size: 11px;
  margin-left: 4px;
}

.secondary-action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  background: #6c757d;
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.secondary-action-btn:hover {
  background: #5a6268;
  transform: translateY(-2px);
}

.share-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  background: #f8f9fa;
  color: #666;
  border: 1px solid #e9ecef;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.share-btn:hover {
  background: #e9ecef;
  color: #333;
  border-color: #dee2e6;
}

/* 互动侧边栏 */
.interaction-sidebar {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.queue-status-card, .chat-card {
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.card-header {
  padding: 20px;
  border-bottom: 1px solid #f0f0f0;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.card-header h4 {
  margin: 0;
  font-size: 16px;
  font-weight: 700;
  color: #1a1a1a;
}

.queue-progress {
  padding: 24px;
  text-align: center;
}

.queue-circle {
  margin-bottom: 24px;
}

.queue-number {
  font-size: 48px;
  font-weight: 800;
  color: #FF7800;
  line-height: 1;
  margin-bottom: 8px;
}

.queue-label {
  font-size: 14px;
  color: #666;
}

.queue-timeline {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.timeline-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  flex: 1;
}

.timeline-dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: #e9ecef;
  transition: all 0.3s ease;
}

.timeline-item.active .timeline-dot {
  background: #FF7800;
  box-shadow: 0 0 0 4px rgba(255, 120, 0, 0.2);
}

.timeline-item span {
  font-size: 12px;
  color: #666;
}

.timeline-item.active span {
  color: #FF7800;
  font-weight: 600;
}

.chat-messages-new {
  flex: 1;
  overflow-y: auto;
  padding: 16px;
  min-height: 200px;
}

/* 附加信息卡片样式 */
.live-info-content {
  padding: 20px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 16px;
  background: #f8f9fa;
  border-radius: 12px;
  transition: all 0.3s ease;
}

.info-item:hover {
  background: #e9ecef;
  transform: translateX(4px);
}

.info-label {
  font-size: 14px;
  color: #666;
  font-weight: 500;
}

.info-value {
  font-size: 14px;
  color: #333;
  font-weight: 600;
}

.status-good {
  color: #52C41A;
  background: #F6FFED;
  padding: 2px 8px;
  border-radius: 6px;
  font-size: 12px;
}

.chat-message-new {
  display: flex;
  gap: 12px;
  margin-bottom: 16px;
}

.message-avatar-new {
  flex-shrink: 0;
}

.message-content-new {
  flex: 1;
  min-width: 0;
}

.message-meta {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.username-new {
  font-weight: 600;
  color: #333;
  font-size: 13px;
}

.timestamp-new {
  font-size: 11px;
  color: #999;
}

.message-text-new {
  background: #f8f9fa;
  padding: 10px 14px;
  border-radius: 16px;
  font-size: 14px;
  line-height: 1.5;
  color: #333;
  word-wrap: break-word;
}

.system-message-new {
  text-align: center;
  margin: 16px 0;
}

.system-content {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
  display: inline-block;
}

.chat-input-new {
  padding: 16px;
  border-top: 1px solid #f0f0f0;
}

.input-wrapper {
  display: flex;
  align-items: flex-end;
  gap: 12px;
}

.chat-input-field {
  flex: 1;
}

.chat-input-field :deep(.el-textarea__inner) {
  border-radius: 12px;
  border: 2px solid #f0f0f0;
  padding: 12px 16px;
  font-size: 14px;
  transition: all 0.3s ease;
}

.chat-input-field :deep(.el-textarea__inner):focus {
  border-color: #FF7800;
  box-shadow: 0 0 0 3px rgba(255, 120, 0, 0.1);
}

.send-btn-new {
  width: 40px;
  height: 40px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border: none;
  border-radius: 50%;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
}

.send-btn-new:hover:not(:disabled) {
  transform: scale(1.1);
  box-shadow: 0 4px 16px rgba(255, 120, 0, 0.4);
}

.send-btn-new:disabled {
  background: #e9ecef;
  cursor: not-allowed;
}

.header-stats {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  color: #666;
}

.online-indicator-new {
  width: 8px;
  height: 8px;
  background: #52C41A;
  border-radius: 50%;
  animation: pulse 2s infinite;
}

/* 在线聊天模式新样式 */
.chat-mode-new {
  display: flex;
  flex-direction: column;
  gap: 24px;
  height: 100%;
}

.chat-header-new {
  background: white;
  border-radius: 16px;
  padding: 24px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.session-info {
  margin-bottom: 20px;
}

.session-university-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.session-university-logo {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #f0f0f0;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  background: white;
}

.session-details {
  flex: 1;
}

.session-title {
  font-size: 24px;
  font-weight: 700;
  color: #1a1a1a;
  margin-bottom: 8px;
}

.session-meta {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #666;
  font-size: 14px;
}

.separator {
  color: #ddd;
}

.queue-section {
  margin-bottom: 20px;
}

.queue-widget {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  padding: 20px;
  background: linear-gradient(135deg, #FFF4E6, #FFE8CC);
  border-radius: 12px;
  border: 1px solid #FFE4CC;
}

.queue-display-new {
  display: flex;
  align-items: center;
  gap: 16px;
}

.queue-icon-wrapper {
  width: 60px;
  height: 60px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
}

.queue-icon-main {
  font-size: 28px;
}

.queue-number-large {
  font-size: 32px;
  font-weight: 800;
  color: #FF7800;
  line-height: 1;
}

.queue-status-text {
  font-size: 14px;
  color: #666;
  margin-top: 4px;
}

.join-queue-new, .leave-queue-new {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.join-queue-new {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
}

.join-queue-new:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255, 120, 0, 0.3);
}

.leave-queue-new {
  background: #6c757d;
  color: white;
}

.leave-queue-new:hover {
  background: #5a6268;
}

.online-status-new {
  display: flex;
  justify-content: center;
}

.status-indicators {
  display: flex;
  gap: 20px;
}

.indicator-item {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: #f8f9fa;
  border-radius: 20px;
  font-size: 13px;
  color: #666;
}

.online-dot {
  width: 8px;
  height: 8px;
  background: #52C41A;
  border-radius: 50%;
  animation: pulse 2s infinite;
}

.chat-main-new {
  display: grid;
  grid-template-columns: 300px 1fr;
  gap: 24px;
  flex: 1;
  min-height: 0;
}

.users-sidebar {
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  overflow: hidden;
}

.sidebar-header {
  padding: 20px;
  border-bottom: 1px solid #f0f0f0;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.sidebar-header h3 {
  margin: 0;
  font-size: 16px;
  font-weight: 700;
  color: #1a1a1a;
}

.user-count {
  background: #FF7800;
  color: white;
  padding: 4px 8px;
  border-radius: 8px;
  font-size: 12px;
  font-weight: 600;
}

.users-list-new {
  max-height: 400px;
  overflow-y: auto;
}

.user-item-new {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px 20px;
  border-bottom: 1px solid #f8f9fa;
  cursor: pointer;
  transition: all 0.2s ease;
}

.user-item-new:hover {
  background: #f8f9fa;
}

.user-item-new.online {
  border-left: 3px solid #52C41A;
}

.user-avatar-new {
  position: relative;
  flex-shrink: 0;
}

.status-dot {
  position: absolute;
  bottom: 0;
  right: 0;
  width: 12px;
  height: 12px;
  border: 2px solid white;
  border-radius: 50%;
  background: #ddd;
}

.status-dot.active {
  background: #52C41A;
}

.user-details {
  flex: 1;
  min-width: 0;
}

.user-name-new {
  font-weight: 600;
  color: #333;
  font-size: 14px;
  margin-bottom: 2px;
}

.user-role-new {
  font-size: 12px;
  color: #999;
}

.user-actions {
  flex-shrink: 0;
}

.action-icon {
  width: 32px;
  height: 32px;
  background: #f8f9fa;
  border: none;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.2s;
  color: #666;
}

.action-icon:hover {
  background: #e9ecef;
  color: #FF7800;
}

.chat-content-new {
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.chat-room-header {
  padding: 20px 24px;
  border-bottom: 1px solid #f0f0f0;
}

.room-title h3 {
  margin: 0;
  font-size: 18px;
  font-weight: 700;
  color: #1a1a1a;
  display: flex;
  align-items: center;
  gap: 12px;
}

.room-tags {
  display: flex;
  gap: 8px;
}

.tag {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.tag:first-child {
  background: #FFF1F0;
  color: #FF4D4F;
}

.queue-tag {
  background: #FFF7E6;
  color: #FF7800;
}

.live-dot-small {
  width: 6px;
  height: 6px;
  background: currentColor;
  border-radius: 50%;
  animation: pulse 1.5s infinite;
}

.messages-container-new {
  flex: 1;
  padding: 24px;
  overflow-y: auto;
  background: #fafbfc;
}

.system-message-new {
  text-align: center;
  margin: 16px 0;
}

.system-content {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
  display: inline-block;
}

.user-message-new {
  display: flex;
  gap: 12px;
  margin-bottom: 16px;
}

.message-avatar-main {
  flex-shrink: 0;
}

.message-bubble {
  flex: 1;
  min-width: 0;
}

.message-header-new {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.message-user {
  font-weight: 600;
  color: #333;
  font-size: 14px;
}

.message-time {
  font-size: 12px;
  color: #999;
}

.message-body {
  background: white;
  padding: 12px 16px;
  border-radius: 16px;
  font-size: 14px;
  line-height: 1.5;
  color: #333;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  word-wrap: break-word;
}

.chat-input-section {
  padding: 20px 24px;
  border-top: 1px solid #f0f0f0;
  background: white;
}

.input-container-new {
  display: flex;
  align-items: flex-end;
  gap: 12px;
}

.input-tools {
  display: flex;
  gap: 8px;
}

.tool-button {
  width: 36px;
  height: 36px;
  background: #f8f9fa;
  border: none;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.2s;
  color: #666;
}

.tool-button:hover {
  background: #e9ecef;
  color: #FF7800;
}

.message-input-new {
  flex: 1;
}

.message-input-new :deep(.el-textarea__inner) {
  border-radius: 12px;
  border: 2px solid #f0f0f0;
  padding: 12px 16px;
  font-size: 14px;
  transition: all 0.3s ease;
  resize: none;
}

.message-input-new :deep(.el-textarea__inner):focus {
  border-color: #FF7800;
  box-shadow: 0 0 0 3px rgba(255, 120, 0, 0.1);
}

.send-button-new {
  width: 44px;
  height: 44px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border: none;
  border-radius: 50%;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 16px;
}

.send-button-new:hover:not(:disabled) {
  transform: scale(1.1);
  box-shadow: 0 6px 20px rgba(255, 120, 0, 0.4);
}

.send-button-new:disabled {
  background: #e9ecef;
  cursor: not-allowed;
}

/* 动画效果 */
@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

/* 响应式设计更新 */
@media (max-width: 1200px) {
  .interaction-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .chat-main-new {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .users-sidebar {
    order: 2;
    max-height: 200px;
  }

  .users-list-new {
    max-height: 160px;
  }
}

@media (max-width: 768px) {
  .content-area {
    padding: 16px;
  }

  .video-stats-actions {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }

  .status-indicators {
    flex-direction: column;
    gap: 8px;
  }

  .session-title {
    font-size: 20px;
  }

  .chat-input-section {
    padding: 16px;
  }

  .input-container-new {
    flex-direction: column;
    gap: 12px;
  }

  .input-tools {
    justify-content: center;
  }
}

/* 顶部内容区域布局 */
.top-content-area {
  display: flex;
  gap: 24px;
  align-items: flex-start;
  max-width: 1200px;
  margin: 20px auto;
  padding: 0 20px;
}

/* 右侧常见问题板块 */
.faq-sidebar {
  width: 320px;
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  flex-shrink: 0;
  height: fit-content;
  max-height: 600px;
  overflow-y: auto;
}

.faq-sidebar .faq-header {
  margin-bottom: 20px;
  padding-bottom: 16px;
  border-bottom: 1px solid #E5E5E5;
}

.faq-sidebar .faq-header h4 {
  margin: 0 0 6px 0;
  color: #333333;
  font-size: 18px;
  font-weight: 600;
}

.faq-sidebar .faq-subtitle {
  color: #666666;
  font-size: 13px;
  line-height: 1.4;
}

.faq-sidebar .faq-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.faq-sidebar .faq-item {
  background: #FAFAFA;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  overflow: hidden;
  transition: all 0.3s ease;
  cursor: pointer;
}

.faq-sidebar .faq-item:hover {
  border-color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.1);
}

.faq-sidebar .faq-question {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 14px 16px;
  background: white;
  transition: background 0.3s ease;
}

.faq-sidebar .faq-item:hover .faq-question {
  background: #FFF9F5;
}

.faq-sidebar .question-text {
  flex: 1;
  color: #333333;
  font-size: 14px;
  font-weight: 500;
  line-height: 1.4;
  margin-right: 10px;
}

.faq-sidebar .question-icon {
  width: 20px;
  height: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #999999;
  transition: transform 0.3s ease, color 0.3s ease;
  flex-shrink: 0;
}

.faq-sidebar .question-icon.expanded {
  transform: rotate(180deg);
  color: #FF7800;
}

.faq-sidebar .faq-answer {
  padding: 0 16px;
  max-height: 0;
  overflow: hidden;
  transition: all 0.3s ease;
  background: white;
  border-top: 1px solid transparent;
}

.faq-sidebar .faq-answer.expanded {
  padding: 12px 16px 16px;
  max-height: 250px;
  border-top-color: #F0F0F0;
  color: #666666;
  font-size: 13px;
  line-height: 1.6;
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

.video-actions {
  display: flex;
  gap: 12px;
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
  flex-shrink: 0;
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

/* 排队功能样式 */
.queue-count {
  position: absolute;
  top: 20px;
  left: 20px;
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  background: rgba(255, 120, 0, 0.9);
  color: white;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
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

.queue-button {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  padding: 20px 32px;
  background: rgba(255, 120, 0, 0.9);
  color: white;
  border: none;
  border-radius: 50px;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.3s;
}

.queue-button:hover {
  background: rgba(255, 120, 0, 1);
  transform: scale(1.05);
}

.queue-info {
  text-align: center;
}

.queue-text {
  font-size: 18px;
  font-weight: 600;
  display: block;
}

.queue-position {
  font-size: 14px;
  opacity: 0.9;
  display: block;
}

.leave-queue-btn {
  margin-top: 8px;
  padding: 6px 16px;
  background: rgba(255, 255, 255, 0.2);
  border: 1px solid rgba(255, 255, 255, 0.5);
  border-radius: 20px;
  color: white;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.2s;
}

.leave-queue-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

.queue-action-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: #FF7800;
  border: none;
  border-radius: 20px;
  color: white;
  cursor: pointer;
  transition: all 0.3s;
  position: relative;
  font-weight: 500;
}

.queue-action-btn:hover {
  background: #e55a00;
  transform: translateY(-1px);
}

.queue-action-btn.queued {
  background: #999;
}

.queue-action-btn.queued:hover {
  background: #666;
}

.queue-badge {
  background: rgba(255, 255, 255, 0.3);
  color: white;
  font-size: 12px;
  padding: 2px 6px;
  border-radius: 10px;
  margin-left: 4px;
  font-weight: 600;
}

/* 在线聊天排队样式 */
.queue-card {
  background: white;
  border-radius: 8px;
  padding: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  margin-bottom: 16px;
}

.queue-card h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 12px 0;
}

.queue-status-info {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.queue-display {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 16px;
  background: #FFF4E6;
  border-radius: 8px;
  border: 1px solid #FFE4CC;
}

.queue-number {
  font-size: 24px;
  font-weight: 700;
  color: #FF7800;
}

.queue-label {
  font-size: 14px;
  color: #666;
}

.queue-divider {
  height: 1px;
  background: #F0F0F0;
  margin: 4px 0;
}

.join-queue-btn,
.leave-queue-btn {
  width: 100%;
  padding: 10px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.join-queue-btn {
  background: #FF7800;
  color: white;
}

.join-queue-btn:hover {
  background: #e55a00;
}

.leave-queue-btn {
  background: #999;
  color: white;
}

.leave-queue-btn:hover {
  background: #666;
}

.queue-count-chat {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 4px 8px;
  background: #FFF4E6;
  color: #FF7800;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.room-info {
  display: flex;
  gap: 16px;
  align-items: center;
  margin-bottom: 16px;
}

.online-count {
  font-size: 14px;
  color: #666;
}

/* 学院信息展示 */
.college-info-section {
  margin-top: 40px;
  padding: 40px 20px;
  background: white;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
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

.voice-chat-header {
  margin-bottom: 16px;
  padding-bottom: 12px;
  border-bottom: 1px solid #E5E5E5;
}

.voice-chat-header h4 {
  margin: 0 0 4px 0;
  color: #333333;
  font-size: 16px;
  font-weight: 600;
}

.voice-chat-subtitle {
  color: #666666;
  font-size: 12px;
  line-height: 1.4;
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

  .top-content-area {
    flex-direction: column;
    gap: 16px;
    padding: 0 16px;
  }

  .faq-sidebar {
    width: 100%;
    max-height: 400px;
    padding: 20px;
  }

  .faq-sidebar .faq-header h4 {
    font-size: 16px;
  }

  .faq-sidebar .question-text {
    font-size: 13px;
  }

  .faq-sidebar .faq-answer.expanded {
    font-size: 12px;
  }

  .content-area {
    padding: 20px;
  }

  .video-mode {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .chat-panel {
    height: 300px;
  }

  .voice-chat {
    max-height: 300px;
  }

  .chat-mode {
    flex-direction: column;
    height: auto;
    gap: 16px;
  }

  .chat-interface {
    flex-direction: column;
    gap: 16px;
  }

  .online-users {
    width: 100%;
    max-height: 200px;
  }

  .chat-messages {
    max-height: 200px;
  }

  .title-info {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }

  .university-info {
    gap: 12px;
  }

  .university-logo {
    width: 40px;
    height: 40px;
  }

  .session-university-info {
    gap: 12px;
  }

  .session-university-logo {
    width: 40px;
    height: 40px;
  }

  .info-grid {
    grid-template-columns: 1fr;
  }

  .college-info-section {
    padding: 20px 16px;
  }
}
</style>