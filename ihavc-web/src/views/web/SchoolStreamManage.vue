<template>
  <div class="stream-manage-page">
    <div class="container">

      <!-- 页面标题 -->
      <div class="page-header">
        <h1 class="page-title">中学直播管理</h1>
        <p class="page-subtitle">管理您的在线宣讲会直播活动</p>
      </div>

      <!-- 用户信息卡片 -->
      <el-card class="user-info-card">
        <div class="user-info">
          <el-avatar
            :size="60"
            :src="mockUserStore.avatar || '/default-avatar.jpg'"
            fit="cover"
          />
          <div class="info-content">
            <h3>{{ mockUserStore.nickName || '中学管理员' }}</h3>
            <p>{{ mockUserStore.middleSchoolInfo?.middleSchoolName || '示例中学' }}</p>
            <el-tag type="success">{{ mockUserStore.userTypeDisplayName || '中学用户' }}</el-tag>
          </div>
        </div>
      </el-card>

      <!-- 主要内容区域 -->
      <div class="stream-content">
        <!-- 操作头部 -->
        <div class="stream-header">
          <h2 class="section-title">直播列表</h2>
          <div class="header-actions">
            <el-button type="primary" @click="createStream">
              <el-icon><Plus /></el-icon>
              创建宣讲会
            </el-button>
            <el-button @click="refreshStreams">
              <el-icon><RefreshRight /></el-icon>
              刷新
            </el-button>
          </div>
        </div>

        <!-- 筛选条件 -->
        <div class="card filter-section">
          <div class="filter-item">
            <span class="filter-label">直播状态:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedStatus === 'all' }"
                  href="#"
                  @click.prevent="filterByStatus('all')"
              >
                全部
              </a>
              <a
                  v-for="status in streamStatusOptions"
                  :key="status.value"
                  class="filter-option"
                  :class="{ active: selectedStatus === status.value }"
                  href="#"
                  @click.prevent="filterByStatus(status.value)"
              >
                {{ status.label }}
              </a>
            </div>
          </div>

          <!-- 已选筛选条件 -->
          <div v-if="hasActiveFilters" class="active-filters">
            <span class="filter-label">已选条件:</span>
            <div class="active-filter-tags">
              <span
                  v-for="filter in activeFilters"
                  :key="filter.type + filter.value"
                  class="active-filter-tag"
              >
                {{ filter.text }}
                <el-icon @click="removeFilter(filter.type, filter.value)"><Close /></el-icon>
              </span>
              <a href="#" @click.prevent="clearAllFilters" class="clear-all">清空所有</a>
            </div>
          </div>
        </div>

        <!-- 直播统计 -->
        <div class="stream-stats">
          <div class="stat-card">
            <div class="stat-icon upcoming">
              <el-icon><Clock /></el-icon>
            </div>
            <div class="stat-content">
              <div class="stat-value">{{ stats.upcoming }}</div>
              <div class="stat-label">即将开始</div>
            </div>
          </div>
          <div class="stat-card">
            <div class="stat-icon live">
              <el-icon><VideoCamera /></el-icon>
            </div>
            <div class="stat-content">
              <div class="stat-value">{{ stats.live }}</div>
              <div class="stat-label">直播中</div>
            </div>
          </div>
          <div class="stat-card">
            <div class="stat-icon completed">
              <el-icon><CircleCheck /></el-icon>
            </div>
            <div class="stat-content">
              <div class="stat-value">{{ stats.completed }}</div>
              <div class="stat-label">已完成</div>
            </div>
          </div>
          <div class="stat-card">
            <div class="stat-icon total">
              <el-icon><DataAnalysis /></el-icon>
            </div>
            <div class="stat-content">
              <div class="stat-value">{{ stats.total }}</div>
              <div class="stat-label">总直播数</div>
            </div>
          </div>
        </div>

        <!-- 直播列表 -->
        <div class="streams-grid">
          <div
              v-for="stream in filteredStreams"
              :key="stream.id"
              class="stream-card"
          >
            <div class="card-header">
              <div class="stream-thumbnail">
                <img
                    :src="stream.thumbnail || '/default-stream.jpg'"
                    :alt="stream.title"
                />
                <div class="stream-status" :class="stream.status">
                  {{ getStreamStatusText(stream.status) }}
                </div>
              </div>
              <div class="stream-basic">
                <h3 class="stream-title">{{ stream.title }}</h3>
                <div class="stream-meta">
                  <span class="stream-date">
                    <el-icon><Calendar /></el-icon>
                    {{ stream.startTime }}
                  </span>
                  <span class="stream-views">
                    <el-icon><View /></el-icon>
                    {{ stream.viewCount || 0 }} 观看
                  </span>
                </div>
              </div>
            </div>

            <div class="stream-details">
              <div class="detail-item">
                <el-icon><User /></el-icon>
                <span>主讲人: {{ stream.speaker }}</span>
              </div>
              <div class="detail-item">
                <el-icon><Clock /></el-icon>
                <span>时长: {{ stream.duration }}分钟</span>
              </div>
              <div class="detail-item">
                <el-icon><Location /></el-icon>
                <span>直播平台: {{ stream.platform }}</span>
              </div>
            </div>

            <div class="stream-description">
              <p>{{ stream.description }}</p>
            </div>

            <div class="stream-actions">
              <el-button
                  v-if="stream.status === 'upcoming'"
                  type="success"
                  size="small"
                  @click="approveStream(stream.id)"
              >
                通过
              </el-button>
            <el-button
                  v-if="stream.status === 'live'"
                  type="success"
                  size="small"
                  @click="approveStream(stream.id)"
              >
                通过
              </el-button>
            <el-button
                  v-if="stream.status === 'completed'"
                  type="success"
                  size="small"
                  @click="approveStream(stream.id)"
              >
                通过
              </el-button>
  
              <el-button
                  type="danger"
                  size="small"
                  @click="rejectStream(stream.id)"
              >
                拒绝
              </el-button>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <div v-if="filteredStreams.length === 0" class="empty-state">
          <el-icon><VideoCamera /></el-icon>
          <p>暂无直播宣讲会</p>
          <el-button type="primary" @click="createStream">立即创建</el-button>
        </div>

        <!-- 分页 -->
        <nav class="pagination-nav" aria-label="Page navigation">
          <ul class="pagination-list">
            <li class="pagination-item">
              <button
                  class="pagination-button"
                  :class="{ disabled: currentPage === 1 }"
                  @click="goToPage(1)"
                  :disabled="currentPage === 1"
              >
                首页
              </button>
            </li>
            <li class="pagination-item">
              <button
                  class="pagination-button pagination-button-with-icon"
                  :class="{ disabled: currentPage === 1 }"
                  @click="goToPage(currentPage - 1)"
                  :disabled="currentPage === 1"
              >
                上一页
              </button>
            </li>
            <li
                v-for="page in visiblePages"
                :key="page"
                class="pagination-item"
            >
              <button
                  v-if="page === '...'"
                  class="pagination-ellipsis"
                  disabled
              >
                ...
              </button>
              <button
                  v-else
                  class="pagination-button pagination-page"
                  :class="{ active: page === currentPage }"
                  @click="goToPage(page)"
              >
                {{ page }}
              </button>
            </li>
            <li class="pagination-item">
              <button
                  class="pagination-button pagination-button-with-icon"
                  :class="{ disabled: currentPage === totalPages }"
                  @click="goToPage(currentPage + 1)"
                  :disabled="currentPage === totalPages"
              >
                下一页
              </button>
            </li>
            <li class="pagination-item">
              <button
                  class="pagination-button"
                  :class="{ disabled: currentPage === totalPages }"
                  @click="goToPage(totalPages)"
                  :disabled="currentPage === totalPages"
              >
                尾页
              </button>
            </li>
          </ul>
        </nav>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  VideoCamera,
  Clock,
  Plus,
  Calendar,
  RefreshRight,
  CircleCheck,
  DataAnalysis,
  Close,
  View,
  Location,
  User
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 状态管理
const mockUserStore = useMockUserStore()


