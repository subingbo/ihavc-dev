<template>
  <div class="chat-college-detail">
    <!-- 错误状态 -->
    <div v-if="!data" class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到学院信息</h2>
      <p>抱歉，我们无法找到ID为 {{ collegeId }} 的学院信息。</p>
      <el-button type="primary" @click="goBack">
        返回上一页
      </el-button>
    </div>

    <!-- 主要内容 -->
    <div v-else>
      <!-- 顶部学院信息栏 -->
      <div class="college-header">
        <div class="header-content">
          <div class="college-info">
            <div class="university-info">
              <img
                class="university-logo"
                :src="data.universityInfo.logo"
                :alt="data.universityInfo.name"
              />
              <div class="university-details">
                <h1 class="university-name">{{ data.universityInfo.name }}</h1>
                <h2 class="college-name">{{ data.collegeInfo.name }}</h2>
              </div>
            </div>
            <div class="college-meta">
              <div class="meta-item">
                <el-icon><User /></el-icon>
                <span>院长：{{ data.collegeInfo.dean }}</span>
              </div>
              <div class="meta-item">
                <el-icon><UserFilled /></el-icon>
                <span>学生d人数：{{ data.collegeInfo.studentCount }}</span>
              </div>
              <div class="meta-item">
                <el-icon><Star /></el-icon>
                <span>优势专业：{{ data.collegeInfo.topMajors }}</span>
              </div>
            </div>
          </div>
          <div class="header-actions">
            <el-button @click="goBack" type="default" :icon="ArrowLeft">
              返回
            </el-button>
            <el-button
              v-if="!isFavorite"
              @click="toggleFavorite"
              type="warning"
              :icon="Star"
            >
              关注学院
            </el-button>
            <el-button
              v-else
              @click="toggleFavorite"
              type="default"
              :icon="Star"
            >
              已关注
            </el-button>
          </div>
        </div>
      </div>

      <!-- 主要内容区域 -->
      <div class="chat-main">
        <!-- 聊天区域 -->
        <div class="chat-section">
          <div class="chat-container">
            <!-- 聊天室标题 -->
            <div class="chat-header">
              <div class="header-info">
                <h3>{{ data.collegeInfo.name }}在线咨询</h3>
                <div class="online-count">
                  <div class="online-indicator"></div>
                  <span>{{ data.sessionInfo.onlineCount || onlineUserCount }}人在线</span>
                </div>
              </div>
              <div class="header-actions">
                <el-button @click="toggleUserList" :icon="User">
                  用户列表
                </el-button>
                <el-button @click="exportChat" :icon="Download">
                  导出聊天
                </el-button>
              </div>
            </div>

            <!-- 聊天消息区域 -->
            <div class="chat-messages" ref="chatMessagesRef">
              <div
                v-for="(message, index) in chatMessages"
                :key="index"
                class="chat-message"
                :class="{
                  'self-message': message.isSelf,
                  'system-message': message.type === 'system',
                  'teacher-message': message.type === 'teacher'
                }"
              >
                <!-- 用户头像 -->
                <div v-if="message.type !== 'system'" class="user-avatar">
                  <el-avatar :size="36" :src="message.avatar">
                    {{ message.username?.charAt(0)?.toUpperCase() }}
                  </el-avatar>
                  <div v-if="message.role" class="user-role" :class="message.role">
                    {{ getRoleText(message.role) }}
                  </div>
                </div>
                <div class="message-content">
                  <div v-if="message.type !== 'system'" class="message-header">
                    <span class="username" :class="message.role">{{ message.username }}</span>
                    <span class="timestamp">{{ formatTime(message.timestamp) }}</span>
                  </div>
                  <div class="message-text" v-html="message.content"></div>
                </div>
              </div>
            </div>

            <!-- 消息输入区域 -->
            <div class="chat-input-section">
              <!-- 快捷回复 -->
              <div class="quick-replies" v-if="showQuickReplies">
                <div
                  v-for="reply in quickReplies"
                  :key="reply"
                  class="quick-reply-btn"
                  @click="sendQuickReply(reply)"
                >
                  {{ reply }}
                </div>
              </div>

              <!-- 输入工具栏 -->
              <div class="input-toolbar">
                <el-button
                  @click="toggleQuickReplies"
                  :icon="ChatDotRound"
                  size="small"
                  :type="showQuickReplies ? 'primary' : 'default'"
                >
                  快捷回复
                </el-button>
                <el-button @click="uploadImage" :icon="Picture" size="small">
                  图片
                </el-button>
                <el-button @click="uploadFile" :icon="Document" size="small">
                  文件
                </el-button>
              </div>

              <div class="input-container">
                <el-input
                  v-model="messageInput"
                  type="textarea"
                  :rows="3"
                  placeholder="输入您的问题..."
                  class="message-input"
                  @keyup.ctrl.enter="sendMessage"
                  @paste="handlePaste"
                />
                <div class="input-actions">
                  <el-button
                    @click="sendMessage"
                    type="primary"
                    :disabled="!messageInput.trim()"
                  >
                    发送 (Ctrl+Enter)
                  </el-button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 右侧信息栏 -->
        <div class="info-section">
          <!-- 学院详情 -->
          <div class="info-card">
            <h3 class="info-title">
              <el-icon><School /></el-icon>
              学院详情
            </h3>
            <div class="info-content">
              <div class="info-item">
                <span class="label">专业方向</span>
                <span class="value">{{ data.collegeInfo.majorDirection }}</span>
              </div>
              <div class="info-item">
                <span class="label">学院介绍</span>
                <div class="value description">{{ data.collegeInfo.description }}</div>
              </div>
              <div class="info-item">
                <span class="label">详细介绍</span>
                <div class="value full-description">{{ data.collegeInfo.fullDescription }}</div>
              </div>
            </div>
          </div>

          <!-- 常见问题 -->
          <div class="faq-card">
            <h3 class="info-title">
              <el-icon><QuestionFilled /></el-icon>
              常见问题
            </h3>
            <div class="faq-list">
              <div
                v-for="(faq, index) in faqList"
                :key="index"
                class="faq-item"
                @click="sendQuickReply(faq.question)"
              >
                <span class="faq-question">{{ faq.question }}</span>
                <el-icon><ArrowRight /></el-icon>
              </div>
            </div>
          </div>

          <!-- 在线用户列表 -->
          <div class="users-card" v-if="showUserList">
            <h3 class="info-title">
              <el-icon><User /></el-icon>
              在线用户
            </h3>
            <div class="user-list">
              <div
                v-for="user in onlineUsers"
                :key="user.id"
                class="user-item"
              >
                <el-avatar :size="32" :src="user.avatar">
                  {{ user.username.charAt(0).toUpperCase() }}
                </el-avatar>
                <div class="user-info">
                  <span class="user-name">{{ user.username }}</span>
                  <span class="user-role" :class="user.role">{{ getRoleText(user.role) }}</span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 图片预览 -->
    <el-image-viewer
      v-if="previewImageUrl"
      :initial-index="0"
      :url-list="[previewImageUrl]"
      @close="previewImageUrl = ''"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  Warning,
  ArrowLeft,
  Star,
  User,
  UserFilled,
  ChatDotRound,
  Picture,
  Document,
  School,
  QuestionFilled,
  ArrowRight,
  Download
} from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

