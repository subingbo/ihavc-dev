<template>
  <div class="profile-page">
    <!-- 主要内容 -->
    <div class="container">
      <div class="profile-content">
        <!-- 左侧导航 -->
        <div class="profile-sidebar">
          <div class="sidebar-menu">
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'profile' }"
                @click="activeMenu = 'profile'"
            >
              <el-icon><User /></el-icon>
              <span>中学资料</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'messages' }"
                @click="activeMenu = 'messages'"
            >
              <el-icon><ChatDotRound /></el-icon>
              <span>我的消息</span>
              <span v-if="unreadCount > 0" class="unread-badge">{{ unreadCount }}</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'booths' }"
                @click="activeMenu = 'booths'"
            >
              <el-icon><VideoCamera /></el-icon>
              <span>直播管理</span>
            </div>
          </div>
        </div>

        <!-- 右侧内容区域 -->
        <div class="profile-main">
          <!-- 内容区域 -->
          <div class="content-area">
            <!-- 中学资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <h2 class="section-title">中学资料</h2>
              <div class="info-card">
                <div class="info-form">
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">中学名称</label>
                      <el-input
                          v-model="schoolInfo.name"
                          placeholder="请输入中学名称"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学校代码</label>
                      <el-input
                          v-model="schoolInfo.code"
                          placeholder="请输入学校代码"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">联系人</label>
                      <el-input
                          v-model="schoolInfo.contactPerson"
                          placeholder="请输入联系人姓名"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">联系电话</label>
                      <el-input
                          v-model="schoolInfo.phone"
                          placeholder="请输入联系电话"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">邮箱</label>
                      <el-input
                          v-model="schoolInfo.email"
                          placeholder="请输入邮箱"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">所在地区</label>
                      <el-input
                          v-model="schoolInfo.region"
                          placeholder="请输入所在地区"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">中学简介</label>
                      <el-input
                          v-model="schoolInfo.description"
                          type="textarea"
                          :rows="4"
                          placeholder="请输入中学简介"
                          maxlength="500"
                          show-word-limit
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">毕业生情况</label>
                      <el-input
                          v-model="schoolInfo.graduates"
                          type="textarea"
                          :rows="3"
                          placeholder="请输入毕业生情况和升学率等"
                          maxlength="300"
                          show-word-limit
                      />
                    </div>
                  </div>
                  <div class="form-actions">
                    <el-button type="primary" @click="saveProfile">保存修改</el-button>
                    <el-button @click="resetForm">重置</el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 我的消息 -->
            <div v-if="activeMenu === 'messages'" class="messages-section">
              <div class="messages-header">
                <h2 class="section-title">我的消息</h2>
                <div class="messages-actions">
                  <el-button
                      type="primary"
                      text
                      @click="markAllAsRead"
                      :disabled="unreadCount === 0"
                  >
                    全部标记为已读
                  </el-button>
                  <el-button
                      type="danger"
                      text
                      @click="clearAllMessages"
                      :disabled="messages.length === 0"
                  >
                    清空消息
                  </el-button>
                </div>
              </div>

              <div class="messages-stats">
                <div class="stat-item">
                  <span class="stat-label">未读消息</span>
                  <span class="stat-value unread">{{ unreadCount }}</span>
                </div>
                <div class="stat-item">
                  <span class="stat-label">总消息数</span>
                  <span class="stat-value total">{{ messages.length }}</span>
                </div>
              </div>

              <div class="messages-list">
                <div v-if="messages.length === 0" class="empty-state">
                  <el-icon><ChatDotRound /></el-icon>
                  <p>暂无消息通知</p>
                </div>
                <div
                    v-else
                    v-for="message in messages"
                    :key="message.id"
                    class="message-item"
                    :class="{ unread: !message.read, [message.type]: true }"
                >
                  <div class="message-icon">
                    <el-icon v-if="message.type === 'system'"><InfoFilled /></el-icon>
                    <el-icon v-else-if="message.type === 'reservation'"><VideoCamera /></el-icon>
                    <el-icon v-else-if="message.type === 'contact'"><ChatDotRound /></el-icon>
                    <el-icon v-else><Bell /></el-icon>
                  </div>
                  <div class="message-content">
                    <div class="message-header">
                      <span class="message-title">{{ message.title }}</span>
                      <span class="message-time">{{ message.time }}</span>
                    </div>
                    <div class="message-body">
                      {{ message.content }}
                    </div>
                  </div>
                  <div class="message-actions">
                    <div class="action-buttons" v-if="!message.read">
                      <el-button
                          type="success"
                          size="small"
                          @click="approveMessage(message.id)"
                          class="approve-btn"
                      >
                        <el-icon><CircleCheck /></el-icon>
                        通过
                      </el-button>
                      <el-button
                          type="danger"
                          size="small"
                          @click="rejectMessage(message.id)"
                          class="reject-btn"
                      >
                        <el-icon><CircleClose /></el-icon>
                        拒绝
                      </el-button>
                    </div>
                    <el-button
                        type="danger"
                        text
                        size="small"
                        @click="deleteMessage(message.id)"
                        class="delete-btn"
                    >
                      删除
                    </el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 直播管理 -->
            <div v-if="activeMenu === 'booths'" class="booth-management-section">
              <div class="booth-header">
                <h2 class="section-title">直播管理</h2>
                <div class="header-actions">
                  <el-button type="primary" @click="applyForBooth">
                    <el-icon><Plus /></el-icon>
                    新建宣讲会
                  </el-button>
                  <el-button @click="refreshBooths">
                    <el-icon><RefreshRight /></el-icon>
                    刷新
                  </el-button>
                </div>
              </div>

              <!-- 筛选条件 -->
              <div class="card filter-section">
                <div class="filter-item">
                  <span class="filter-label">摊位状态:</span>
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
                        v-for="status in boothStatusOptions"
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

                <div class="filter-item">
                  <span class="filter-label">高校类型:</span>
                  <div class="filter-options">
                    <a
                        class="filter-option"
                        :class="{ active: selectedType === 'all' }"
                        href="#"
                        @click.prevent="filterByType('all')"
                    >
                      全部
                    </a>
                    <a
                        v-for="type in universityTypes"
                        :key="type"
                        class="filter-option"
                        :class="{ active: selectedType === type }"
                        href="#"
                        @click.prevent="filterByType(type)"
                    >
                      {{ type }}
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

              <!-- 摊位统计 -->
              <div class="booth-stats">
                <div class="stat-card">
                  <div class="stat-icon pending">
                    <el-icon><Clock /></el-icon>
                  </div>
                  <div class="stat-content">
                    <div class="stat-value">{{ stats.pending }}</div>
                    <div class="stat-label">待审核</div>
                  </div>
                </div>
                <div class="stat-card">
                  <div class="stat-icon approved">
                    <el-icon><CircleCheck /></el-icon>
                  </div>
                  <div class="stat-content">
                    <div class="stat-value">{{ stats.approved }}</div>
                    <div class="stat-label">已通过</div>
                  </div>
                </div>
                <div class="stat-card">
                  <div class="stat-icon rejected">
                    <el-icon><CircleClose /></el-icon>
                  </div>
                  <div class="stat-content">
                    <div class="stat-value">{{ stats.rejected }}</div>
                    <div class="stat-label">已拒绝</div>
                  </div>
                </div>
                <div class="stat-card">
                  <div class="stat-icon total">
                    <el-icon><DataAnalysis /></el-icon>
                  </div>
                  <div class="stat-content">
                    <div class="stat-value">{{ stats.total }}</div>
                    <div class="stat-label">总申请</div>
                  </div>
                </div>
              </div>

              <!-- 摊位网格 -->
              <div class="booths-grid">
                <div
                    v-for="booth in filteredBooths"
                    :key="booth.id"
                    class="booth-card"
                >
                  <div class="card-header">
                    <img
                        class="university-logo"
                        :src="booth.universityLogo"
                        :alt="'Logo for ' + booth.universityName"
                    />
                    <div class="university-basic">
                      <h2 class="university-name">
                        <a href="javascript:void(0);" class="university-link">{{ booth.universityName }}</a>
                      </h2>
                      <div class="university-type">{{ booth.universityType }}</div>
                    </div>
                    <div class="booth-status" :class="booth.status">
                      {{ getBoothStatusText(booth.status) }}
                    </div>
                  </div>

                  <div class="booth-details">
                    <div class="detail-item">
                      <el-icon><Calendar /></el-icon>
                      <span>申请时间: {{ booth.applyTime }}</span>
                    </div>
                    <div class="detail-item">
                      <el-icon><Clock /></el-icon>
                      <span>期望时间: {{ booth.schedule }}</span>
                    </div>
                    <div class="detail-item">
                      <el-icon><User /></el-icon>
                      <span>联系人: {{ booth.contactPerson }}</span>
                    </div>
                    <div class="detail-item">
                      <el-icon><Iphone /></el-icon>
                      <span>电话: {{ booth.contactPhone }}</span>
                    </div>
                  </div>

                  <div class="booth-description">
                    <h4>{{ booth.title }}</h4>
                    <p>{{ booth.description }}</p>
                  </div>
                </div>
              </div>

              <!-- 空状态 -->
              <div v-if="filteredBooths.length === 0" class="empty-state">
                <el-icon><VideoCamera /></el-icon>
                <p>暂无直播摊位申请</p>
                <el-button type="primary" @click="applyForBooth">立即申请</el-button>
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
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  User,
  ChatDotRound,
  VideoCamera,
  Clock,
  InfoFilled,
  Bell,
  Plus,
  Calendar,
  RefreshRight,
  CircleCheck,
  CircleClose,
  DataAnalysis,
  Iphone,
  Close
} from '@element-plus/icons-vue'

