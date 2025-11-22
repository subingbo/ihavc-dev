<template id="video-lecuture-live">
  <div class="live-container">
    <!-- 错误状态 -->
    <div v-if="!collegeInfo" class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到开放日信息</h2>
      <p>抱歉，我们无法找到ID为 {{ collegeId }} 的开放日信息。</p>
      <el-button type="primary" @click="goBack">
        返回上一页
      </el-button>
    </div>

    <!-- 主要内容 -->
    <div v-else>
      <!-- 直播页面标题 -->
      <div class="live-page-title">
        <div class="title-content">
          <div class="title-info">
            <h1 class="page-title">{{ lectureData.title }}</h1>
          </div>
        </div>
      </div>

      <!-- 顶部内容区域：主内容 + FAQ -->
      <div class="top-content-area">
        <!-- 主要内容区域 -->
        <div class="live-main">
          <!-- 视频宣讲内容 -->
          <div class="tab-content video-content">
            <!-- 视频播放区域 -->
            <div class="video-section">
              <div class="video-container">
                <!-- 模拟视频播放器 -->
                <div class="video-player" :class="{ 'live-active': isLive }">
                  <!-- 视频背景或封面 -->
                  <div class="video-background">
                    <img v-if="!isLive" :src="lectureData.coverImage || defaultCover" :alt="lectureData.title" />
                  </div>

                  <!-- 排队人数显示 -->
                  <div class="queue-count" v-if="!isLive && queueCount > 0">
                    <el-icon><User /></el-icon>
                    <span>{{ queueCount }} 人排队</span>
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

                  <!-- 播放器控制按钮组 -->
                  <div class="player-controls">
                    <button class="control-btn microphone-btn" @click="toggleMicrophone" :class="{ active: isMicrophoneOn }">
                      <el-icon><Microphone /></el-icon>
                      <span>{{ isMicrophoneOn ? '关闭麦克风' : '开启麦克风' }}</span>
                    </button>
                    <button class="control-btn camera-btn" @click="toggleCamera" :class="{ active: isCameraOn }">
                      <el-icon><VideoCameraFilled /></el-icon>
                      <span>{{ isCameraOn ? '关闭摄像头' : '开启摄像头' }}</span>
                    </button>
                    <button class="control-btn message-btn" @click="toggleMessageInput" :class="{ active: showMessagePopup }">
                      <el-icon><ChatDotRound /></el-icon>
                      <span>{{ showMessagePopup ? '取消发送' : '发送消息' }}</span>
                    </button>
                  </div>

                  <!-- 弹幕发送输入框 -->
                  <div v-if="showMessagePopup" class="message-popup">
                    <div class="message-input-wrapper">
                      <input
                        v-model="danmuMessage"
                        ref="danmuInput"
                        class="danmu-input"
                        placeholder="发送信息..."
                        @keydown.enter="sendDanmu"
                        @keydown.esc="hideMessageInput"
                        maxlength="50"
                      />
                      <div class="message-input-actions">
                        <span class="char-count">{{ danmuMessage.length }}/50</span>
                        <button class="danmu-send-btn" @click="sendDanmu" :disabled="!danmuMessage.trim()">
                          发送
                        </button>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 视频下方信息栏 -->
              <div class="video-info-bar">
                <div class="info-left">
                  <h3 class="video-title">{{ lectureData.title }}</h3>
                  <div class="video-meta">
                    <span class="speaker">学院：{{ lectureData.collegeName }}</span>
                    <span class="time">{{ lectureData.time }}</span>
                  </div>
                </div>
                <div class="info-right">
                  <button v-if="!isLive && !isQueued" class="queue-action-btn" @click="joinQueue">
                    <el-icon><User /></el-icon>
                    <span>加入排队</span>
                    <span class="queue-badge" v-if="queueCount > 0">{{ queueCount }}</span>
                  </button>
                  <button v-else-if="!isLive && isQueued" class="queue-action-btn queued" @click="leaveQueue">
                    <el-icon><User /></el-icon>
                    <div class="queue-info">
                      <span class="queue-status">排队中...</span>
                      <span class="queue-position" v-if="queueCount > 0">前面还有{{ queueCount }}人</span>
                    </div>
                  </button>
                </div>
              </div>
            </div>

            <!-- 互动区域 -->
            <div class="interaction-section">
              <!-- 老师列表 -->
              <div class="teacher-list">
                <div class="teacher-list-header">
                  <h3>老师列表</h3>
                  <div class="teacher-count">{{ onlineTeachers.length }} 人在线</div>
                </div>
                <div class="teacher-list-content">
                  <div
                    v-for="teacher in onlineTeachers"
                    :key="teacher.id"
                    class="teacher-item"
                    :class="{ 'in-queue': teacher.queueCount > 0, 'available': teacher.queueCount === 0 }"
                    @click="joinTeacherQueue(teacher)"
                  >
                    <div class="teacher-avatar">
                      <el-avatar :size="48" :src="teacher.avatar">
                        <el-icon><User /></el-icon>
                      </el-avatar>
                      <div class="status-dot" :class="{ 'active': teacher.isOnline }"></div>
                    </div>
                    <div class="teacher-info">
                      <h4 class="teacher-name">{{ teacher.name }}</h4>
                      <p class="teacher-title">{{ teacher.title }}</p>
                      <p class="teacher-majors">{{ teacher.majors }}</p>
                    </div>
                    <div class="teacher-status">
                      <div v-if="teacher.queueCount > 0" class="queue-info">
                        <span class="queue-number">{{ teacher.queueCount }}</span>
                        <span class="queue-text">人排队</span>
                      </div>
                      <div v-else class="available-status">
                        <span class="status-text">可咨询</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- 临时调试信息 -->
      <div style="background: #ffcccc; padding: 20px; margin: 20px; border-radius: 8px;">
        <h4>调试信息：</h4>
        <p>data: {{ data }}</p>
        <p>data.collegeInfo: {{ data?.collegeInfo }}</p>
        <p>collegeInfo computed: {{ collegeInfo }}</p>
      </div>

      <!-- 学院信息展示 -->
      <div class="college-info-section" v-if="data && data.collegeInfo">
        <div class="container">
          <div class="info-grid">
            <div class="info-card">
              <div class="info-icon">
                <el-icon><School /></el-icon>
              </div>
              <div class="info-content">
                <h4>学院名称</h4>
                <p>{{ data.collegeInfo.name }}</p>
              </div>
            </div>

            <div class="info-card">
              <div class="info-icon">
                <el-icon><User /></el-icon>
              </div>
              <div class="info-content">
                <h4>负责人</h4>
                <p>{{ data.collegeInfo.dean }}</p>
              </div>
            </div>

            <div class="info-card">
              <div class="info-icon">
                <el-icon><UserFilled /></el-icon>
              </div>
              <div class="info-content">
                <h4>学生人数</h4>
                <p>{{ data.collegeInfo.studentCount }}</p>
              </div>
            </div>

            <div class="info-card">
              <div class="info-icon">
                <el-icon><Star /></el-icon>
              </div>
              <div class="info-content">
                <h4>优势专业</h4>
                <p>{{ data.collegeInfo.topMajors }}</p>
              </div>
            </div>
          </div>

          <div class="description-card">
            <h3>学院介绍</h3>
            <p>{{ data.collegeInfo.fullDescription || data.collegeInfo.description }}</p>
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
  Warning,
  User,
  FullScreen,
  Microphone,
  VideoCameraFilled,
  ChatDotRound,
  Check,
  School
} from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