const router = useRouter()
const route = useRoute()

// Props
const collegeId = computed(() => route.params.collegeId)

// 响应式数据
const collegeInfo = ref(null)
const isFavorite = ref(false)
const onlineUsers = ref([])
const showUserList = ref(false)
const showQuickReplies = ref(false)
const messageInput = ref('')
const chatMessagesRef = ref(null)
const previewImageUrl = ref('')

// 从JSON获取学院和聊天数据
const findCollegeAndChatSession = () => {
  for (const university of lectureDataJson.universities) {
    for (const college of university.colleges || []) {
      for (const session of college.chatSessions || []) {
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

const data = ref(findCollegeAndChatSession())

// 聊天消息
const chatMessages = ref([])
const onlineUserCount = ref(89)

// 快捷回复
const quickReplies = computed(() => {
  const baseReplies = [
    '请问录取分数线是多少？',
    '专业课程设置如何？',
    '就业前景怎么样？',
    '有什么奖学金吗？',
    '国际交流机会多吗？'
  ]

  // 根据学院专业添加特定问题
  const specificReplies = []
  if (data.value?.collegeInfo?.topMajors?.includes('人工智能')) {
    specificReplies.push('人工智能专业的培养方向是什么？')
  }
  if (data.value?.collegeInfo?.topMajors?.includes('计算机')) {
    specificReplies.push('计算机专业的核心课程有哪些？')
  }

  return [...baseReplies, ...specificReplies]
})

// 常见问题
const faqList = ref([
  { question: '学院录取分数线要求' },
  { question: '专业课程设置和培养方案' },
  { question: '毕业生就业情况和去向' },
  { question: '学费和奖学金政策' },
  { question: '国际交流和合作项目' },
  { question: '实验室和科研条件' },
  { question: '学生社团和校园生活' }
])

// 在线用户
const generateOnlineUsers = () => {
  const users = [
    { id: 1, username: '李教授', role: 'teacher', avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png' },
    { id: 2, username: '招生老师', role: 'teacher', avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png' },
    { id: 3, username: '张同学', role: 'student', avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png' },
    { id: 4, username: '王家长', role: 'parent', avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png' },
    { id: 5, username: '刘老师', role: 'teacher', avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png' }
  ]
  onlineUsers.value = users
}

// 方法
const goBack = () => {
  router.back()
}

const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  ElMessage.success(isFavorite.value ? '已关注该学院' : '已取消关注')
}

const toggleUserList = () => {
  showUserList.value = !showUserList.value
}

const toggleQuickReplies = () => {
  showQuickReplies.value = !showQuickReplies.value
}

const sendMessage = () => {
  if (!messageInput.value.trim()) return

  const message = {
    username: '用户' + Math.floor(Math.random() * 1000),
    content: messageInput.value.trim(),
    timestamp: Date.now(),
    avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png',
    type: 'user',
    isSelf: true,
    role: 'student'
  }

  chatMessages.value.push(message)
  messageInput.value = ''
  scrollToBottom()
}

const sendQuickReply = (question) => {
  messageInput.value = question
  sendMessage()
  showQuickReplies.value = false
}

const uploadImage = () => {
  ElMessage.info('图片上传功能开发中...')
}

const uploadFile = () => {
  ElMessage.info('文件上传功能开发中...')
}

const exportChat = () => {
  ElMessage.info('正在导出聊天记录...')
}

const handlePaste = (event) => {
  const items = event.clipboardData?.items
  if (!items) return

  for (let item of items) {
    if (item.type.indexOf('image') !== -1) {
      event.preventDefault()
      ElMessage.info('图片粘贴功能开发中...')
      break
    }
  }
}

const formatTime = (timestamp) => {
  return new Date(timestamp).toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit'
  })
}

const getRoleText = (role) => {
  const roleMap = {
    teacher: '老师',
    student: '学生',
    parent: '家长',
    admin: '管理员'
  }
  return roleMap[role] || '用户'
}

const scrollToBottom = () => {
  nextTick(() => {
    if (chatMessagesRef.value) {
      chatMessagesRef.value.scrollTop = chatMessagesRef.value.scrollHeight
    }
  })
}

const findCollegeById = (id) => {
  collegeInfo.value = {
    id: id,
    name: data.value?.collegeInfo?.name || '计算机科学与技术系',
    university: data.value?.universityInfo?.name || '清华大学'
  }
}

// 生命周期
onMounted(() => {
  findCollegeById(collegeId.value)
  generateOnlineUsers()

  // 添加欢迎消息
  if (data.value) {
    const welcomeMessage = {
      username: '系统',
      content: `欢迎来到${data.value.collegeInfo.name}在线咨询！`,
      timestamp: Date.now(),
      type: 'system'
    }
    chatMessages.value.push(welcomeMessage)
  }
})
</script>

<style scoped>
.chat-college-detail {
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
  padding: 40px 20px;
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

/* 学院信息头部 */
.college-header {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  padding: 24px 0;
}

.header-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.university-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.university-logo {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  object-fit: cover;
  border: 3px solid rgba(255, 255, 255, 0.3);
}

.university-details h1 {
  font-size: 20px;
  margin-bottom: 4px;
}

.university-details h2 {
  font-size: 16px;
  font-weight: 400;
  opacity: 0.9;
  margin: 0;
}

.college-meta {
  display: flex;
  gap: 24px;
  margin-top: 12px;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  opacity: 0.9;
}

/* 主要内容区域 */
.chat-main {
  display: flex;
  gap: 20px;
  max-width: 1200px;
  margin: 20px auto;
  padding: 0 20px;
}

.chat-section {
  flex: 2;
}

.info-section {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

/* 聊天容器 */
.chat-container {
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
  height: 600px;
}

.chat-header {
  padding: 16px 20px;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: #FAFAFA;
}

.header-info h3 {
  margin: 0 0 4px 0;
  font-size: 18px;
  font-weight: 600;
  color: #333;
}

.online-count {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #52C41A;
}

.online-indicator {
  width: 8px;
  height: 8px;
  background: #52C41A;
  border-radius: 50%;
}

.chat-messages {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
  max-height: 400px;
}

.chat-message {
  display: flex;
  gap: 12px;
  margin-bottom: 16px;
}

.chat-message.self-message {
  flex-direction: row-reverse;
}

.chat-message.system-message {
  justify-content: center;
  margin: 8px 0;
}

.chat-message.teacher-message .message-text {
  background: #E6F7FF;
  border-left: 3px solid #1890FF;
}

.user-avatar {
  position: relative;
  flex-shrink: 0;
}

.user-role {
  position: absolute;
  bottom: -2px;
  right: -2px;
  background: #FF7800;
  color: white;
  font-size: 10px;
  padding: 2px 4px;
  border-radius: 8px;
  font-weight: 500;
}

.user-role.teacher {
  background: #1890FF;
}

.user-role.admin {
  background: #52C41A;
}

.message-content {
  flex: 1;
  min-width: 0;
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
  font-size: 14px;
}

.username.teacher {
  color: #1890FF;
}

.username.admin {
  color: #52C41A;
}

.timestamp {
  font-size: 12px;
  color: #999;
}

.message-text {
  background: #F4F4F4;
  padding: 12px 16px;
  border-radius: 12px;
  font-size: 14px;
  line-height: 1.5;
  word-wrap: break-word;
  white-space: pre-wrap;
}

.self-message .message-text {
  background: #FF7800;
  color: white;
}

.system-message .message-text {
  background: #F0F0F0;
  color: #666;
  padding: 8px 12px;
  border-radius: 8px;
  font-size: 12px;
  text-align: center;
}

/* 输入区域 */
.chat-input-section {
  border-top: 1px solid #F0F0F0;
  background: #FAFAFA;
}

.quick-replies {
  padding: 12px 20px;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.quick-reply-btn {
  background: white;
  border: 1px solid #E5E5E5;
  padding: 6px 12px;
  border-radius: 16px;
  font-size: 12px;
  color: #666;
  cursor: pointer;
  transition: all 0.3s;
}

.quick-reply-btn:hover {
  border-color: #FF7800;
  color: #FF7800;
  background: #FFF4E6;
}

.input-toolbar {
  padding: 8px 20px;
  display: flex;
  gap: 8px;
  border-bottom: 1px solid #F0F0F0;
}

.input-container {
  padding: 12px 20px;
  display: flex;
  gap: 12px;
  align-items: flex-end;
}

.message-input {
  flex: 1;
}

.input-actions {
  display: flex;
  gap: 8px;
}

/* 信息卡片 */
.info-card,
.faq-card,
.users-card {
  background: white;
  border-radius: 8px;
  padding: 20px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.info-title {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 16px;
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.info-content {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.info-item .label {
  font-size: 12px;
  color: #666;
  font-weight: 500;
}

.info-item .value {
  font-size: 14px;
  color: #333;
  line-height: 1.4;
}

.info-item .description {
  line-height: 1.6;
}

.info-item .full-description {
  line-height: 1.8;
}

/* FAQ */
.faq-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.faq-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 16px;
  background: #FAFAFA;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s;
  border: 1px solid transparent;
}

.faq-item:hover {
  background: #FFF4E6;
  border-color: #FF7800;
}

.faq-question {
  font-size: 14px;
  color: #333;
  flex: 1;
}

/* 用户列表 */
.users-card {
  max-height: 400px;
  overflow-y: auto;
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
}

.user-info {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.user-name {
  font-size: 14px;
  color: #333;
  font-weight: 500;
}

.user-info .user-role {
  font-size: 11px;
  padding: 2px 6px;
  border-radius: 4px;
  align-self: flex-start;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    gap: 16px;
    align-items: flex-start;
  }

  .college-meta {
    gap: 16px;
  }

  .chat-main {
    flex-direction: column;
    gap: 16px;
    padding: 0 16px;
  }

  .chat-container {
    height: 500px;
  }

  .chat-messages {
    max-height: 300px;
    padding: 16px;
  }

  .quick-replies {
    padding: 8px 16px;
  }

  .input-container {
    padding: 8px 16px;
  }

  .info-section {
    order: -1;
  }
}
</style>