<template>
  <div class="chat-lecture-detail">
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
      <!-- 顶部宣讲信息栏 -->
      <div class="lecture-header">
      <div class="header-content">
        <div class="lecture-info">
          <div class="university-info">
            <img
              class="university-logo"
              :src="lectureData.universityLogo"
              :alt="lectureData.universityName"
            />
            <div class="university-details">
              <h1 class="university-name">{{ lectureData.universityName }}</h1>
              <h2 class="lecture-title">{{ lectureData.title }}</h2>
            </div>
          </div>
          <div class="lecture-meta">
            <div class="meta-item">
              <el-icon><Clock /></el-icon>
              <span>{{ lectureData.time }}</span>
            </div>
            <div class="meta-item">
              <el-icon><User /></el-icon>
              <span>主讲人：{{ lectureData.speaker }}</span>
            </div>
            <div class="meta-item">
              <el-icon><ChatDotRound /></el-icon>
              <span>在线聊天宣讲</span>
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
            type="default"
            :icon="Star"
          >
            关注
          </el-button>
          <el-button
            v-else
            @click="toggleFavorite"
            type="primary"
            :icon="Star"
          >
            已关注
          </el-button>
        </div>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <!-- 左侧聊天区域 -->
      <div class="chat-section">
        <div class="chat-header">
          <h3>聊天室</h3>
          <div class="room-info">
            <span class="online-count">{{ onlineUsers.length }} 人在线</span>
            <span class="lecture-status" :class="statusClass">
              {{ lectureData.status }}
            </span>
          </div>
        </div>

        <div class="chat-messages" ref="messagesContainer">
          <!-- 系统消息 -->
          <div class="system-message">
            <span>欢迎来到 {{ lectureData.universityName }} - {{ lectureData.title }} 宣讲聊天室</span>
          </div>

          <!-- 聊天消息列表 -->
          <div
            v-for="message in messages"
            :key="message.id"
            class="message-item"
            :class="{ 'own-message': message.isOwn }"
          >
            <div class="message-avatar">
              <el-avatar :size="32" :src="message.avatar">
                {{ message.username.charAt(0) }}
              </el-avatar>
            </div>
            <div class="message-content">
              <div class="message-header">
                <span class="username">{{ message.username }}</span>
                <span class="timestamp">{{ formatTime(message.timestamp) }}</span>
              </div>
              <div class="message-text">{{ message.content }}</div>
            </div>
          </div>
        </div>

        <!-- 输入区域 -->
        <div class="input-section">
          <div class="input-container">
            <el-input
              v-model="newMessage"
              type="textarea"
              :rows="2"
              placeholder="输入消息..."
              @keydown.ctrl.enter="sendMessage"
              @keydown.meta.enter="sendMessage"
              maxlength="500"
              show-word-limit
            />
            <div class="input-actions">
              <el-button @click="showEmojiPicker = !showEmojiPicker" type="text">
                😊
              </el-button>
              <el-button
                @click="sendMessage"
                type="primary"
                :disabled="!newMessage.trim()"
              >
                发送 (Ctrl+Enter)
              </el-button>
            </div>
          </div>
        </div>
      </div>

      <!-- 右侧信息区域 -->
      <div class="info-section">
        <!-- 主讲人信息 -->
        <div class="speaker-card">
          <h4>主讲人信息</h4>
          <div class="speaker-info">
            <el-avatar :size="48" :src="speakerData.avatar">
              {{ speakerData.name.charAt(0) }}
            </el-avatar>
            <div class="speaker-details">
              <div class="speaker-name">{{ speakerData.name }}</div>
              <div class="speaker-title">{{ speakerData.title }}</div>
              <div class="speaker-bio">{{ speakerData.bio }}</div>
            </div>
          </div>
        </div>

        <!-- 宣讲介绍 -->
        <div class="intro-card">
          <h4>宣讲介绍</h4>
          <p>{{ lectureData.description }}</p>
        </div>

        <!-- 在线用户列表 -->
        <div class="users-card">
          <h4>在线用户 ({{ onlineUsers.length }})</h4>
          <div class="users-list">
            <div
              v-for="user in onlineUsers"
              :key="user.id"
              class="user-item"
            >
              <el-avatar :size="24" :src="user.avatar">
                {{ user.name.charAt(0) }}
              </el-avatar>
              <span class="user-name">{{ user.name }}</span>
              <el-tag v-if="user.role === 'speaker'" size="small" type="success">
                主讲人
              </el-tag>
              <el-tag v-else-if="user.role === 'assistant'" size="small" type="warning">
                助教
              </el-tag>
            </div>
          </div>
        </div>

        <!-- 相关文件 -->
        <div class="files-card">
          <h4>相关资料</h4>
          <div class="files-list">
            <div
              v-for="file in relatedFiles"
              :key="file.id"
              class="file-item"
              @click="downloadFile(file)"
            >
              <el-icon class="file-icon"><Document /></el-icon>
              <div class="file-info">
                <div class="file-name">{{ file.name }}</div>
                <div class="file-size">{{ formatFileSize(file.size) }}</div>
              </div>
              <el-icon class="download-icon"><Download /></el-icon>
            </div>
          </div>
        </div>

        <!-- 问答专区 -->
        <div class="qa-card">
          <h4>问答专区</h4>
          <div class="qa-list">
            <div
              v-for="qa in qaQuestions"
              :key="qa.id"
              class="qa-item"
            >
              <div class="question">
                <el-icon><QuestionFilled /></el-icon>
                <span class="q-text">{{ qa.question }}</span>
                <span class="q-user">{{ qa.asker }}</span>
              </div>
              <div v-if="qa.answer" class="answer">
                <el-icon><ChatDotRound /></el-icon>
                <span class="a-text">{{ qa.answer }}</span>
                <span class="a-user">{{ qa.answerer }}</span>
              </div>
              <div v-else class="no-answer">
                <el-icon><Clock /></el-icon>
                <span>等待回答...</span>
              </div>
            </div>
          </div>
          <div class="qa-input">
            <el-input
              v-model="newQuestion"
              placeholder="向主讲人提问..."
              maxlength="200"
              show-word-limit
            />
            <el-button
              @click="submitQuestion"
              type="primary"
              size="small"
              :disabled="!newQuestion.trim()"
            >
              提问
            </el-button>
          </div>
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
  Star,
  Clock,
  User,
  ChatDotRound,
  Document,
  Download,
  QuestionFilled,
  Warning
} from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