const router = useRouter()
const route = useRoute()

// Props
const collegeId = computed(() => route.params.collegeId)

// 响应式数据
const isLive = ref(false)
const viewerCount = ref(0)
const queueCount = ref(0)
const isQueued = ref(false)
const danmuMessage = ref('')
const showMessagePopup = ref(false)
const showQualityPanel = ref(false)
const selectedQuality = ref('超清')
const isMicrophoneOn = ref(false)
const isCameraOn = ref(false)
const danmuInput = ref(null)

// 学院数据
const collegeInfo = computed(() => {
  if (data.value) {
    return data.value.collegeInfo
  }
  return null
})

// 从JSON获取学院和直播数据
const findCollegeAndSession = () => {
  for (const university of lectureDataJson.universities) {
    for (const college of university.colleges || []) {
      for (const session of college.openDaySessions || []) {
        if (session.id == collegeId.value) {
          return {
            collegeInfo: college,
            sessionInfo: session,
            universityInfo: university
          }
        }
      }

      // 也检查 liveSessions
      for (const session of college.liveSessions || []) {
        if (session.id == collegeId.value) {
          return {
            collegeInfo: college,
            sessionInfo: session,
            universityInfo: university
          }
        }
      }

      // 备用方案：如果学院ID直接匹配
      if (college.id == collegeId.value) {
        return {
          collegeInfo: college,
          sessionInfo: {
            id: college.id,
            title: `${college.name}开放日`,
            time: '即将开始',
            speaker: college.dean,
            status: '即将开始'
          },
          universityInfo: university
        }
      }
    }
  }
  return null
}

