<template>
  <div class="open-day-detail">
    <!-- 主要内容 -->
    <div v-if="currentUniversityData.name" class="main-container">
      <!-- 左侧边栏 -->
      <div class="left-sidebar">
        <div class="schedule-section">
          <h3 class="schedule-title">开放日场次</h3>

          <!-- 加载状态 -->
          <div v-if="loading" class="loading-container">
            <el-icon class="is-loading"><Loading /></el-icon>
            <span>加载中...</span>
          </div>

          <!-- 空状态 -->
          <div v-else-if="openDayList.length === 0" class="empty-sessions">
            <el-icon class="empty-icon"><Calendar /></el-icon>
            <p class="empty-text">暂无开放日活动</p>
          </div>

          <template v-else>
          <!-- 正在进行的场次 -->
          <div v-if="groupedSessions.ongoing.length > 0" class="session-group">
            <h4 class="group-title">正在进行</h4>
            <div
              v-for="session in groupedSessions.ongoing"
              :key="session.sessionId"
              class="session-card ongoing"
              @click="switchToSession(session)"
            >
              <div class="session-header">
                <span class="session-status-badge status-ongoing">进行中</span>
                <span class="session-time">{{ session.time }}</span>
              </div>
              <h5 class="session-title">{{ session.title }}</h5>
              <p class="session-description">{{ session.description }}</p>
            </div>
          </div>

          <!-- 即将开始的场次 -->
          <div v-if="groupedSessions.upcoming.length > 0" class="session-group">
            <h4 class="group-title">即将开始</h4>
            <div
              v-for="session in groupedSessions.upcoming"
              :key="session.sessionId"
              class="session-card upcoming"
              @click="switchToSession(session)"
            >
              <div class="session-header">
                <span class="session-status-badge status-upcoming">即将开始</span>
                <span class="session-time">{{ session.time }}</span>
              </div>
              <h5 class="session-title">{{ session.title }}</h5>
              <p class="session-description">{{ session.description }}</p>
            </div>
          </div>

          <!-- 已结束的场次 -->
          <div v-if="groupedSessions.finished.length > 0" class="session-group">
            <h4 class="group-title">已结束</h4>
            <div
              v-for="session in groupedSessions.finished"
              :key="session.sessionId"
              class="session-card finished"
              @click="switchToSession(session)"
            >
              <div class="session-header">
                <span class="session-status-badge status-finished">已结束</span>
                <span class="session-time">{{ session.time }}</span>
              </div>
              <h5 class="session-title">{{ session.title }}</h5>
              <p class="session-description">{{ session.description }}</p>
            </div>
          </div>

          <!-- 显示全部场次按钮 -->
          <div v-if="selectedSession" class="show-all-sessions">
            <button class="show-all-btn" @click="showAllSessions">
              <el-icon><List /></el-icon>
              <span>显示全部场次</span>
              <span>显示全部场次</span>
            </button>
          </div>
          </template>
        </div>
      </div>

      <!-- 右侧主内容区域 -->
      <div class="right-section">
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
        <h2 class="card-title">参加开放日的学院</h2>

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

  
        <!-- 学院列表 -->
        <div class="college-list">

          <div
            v-for="college in displayedColleges"
            :key="college.id"
            class="college-item"
          >
            
            <div class="college-content">
              <div class="college-header">
                <div class="college-info">
                  <h3 class="college-name">{{ college.name }}</h3>
                  <h4 class="college-major">{{ college.majorDirection }}</h4>
                </div>
                <span class="college-status" v-if="getLiveSession(college)">
                  {{ getLiveSession(college).status === '直播中' ? '在线' : '即将开始' }}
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
                <div class="live-actions" v-if="college && college.id">
                  <button
                    class="live-btn"
                    @click="goToLive(college)"
                  >
                    <el-icon><VideoPlay /></el-icon>
                    <span>参加开放日</span>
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
            {{ searchKeyword ? `未找到包含"${searchKeyword}"的学院` : '暂无开放日信息' }}
          </p>
        </div>
      </div>
      </div>
    </div>

    <!-- 错误状态 -->
    <div v-if="!currentUniversityData.name" class="error-container">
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
  Warning,
  List,
  Loading
} from '@element-plus/icons-vue'
import { listOpenDayPublic, getOpenDayDetailWithUniversityPublic, getOpenDayDetailWithCollegesPublic } from '@/api/public/openDay'

