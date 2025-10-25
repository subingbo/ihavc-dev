<template>
  <div class="open-day-detail">
    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <div class="loading-spinner"></div>
      <p>正在加载高校信息...</p>
    </div>

    <!-- 主要内容 -->
    <div v-if="currentUniversityData.name" class="container">
      <!-- 高校信息卡片 -->
      <div class="university-card">
        <!-- 头部信息 -->
        <div class="university-header">
          <div class="header-content">
            <div class="university-info">
              <img
                class="university-logo"
                :src="currentUniversityData.logo"
                :alt="currentUniversityData.name + ' Logo'"
              />
              <div class="university-details">
                <div class="title-section">
                  <h1 class="university-name">{{ currentUniversityData.name }}</h1>
                  <div class="location-tag">
                    <el-icon><LocationInformation /></el-icon>
                    <span class="location-text">{{ currentUniversityData.location }}</span>
                  </div>
                </div>
                <div class="basic-info">
                  <span>{{ currentUniversityData.type }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentUniversityData.level }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentUniversityData.category }}</span>
                  <span class="separator">|</span>
                  <span>成立于{{ currentUniversityData.foundedYear }}</span>
                </div>
              </div>
            </div>
            <div class="action-buttons">
              <div class="action-item">
                <button
                  class="icon-button"
                  :class="{ active: isFavorite }"
                  @click="toggleFavorite"
                >
                  <el-icon><Star /></el-icon>
                </button>
                <span class="action-label">关注</span>
              </div>
              <div class="action-item">
                <button class="icon-button" @click="handleWebsite">
                  <el-icon><Link /></el-icon>
                </button>
                <span class="action-label">官网</span>
              </div>
            </div>
          </div>

          <!-- 标签区域 -->
          <div class="tags-section">
            <span
              v-for="tag in universityTags"
              :key="tag"
              class="tag"
            >
              {{ tag }}
            </span>
          </div>
        </div>
      </div>

      <!-- 学院展示卡片 -->
      <div class="college-card">
        <h2 class="card-title">学院展示</h2>

        <!-- 搜索框 -->
        <div class="search-section">
          <el-input
            v-model="searchKeyword"
            placeholder="搜索学院名称或专业方向"
            prefix-icon="Search"
            class="search-input"
            @keyup.enter="handleSearch"
          />
        </div>

        <!-- 选项卡 -->
        <div class="tabs-section">
          <div class="tabs">
            <button
              class="tab-btn"
              :class="{ active: activeTab === 'live' }"
              @click="setActiveTab('live')"
            >
              直播间
            </button>
            <button
              class="tab-btn"
              :class="{ active: activeTab === 'chat' }"
              @click="setActiveTab('chat')"
            >
              在线聊天
            </button>
          </div>
        </div>

        <!-- 学院列表 -->
        <div class="college-list">

          <div
            v-for="college in displayedColleges"
            :key="college.id"
            class="college-item"
          >
            <div class="college-icon">
              <el-icon><School /></el-icon>
            </div>
            <div class="college-content">
              <div class="college-header">
                <div class="college-info">
                  <h3 class="college-name">{{ college.name }}</h3>
                  <h4 class="college-major">{{ college.majorDirection }}</h4>
                </div>
                <span class="college-status" v-if="getSessionStatus(college)">
                  {{ getSessionStatus(college) }}
                </span>
              </div>
              <div class="college-details">
                <div class="detail-item">
                  <el-icon><User /></el-icon>
                  <span>院长：{{ college.dean }}</span>
                </div>
                <div class="detail-item">
                  <el-icon><UserFilled /></el-icon>
                  <span>学生人数：{{ college.studentCount }}</span>
                </div>
                <div class="detail-item">
                  <el-icon><Star /></el-icon>
                  <span>优势专业：{{ college.topMajors }}</span>
                </div>
              </div>
              <div class="college-description">
                {{ college.description }}
              </div>
              <div class="college-actions">
                <div class="live-actions" v-if="activeTab === 'live' && getLiveSession(college)">
                  <button
                    class="live-btn"
                    @click="goToLive(getLiveSession(college))"
                  >
                    <el-icon><VideoPlay /></el-icon>
                    <span>进入直播间</span>
                  </button>
                </div>
                <div class="chat-actions" v-if="activeTab === 'chat' && getChatSession(college)">
                  <button
                    class="chat-btn"
                    @click="goToChat(getChatSession(college))"
                  >
                    <el-icon><ChatDotRound /></el-icon>
                    <span>在线咨询</span>
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <div v-if="displayedColleges.length === 0" class="empty-state">
          <el-icon class="empty-icon"><School /></el-icon>
          <p class="empty-text">
            {{ searchKeyword ? `未找到包含"${searchKeyword}"的学院` : `暂无${activeTab === 'live' ? '直播间' : '在线聊天'}信息` }}
          </p>
        </div>
      </div>
    </div>

    <!-- 错误状态 -->
    <div v-else class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到高校信息</h2>
      <p>抱歉，我们无法找到ID为 {{ props.id }} 的高校信息。</p>
      <el-button type="primary" @click="router.push('/open-day')">
        返回开放日列表
      </el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  LocationInformation,
  Star,
  Link,
  Search,
  School,
  User,
  UserFilled,
  VideoPlay,
  ChatDotRound,
  Calendar,
  Warning
} from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