const router = useRouter()
const route = useRoute()

// 状态管理
const isFavorite = ref(false)
const newMessage = ref('')
const newQuestion = ref('')
const showEmojiPicker = ref(false)
const messagesContainer = ref(null)

// 从路由参数获取宣讲ID
const lectureId = parseInt(route.params.lectureId)

// 从主讲人信息中提取职务
const extractTitle = (speakerStr) => {
  if (speakerStr.includes('教授')) return '教授'
  if (speakerStr.includes('副教授')) return '副教授'
  if (speakerStr.includes('主任')) return '主任'
  if (speakerStr.includes('院长')) return '院长'
  if (speakerStr.includes('老师')) return '老师'
  return ''
}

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

// 状态管理
const lectureData = reactive({
  id: lectureId,
  universityName: lectureInfo?.universityName || '未知大学',
  universityLogo: lectureInfo?.universityLogo || '',
  title: lectureInfo?.title || '未知宣讲',
  time: lectureInfo?.time || '',
  speaker: lectureInfo?.speaker || '未知主讲人',
  description: lectureInfo?.description || '暂无描述',
  status: lectureInfo?.status || '即将开始',
  schoolName: lectureInfo?.schoolName || '未知中学',
  schoolLocation: lectureInfo?.schoolLocation || ''
})

// 主讲人信息
const speakerData = reactive({
  name: lectureData.speaker.split('：')[0] || lectureData.speaker,
  title: extractTitle(lectureData.speaker) || '主讲人',
  bio: `${lectureData.universityName}专业教师，负责本次宣讲会的专业介绍和答疑`,
  avatar: lectureData.universityLogo
})

// 状态样式类
const statusClass = computed(() => {
  const statusMap = {
    '即将开始': 'upcoming',
    '进行中': 'live',
    '已结束': 'finished'
  }
  return statusMap[lectureData.status] || 'upcoming'
})