// 导入JSON数据
import schoolProfileData from '@/data/middleschool-data/schoolProfileData.json'
import boothManagementData from '@/data/middleschool-data/boothManagementData.json'

// 当前激活的菜单
const activeMenu = ref('profile')

// 中学信息 - 从JSON文件导入初始数据
const schoolInfo = reactive({ ...schoolProfileData.schoolInfo })

// 消息数据 - 从JSON文件导入
const messages = ref([...schoolProfileData.messages])

// 摊位管理相关数据
const selectedStatus = ref('all')
const selectedType = ref('all')
const currentPage = ref(1)
const totalPages = ref(5)

// 摊位状态选项 - 从JSON文件导入
const boothStatusOptions = ref([...boothManagementData.boothStatusOptions])

// 高校类型 - 从JSON文件导入
const universityTypes = ref([...boothManagementData.universityTypes])

// 摊位数据 - 从JSON文件导入
const booths = ref([...boothManagementData.booths])

// 计算属性
const unreadCount = computed(() => {
  return messages.value.filter(msg => !msg.read).length
})

const filteredBooths = computed(() => {
  return booths.value.filter(booth => {
    // 状态筛选
    if (selectedStatus.value !== 'all' && booth.status !== selectedStatus.value) {
      return false
    }

    // 类型筛选
    if (selectedType.value !== 'all' && booth.universityType !== selectedType.value) {
      return false
    }

    return true
  })
})