const router = useRouter()
const route = useRoute()

// Props
const props = defineProps({
  id: {
    type: [String, Number],
    required: true
  }
})

// 从路由参数获取 universityId
const universityId = computed(() => route.query.universityId)


// 响应式数据
const searchKeyword = ref('')
const isFavorite = ref(false)
const loading = ref(false)

// 当前高校数据
const currentUniversityData = ref({})

// 场次管理相关数据
const selectedSession = ref(null)
const currentSession = ref(null)

// 开放日列表数据
const openDayList = ref([])

// 学院列表数据
const collegesList = ref([])
const loadingColleges = ref(false)

// 状态映射函数
const getStatusMapping = (status) => {
  // 处理数字状态
  const statusMap = {
    '0': 'upcoming',    // 即将开始
    '1': 'active',      // 正在进行
    '2': 'ended',       // 已结束
    'upcoming': 'upcoming',
    'active': 'active',
    'ended': 'ended',
    '即将开始': 'upcoming',
    '正在进行': 'active',
    '已结束': 'ended',
    '报名中': 'upcoming'
  }
  return statusMap[String(status)] || 'upcoming'
}

const getStatusText = (status) => {
  const statusTextMap = {
    'upcoming': '即将开始',
    'active': '正在进行',
    'ended': '已结束'
  }
  return statusTextMap[getStatusMapping(status)] || '未知状态'
}


// 计算属性
const universityTags = computed(() => currentUniversityData.value.tags || [])

// 场次分组计算属性
const groupedSessions = computed(() => {
  const sessions = openDayList.value || []
  const groups = {
    ongoing: [],
    upcoming: [],
    finished: []
  }

  sessions.forEach(session => {
    const statusMapping = getStatusMapping(session.status)
    switch (statusMapping) {
      case 'active':
        groups.ongoing.push(session)
        break
      case 'upcoming':
        groups.upcoming.push(session)
        break
      case 'ended':
        groups.finished.push(session)
        break
    }
  })

  return groups
})

// 当前场次学院计算属性
const currentSessionColleges = computed(() => {
  // 如果没有选择场次，返回空数组或所有学院（根据需求）
  if (!currentSession.value) {
    return collegesList.value || []
  }

  // 返回当前场次关联的学院列表
  return collegesList.value || []
})

const displayedColleges = computed(() => {
  const colleges = currentSessionColleges.value

  if (!colleges || colleges.length === 0) return []

  let filteredColleges = colleges

  // 搜索过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    filteredColleges = filteredColleges.filter(college =>
      (college.name && college.name.toLowerCase().includes(keyword)) ||
      (college.majorDirection && college.majorDirection.toLowerCase().includes(keyword)) ||
      (college.topMajors && college.topMajors.toLowerCase().includes(keyword))
    )
  }

  // 注释掉过于严格的过滤条件，直接返回所有学院
  // 只显示有开放日活动的学院
  // filteredColleges = filteredColleges.filter(college =>
  //   (college.openDaySessions && college.openDaySessions.length > 0) ||
  //   (college.liveSessions && college.liveSessions.length > 0)
  // )

  return filteredColleges
})

// 方法
const mapCollege = (college) => ({
  id: college.collegeId,
  collegeId: college.collegeId,
  name: college.collegeName || '未知学院',
  majorDirection: college.advancedSubject || '暂无信息',
  dean: college.collegeLeader || '暂无信息',
  studentCount: college.studentNumber || 0,
  topMajors: college.advancedSubject || '暂无信息',
  description: college.collegeIntroduction || '暂无简介',
  email: college.collegeEmail,
  phone: college.collegePhone,
  address: college.collegeAddress,
  website: college.collegeWebsite,
  logo: college.logo,
  liveRoomId: college.collegeId
})