// 模拟在线用户
const onlineUsers = ref([
  { id: 1, name: '李教授', role: 'speaker', avatar: '' },
  { id: 2, name: '助教小王', role: 'assistant', avatar: '' },
  { id: 3, name: '张同学', role: 'student', avatar: '' },
  { id: 4, name: '刘同学', role: 'student', avatar: '' },
  { id: 5, name: '陈同学', role: 'student', avatar: '' },
  { id: 6, name: '王同学', role: 'student', avatar: '' }
])

// 模拟聊天消息
const messages = ref([
  {
    id: 1,
    username: speakerData.name,
    content: `欢迎各位同学参加${lectureData.universityName}的宣讲会！今天我们将详细介绍${lectureData.title}的相关内容。`,
    timestamp: new Date(Date.now() - 300000),
    isOwn: false,
    avatar: speakerData.avatar
  },
  {
    id: 2,
    username: '助教',
    content: '同学们可以提前准备问题，等会儿会有专门的问答环节，大家有什么问题都可以提出来。',
    timestamp: new Date(Date.now() - 240000),
    isOwn: false,
    avatar: ''
  },
  {
    id: 3,
    username: '张同学',
    content: `老师好！请问${lectureData.universityName}的${lectureData.title.split('发展前景')[0] || '相关专业'}有什么特色？`,
    timestamp: new Date(Date.now() - 180000),
    isOwn: false,
    avatar: ''
  },
  {
    id: 4,
    username: '我',
    content: '很感兴趣，想了解一下就业前景怎么样？',
    timestamp: new Date(Date.now() - 60000),
    isOwn: true,
    avatar: ''
  }
])

// 模拟相关文件
const relatedFiles = ref([
  {
    id: 1,
    name: `${lectureData.universityName}专业介绍.pdf`,
    size: 2048576,
    url: '#'
  },
  {
    id: 2,
    name: '2024年招生简章.pdf',
    size: 1536789,
    url: '#'
  },
  {
    id: 3,
    name: `${lectureData.title.split('发展前景')[0] || '专业'}就业统计.xlsx`,
    size: 512456,
    url: '#'
  }
])

// 模拟问答数据
const qaQuestions = ref([
  {
    id: 1,
    question: `请问${lectureData.title.split('发展前景')[0] || '专业'}对数学要求高吗？`,
    asker: '张同学',
    answer: '是的，这个专业对相关学科基础要求较高，建议同学们在高中阶段打好基础。',
    answerer: speakerData.name
  },
  {
    id: 2,
    question: `${lectureData.universityName}有国际交流项目吗？`,
    asker: '刘同学',
    answer: '我们有丰富的国际交流项目，包括2+2联合培养、交换生项目等。',
    answerer: '助教'
  },
  {
    id: 3,
    question: `这个专业的就业前景如何？`,
    asker: '陈同学',
    answer: null,
    answerer: null
  }
])

// 格式化时间
const formatTime = (timestamp) => {
  const date = new Date(timestamp)
  const hours = date.getHours().toString().padStart(2, '0')
  const minutes = date.getMinutes().toString().padStart(2, '0')
  return `${hours}:${minutes}`
}

// 格式化文件大小
const formatFileSize = (bytes) => {
  if (bytes === 0) return '0 B'
  const k = 1024
  const sizes = ['B', 'KB', 'MB', 'GB']
  const i = Math.floor(Math.log(bytes) / Math.log(k))
  return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i]
}

// 发送消息
const sendMessage = () => {
  if (!newMessage.value.trim()) return

  const message = {
    id: messages.value.length + 1,
    username: '我',
    content: newMessage.value,
    timestamp: new Date(),
    isOwn: true,
    avatar: ''
  }

  messages.value.push(message)
  newMessage.value = ''

  // 滚动到底部
  nextTick(() => {
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  })

  // 模拟自动回复
  setTimeout(() => {
    const autoReply = {
      id: messages.value.length + 1,
      username: '助教小王',
      content: '收到您的问题，老师稍后会进行详细解答。',
      timestamp: new Date(),
      isOwn: false,
      avatar: ''
    }
    messages.value.push(autoReply)

    nextTick(() => {
      if (messagesContainer.value) {
        messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
      }
    })
  }, 2000)
}

// 提交问题
const submitQuestion = () => {
  if (!newQuestion.value.trim()) return

  const question = {
    id: qaQuestions.value.length + 1,
    question: newQuestion.value,
    asker: '我',
    answer: null,
    answerer: null
  }

  qaQuestions.value.push(question)
  newQuestion.value = ''
  ElMessage.success('问题已提交，请等待主讲人回答')
}