const stats = computed(() => {
  const pending = booths.value.filter(b => b.status === 'pending').length
  const approved = booths.value.filter(b => b.status === 'approved').length
  const rejected = booths.value.filter(b => b.status === 'rejected').length
  const total = booths.value.length

  return { pending, approved, rejected, total }
})

const activeFilters = computed(() => {
  const filters = []

  if (selectedStatus.value !== 'all') {
    const statusText = boothStatusOptions.value.find(s => s.value === selectedStatus.value)?.label
    filters.push({
      type: 'status',
      value: selectedStatus.value,
      text: `状态: ${statusText}`
    })
  }

  if (selectedType.value !== 'all') {
    filters.push({
      type: 'type',
      value: selectedType.value,
      text: `类型: ${selectedType.value}`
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

    // 添加首页和省略号
    if (start > 1) {
      pages.push(1)
      if (start > 2) {
        pages.push('...')
      }
    }

    // 添加中间页码
    for (let i = start; i <= end; i++) {
      pages.push(i)
    }

    // 添加尾页和省略号
    if (end < total) {
      if (end < total - 1) {
        pages.push('...')
      }
      pages.push(total)
    }
  }
  return pages
})

// 摊位管理方法
const getBoothStatusText = (status) => {
  const statusMap = {
    'pending': '审核中',
    'approved': '已通过',
    'rejected': '已拒绝'
  }
  return statusMap[status] || '未知状态'
}

const filterByStatus = (status) => {
  selectedStatus.value = status
}

const filterByType = (type) => {
  selectedType.value = type
}

const removeFilter = (type, value) => {
  switch(type) {
    case 'status':
      selectedStatus.value = 'all'
      break
    case 'type':
      selectedType.value = 'all'
      break
  }
}

const clearAllFilters = () => {
  selectedStatus.value = 'all'
  selectedType.value = 'all'
}

const applyForBooth = () => {
  ElMessage.info('新建宣讲会功能开发中...')
}

const refreshBooths = () => {
  ElMessage.info('摊位列表已刷新')
}

const goToPage = (page) => {
  if (page < 1 || page > totalPages.value || page === currentPage.value || page === '...') {
    return
  }
  currentPage.value = page
}

// 消息处理方法
const approveMessage = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.read = true
    ElMessage.success('申请已通过')
  }
}