const data = ref(findCollegeAndSession())


const defaultCover = 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg'

// 清晰度选项
const qualities = ['流畅', '标清', '高清', '超清', '蓝光']

// 讲座数据
const lectureData = computed(() => {
  if (data.value) {
    return {
      title: data.value.sessionInfo.title,
      collegeName: data.value.collegeInfo.name,
      speaker: data.value.sessionInfo.speaker || data.value.collegeInfo.dean,
      time: data.value.sessionInfo.time,
      coverImage: defaultCover
    }
  }
  return {}
})

// 在线老师列表
const onlineTeachers = ref([
  {
    id: 1,
    name: '张教授',
    title: '招生办主任',
    majors: '计算机科学、人工智能',
    avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png',
    isOnline: true,
    queueCount: 3
  },
  {
    id: 2,
    name: '李老师',
    title: '专业负责人',
    majors: '软件工程、数据科学',
    avatar: 'https://cube.elemecdn.com/0/88/03b0d39583f48206768a7534e55bcpng.png',
    isOnline: true,
    queueCount: 0
  },
  {
    id: 3,
    name: '王博士',
    title: '学科带头人',
    majors: '网络安全、信息安全',
    avatar: 'https://cube.elemecdn.com/6/94/4d3ea53c4e4c6b7c8c8a8b5e5e5bcpng.png',
    isOnline: true,
    queueCount: 7
  },
  {
    id: 4,
    name: '陈教授',
    title: '实验室主任',
    majors: '人工智能、机器学习',
    avatar: 'https://cube.elemecdn.com/9/c2/f0ee8a3c7c9638a54940382568c9dpng.png',
    isOnline: false,
    queueCount: 0
  }
])

// 弹幕消息列表
const danmuMessages = ref([])

// 方法
const goBack = () => {
  router.back()
}

const startLive = () => {
  isLive.value = true
  if (isQueued.value) {
    queueCount.value = Math.max(0, queueCount.value - 1)
    isQueued.value = false
  }
  ElMessage.success('开放日开始')
}