const applyColleges = (colleges) => {
  collegesList.value = (colleges || []).filter(item => item && item.collegeId).map(mapCollege)
}

const loadOpenDayList = async (uniId) => {
  const targetUniversityId = uniId || universityId.value
  if (!targetUniversityId) {
    console.warn('未找到 universityId 参数')
    return
  }

  try {
    loading.value = true
    const response = await listOpenDayPublic({ universityId: targetUniversityId, pageNum: 1, pageSize: 100 })

    const openDayRows = response.rows || response.data || []
    if (openDayRows.length) {
      openDayList.value = openDayRows.map(openDay => ({
        id: openDay.id,
        sessionId: openDay.id,
        title: openDay.title,
        description: openDay.description,
        startTime: openDay.startTime,
        endTime: openDay.endTime,
        registrationDeadline: openDay.registrationDeadline,
        status: openDay.status,
        statusText: getStatusText(openDay.status),
        universityId: openDay.universityId,
        universityName: openDay.universityName,
        time: formatDateTimeRange(openDay.startTime, openDay.endTime),
        participatingColleges: openDay.participatingColleges || []
      }))
    } else {
      openDayList.value = []
    }
  } catch (error) {
    console.error('加载开放日列表失败:', error)
    ElMessage.error('加载开放日列表失败')
    openDayList.value = []
  } finally {
    loading.value = false
  }
}

// 格式化日期时间范围
const formatDateTimeRange = (startTime, endTime) => {
  if (!startTime || !endTime) return ''

  const start = new Date(startTime)
  const end = new Date(endTime)

  const startDate = start.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  }).replace(/\//g, '-')

  const startTimeStr = start.toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit'
  })

  const endTimeStr = end.toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit'
  })

  return `${startDate} ${startTimeStr}-${endTimeStr}`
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
  // 根据当前选中的场次状态来确定学院活动状态

  if (!currentSession.value) {
    // 如果没有选中场次，查找学院的所有活动
    const liveSession = (college.liveSessions && college.liveSessions.length > 0)
      ? college.liveSessions[0]
      : null
    const chatSession = (college.chatSessions && college.chatSessions.length > 0)
      ? college.chatSessions[0]
      : null
    return liveSession || chatSession
  }

  // 根据当前场次状态创建虚拟会话信息
  const sessionStatus = currentSession.value.status
  const sessionDate = currentSession.value.date

  // 检查学院是否有对应日期的活动
  const liveSession = college.liveSessions && college.liveSessions.find(session => {
    return session.time && session.time.includes(sessionDate.replace(/年|月|日/g, ''))
  })

  const chatSession = college.chatSessions && college.chatSessions.find(session => {
    return session.time && session.time.includes(sessionDate.replace(/年|月|日/g, ''))
  })

  if (liveSession) return liveSession
  if (chatSession) return chatSession

  // 如果没有找到具体活动，根据场次状态返回通用信息
  if (sessionStatus === '正在进行') {
    return {
      id: `session_${college.id}`,
      title: `${college.name}开放日活动`,
      time: currentSession.value.time,
      status: '在线',
      statusClass: 'online',
      description: `${currentSession.value.title}期间，${college.name}将有专场活动。`
    }
  } else if (sessionStatus === '即将开始') {
    return {
      id: `session_${college.id}`,
      title: `${college.name}开放日活动`,
      time: currentSession.value.time,
      status: '即将开始',
      statusClass: 'upcoming',
      description: `${currentSession.value.title}期间，${college.name}将举办专场活动。`
    }
  }

  return null
}

const goToLive = (college) => {
  if (!college) return

  router.push({
    name: 'OpenDayLive',
    params: {
      collegeId: college.id || college.liveRoomId  // 使用直播间ID
    },
    query: {
      university: currentUniversityData.value.name,
      college: college.name
    }
  })
}