const rejectMessage = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.read = true
    ElMessage.success('申请已拒绝')
  }
}

const markAllAsRead = () => {
  messages.value.forEach(msg => {
    msg.read = true
  })
  ElMessage.success('所有消息已标记为已读')
}

const deleteMessage = (messageId) => {
  ElMessageBox.confirm('确定要删除这条消息吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    messages.value = messages.value.filter(msg => msg.id !== messageId)
    ElMessage.success('消息删除成功')
  })
}

const clearAllMessages = () => {
  ElMessageBox.confirm('确定要清空所有消息吗？此操作不可恢复', '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    messages.value = []
    ElMessage.success('所有消息已清空')
  })
}

const saveProfile = () => {
  localStorage.setItem('schoolInfo', JSON.stringify(schoolInfo))
  ElMessage.success('中学资料保存成功')
}

const resetForm = () => {
  ElMessage.info('已重置表单')
}

// 模拟数据加载
onMounted(() => {
  const savedInfo = localStorage.getItem('schoolInfo')
  if (savedInfo) {
    Object.assign(schoolInfo, JSON.parse(savedInfo))
  }
})
</script>

<style scoped>
/* 页面基础样式 */
.profile-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 80vh;
}

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
}

/* 主要内容布局 */
.profile-content {
  display: flex;
  gap: 24px;
  margin-bottom: 48px;
}

/* 左侧导航 */
.profile-sidebar {
  width: 250px;
  flex-shrink: 0;
}

