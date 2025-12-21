<template>
  <div class="lecture-detail">
    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <div class="loading-spinner"></div>
      <p>正在加载学校信息...</p>
    </div>

    <!-- 主要内容 -->
    <div v-else-if="currentSchoolData.name" class="main-container">
      <!-- 左侧场次安排侧边栏 -->
      <div class="left-sidebar">
        <div class="schedule-section">
          <div class="schedule-header">
            <h3>咨询会安排</h3>
          </div>

          <!-- 正在进行 -->
          <div v-if="groupedSessions.ongoing?.length > 0" class="schedule-group">
            <div class="group-header">
              <h4>🔴 正在进行</h4>
              <span class="group-count">({{ groupedSessions.ongoing.length }})</span>
            </div>
            <div class="schedule-cards">
              <div
                v-for="session in groupedSessions.ongoing"
                :key="session.sessionId"
                class="schedule-card"
                :class="{
                  'current': session.sessionId === currentSession?.sessionId
                }"
                @click="switchToSession(session)"
              >
                <div class="card-content">
                  <h4 class="session-title">{{ session.title }}</h4>
                  <div class="session-meta">
                    <div class="session-time">
                      <el-icon><Clock /></el-icon>
                      <span>{{ session.time }}</span>
                    </div>
                    <div class="session-description">
                      {{ session.description }}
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
                <div class="card-content">
                  <h4 class="session-title">{{ session.title }}</h4>
                  <div class="session-meta">
                    <div class="session-time">
                      <el-icon><Clock /></el-icon>
                      <span>{{ session.time }}</span>
                    </div>
                    <div class="session-description">
                      {{ session.description }}
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 已结束 -->
          <div v-if="groupedSessions.finished?.length > 0" class="schedule-group">
            <div class="group-header">
              <h4>🟢 已结束</h4>
              <span class="group-count">({{ groupedSessions.finished.length }})</span>
            </div>
            <div class="schedule-cards">
              <div
                v-for="session in groupedSessions.finished"
                :key="session.sessionId"
                class="schedule-card"
                :class="{
                  'current': session.sessionId === currentSession?.sessionId
                }"
                @click="switchToSession(session)"
              >
                <div class="card-content">
                  <h4 class="session-title">{{ session.title }}</h4>
                  <div class="session-meta">
                    <div class="session-time">
                      <el-icon><Clock /></el-icon>
                      <span>{{ session.time }}</span>
                    </div>
                    <div class="session-description">
                      {{ session.description }}
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 显示全部按钮 -->
          <div v-if="currentSession" class="show-all-section">
            <button
              class="show-all-btn"
              @click="switchToSession(null)"
            >
              显示全部场次
            </button>
          </div>
        </div>
      </div>

      <!-- 右侧主要内容区 -->
      <div class="right-section">
        <!-- 学校信息卡片 -->
        <div class="school-card">
        <!-- 头部信息 -->
        <div class="school-header">
          <div class="header-content">
            <div class="school-info">
              <img
                class="school-logo"
                src="https://static-data.gaokao.cn/upload/logo/132.jpg"
                :alt="currentSchoolData.name + ' Logo'"
              />
              <div class="school-details">
                <div class="title-section">
                  <h1 class="school-name">{{ currentSchoolData.name }}</h1>
                  <div class="location-tag">
                    <el-icon><LocationInformation /></el-icon>
                    <span class="location-text">{{ currentSchoolData.location }}</span>
                  </div>
                </div>
                <div class="basic-info">
                  <span>{{ currentSchoolData.type }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentSchoolData.level }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentSchoolData.category }}</span>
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
              v-for="tag in schoolTags"
              :key="tag"
              class="tag"
            >
              {{ tag }}
            </span>
          </div>
        </div>
        </div>

      <!-- 宣讲安排卡片 -->
      <div class="lecture-card">
        <h2 class="card-title">
          {{ currentSession ? currentSession.title + ' - 参加高校' : '参加咨询会的高校' }}
        </h2>

        <!-- 筛选条件 -->
        <!-- <div class="filter-section">
          <div class="filter-row">
            <div class="filter-group">
              <span class="filter-label">日期筛选:</span>
              <el-select
                v-model="selectedDate"
                placeholder="选择日期"
                class="filter-select"
                @change="filterByDate"
              >
                <el-option
                  v-for="date in availableDates"
                  :key="date.value"
                  :label="date.label"
                  :value="date.value"
                />
              </el-select>
            </div>

            <div class="filter-group">
              <span class="filter-label">时间段:</span>
              <el-select
                v-model="selectedTimeSlot"
                placeholder="选择时间段"
                class="filter-select"
                @change="filterByTimeSlot"
              >
                <el-option
                  v-for="slot in timeSlots"
                  :key="slot.value"
                  :label="slot.label"
                  :value="slot.value"
                />
              </el-select>
            </div>
          </div>
          <div class="search-section">
            <el-input
              v-model="searchKeyword"
              placeholder="搜索高校名称或宣讲主题"
              prefix-icon="Search"
              class="search-input"
              @keyup.enter="handleSearch"
            />
          </div>
        </div> -->

        <!-- API加载状态 -->
        <div v-if="apiLoading" class="api-loading-container">
          <div class="api-loading-spinner"></div>
          <p>正在加载高校宣讲会数据...</p>
        </div>

        <!-- API错误状态 -->
        <div v-else-if="apiError && displayedLectures.length === 0" class="api-error-container">
          <el-icon class="error-icon"><Warning /></el-icon>
          <h3>数据加载失败</h3>
          <p>{{ apiError }}</p>
          <el-button type="primary" @click="fetchUniversityLectures(props.id)">
            重新加载
          </el-button>
        </div>

        <!-- 宣讲列表 -->
        <div v-else class="lecture-list">
          <div
            v-for="lecture in displayedLectures"
            :key="lecture.id"
            class="lecture-item"
          >
            <div class="lecture-content">
              <div class="lecture-header">
                <div class="university-info">
                  <img
                    class="university-logo"
                    :src="lecture.universityLogo"
                    :alt="lecture.universityName"
                  />
                  <div class="university-details">
                    <h3 class="university-name">{{ lecture.universityName }}</h3>
                    <h4 class="lecture-title">{{ lecture.title }}</h4>
                  </div>
                </div>
                <span
                  class="lecture-status"
                  :class="lecture.statusClass"
                >
                  {{ lecture.status }}
                </span>
              </div>
              <div class="lecture-details">
                <!-- <div class="detail-item">
                  <el-icon><Position /></el-icon>
                  <span>在线视频宣讲</span>
                </div> -->
                <div class="detail-item">
                  <el-icon><User /></el-icon>
                  <span>主讲人：{{ lecture.speaker }}</span>
                </div>
                <!-- <div class="detail-item" v-if="lecture.boothNumber">
                  <el-icon><Position /></el-icon>
                  <span>摊位号：{{ lecture.boothNumber }}</span>
                </div> -->
                <div class="detail-item queue-item" v-if="lecture.queueCount > 0">
                  <el-icon><User /></el-icon>
                  <span class="queue-info">{{ lecture.queueCount }} 人排队</span>
                </div>
              </div>
              <div class="lecture-description">
                {{ lecture.description }}
              </div>
              <div class="lecture-actions">
                <button
                  class="live-btn"
                  @click="goToLive(lecture)"
                >
                  <el-icon><VideoPlay /></el-icon>
                  <span>进入</span>
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <div v-if="displayedLectures.length === 0" class="empty-state">
          <el-icon class="empty-icon"><Calendar /></el-icon>
          <p class="empty-text">
            {{ searchKeyword ? `未找到包含"${searchKeyword}"的宣讲` : '暂无符合条件的宣讲' }}
          </p>
        </div>
      </div>
      </div>
    </div>

    <!-- 错误状态 -->
    <div v-else class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到学校信息</h2>
      <p>抱歉，我们无法找到ID为 {{ props.id }} 的学校信息。</p>
      <el-button type="primary" @click="router.push('/lecture')">
        返回宣讲会列表
      </el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, watch } from 'vue'