// 场次切换方法
const switchToSession = async (session) => {
  selectedSession.value = session.sessionId || session.id
  currentSession.value = session

  // 加载该开放日关联的学院信息
  await loadCollegesByOpenDayId(session.id)

  // 调试信息
  console.log('切换到场次:', session)
  console.log('当前显示学院数量:', collegesList.value ? collegesList.value.length : 0)
}

const loadCollegesByOpenDay = async (openDayId) => {
  if (!openDayId) return
  try {
    loadingColleges.value = true
    const response = await getOpenDayDetailWithCollegesPublic(openDayId)
    const data = response.data || response
    applyColleges(data.colleges || [])
  } catch (error) {
    console.error('加载学院列表失败:', error)
    ElMessage.error('加载学院列表失败')
    collegesList.value = []
  } finally {
    loadingColleges.value = false
  }
}

// 加载开放日关联的学院信息（带ID参数）
const loadCollegesByOpenDayId = async (openDayId) => {
  await loadCollegesByOpenDay(openDayId)
}

// 显示所有场次
const showAllSessions = async () => {
  selectedSession.value = null
  currentSession.value = null

  // 显示所有开放日的学院（合并所有学院的列表）
  // 这里可以选择加载所有学院的列表，或者清空学院列表
  // 暂时保留当前的学院列表
  if (openDayList.value && openDayList.value.length > 0) {
    // 加载第一个开放日的学院作为默认显示
    await loadCollegesByOpenDay(openDayList.value[0].id)
  }
}


// 生命周期
onMounted(async () => {
  const openDayId = props.id || route.params.id
  let resolvedUniversityId = universityId.value

  if (openDayId) {
    try {
      const response = await getOpenDayDetailWithUniversityPublic(openDayId)
      const data = response.data || response
      const uni = data.universityInfo || {}
      const openDayInfo = data.openDayInfo || {}
      resolvedUniversityId = uni.id || openDayInfo.universityId || resolvedUniversityId
      currentUniversityData.value = {
        id: uni.id || resolvedUniversityId,
        name: uni.name || route.query.university || openDayInfo.universityName || '',
        location: uni.province || uni.address || route.query.location || '',
        logo: uni.logo || '/images/default-university-logo.png',
        type: uni.universityType || '',
        level: uni.eucationalLevel || '',
        category: uni.professionalType || '',
        foundedYear: uni.buildYear || '',
        website: uni.webAddress,
        tags: [...(uni.characteristics || []), ...(uni.label || [])].filter(Boolean)
      }
      applyColleges(data.colleges || openDayInfo.colleges || [])
    } catch (error) {
      console.error('加载开放日详情失败:', error)
    }
  }

  if (!currentUniversityData.value.name && route.query) {
    currentUniversityData.value = {
      id: resolvedUniversityId || props.id,
      name: route.query.university || '',
      location: route.query.location || '未知',
      logo: '/images/default-university-logo.png'
    }
  }

  await loadOpenDayList(resolvedUniversityId)

  if ((!collegesList.value || collegesList.value.length === 0) && openDayList.value.length > 0) {
    await loadCollegesByOpenDay(openDayList.value[0].id)
  }

  const favoriteId = currentUniversityData.value.id || props.id
  if (favoriteId) {
    const savedFavorites = JSON.parse(localStorage.getItem('favoriteUniversities') || '[]')
    isFavorite.value = savedFavorites.includes(parseInt(favoriteId))
  }
})
</script>

<style scoped>
.open-day-detail {
  background-color: #F8F8F8;
  min-height: 100vh;
  padding: 24px 0;
}

/* 主容器布局 */
.main-container {
  max-width: 1400px;
  margin: 0 auto;
  padding: 0 16px;
  display: grid;
  grid-template-columns: 320px 1fr;
  gap: 24px;
  align-items: start;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
}

/* 左侧边栏样式 */
.left-sidebar {
  position: sticky;
  top: 24px;
  z-index: 10;
}

.schedule-section {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
  max-height: calc(100vh - 48px);
  overflow-y: auto;
}

.schedule-title {
  font-size: 18px;
  font-weight: 700;
  color: #333333;
  margin: 0 0 20px 0;
  padding-bottom: 12px;
  border-bottom: 1px solid #F0F0F0;
}

.loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  gap: 12px;
  color: #999999;
  font-size: 14px;
}

.loading-container .el-icon {
  font-size: 32px;
  color: #FF7800;
}

.empty-sessions {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  text-align: center;
}

.empty-sessions .empty-icon {
  font-size: 48px;
  color: #D9D9D9;
  margin-bottom: 12px;
}

.empty-sessions .empty-text {
  color: #999999;
  font-size: 14px;
  margin: 0;
}

.session-group {
  margin-bottom: 24px;
}

.group-title {
  font-size: 14px;
  font-weight: 600;
  color: #666666;
  margin: 0 0 12px 0;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.session-card {
  background: #FAFAFA;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  padding: 16px;
  margin-bottom: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.session-card:hover {
  border-color: #FF7800;
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.15);
  transform: translateY(-2px);
}

.session-card.ongoing {
  border-left: 4px solid #52C41A;
  background: linear-gradient(to right, #F6FFED, #FAFAFA);
}

.session-card.upcoming {
  border-left: 4px solid #FF7800;
  background: linear-gradient(to right, #FFF7E6, #FAFAFA);
}

.session-card.finished {
  border-left: 4px solid #D9D9D9;
  background: #FAFAFA;
}

.session-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.session-status-badge {
  font-size: 11px;
  font-weight: 600;
  padding: 3px 8px;
  border-radius: 10px;
  text-transform: uppercase;
  letter-spacing: 0.3px;
}

.status-ongoing {
  background: #F6FFED;
  color: #52C41A;
  border: 1px solid #B7EB8F;
}

.status-upcoming {
  background: #FFF7E6;
  color: #FF7800;
  border: 1px solid #FFD591;
}

.status-finished {
  background: #F5F5F5;
  color: #999999;
  border: 1px solid #D9D9D9;
}

.session-time {
  font-size: 12px;
  color: #999999;
  font-weight: 500;
}

.session-title {
  font-size: 14px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 6px 0;
  line-height: 1.3;
}

.session-description {
  font-size: 12px;
  color: #666666;
  line-height: 1.4;
  margin: 0 0 8px 0;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.session-stats {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.participants-count {
  font-size: 11px;
  color: #999999;
}

.show-all-sessions {
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #F0F0F0;
}

.show-all-btn {
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  padding: 10px 16px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.show-all-btn:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.3);
}

/* 右侧主内容区域 */
.right-section {
  min-width: 0;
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


/* 学院列表 */
.college-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
}

.college-item {
  display: flex;
  flex-direction: column;
  gap: 16px;
  padding: 20px;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  transition: all 0.3s ease;
  background: white;
  cursor: pointer;
  height: 100%;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.college-item:hover {
  border-color: #FF7800;
  box-shadow: 0 8px 24px rgba(255, 120, 0, 0.2);
  transform: translateY(-4px);
}

.college-icon {
  width: 60px;
  height: 60px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 24px;
  flex-shrink: 0;
  margin-bottom: 8px;
}

.college-content {
  flex: 1;
  min-width: 0;
}

.college-header {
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
  flex-direction: column;
  gap: 8px;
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
  font-size: 13px;
  color: #666666;
  line-height: 1.5;
  margin-bottom: 16px;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.college-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  margin-top: auto;
}

.live-btn {
  padding: 10px 16px;
  border-radius: 6px;
  border: none;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  background: linear-gradient(135deg, #52C41A, #73D13D);
  color: white;
  width: 100%;
}

.live-btn:hover {
  background: linear-gradient(135deg, #389E0D, #52C41A);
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
@media (max-width: 1200px) {
  .main-container {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .left-sidebar {
    position: static;
    order: -1;
  }

  .schedule-section {
    max-height: none;
  }
}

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

  .college-list {
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 16px;
  }

  .college-item {
    padding: 16px;
  }

  .college-icon {
    width: 50px;
    height: 50px;
    font-size: 20px;
  }

  .college-name {
    font-size: 16px;
  }

  .college-major {
    font-size: 13px;
  }
}
</style>