// 直播管理相关数据
const selectedStatus = ref('all')
const currentPage = ref(1)
const totalPages = ref(5)

// 直播状态选项
const streamStatusOptions = ref([
  { label: '即将开始', value: 'upcoming' },
  { label: '直播中', value: 'live' },
  { label: '已完成', value: 'completed' }
])

// 直播数据 - 模拟数据
const streams = ref([
  {
    id: 1,
    title: '2024年招生政策解读',
    description: '详细解读我校2024年的招生政策和录取要求，欢迎家长和学生参加。我们将介绍招生计划、录取分数线、专业设置等重要信息。',
    speaker: '张校长',
    startTime: '2024-02-01 19:00',
    duration: 90,
    platform: '腾讯会议',
    status: 'upcoming',
    viewCount: 0,
    thumbnail: '/stream1.jpg'
  },
  {
    id: 2,
    title: '校园文化介绍',
    description: '展示我校的校园文化、学生活动和特色课程。让您全面了解我校的教育理念和校园环境。',
    speaker: '李主任',
    startTime: '2024-01-25 14:30',
    duration: 60,
    platform: '钉钉直播',
    status: 'live',
    viewCount: 156,
    thumbnail: '/stream2.jpg'
  },
  {
    id: 3,
    title: '优秀毕业生分享会',
    description: '邀请优秀毕业生回校分享学习经验和成长历程。听听他们的学习心得和成功经验。',
    speaker: '王老师',
    startTime: '2024-01-20 10:00',
    duration: 120,
    platform: '微信群直播',
    status: 'completed',
    viewCount: 423,
    thumbnail: '/stream3.jpg'
  },
  {
    id: 4,
    title: '学科竞赛指导讲座',
    description: '针对各类学科竞赛的备考指导和解题技巧分享，帮助学生在竞赛中取得好成绩。',
    speaker: '陈老师',
    startTime: '2024-02-05 16:00',
    duration: 75,
    platform: '腾讯会议',
    status: 'upcoming',
    viewCount: 0,
    thumbnail: '/stream4.jpg'
  }
])