.sidebar-menu {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.menu-item {
  display: flex;
  align-items: center;
  padding: 16px 20px;
  cursor: pointer;
  transition: all 0.3s ease;
  border-left: 3px solid transparent;
  position: relative;
}

.menu-item:hover {
  background-color: #f5f5f5;
}

.menu-item.active {
  background-color: rgba(255, 120, 0, 0.1);
  border-left-color: #FF7800;
  color: #FF7800;
}

.menu-item .el-icon {
  margin-right: 12px;
  font-size: 18px;
}

.menu-item span {
  font-size: 16px;
  font-weight: 500;
}

.unread-badge {
  position: absolute;
  right: 16px;
  top: 50%;
  transform: translateY(-50%);
  background-color: #ff4d4f;
  color: white;
  border-radius: 10px;
  padding: 2px 6px;
  font-size: 12px;
  min-width: 18px;
  text-align: center;
}

/* 右侧内容区域 */
.profile-main {
  flex: 1;
  display: flex;
  flex-direction: column;
}

/* 内容区域 */
.content-area {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  padding: 24px;
  flex: 1;
}

.section-title {
  font-size: 24px;
  font-weight: bold;
  color: #333333;
  margin: 0 0 24px 0;
  padding-bottom: 16px;
  border-bottom: 1px solid #E5E5E5;
}

/* 个人资料表单 */
.info-card {
  max-width: 600px;
}

.form-row {
  display: flex;
  gap: 24px;
  margin-bottom: 24px;
}

.form-group {
  flex: 1;
}

.form-group.full-width {
  flex: 0 0 100%;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: #333333;
}

.form-actions {
  margin-top: 32px;
  padding-top: 24px;
  border-top: 1px solid #E5E5E5;
}

/* 消息头部 */
.messages-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.messages-actions {
  display: flex;
  gap: 12px;
}

.messages-actions :deep(.el-button--primary) {
  color: #333333 !important;
}

.messages-actions :deep(.el-button--primary:hover) {
  color: #000000 !important;
}

.messages-actions :deep(.el-button--primary.is-disabled) {
  color: #C0C4CC !important;
}

/* 消息统计 */
.messages-stats {
  display: flex;
  gap: 24px;
  margin-bottom: 24px;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
}

.stat-label {
  font-size: 14px;
  color: #666;
}

.stat-value {
  font-size: 24px;
  font-weight: bold;
}

.stat-value.unread {
  color: #ff4d4f;
}

.stat-value.total {
  color: #1890ff;
}

.stat-value.ongoing {
  color: #67C23A;
}

.stat-value.reservations {
  color: #FF7800;
}

.stat-value.pending {
  color: #FF7800;
}

.stat-value.established {
  color: #67C23A;
}

/* 消息列表 */
.messages-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.message-item {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  padding: 20px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  border-left: 4px solid #e5e7eb;
  transition: all 0.3s ease;
}

.message-item:hover {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
  transform: translateY(-1px);
}

.message-item.unread {
  background-color: #f0f7ff;
  border-left-color: #1890ff;
}

.message-item.system {
  border-left-color: #52c41a;
}

.message-item.reservation {
  border-left-color: #fa8c16;
}

.message-item.contact {
  border-left-color: #722ed1;
}

.message-item.cooperation {
  border-left-color: #13c2c2;
}

.message-item.info {
  border-left-color: #1890ff;
}

/* 消息图标 */
.message-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background-color: #f5f5f5;
  flex-shrink: 0;
}

.message-item.unread .message-icon {
  background-color: #e6f7ff;
}

.message-icon .el-icon {
  font-size: 18px;
  color: #666;
}

.message-item.unread .message-icon .el-icon {
  color: #1890ff;
}