// 下载文件
const downloadFile = (file) => {
  ElMessage.info(`正在下载 ${file.name}`)
  // 实际项目中这里会调用下载接口
}

// 切换关注状态
const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  ElMessage.success(isFavorite.value ? '已关注' : '已取消关注')
}

// 返回上一页
const goBack = () => {
  router.go(-1)
}

// 模拟新消息推送
let messageInterval = null

onMounted(() => {
  // 滚动到底部
  nextTick(() => {
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  })

  // 模拟定期接收新消息
  messageInterval = setInterval(() => {
    const professionalTitle = lectureData.title.split('发展前景')[0] || lectureData.title.split('介绍')[0] || '专业'
    const randomMessages = [
      `请问${lectureData.universityName}的${professionalTitle}师资力量怎么样？`,
      `${lectureData.universityName}的${professionalTitle}录取分数线大概多少？`,
      `这个专业有实践机会吗？`,
      `请问毕业生的就业率如何？`,
      `专业课程设置有什么特色？`
    ]

    const randomUser = onlineUsers.value.filter(u => u.role === 'student')[
      Math.floor(Math.random() * 4) + 2
    ]

    if (randomUser && Math.random() > 0.7) {
      const message = {
        id: messages.value.length + 1,
        username: randomUser.name,
        content: randomMessages[Math.floor(Math.random() * randomMessages.length)],
        timestamp: new Date(),
        isOwn: false,
        avatar: ''
      }
      messages.value.push(message)

      nextTick(() => {
        if (messagesContainer.value) {
          messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
        }
      })
    }
  }, 15000)
})

onUnmounted(() => {
  if (messageInterval) {
    clearInterval(messageInterval)
  }
})
</script>

<style scoped>
.chat-lecture-detail {
  font-family: 'Noto Sans SC', sans-serif;
  background-color: #f5f5f5;
  min-height: 100vh;
}

/* 顶部宣讲信息栏 */
.lecture-header {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  padding: 16px 0;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.header-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 24px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 24px;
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

.university-details {
  flex: 1;
}

.university-name {
  font-size: 24px;
  font-weight: bold;
  margin: 0 0 4px 0;
}

.lecture-title {
  font-size: 16px;
  margin: 0;
  opacity: 0.9;
}

.lecture-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
  margin-top: 8px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  opacity: 0.9;
}

.header-actions {
  display: flex;
  gap: 12px;
}

/* 主要内容区域 */
.main-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 24px;
  display: grid;
  grid-template-columns: 1fr 320px;
  gap: 24px;
}

/* 左侧聊天区域 */
.chat-section {
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
  height: calc(100vh - 200px);
  max-height: 700px;
}

.chat-header {
  padding: 16px 20px;
  border-bottom: 1px solid #f0f0f0;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.chat-header h3 {
  margin: 0;
  font-size: 18px;
  color: #333;
}

.room-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.online-count {
  font-size: 14px;
  color: #666;
}

.lecture-status {
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
}

.lecture-status.upcoming {
  background-color: #fff4e6;
  color: #e65c00;
}

.lecture-status.live {
  background-color: #e6f7e6;
  color: #52c41a;
}

.lecture-status.finished {
  background-color: #f5f5f5;
  color: #999;
}