import { Clock, View } from '@element-plus/icons-vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Warning, VideoPlay, ChatDotRound, Search, Star, Link, LocationInformation, Position, User, Calendar } from '@element-plus/icons-vue'
import { getUniversityLecturesBySchool } from '@/api/system/lecture'

// 接收路由参数和JSON数据
const props = defineProps({
  id: {
    type: [String, Number],
    required: true
  },
  schoolData: {
    type: Object,
    default: null
  }
})

const router = useRouter()

// 响应式数据
const isFavorite = ref(false)
const currentSlide = ref(0)
const autoPlayInterval = ref(null)
const loading = ref(true)
const searchKeyword = ref('')
const selectedDate = ref('全部')
const selectedTimeSlot = ref('全部')
const selectedSession = ref(null)
const currentSession = ref(null)

// API 数据存储
const universityLectures = ref([])
const apiLoading = ref(false)
const apiError = ref(null)

// 基础学校信息数据库 - 仅包含学校基础信息，不包含宣讲会数据
const schoolsDatabase = ref([
  {
    id: 1,
    name: '华南师范大学附属中学',
    location: '广东广州',
    type: '公办',
    level: '省重点',
    category: '完全中学',
    foundedYear: '1952年',
    studentCount: '3000+',
    address: '广州市天河区中山大道西1号',
    website: 'http://www.hsfz.net.cn',
    phone: '020-38630548',
    email: 'hsfz@scnu.edu.cn',
    tags: ['广东省重点中学', '国家级示范性高中', '华南师范大学附属中学', '省一级学校', '现代教育技术实验学校'],
    carouselSlides: [
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '校园风光'
      }
    ]
  },
  {
    id: 2,
    name: '石门中学',
    location: '广东佛山',
    type: '公办',
    level: '省重点',
    category: '完全中学',
    foundedYear: '1932年',
    studentCount: '4000+',
    address: '佛山市南海区狮山镇人民西路',
    website: 'http://www.shimenzx.net',
    phone: '0757-85938187',
    email: 'smzx@nanhai.gov.cn',
    tags: ['广东省重点中学', '国家级示范性高中', '佛山市重点中学', '省一级学校'],
    carouselSlides: [
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '石门中学校门'
      }
    ]
  }
])