const router = useRouter()
const route = useRoute()

// Props
const props = defineProps({
  id: {
    type: [String, Number],
    required: true
  }
})

// 响应式数据
const loading = ref(true)
const searchKeyword = ref('')
const activeTab = ref('live')
const isFavorite = ref(false)

// 当前高校数据
const currentUniversityData = ref({})

// 从JSON获取高校数据
const universities = computed(() => lectureDataJson.universities || [])


// 计算属性
const universityTags = computed(() => currentUniversityData.value.tags || [])

const displayedColleges = computed(() => {
  if (!currentUniversityData.value.colleges) return []

  let colleges = currentUniversityData.value.colleges

  // 搜索过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    colleges = colleges.filter(college =>
      college.name.toLowerCase().includes(keyword) ||
      college.majorDirection.toLowerCase().includes(keyword) ||
      college.topMajors.toLowerCase().includes(keyword)
    )
  }

  // 根据tab过滤显示的会话
  if (activeTab.value === 'live') {
    colleges = colleges.filter(college => college.liveSessions && college.liveSessions.length > 0)
  } else if (activeTab.value === 'chat') {
    colleges = colleges.filter(college => college.chatSessions && college.chatSessions.length > 0)
  }

  return colleges
})

// 方法
const findUniversityById = (id) => {
  console.log('查找高校ID:', id, '类型:', typeof id, '转换为数字:', parseInt(id))
  const targetId = parseInt(id)

  // 查找高校数据中的匹配项
  const university = universities.value.find(university => {
    console.log('检查:', university.name, 'ID:', university.id, '是否匹配:', university.id === targetId)
    return university.id === targetId && university.category === '综合性大学' // 只查找高校类别中的数据
  })

  console.log('查找结果:', university?.name || '未找到')
  return university
}

const setActiveTab = (tab) => {
  activeTab.value = tab
  searchKeyword.value = ''
}

const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  ElMessage.success(isFavorite.value ? '已关注' : '已取消关注')
}

const handleWebsite = () => {
  if (currentUniversityData.value.website) {
    window.open(currentUniversityData.value.website, '_blank')
  } else {
    ElMessage.warning('暂无官网链接')
  }
}

const handleSearch = () => {
  // 搜索逻辑已在计算属性中处理
}

const getLiveSession = (college) => {
  return college.liveSessions && college.liveSessions.length > 0 ? college.liveSessions[0] : null
}

const getChatSession = (college) => {
  return college.chatSessions && college.chatSessions.length > 0 ? college.chatSessions[0] : null
}

const getSessionStatus = (college) => {
  const session = activeTab.value === 'live' ? getLiveSession(college) : getChatSession(college)
  if (!session) return ''

  switch (session.status) {
    case '直播中':
    case '在线':
      return '在线'
    case '即将开始':
    case '预约中':
      return '即将开始'
    default:
      return session.status
  }
}

const goToLive = (session) => {
  if (!session) return

  router.push({
    name: 'OpenDayLive',
    params: {
      collegeId: session.id
    },
    query: {
      university: currentUniversityData.value.name,
      college: session.title
    }
  })
}

const goToChat = (session) => {
  if (!session) return

  router.push({
    name: 'OpenDayChat',
    params: {
      collegeId: session.id
    },
    query: {
      university: currentUniversityData.value.name,
      college: session.title
    }
  })
}

// 生命周期
onMounted(() => {
  // 获取高校数据
  const university = findUniversityById(props.id)

  if (university) {
    currentUniversityData.value = university
    // 检查是否已经关注
    const savedFavorites = JSON.parse(localStorage.getItem('favoriteUniversities') || '[]')
    isFavorite.value = savedFavorites.includes(university.id)
  }

  setTimeout(() => {
    loading.value = false
  }, 800)
})
</script>