// 计算属性
const filteredStreams = computed(() => {
  return streams.value.filter(stream => {
    if (selectedStatus.value !== 'all' && stream.status !== selectedStatus.value) {
      return false
    }
    return true
  })
})

const stats = computed(() => {
  const upcoming = streams.value.filter(s => s.status === 'upcoming').length
  const live = streams.value.filter(s => s.status === 'live').length
  const completed = streams.value.filter(s => s.status === 'completed').length
  const total = streams.value.length

  return { upcoming, live, completed, total }
})

const activeFilters = computed(() => {
  const filters = []

  if (selectedStatus.value !== 'all') {
    const statusText = streamStatusOptions.value.find(s => s.value === selectedStatus.value)?.label
    filters.push({
      type: 'status',
      value: selectedStatus.value,
      text: `状态: ${statusText}`
    })
  }

  return filters
})

const hasActiveFilters = computed(() => {
  return activeFilters.value.length > 0
})

const visiblePages = computed(() => {
  const pages = []
  const total = totalPages.value
  const current = currentPage.value
  const maxVisible = 7

  if (total <= maxVisible) {
    for (let i = 1; i <= total; i++) {
      pages.push(i)
    }
  } else {
    const half = Math.floor(maxVisible / 2)
    let start = current - half
    let end = current + half

    if (start < 1) {
      start = 1
      end = maxVisible
    }

    if (end > total) {
      end = total
      start = total - maxVisible + 1
    }

    if (start > 1) {
      pages.push(1)
      if (start > 2) {
        pages.push('...')
      }
    }

    for (let i = start; i <= end; i++) {
      pages.push(i)
    }

    if (end < total) {
      if (end < total - 1) {
        pages.push('...')
      }
      pages.push(total)
    }
  }
  return pages
})

// 直播管理方法
const getStreamStatusText = (status) => {
  const statusMap = {
    'upcoming': '即将开始',
    'live': '直播中',
    'completed': '已完成'
  }
  return statusMap[status] || '未知状态'
}

const filterByStatus = (status) => {
  selectedStatus.value = status
}

const removeFilter = (type, value) => {
  if (type === 'status') {
    selectedStatus.value = 'all'
  }
}

const clearAllFilters = () => {
  selectedStatus.value = 'all'
}

const createStream = () => {
  ElMessage.info('创建宣讲会功能开发中...')
}

const refreshStreams = () => {
  ElMessage.success('直播列表已刷新')
}

const approveStream = (streamId) => {
  const stream = streams.value.find(s => s.id === streamId)
  if (stream) {
    if (stream.status === 'upcoming') {
      stream.status = 'live'
    } else if (stream.status === 'live') {
      stream.status = 'completed'
    }
    ElMessage.success('已通过申请')
  }
}



const rejectStream = (streamId) => {
  ElMessageBox.confirm('确定要删除这个直播吗？此操作不可恢复', '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    streams.value = streams.value.filter(s => s.id !== streamId)
    ElMessage.success('直播已删除')
  })
}