// 简化的学校数据计算属性，只从基础数据库获取学校信息
const currentSchoolData = computed(() => {
  // 如果传入了schoolData，优先使用传入的数据
  if (props.schoolData) {
    const data = props.schoolData
    return {
      name: data.name || '',
      location: data.location || '',
      type: data.type || '',
      level: data.level || '',
      category: data.category || '',
      tags: data.tags || [],
      carouselSlides: data.carouselSlides || [],
      consultationSessions: [],
      videoLectures: [],
      chatLectures: [],
      website: data.website || ''
    }
  }
  // 否则从基础数据库中查找
  const school = schoolsDatabase.value.find(school => school.id === parseInt(props.id))
  if (school) {
    return {
      ...school,
      consultationSessions: [],
      videoLectures: [],
      chatLectures: []
    }
  }
  // 返回安全的默认对象
  return {
    name: '',
    location: '',
    type: '',
    level: '',
    category: '',
    tags: [],
    carouselSlides: [],
    consultationSessions: [],
    videoLectures: [],
    chatLectures: [],
    website: ''
  }
})

// 获取学校标签
const schoolTags = computed(() => currentSchoolData.value.tags || [])

// 场次分组计算属性 - 基于API数据进行分组
const groupedSessions = computed(() => {
  // 获取API数据中的讲座列表
  const lectures = universityLectures.value || []

  const groups = {
    ongoing: [],    // 正在进行
    upcoming: [],   // 即将开始
    finished: []    // 已结束
  }

  // 如果没有API数据，创建默认场次显示所有讲座
  if (lectures.length > 0) {
    // 按状态分组
    lectures.forEach(lecture => {
      switch (lecture.status) {
        case '咨询中':
        case '直播中':
          groups.ongoing.push(lecture)
          break
        case '即将开始':
        case '未开始':
        case '直播准备中':
          groups.upcoming.push(lecture)
          break
        case '已结束':
          groups.finished.push(lecture)
          break
        default:
          // 如果状态未知，归类到即将开始
          groups.upcoming.push(lecture)
      }
    })

    // 为每个组创建场次对象
    const createSession = (title, sessionLectures, status, description) => {
      return {
        sessionId: `auto_${title}`,
        title: title,
        time: sessionLectures.length > 0 ? sessionLectures.map(l => l.time).join(', ') : '',
        status: status,
        description: description,
        universities: sessionLectures
      }
    }

    const resultSessions = []

    if (groups.ongoing.length > 0) {
      resultSessions.push(createSession('正在进行', groups.ongoing, '正在进行', '正在进行的咨询会'))
    }

    if (groups.upcoming.length > 0) {
      resultSessions.push(createSession('即将开始', groups.upcoming, '即将开始', '即将开始的咨询会'))
    }

    if (groups.finished.length > 0) {
      resultSessions.push(createSession('已结束', groups.finished, '已结束', '已结束的咨询会'))
    }

    return {
      ongoing: resultSessions.filter(s => s.status === '正在进行'),
      upcoming: resultSessions.filter(s => s.status === '即将开始'),
      finished: resultSessions.filter(s => s.status === '已结束')
    }
  }

  // 如果没有数据，返回空分组
  return groups
})