const joinQueue = () => {
  if (!isQueued.value && !isLive.value) {
    isQueued.value = true
    queueCount.value += 1
    ElMessage.success('已加入排队，请等待开放日开始')
  } else if (isLive.value) {
    ElMessage.warning('开放日已开始，请直接进入')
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

const toggleFullscreen = () => {
  const videoPlayer = document.querySelector('.video-player')
  if (videoPlayer) {
    if (!document.fullscreenElement) {
      videoPlayer.requestFullscreen().catch(err => {
        ElMessage.warning('无法进入全屏模式')
      })
    } else {
      document.exitFullscreen()
    }
  }
}

const toggleMicrophone = () => {
  isMicrophoneOn.value = !isMicrophoneOn.value
  ElMessage.info(isMicrophoneOn.value ? '麦克风已开启' : '麦克风已关闭')
}

const toggleCamera = () => {
  isCameraOn.value = !isCameraOn.value
  ElMessage.info(isCameraOn.value ? '摄像头已开启' : '摄像头已关闭')
}

const toggleMessageInput = () => {
  showMessagePopup.value = !showMessagePopup.value
  if (showMessagePopup.value) {
    nextTick(() => {
      danmuInput.value?.focus()
    })
  }
}

const hideMessageInput = () => {
  showMessagePopup.value = false
  danmuMessage.value = ''
}

const sendDanmu = () => {
  if (!danmuMessage.value.trim()) return

  const message = {
    id: Date.now(),
    text: danmuMessage.value,
    time: new Date().toLocaleTimeString('zh-CN', { hour: '2-digit', minute: '2-digit', second: '2-digit' }),
    color: `hsl(${Math.random() * 360}, 70%, 50%)`
  }

  danmuMessages.value.push(message)

  // 模拟弹幕显示效果
  if (isLive.value) {
    setTimeout(() => {
      const danmuElement = document.createElement('div')
      danmuElement.className = 'danmu-item'
      danmuElement.style.color = message.color
      danmuElement.style.top = `${Math.random() * 80}%`
      danmuElement.textContent = message.text

      const videoPlayer = document.querySelector('.video-player')
      if (videoPlayer) {
        videoPlayer.appendChild(danmuElement)

        // 动画效果
        danmuElement.style.animation = 'danmu-scroll 8s linear'

        // 动画结束后移除
        setTimeout(() => {
          danmuElement.remove()
        }, 8000)
      }
    }, 100)
  }

  danmuMessage.value = ''
  ElMessage.success('消息已发送')
}

const selectQuality = (quality) => {
  selectedQuality.value = quality
  showQualityPanel.value = false
  ElMessage.success(`已切换到${quality}清晰度`)
}

const joinTeacherQueue = (teacher) => {
  if (teacher.queueCount === 0) {
    ElMessage.success(`已加入${teacher.name}的咨询队列`)
    teacher.queueCount++
  } else {
    ElMessage.warning(`${teacher.name}当前有${teacher.queueCount}人排队，请稍后再试`)
  }
}

const formatNumber = (num) => {
  if (num >= 10000) {
    return (num / 10000).toFixed(1) + 'w'
  }
  return num.toString()
}

// 生命周期
onMounted(() => {
  // 初始化排队人数
  queueCount.value = Math.floor(Math.random() * 50) + 10

  // 模拟排队人数变化
  const interval = setInterval(() => {
    if (!isLive.value) {
      const change = Math.floor(Math.random() * 3) - 1 // -1, 0, 1
      queueCount.value = Math.max(0, queueCount.value + change)
    }
  }, 5000)

  // 模拟观看人数增长
  const viewerInterval = setInterval(() => {
    if (isLive.value) {
      const change = Math.floor(Math.random() * 20) - 5
      viewerCount.value = Math.max(100, viewerCount.value + change)
    }
  }, 3000)

  onUnmounted(() => {
    clearInterval(interval)
    clearInterval(viewerInterval)
  })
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

.title-info {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.page-title {
  font-size: 24px;
  font-weight: bold;
  margin: 0;
}

/* 顶部内容区域 */
.top-content-area {
  max-width: 1200px;
  margin: 20px auto;
  padding: 0 20px;
}

/* 主要内容区域 */
.live-main {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 24px;
  margin-bottom: 40px;
}

/* 视频播放区域 */
.video-section {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.video-container {
  position: relative;
}

.video-player {
  position: relative;
  width: 100%;
  aspect-ratio: 16/9;
  background: #000;
  overflow: hidden;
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
  font-weight: 600;
}

.fullscreen-btn {
  position: absolute;
  top: 20px;
  right: 120px;
  width: 36px;
  height: 36px;
  background: rgba(0,0,0,0.5);
  color: white;
  border: none;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
}

.fullscreen-btn:hover {
  background: rgba(0,0,0,0.7);
}

.player-controls {
  position: absolute;
  bottom: 20px;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 12px;
}

.control-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: rgba(0,0,0,0.6);
  color: white;
  border: none;
  border-radius: 20px;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.control-btn:hover {
  background: rgba(0,0,0,0.8);
}

.control-btn.active {
  background: rgba(255, 120, 0, 0.8);
}

.message-popup {
  position: absolute;
  bottom: 80px;
  left: 50%;
  transform: translateX(-50%);
  background: rgba(0,0,0,0.8);
  border-radius: 24px;
  padding: 16px 20px;
  min-width: 300px;
}

.message-input-wrapper {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.danmu-input {
  background: rgba(255,255,255,0.1);
  border: 1px solid rgba(255,255,255,0.3);
  border-radius: 16px;
  padding: 10px 16px;
  color: white;
  font-size: 14px;
  outline: none;
}

.danmu-input::placeholder {
  color: rgba(255,255,255,0.6);
}

.message-input-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.char-count {
  font-size: 12px;
  color: rgba(255,255,255,0.6);
}

.danmu-send-btn {
  background: #FF7800;
  color: white;
  border: none;
  border-radius: 12px;
  padding: 6px 16px;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.danmu-send-btn:hover:not(:disabled) {
  background: #e55a00;
}

.danmu-send-btn:disabled {
  background: #666;
  cursor: not-allowed;
}

/* 视频信息栏 */
.video-info-bar {
  padding: 20px;
  border-top: 1px solid #F0F0F0;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.info-left {
  flex: 1;
}

.video-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
}

.video-meta {
  display: flex;
  gap: 16px;
  font-size: 14px;
  color: #666;
}

.info-right {
  display: flex;
  gap: 12px;
}

.queue-action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.queue-action-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255, 120, 0, 0.3);
}

.queue-badge {
  background: rgba(255, 255, 255, 0.3);
  color: white;
  font-size: 12px;
  padding: 2px 6px;
  border-radius: 8px;
  margin-left: 4px;
}

.queue-action-btn.queued {
  background: #999;
}

.queue-info {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
}

.queue-status {
  font-size: 14px;
}

.queue-position {
  font-size: 12px;
  opacity: 0.9;
}

/* 互动区域 */
.interaction-section {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.teacher-list-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.teacher-list-header h3 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.teacher-count {
  background: #F0F8FF;
  color: #4A90E2;
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.teacher-list-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.teacher-item {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px;
  border: 1px solid #E5E5E5;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.teacher-item:hover {
  border-color: #FF7800;
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.15);
}

.teacher-item.available {
  border-left: 4px solid #52C41A;
}

.teacher-item.in-queue {
  border-left: 4px solid #FF7800;
}

.teacher-avatar {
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
  background: #D9D9D9;
}

.status-dot.active {
  background: #52C41A;
}

.teacher-info {
  flex: 1;
  min-width: 0;
}

.teacher-name {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
}

.teacher-title {
  font-size: 14px;
  color: #666;
  margin: 0 0 2px 0;
}

.teacher-majors {
  font-size: 12px;
  color: #999;
  margin: 0;
}

.teacher-status {
  text-align: right;
  flex-shrink: 0;
}

.queue-info {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
}

.queue-number {
  font-size: 20px;
  font-weight: 700;
  color: #FF7800;
}

.queue-text {
  font-size: 12px;
  color: #666;
}

.available-status {
  padding: 6px 12px;
  background: #F6FFED;
  border-radius: 12px;
}

.status-text {
  font-size: 12px;
  color: #52C41A;
  font-weight: 600;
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

/* 弹幕样式 */
@keyframes danmu-scroll {
  from {
    transform: translateX(100%);
  }
  to {
    transform: translateX(-100%);
  }
}

.danmu-item {
  position: absolute;
  font-size: 16px;
  font-weight: 600;
  white-space: nowrap;
  text-shadow: 0 1px 2px rgba(0,0,0,0.5);
  pointer-events: none;
  z-index: 10;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .live-main {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .video-info-bar {
    flex-direction: column;
    gap: 16px;
    align-items: flex-start;
  }

  .player-controls {
    flex-direction: column;
    gap: 8px;
    bottom: 10px;
  }

  .control-btn {
    padding: 6px 12px;
    font-size: 11px;
  }

  .info-grid {
    grid-template-columns: 1fr;
  }

  .college-info-section {
    padding: 20px 16px;
  }
}
</style>