const goToPage = (page) => {
  if (page < 1 || page > totalPages.value || page === currentPage.value || page === '...') {
    return
  }
  currentPage.value = page
}

// 组件挂载时初始化
onMounted(() => {
  // 可以在这里加载用户相关的直播数据
  console.log('中学用户直播管理页面已加载，用户类型:', mockUserStore.userType)
  
  // 由于是演示环境，我们直接使用默认值显示用户信息，不再依赖mockUserStore中的实际数据
  console.log('使用默认用户信息显示')
})
</script>

<style scoped>
/* 页面基础样式 */
.stream-manage-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 80vh;
  padding: 24px 0;
}



.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
}

/* 页面头部 */
.page-header {
  text-align: center;
  margin-bottom: 20px;
}

/* 用户信息卡片样式 */
.user-info-card {
  margin-bottom: 30px;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 20px;
  padding: 20px;
}

.info-content h3 {
  margin: 0 0 8px 0;
  font-size: 18px;
  font-weight: 600;
  color: #333;
}

.info-content p {
  margin: 0 0 12px 0;
  color: #666;
  font-size: 14px;
}

:deep(.el-tag--success) {
  background-color: #fff5f0;
  border-color: #FF7800;
  color: #FF7800;
}

.page-title {
  font-size: 32px;
  font-weight: bold;
  color: #333333;
  margin: 0 0 8px 0;
}

.page-subtitle {
  font-size: 16px;
  color: #666666;
  margin: 0;
}

/* 主要内容区域 */
.stream-content {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  padding: 32px;
}

/* 操作头部 */
.stream-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
  padding-bottom: 16px;
  border-bottom: 1px solid #E5E5E5;
}

.section-title {
  font-size: 24px;
  font-weight: bold;
  color: #333333;
  margin: 0;
}

.header-actions {
  display: flex;
  gap: 12px;
}

/* 筛选条件样式 */
.filter-section {
  margin-bottom: 24px;
  background: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
  border: 1px solid #e5e7eb;
}

.filter-item {
  display: flex;
  align-items: flex-start;
  margin-bottom: 16px;
}

.filter-item:last-child {
  margin-bottom: 0;
}

.filter-label {
  width: 80px;
  color: #666666;
  flex-shrink: 0;
  font-weight: 600;
}

.filter-options {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  align-items: center;
  flex: 1;
}

.filter-option {
  color: #333333;
  text-decoration: none;
  padding: 6px 12px;
  border-radius: 6px;
  transition: all 0.3s;
  cursor: pointer;
  font-size: 14px;
}

.filter-option:hover,
.filter-option.active {
  color: #FF7800;
  background-color: rgba(255, 120, 0, 0.1);
}

.active-filters {
  display: flex;
  align-items: flex-start;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #e5e7eb;
}

.active-filter-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  align-items: center;
}

.active-filter-tag {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 4px 8px;
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.active-filter-tag .el-icon {
  cursor: pointer;
  font-size: 12px;
}

.clear-all {
  color: #666;
  font-size: 12px;
  text-decoration: none;
}

.clear-all:hover {
  color: #FF7800;
}

/* 统计卡片 */
.stream-stats {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  margin-bottom: 32px;
}

.stat-card {
  background: white;
  border-radius: 8px;
  padding: 24px;
  display: flex;
  align-items: center;
  gap: 16px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border: 1px solid #e5e7eb;
  transition: all 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.15);
}

.stat-icon {
  width: 56px;
  height: 56px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
  color: white;
}

.stat-icon.upcoming {
  background-color: #FF7800;
}

.stat-icon.live {
  background-color: #F56C6C;
}

.stat-icon.completed {
  background-color: #67C23A;
}

.stat-icon.total {
  background-color: #409EFF;
}

.stat-content {
  flex: 1;
}

.stat-value {
  font-size: 28px;
  font-weight: bold;
  color: #333;
  line-height: 1;
}

.stat-label {
  font-size: 14px;
  color: #666;
  margin-top: 4px;
}

/* 直播网格 */
.streams-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
  gap: 24px;
  margin-bottom: 32px;
}

.stream-card {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  border: 1px solid #e5e7eb;
  transition: all 0.3s ease;
}

.stream-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
}

.stream-card .card-header {
  display: flex;
  flex-direction: column;
  gap: 16px;
  margin-bottom: 20px;
}