// 获取当前选中场次的高校列表
const currentSessionUniversities = computed(() => {
  if (!selectedSession.value) {
    // 如果没有选中场次，显示所有API数据中的讲座
    return universityLectures.value || []
  }

  // 从场次分组中查找选中的场次
  const allSessions = [
    ...groupedSessions.value.ongoing,
    ...groupedSessions.value.upcoming,
    ...groupedSessions.value.finished
  ]

  const session = allSessions.find(s => s.sessionId === selectedSession.value)
  return session ? session.universities : []
})

// 筛选选项 - 简化版本
const availableDates = computed(() => {
  return [
    { value: '全部', label: '全部' }
  ]
})

const timeSlots = ref([
  { value: '全部', label: '全部' },
  { value: 'morning', label: '上午 (6:00-12:00)' },
  { value: 'afternoon', label: '下午 (12:00-18:00)' },
  { value: 'evening', label: '晚上 (18:00-24:00)' }
])

const displayedLectures = computed(() => {
  // 优先使用选中场次的数据，如果没有选中场次则使用所有API数据
  let lectures = []

  if (selectedSession.value) {
    // 如果选中了场次，显示该场次的讲座
    lectures = currentSessionUniversities.value
  } else {
    // 如果没有选中场次，显示所有API数据
    lectures = universityLectures.value.length > 0
      ? [...universityLectures.value]
      : currentSessionUniversities.value
  }

  // 搜索筛选
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    lectures = lectures.filter(lecture =>
      lecture.universityName.toLowerCase().includes(keyword) ||
      lecture.title.toLowerCase().includes(keyword)
    )
  }

  return lectures
})

// 移除了不再使用的计算属性 totalLectures 和 nextLectureTime

// 计算属性
const carouselStyle = computed(() => {
  return {
    transform: `translateX(-${currentSlide.value * 100}%)`
  }
})

// 方法
const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  ElMessage.success(isFavorite.value ? '已关注' : '已取消关注')
}

const filterByDate = (date) => {
  selectedDate.value = date
}

const filterByTimeSlot = (timeSlot) => {
  selectedTimeSlot.value = timeSlot
}

const handleSearch = () => {
  // 搜索逻辑在计算属性中处理
}

// 切换到指定场次
const switchToSession = (session) => {
  if (session) {
    // 切换到指定场次
    selectedSession.value = session.sessionId
    currentSession.value = session
  } else {
    // 显示全部场次
    selectedSession.value = null
    currentSession.value = null
  }
}

const handleWebsite = () => {
  window.open(currentSchoolData.value.website, '_blank')
}

const handleRegister = (lecture) => {
  if (lecture.isRegistered) {
    ElMessage.info('您已报名此宣讲')
  } else {
    lecture.isRegistered = true
    ElMessage.success('报名成功！')
  }
}

const watchReplay = (lecture) => {
  ElMessage.info(`正在打开${lecture.title}的回放...`)
}

// 轮播图方法
const nextSlide = () => {
  const slides = currentSchoolData.value.carouselSlides
  if (slides && slides.length > 0) {
    currentSlide.value = (currentSlide.value + 1) % slides.length
  }
}

const prevSlide = () => {
  const slides = currentSchoolData.value.carouselSlides
  if (slides && slides.length > 0) {
    currentSlide.value = currentSlide.value === 0 ? slides.length - 1 : currentSlide.value - 1
  }
}

const goToSlide = (index) => {
  currentSlide.value = index
}

// 跳转到直播间
const goToLive = (lecture) => {
  router.push({
    name: 'VideoLive',
    params: {
      lectureId: lecture.id
    },
    query: {
      school: currentSchoolData.value.name,
      university: lecture.universityName
    }
  })
}

const startAutoPlay = () => {
  autoPlayInterval.value = setInterval(() => {
    nextSlide()
  }, 5000)
}

const stopAutoPlay = () => {
  if (autoPlayInterval.value) {
    clearInterval(autoPlayInterval.value)
    autoPlayInterval.value = null
  }
}