/* 聊天消息区域 */
.chat-messages {
  flex: 1;
  overflow-y: auto;
  padding: 20px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.system-message {
  text-align: center;
  color: #999;
  font-size: 12px;
  padding: 8px 16px;
  background-color: #f9f9f9;
  border-radius: 12px;
  align-self: center;
}

.message-item {
  display: flex;
  gap: 12px;
  align-items: flex-start;
}

.message-item.own-message {
  flex-direction: row-reverse;
}

.message-item.own-message .message-content {
  background-color: #e6f7ff;
}

.message-content {
  flex: 1;
  max-width: 70%;
}

.message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.username {
  font-size: 14px;
  font-weight: 500;
  color: #333;
}

.timestamp {
  font-size: 12px;
  color: #999;
}

.message-text {
  background-color: #f5f5f5;
  padding: 8px 12px;
  border-radius: 12px;
  font-size: 14px;
  line-height: 1.4;
  word-wrap: break-word;
}

/* 输入区域 */
.input-section {
  border-top: 1px solid #f0f0f0;
  padding: 16px 20px;
}

.input-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.input-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

/* 右侧信息区域 */
.info-section {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.info-section > div {
  background: white;
  border-radius: 8px;
  padding: 16px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.info-section h4 {
  margin: 0 0 12px 0;
  font-size: 16px;
  color: #333;
  border-bottom: 1px solid #f0f0f0;
  padding-bottom: 8px;
}

/* 主讲人信息 */
.speaker-info {
  display: flex;
  gap: 12px;
  align-items: flex-start;
}

.speaker-details {
  flex: 1;
}

.speaker-name {
  font-size: 16px;
  font-weight: 500;
  color: #333;
  margin-bottom: 4px;
}

.speaker-title {
  font-size: 14px;
  color: #666;
  margin-bottom: 8px;
}

.speaker-bio {
  font-size: 13px;
  color: #999;
  line-height: 1.4;
}

/* 在线用户列表 */
.users-list {
  max-height: 200px;
  overflow-y: auto;
}

.user-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 0;
  border-bottom: 1px solid #f9f9f9;
}

.user-item:last-child {
  border-bottom: none;
}

.user-name {
  flex: 1;
  font-size: 14px;
  color: #333;
}

/* 文件列表 */
.files-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.file-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  background-color: #f9f9f9;
  border-radius: 6px;
  cursor: pointer;
  transition: background-color 0.2s;
}

.file-item:hover {
  background-color: #f0f0f0;
}

.file-icon {
  color: #666;
}

.file-info {
  flex: 1;
}

.file-name {
  font-size: 14px;
  color: #333;
  margin-bottom: 2px;
}

.file-size {
  font-size: 12px;
  color: #999;
}

.download-icon {
  color: #666;
}

/* 问答专区 */
.qa-list {
  max-height: 300px;
  overflow-y: auto;
  margin-bottom: 16px;
}

.qa-item {
  margin-bottom: 16px;
  padding-bottom: 16px;
  border-bottom: 1px solid #f0f0f0;
}

.qa-item:last-child {
  margin-bottom: 0;
  padding-bottom: 0;
  border-bottom: none;
}

.question, .answer {
  display: flex;
  align-items: flex-start;
  gap: 8px;
  margin-bottom: 8px;
}

.question {
  color: #333;
}

.answer {
  color: #666;
  margin-left: 20px;
}

.no-answer {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #999;
  font-size: 13px;
  margin-left: 20px;
}

.q-text, .a-text {
  flex: 1;
  font-size: 14px;
  line-height: 1.4;
}

.q-user, .a-user {
  font-size: 12px;
  color: #999;
  white-space: nowrap;
}

.qa-input {
  display: flex;
  gap: 8px;
  align-items: flex-start;
}

.qa-input .el-input {
  flex: 1;
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .main-content {
    grid-template-columns: 1fr;
    padding: 16px;
  }

  .info-section {
    order: 2;
  }

  .chat-section {
    order: 1;
    height: 500px;
  }

  .header-content {
    flex-direction: column;
    align-items: flex-start;
  }

  .lecture-meta {
    gap: 12px;
  }

  .meta-item {
    font-size: 13px;
  }
}

@media (max-width: 768px) {
  .university-info {
    flex-direction: column;
    text-align: center;
    gap: 12px;
  }

  .university-name {
    font-size: 20px;
  }

  .lecture-title {
    font-size: 14px;
  }

  .chat-section {
    height: 400px;
  }

  .message-content {
    max-width: 85%;
  }

  .users-list {
    max-height: 150px;
  }

  .qa-list {
    max-height: 200px;
  }
}

/* 滚动条样式 */
.chat-messages::-webkit-scrollbar,
.users-list::-webkit-scrollbar,
.qa-list::-webkit-scrollbar {
  width: 6px;
}

.chat-messages::-webkit-scrollbar-track,
.users-list::-webkit-scrollbar-track,
.qa-list::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.chat-messages::-webkit-scrollbar-thumb,
.users-list::-webkit-scrollbar-thumb,
.qa-list::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.chat-messages::-webkit-scrollbar-thumb:hover,
.users-list::-webkit-scrollbar-thumb:hover,
.qa-list::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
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
  background-color: #f5f5f5;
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