<style scoped>
.open-day-detail {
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

.loading-container p {
  color: #666666;
  font-size: 16px;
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

/* 高校信息卡片 */
.university-card {
  background: white;
  border-radius: 12px;
  padding: 32px;
  margin-bottom: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.university-header {
  margin-bottom: 24px;
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 20px;
}

.university-info {
  display: flex;
  align-items: flex-start;
  gap: 20px;
}

.university-logo {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  object-fit: cover;
  border: 3px solid #F0F0F0;
  flex-shrink: 0;
}

.university-details {
  flex: 1;
}

.title-section {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 12px;
}

.university-name {
  font-size: 28px;
  font-weight: bold;
  color: #333333;
  margin: 0;
}

.location-tag {
  display: flex;
  align-items: center;
  gap: 4px;
  background-color: #FFF4E6;
  color: #FF7800;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 14px;
}

.location-text {
  font-weight: 500;
}

.basic-info {
  display: flex;
  align-items: center;
  gap: 12px;
  color: #666666;
  font-size: 14px;
}

.separator {
  color: #D9D9D9;
}

.action-buttons {
  display: flex;
  gap: 24px;
}

.action-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.icon-button {
  width: 44px;
  height: 44px;
  border-radius: 50%;
  border: 2px solid #E5E5E5;
  background: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
  color: #666666;
}

.icon-button:hover {
  border-color: #FF7800;
  color: #FF7800;
}

.icon-button.active {
  background-color: #FF7800;
  border-color: #FF7800;
  color: white;
}

.action-label {
  font-size: 12px;
  color: #666666;
}

.tags-section {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  background-color: #F0F8FF;
  color: #4A90E2;
  padding: 6px 12px;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 500;
  border: 1px solid #D6E4FF;
}

/* 学院展示卡片 */
.college-card {
  background: white;
  border-radius: 12px;
  padding: 32px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.card-title {
  font-size: 24px;
  font-weight: bold;
  color: #333333;
  margin-bottom: 24px;
}

.search-section {
  margin-bottom: 24px;
}

.search-input {
  max-width: 400px;
}

/* 选项卡 */
.tabs-section {
  margin-bottom: 24px;
}

.tabs {
  display: flex;
  background: #F8F8F8;
  border-radius: 8px;
  padding: 4px;
  gap: 4px;
}

.tab-btn {
  flex: 1;
  padding: 12px 24px;
  border: none;
  background: transparent;
  border-radius: 6px;
  font-size: 16px;
  font-weight: 500;
  color: #666666;
  cursor: pointer;
  transition: all 0.3s ease;
}

.tab-btn:hover {
  color: #FF7800;
}

.tab-btn.active {
  background: white;
  color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.2);
}

/* 学院列表 */
.college-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.college-item {
  display: flex;
  gap: 16px;
  padding: 20px;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  transition: all 0.3s ease;
  background: #FAFAFA;
}

.college-item:hover {
  border-color: #FF7800;
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.1);
}

.college-icon {
  width: 48px;
  height: 48px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 24px;
  flex-shrink: 0;
}

.college-content {
  flex: 1;
  min-width: 0;
}

.college-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 12px;
}

.college-info {
  flex: 1;
  min-width: 0;
}

.college-name {
  font-size: 18px;
  font-weight: bold;
  color: #333333;
  margin-bottom: 4px;
  line-height: 1.3;
}

.college-major {
  font-size: 14px;
  color: #666666;
  margin: 0;
  line-height: 1.4;
}

.college-status {
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
  white-space: nowrap;
  background: linear-gradient(135deg, #52C41A, #73D13D);
  color: white;
  border: none;
  flex-shrink: 0;
}

.college-details {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
  margin-bottom: 12px;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  color: #666666;
  flex-wrap: wrap;
}

.detail-item .el-icon {
  color: #FF7800;
  font-size: 16px;
  flex-shrink: 0;
}

.college-description {
  font-size: 14px;
  color: #666666;
  line-height: 1.6;
  margin-bottom: 16px;
}

.college-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.live-btn,
.chat-btn {
  padding: 8px 16px;
  border-radius: 6px;
  border: none;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 4px;
}

.live-btn {
  background: linear-gradient(135deg, #52C41A, #73D13D);
  color: white;
}

.live-btn:hover {
  background: linear-gradient(135deg, #389E0D, #52C41A);
}

.chat-btn {
  background: linear-gradient(135deg, #722ED1, #9254DE);
  color: white;
}

.chat-btn:hover {
  background: linear-gradient(135deg, #531DAB, #722ED1);
}

/* 空状态 */
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
}

.empty-icon {
  font-size: 48px;
  color: #D9D9D9;
  margin-bottom: 16px;
}

.empty-text {
  color: #999999;
  font-size: 16px;
  margin: 0;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .container {
    padding: 0 12px;
  }

  .university-card,
  .college-card {
    padding: 20px;
  }

  .header-content {
    flex-direction: column;
    gap: 16px;
  }

  .university-info {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }

  .title-section {
    flex-direction: column;
    gap: 8px;
  }

  .basic-info {
    flex-wrap: wrap;
    justify-content: center;
  }

  .college-item {
    flex-direction: column;
    gap: 12px;
  }

  .college-details {
    flex-direction: column;
    gap: 8px;
  }

  .college-actions {
    justify-content: center;
  }
}
</style>