// 获取高校宣讲会数据
const fetchUniversityLectures = async (schoolId) => {
  try {
    apiLoading.value = true
    apiError.value = null

    const response = await getUniversityLecturesBySchool(schoolId)

    if (response.code === 200 && response.rows) {
      // 将API数据转换为组件需要的格式
      const transformedData = transformApiData(response.rows)
      universityLectures.value = transformedData
    } else {
      apiError.value = response.msg || '获取数据失败'
      ElMessage.error(apiError.value)
      universityLectures.value = []
    }
  } catch (error) {
    apiError.value = error.message || '网络请求失败'
    ElMessage.error('获取高校宣讲会数据失败')
    universityLectures.value = []
  } finally {
    apiLoading.value = false
  }
}

// 转换API数据为组件需要的格式
const transformApiData = (apiData) => {
  if (!apiData) {
    return []
  }

  // 如果API返回的是单个对象，转换为数组
  if (!Array.isArray(apiData)) {
    apiData = [apiData]
  }

  return apiData.map(item => ({
    id: item.id,
    universityName: item.universityName || '未知高校',
    universityLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg', // 默认logo
    title: item.liveTitle || item.liveTopic || '宣讲会',
    time: item.liveTime || '时间待定',
    speaker: item.lecturer || item.teacherName || '主讲人',
    description: item.description || '暂无描述',
    status: mapStatus(item.status),
    statusClass: mapStatusClass(item.status),
    queueCount: item.lineLength || 0,
    boothNumber: null, // API返回的数据中没有这个字段
    liveUrl: item.liveUrl,
    viewerCount: item.viewerCount || 0,
    maxViewers: item.maxViewers || 1000,
    collegeId: item.collegeId,
    teacherId: item.teacherId
  }))
}

// 状态映射函数
const mapStatus = (status) => {
  const statusMap = {
    '直播中': '咨询中',
    '未开始': '即将开始',
    '已结束': '已结束',
    '直播准备中': '即将开始',
    '咨询中': '咨询中',  // 直接映射
    '即将开始': '即将开始'  // 直接映射
  }
  return statusMap[status] || '即将开始'
}

const mapStatusClass = (status) => {
  const classMap = {
    '直播中': 'consulting',
    '未开始': 'upcoming',
    '已结束': 'finished',
    '直播准备中': 'upcoming',
    '咨询中': 'consulting',  // 直接映射
    '即将开始': 'upcoming'   // 直接映射
  }
  return classMap[status] || 'upcoming'
}

// 加载学校数据
const loadSchoolData = (schoolId) => {
  loading.value = true

  // 获取高校宣讲会数据（学校基础数据从数据库获取）
  fetchUniversityLectures(schoolId)

  // 检查学校是否存在
  const school = schoolsDatabase.value.find(s => s.id === parseInt(schoolId))

  if (school) {
    loading.value = false
  } else {
    ElMessage.error('未找到该学校信息')
    router.push('/lecture')
    loading.value = false
  }
}

// 监听路由参数变化
watch(() => props.id, (newId) => {
  if (newId) {
    loadSchoolData(newId)
  }
}, { immediate: true })

onMounted(() => {
  startAutoPlay()
})

onUnmounted(() => {
  stopAutoPlay()
})
</script>

<style scoped>
/* 基础样式 */
.lecture-detail {
  font-family: 'Noto Sans SC', sans-serif;
  background-color: #F7FAFC;
  min-height: 100vh;
}

#app .main-container {
  margin-left: 0;
}

/* 主容器布局 */
.main-container {
  display: grid;
  grid-template-columns: 320px 1fr;
  gap: 24px;
  max-width: 1400px;
  margin: 0 auto;
  padding: 16px;
}

@media (max-width: 1024px) {
  .main-container {
    grid-template-columns: 280px 1fr;
    gap: 20px;
    padding: 12px;
  }
}

@media (max-width: 768px) {
  .main-container {
    grid-template-columns: 1fr;
    gap: 16px;
    padding: 8px;
  }

  .left-sidebar {
    order: 2;
  }

  .right-section {
    order: 1;
  }
}

/* 左侧边栏 */
.left-sidebar {
  position: sticky;
  top: 20px;
  height: fit-content;
  max-height: calc(100vh - 40px);
  overflow-y: auto;
}

@media (max-width: 768px) {
  .left-sidebar {
    position: static;
    max-height: none;
    overflow-y: visible;
  }
}

/* 场次安排区域 */
.schedule-section {
  background-color: #FFFFFF;
  border-radius: 12px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
  overflow: hidden;
}

.schedule-header {
  padding: 20px;
  border-bottom: 1px solid #F0F0F0;
  background: linear-gradient(135deg, #FF7800, #FF9500);
  color: white;
}

.schedule-header h3 {
  margin: 0;
  font-size: 18px;
  font-weight: 600;
}

/* 场次组 */
.schedule-group {
  margin-bottom: 16px;
}

.schedule-group:last-child {
  margin-bottom: 0;
}

.group-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 16px 8px 16px;
  background-color: #FAFAFA;
}