.stream-thumbnail {
  position: relative;
  width: 100%;
  height: 200px;
  border-radius: 8px;
  overflow: hidden;
  background-color: #f5f5f5;
}

.stream-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.stream-status {
  position: absolute;
  top: 12px;
  right: 12px;
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 600;
  color: white;
  backdrop-filter: blur(4px);
}

.stream-status.upcoming {
  background-color: rgba(255, 120, 0, 0.9);
}

.stream-status.live {
  background-color: rgba(245, 108, 108, 0.9);
}

.stream-status.completed {
  background-color: rgba(103, 194, 58, 0.9);
}

.stream-basic {
  flex-grow: 1;
}

.stream-title {
  font-size: 18px;
  font-weight: 700;
  color: #1f2937;
  margin: 0 0 12px 0;
  line-height: 1.4;
}

.stream-meta {
  display: flex;
  gap: 16px;
  font-size: 14px;
  color: #6b7280;
}

.stream-meta span {
  display: flex;
  align-items: center;
  gap: 6px;
}

/* 直播详情 */
.stream-details {
  margin: 20px 0;
  display: flex;
  flex-direction: column;
  gap: 12px;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #666;
}

.detail-item .el-icon {
  font-size: 16px;
  color: #999;
}

.stream-description {
  margin: 20px 0;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
}

.stream-description p {
  margin: 0;
  color: #666;
  font-size: 14px;
  line-height: 1.6;
}

.stream-actions {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
  padding-top: 16px;
  border-top: 1px solid #e5e7eb;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 80px 20px;
  color: #999;
}

.empty-state .el-icon {
  font-size: 64px;
  margin-bottom: 20px;
  color: #ddd;
}

.empty-state p {
  margin: 0 0 24px 0;
  font-size: 18px;
}

/* Element Plus 主题色覆盖 */
:deep(.el-button--primary) {
  background-color: #FF7800;
  border-color: #FF7800;
}

:deep(.el-button--primary:hover) {
  background-color: #FF6600;
  border-color: #FF6600;
}

:deep(.el-button--success) {
  background-color: #67C23A;
  border-color: #67C23A;
}

:deep(.el-button--danger) {
  background-color: #F56C6C;
  border-color: #F56C6C;
}

/* 分页样式 */
.pagination-nav {
  display: flex;
  justify-content: center;
  margin-top: 40px;
}

.pagination-list {
  display: inline-flex;
  align-items: center;
  list-style: none;
  margin: 0;
  padding: 0;
  gap: 8px;
}

.pagination-item {
  margin: 0;
}

.pagination-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 10px 16px;
  color: #3f3f46;
  background-color: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  text-decoration: none;
  cursor: pointer;
  transition: all 0.2s ease;
  min-height: 40px;
  min-width: 40px;
}

.pagination-button:hover:not(.disabled) {
  background-color: #f3f4f6;
  border-color: #d1d5db;
}

.pagination-button.active {
  color: #ffffff;
  background-color: #ff6d00;
  border-color: #ff6d00;
}

.pagination-button.disabled {
  color: #9ca3af;
  background-color: #f9fafb;
  border-color: #e5e7eb;
  cursor: not-allowed;
  opacity: 0.6;
}

.pagination-ellipsis {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 10px 16px;
  color: #3f3f46;
  background: none;
  border: none;
  font-size: 14px;
  cursor: default;
  min-height: 40px;
  min-width: 40px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .user-info {
    flex-direction: column;
    text-align: center;
    gap: 15px;
  }
  
  .info-content {
    display: flex;
    flex-direction: column;
    align-items: center;
  }
  
  .stream-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .streams-grid {
    grid-template-columns: 1fr;
  }

  .stream-stats {
    grid-template-columns: repeat(2, 1fr);
  }

  .filter-item {
    flex-direction: column;
    gap: 8px;
  }

  .filter-label {
    width: 100%;
  }

  .pagination-list {
    flex-wrap: wrap;
    justify-content: center;
  }

  .stream-content {
    padding: 20px;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 12px;
  }

  .stream-content {
    padding: 16px;
  }

  .page-title {
    font-size: 24px;
  }

  .section-title {
    font-size: 20px;
  }

  .stream-stats {
    grid-template-columns: 1fr;
  }

  .stream-actions {
    flex-direction: column;
  }

  .stream-actions .el-button {
    width: 100%;
  }
}
</style>