/* 消息内容 */
.message-content {
  flex: 1;
  min-width: 0;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.message-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.message-item.unread .message-title {
  color: #1890ff;
}

.message-time {
  font-size: 12px;
  color: #999;
}

.message-body {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
}

/* 消息操作 */
.message-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex-shrink: 0;
  align-items: flex-end;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

.approve-btn {
  background-color: #67C23A;
  border-color: #67C23A;
  color: white;
}

.approve-btn:hover {
  background-color: #5daf34;
  border-color: #5daf34;
}

.reject-btn {
  background-color: #F56C6C;
  border-color: #F56C6C;
  color: white;
}

.reject-btn:hover {
  background-color: #e05c5c;
  border-color: #e05c5c;
}

.delete-btn {
  margin-top: 4px;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
}

.empty-state .el-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

.empty-state p {
  margin: 0;
  font-size: 16px;
}

/* 摊位管理特有样式 */
.booth-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.header-actions {
  display: flex;
  gap: 12px;
}

/* 筛选条件样式 */
.filter-section {
  margin-bottom: 24px;
  background: white;
  padding: 20px;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.filter-item {
  display: flex;
  align-items: flex-start;
  margin-bottom: 16px;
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
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 0.3s;
  cursor: pointer;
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
.booth-stats {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 24px;
}

.stat-card {
  background: white;
  border-radius: 8px;
  padding: 20px;
  display: flex;
  align-items: center;
  gap: 16px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.stat-icon {
  width: 50px;
  height: 50px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
  color: white;
}

.stat-icon.pending {
  background-color: #FF7800;
}

.stat-icon.approved {
  background-color: #67C23A;
}

.stat-icon.rejected {
  background-color: #F56C6C;
}

.stat-icon.total {
  background-color: #409EFF;
}

.stat-value {
  font-size: 24px;
  font-weight: bold;
  color: #333;
}

.stat-label {
  font-size: 14px;
  color: #666;
}

/* 摊位网格 */
.booths-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
  gap: 24px;
  margin-bottom: 32px;
}

.booth-card {
  background: white;
  border-radius: 8px;
  padding: 20px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  transition: all 0.3s ease;
}

.booth-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.booth-card .card-header {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  margin-bottom: 16px;
  position: relative;
}

.university-logo {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #e5e7eb;
  flex-shrink: 0;
}

.university-basic {
  flex-grow: 1;
}

.university-name {
  font-size: 18px;
  font-weight: 700;
  color: #1f2937;
  margin: 0 0 8px 0;
  line-height: 1.4;
}

.university-link {
  color: #1890ff;
  text-decoration: none;
  transition: color 0.3s;
}

.university-link:hover {
  color: #40a9ff;
  text-decoration: underline;
}

.university-type {
  font-size: 14px;
  color: #6b7280;
}

.booth-status {
  position: absolute;
  top: 0;
  right: 0;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.booth-status.pending {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.booth-status.approved {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67C23A;
}

.booth-status.rejected {
  background-color: rgba(245, 108, 108, 0.1);
  color: #F56C6C;
}

/* 摊位详情 */
.booth-details {
  margin: 16px 0;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #666;
}

.detail-item .el-icon {
  font-size: 14px;
  color: #999;
}

.booth-description {
  margin: 16px 0;
  padding: 12px;
  background-color: #f8f9fa;
  border-radius: 4px;
}

.booth-description h4 {
  margin: 0 0 8px 0;
  color: #333;
  font-size: 14px;
  font-weight: 600;
}

.booth-description p {
  margin: 0;
  color: #666;
  font-size: 14px;
  line-height: 1.5;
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

/* 分页样式 */
.pagination-nav {
  display: flex;
  justify-content: center;
  margin-top: 32px;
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
  padding: 8px 12px;
  color: #3f3f46;
  background-color: #ffffff;
  border: none;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 400;
  text-decoration: none;
  cursor: pointer;
  transition: all 0.2s ease;
  min-height: 36px;
  min-width: 36px;
}

.pagination-button:hover:not(.disabled) {
  background-color: #e5e7eb;
}

.pagination-button.active {
  color: #ffffff;
  background-color: #ff6d00;
}

.pagination-button.disabled {
  color: #9ca3af;
  background-color: #f3f4f6;
  cursor: not-allowed;
  opacity: 0.6;
}

.pagination-ellipsis {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 8px 12px;
  color: #3f3f46;
  background: none;
  border: none;
  font-size: 14px;
  cursor: default;
  min-height: 36px;
  min-width: 36px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .profile-content {
    flex-direction: column;
  }

  .profile-sidebar {
    width: 100%;
  }

  .sidebar-menu {
    display: flex;
    overflow-x: auto;
  }

  .menu-item {
    flex-shrink: 0;
    border-left: none;
    border-bottom: 3px solid transparent;
  }

  .menu-item.active {
    border-left: none;
    border-bottom-color: #FF7800;
  }

  .form-row {
    flex-direction: column;
    gap: 16px;
  }

  .messages-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .messages-stats {
    flex-direction: column;
    gap: 16px;
  }

  .message-item {
    flex-direction: column;
    gap: 12px;
  }

  .message-actions {
    flex-direction: row;
    width: 100%;
    justify-content: flex-end;
  }

  .action-buttons {
    flex-direction: column;
    gap: 8px;
  }

  .booth-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .booths-grid {
    grid-template-columns: 1fr;
  }

  .booth-stats {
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
}

@media (max-width: 480px) {
  .container {
    padding: 0 12px;
  }

  .content-area {
    padding: 16px;
  }

  .section-title {
    font-size: 20px;
  }

  .booths-grid {
    grid-template-columns: 1fr;
  }

  .booth-stats {
    grid-template-columns: 1fr;
  }
}
</style>