.group-header h4 {
  margin: 0;
  font-size: 14px;
  font-weight: 600;
  color: #333333;
}

.group-count {
  font-size: 12px;
  color: #666666;
  background-color: #F0F0F0;
  padding: 2px 6px;
  border-radius: 10px;
  font-weight: 500;
}

/* 场次卡片 */
.schedule-cards {
  padding: 8px;
}

.schedule-card {
  background-color: #F8F9FA;
  border: 1px solid #E9ECEF;
  border-radius: 8px;
  padding: 12px;
  margin-bottom: 8px;
  cursor: pointer;
  transition: all 0.2s ease;
  border-left: 3px solid transparent;
}

.schedule-card:hover {
  background-color: #FFF8F0;
  border-color: #FF7800;
  transform: translateX(2px);
}

.schedule-card.current {
  background-color: #FFF8F0;
  border-color: #FF7800;
  border-left-color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.15);
}

.schedule-card:last-child {
  margin-bottom: 0;
}

.session-title {
  font-size: 13px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 8px 0;
  line-height: 1.3;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.session-meta {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.session-time {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  color: #666666;
}

.session-time .el-icon {
  font-size: 14px;
  color: #FF7800;
}

.session-description {
  font-size: 11px;
  color: #888888;
  line-height: 1.3;
  margin-top: 4px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

/* 显示全部按钮 */
.show-all-section {
  padding: 16px;
  border-top: 1px solid #F0F0F0;
}

.show-all-btn {
  width: 100%;
  padding: 10px 16px;
  background: linear-gradient(135deg, #FF7800, #FF9500);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 13px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
}

.show-all-btn:hover {
  background: linear-gradient(135deg, #FF9500, #FFB800);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.3);
}

/* 右侧内容区 */
.right-section {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

/* 加载状态 */
.loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 50vh;
  color: #718096;
}

.loading-spinner {
  width: 40px;
  height: 40px;
  border: 4px solid #FFE4CC;
  border-top: 4px solid #FF7800;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-bottom: 16px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

/* 学校卡片 */
.school-card {
  background-color: #FFFFFF;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  margin-bottom: 32px;
}

/* 头部信息 */
.school-header {
  padding: 24px;
}

.header-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
  margin-bottom: 16px;
}

@media (min-width: 640px) {
  .header-content {
    flex-direction: row;
    align-items: flex-start;
    justify-content: space-between;
  }
}

.school-info {
  display: flex;
  align-items: flex-start;
  gap: 16px;
}

.school-logo {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  object-fit: cover;
  flex-shrink: 0;
}

.school-details {
  flex: 1;
}

.title-section {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 8px;
  flex-wrap: wrap;
}

.school-name {
  font-size: 24px;
  font-weight: bold;
  color: #1A202C;
  margin: 0;
}

.location-tag {
  display: flex;
  align-items: center;
  padding: 4px 8px;
  background-color: #F7FAFC;
  border-radius: 4px;
  font-size: 14px;
  color: #718096;
}

.basic-info {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 8px;
  font-size: 14px;
  color: #718096;
}

.separator {
  color: #CBD5E0;
}

/* 操作按钮 */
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
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  border: 1px solid #E2E8F0;
  border-radius: 50%;
  background: transparent;
  color: #718096;
  cursor: pointer;
  transition: all 0.2s ease;
}

.icon-button:hover {
  color: #E53E3E;
}

.icon-button.active {
  color: #E53E3E;
}

.action-label {
  font-size: 12px;
  color: #718096;
}

/* 标签区域 */
.tags-section {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  padding: 4px 10px;
  background-color: #F7FAFC;
  color: #718096;
  font-size: 12px;
  font-weight: 600;
  border-radius: 9999px;
}

/* 宣讲卡片 */
.lecture-card {
  background-color: #FFFFFF;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  padding: 24px;
}

.card-title {
  font-size: 20px;
  font-weight: bold;
  color: #1A202C;
  margin: 0 0 24px 0;
}

/* 筛选条件 */
.filter-section {
  margin-bottom: 24px;
  padding: 16px;
  /* background-color: #F8F9FA; */
  border-radius: 8px;
  /* border: 1px solid #E9ECEF; */
}

.filter-row {
  display: flex;
  gap: 24px;
  margin-bottom: 16px;
  flex-wrap: wrap;
}

.filter-group {
  display: flex;
  align-items: center;
  gap: 12px;
  min-width: 200px;
  flex: 1;
}

.filter-label {
  font-size: 14px;
  font-weight: 600;
  color: #495057;
  min-width: 80px;
  flex-shrink: 0;
  white-space: nowrap;
}

.filter-select {
  flex: 1;
  min-width: 150px;
}

/* 搜索框样式 */
.search-section {
  max-width: 400px;
}

.search-input {
  width: 100%;
}

/* 宣讲列表 */
.lecture-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
  gap: 20px;
}

.lecture-item {
  display: flex;
  flex-direction: column;
  gap: 16px;
  padding: 20px;
  background-color: #F7FAFC;
  border-radius: 8px;
  border-top: 4px solid #FF7800;
  transition: all 0.2s ease;
  height: 100%;
}

.lecture-item:hover {
  background-color: #EDF2F7;
  transform: translateY(-4px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
}

/* 宣讲内容 */
.lecture-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.lecture-header {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.university-info {
  display: flex;
  align-items: center;
  gap: 10px;
}

.university-logo {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
  border: 1px solid #F0F0F0;
  flex-shrink: 0;
}

.university-details {
  flex: 1;
  min-width: 0;
}

.university-name {
  font-size: 14px;
  font-weight: 600;
  color: #1A202C;
  margin: 0 0 2px 0;
  line-height: 1.3;
  display: -webkit-box;
  -webkit-line-clamp: 1;
  -webkit-box-orient: vertical;
  overflow: hidden;
  text-overflow: ellipsis;
}

.lecture-title {
  font-size: 12px;
  font-weight: 500;
  color: #4A5568;
  margin: 0;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.lecture-status {
  padding: 4px 12px;
  border-radius: 9999px;
  font-size: 12px;
  font-weight: 600;
  white-space: nowrap;
}

.lecture-status.upcoming {
  background-color: #FFF4E6;
  color: #E65C00;
}

.lecture-status.registering {
  background-color: #E6F7E6;
  color: #52C41A;
}

.lecture-status.consulting {
  background-color: #FFF4E6;
  color: #FF7800;
}

.lecture-status.finished {
  background-color: #F5F5F5;
  color: #999999;
}

.lecture-details {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  color: #4A5568;
}

.detail-item.queue-item {
  color: #FF7800;
  font-weight: 600;
}

.queue-info {
  background: rgba(255, 120, 0, 0.1);
  padding: 2px 6px;
  border-radius: 4px;
  display: inline-block;
}

.lecture-description {
  font-size: 12px;
  color: #4A5568;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
  flex: 1;
}

.lecture-actions {
  display: flex;
  gap: 8px;
  margin-top: auto;
}

.live-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  padding: 8px 16px;
  background: linear-gradient(135deg, #52C41A, #73D13D);
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.live-btn::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s;
}

.live-btn:hover::before {
  left: 100%;
}

.live-btn:hover {
  background: linear-gradient(135deg, #389E0D, #52C41A);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(82, 196, 26, 0.4);
}

.live-btn:active {
  transform: translateY(0);
}

/* API加载状态 */
.api-loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  color: #718096;
}

.api-loading-spinner {
  width: 40px;
  height: 40px;
  border: 4px solid #FFE4CC;
  border-top: 4px solid #FF7800;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-bottom: 16px;
}

/* API错误状态 */
.api-error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
  color: #718096;
}

.api-error-container .error-icon {
  font-size: 48px;
  color: #FF7800;
  margin-bottom: 16px;
  opacity: 0.8;
}

.api-error-container h3 {
  color: #333333;
  margin: 0 0 8px 0;
  font-size: 18px;
  font-weight: 600;
}

.api-error-container p {
  color: #666666;
  margin: 0 0 20px 0;
  font-size: 14px;
  line-height: 1.5;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #718096;
}

.empty-icon {
  font-size: 48px;
  margin-bottom: 16px;
  opacity: 0.5;
}

.empty-text {
  font-size: 16px;
  margin: 0;
}

/* 错误状态 */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
  min-height: 400px;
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

/* 响应式设计 */
@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
  }

  .action-buttons {
    align-self: flex-end;
  }

  .school-info {
    flex-direction: column;
    text-align: center;
  }

  .title-section {
    flex-direction: column;
    gap: 8px;
  }

  .lecture-list {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .lecture-item {
    padding: 16px;
  }

  .university-info {
    flex-direction: column;
    align-items: center;
    text-align: center;
    gap: 8px;
  }

  .lecture-header {
    flex-direction: column;
    gap: 8px;
  }

  .filter-row {
    flex-direction: column;
    gap: 16px;
  }

  .filter-group {
    min-width: auto;
    width: 100%;
  }

  .filter-select {
    min-width: auto;
  }
}

@media (max-width: 480px) {
  .lecture-item {
    padding: 12px;
    gap: 12px;
  }

  .university-logo {
    width: 35px;
    height: 35px;
  }

  .university-name {
    font-size: 13px;
  }

  .lecture-title {
    font-size: 11px;
  }

  .detail-item {
    font-size: 10px;
    gap: 3px;
  }

  .detail-item.queue-item {
    font-size: 10px;
  }

  .queue-info {
    font-size: 10px;
    padding: 1px 4px;
  }

  .lecture-description {
    font-size: 10px;
  }

  .live-btn {
    font-size: 11px;
    padding: 6px 10px;
  }

  .filter-option {
    font-size: 12px;
    padding: 4px 8px;
  }
}

/* Element Plus 组件样式优化 */
:deep(.el-input__wrapper) {
  border-radius: 8px;
  border: 1px solid #E9ECEF;
  transition: all 0.3s ease;
}

:deep(.el-input__wrapper:hover) {
  border-color: #FF7800;
}

:deep(.el-input__wrapper.is-focus) {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

:deep(.el-input__inner) {
  font-size: 13px;
  color: #495057;
}

:deep(.el-input__inner::placeholder) {
  color: #ADB5BD;
}

/* El-select 组件样式优化 */
:deep(.el-select) {
  --el-select-input-focus-border-color: #FF7800;
  --el-select-input-font-size: 13px;
}

:deep(.el-select .el-input__wrapper) {
  cursor: pointer;
  border-radius: 8px;
  border: 1px solid #E9ECEF;
  transition: all 0.3s ease;
}

:deep(.el-select .el-input__wrapper:hover) {
  border-color: #FF7800;
}

:deep(.el-select .el-input.is-focus .el-input__wrapper) {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

/* 修改选中状态时的边框颜色 - 多种选择器确保覆盖 */
:deep(.el-select .el-input__wrapper.is-focus) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
}

:deep(.el-select:focus .el-input__wrapper) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
}

:deep(.el-select.is-focus .el-input__wrapper) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
}

/* 覆盖Element Plus的CSS变量 */
:deep(.el-select:hover .el-input__wrapper) {
  border-color: #FF7800 !important;
}

:deep(.el-select:focus-within .el-input__wrapper) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
}

:deep(.el-select-dropdown__item) {
  font-size: 13px;
  padding: 0 12px;
  height: 36px;
  line-height: 36px;
}

:deep(.el-select-dropdown__item:hover) {
  background-color: #FFF8F0;
  color: #FF7800;
}

:deep(.el-select-dropdown__item.selected) {
  background-color: #FF7800;
  color: #FFFFFF;
}

:deep(.el-tag) {
  border-radius: 4px;
  font-size: 12px;
}

/* 全局覆盖Element Plus的蓝色边框 - 强制最高优先级 */
:deep(.el-select .el-input__wrapper),
:deep(.el-select .el-input.is-focus .el-input__wrapper),
:deep(.el-select .el-input__wrapper.is-focus),
:deep(.el-select:focus .el-input__wrapper),
:deep(.el-select.is-focus .el-input__wrapper),
:deep(.el-select:focus-within .el-input__wrapper) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
  outline: none !important;
}

/* 确保所有状态的边框都是橙色 */
.lecture-detail .el-select .el-input__wrapper {
  border-color: #FF7800 !important;
}

.lecture-detail .el-select:hover .el-input__wrapper {
  border-color: #FF7800 !important;
}

.lecture-detail .el-select.is-focus .el-input__wrapper,
.lecture-detail .el-select:focus .el-input__wrapper,
.lecture-detail .el-select:focus-within .el-input__wrapper {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
  outline: none !important;
}
</style>

<style>
/* 全局样式覆盖 - 不使用scoped */
.lecture-detail .el-select .el-input__wrapper {
  --el-input-focus-border-color: #FF7800 !important;
  --el-input-hover-border-color: #FF7800 !important;
}

.lecture-detail .el-select.is-focus .el-input__wrapper {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
}

.lecture-detail .el-select:focus-visible .el-input__wrapper {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1) !important;
  outline: none !important;
}
</style>