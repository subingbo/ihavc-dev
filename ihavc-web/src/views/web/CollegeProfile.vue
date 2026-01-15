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
              <span>学院资料</span>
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
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'lectures' }"
                @click="activeMenu = 'lectures'"
            >
              <el-icon><Microphone /></el-icon>
              <span>我的宣讲</span>
            </div>
          </div>
        </div>

        <!-- 右侧内容区域 -->
        <div class="profile-main">
          <!-- 内容区域 -->
          <div class="content-area">
            <!-- 学院资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <h2 class="section-title">学院资料</h2>
              <div class="info-card">
                <div class="info-form">
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">学院名称</label>
                      <el-input
                          v-model="collegeInfo.name"
                          placeholder="请输入学院名称"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学院代码</label>
                      <el-input
                          v-model="collegeInfo.code"
                          placeholder="请输入学院代码"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">所属大学</label>
                      <el-input
                          v-model="collegeInfo.parentUniversity"
                          placeholder="请输入所属大学"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">联系人</label>
                      <el-input
                          v-model="collegeInfo.contactPerson"
                          placeholder="请输入联系人姓名"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">联系电话</label>
                      <el-input
                          v-model="collegeInfo.phone"
                          placeholder="请输入联系电话"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">邮箱</label>
                      <el-input
                          v-model="collegeInfo.email"
                          placeholder="请输入邮箱"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">所在地区</label>
                      <el-input
                          v-model="collegeInfo.region"
                          placeholder="请输入所在地区"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学生人数</label>
                      <el-input
                          v-model="collegeInfo.studentCount"
                          placeholder="请输入学生人数"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">教职工人数</label>
                      <el-input
                          v-model="collegeInfo.facultyCount"
                          placeholder="请输入教职工人数"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">学院简介</label>
                      <el-input
                          v-model="collegeInfo.description"
                          type="textarea"
                          :rows="4"
                          placeholder="请输入学院简介"
                          maxlength="500"
                          show-word-limit
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">特色专业</label>
                      <el-input
                          v-model="collegeInfo.specialties"
                          type="textarea"
                          :rows="3"
                          placeholder="请输入特色专业，用逗号分隔"
                          maxlength="200"
                          show-word-limit
                      />
                    </div>
                  </div>
                  <div class="form-actions">
                    <el-button type="primary" @click="saveProfile">保存修改</el-button>
                    <el-button @click="resetForm">重置</el-button>
                    <el-button type="warning" @click="submitForApproval">提交大学审核</el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 我的消息 -->
            <div v-if="activeMenu === 'messages'" class="messages-section">
              <div class="messages-header">
                <h2 class="section-title">我的消息</h2>
                <div class="messages-actions">
                  <!-- 批量操作按钮 -->
                  <div class="batch-actions" v-if="selectedMessages.length > 0">
                    <el-button type="primary" @click="batchMarkAsRead">
                      标记已读
                    </el-button>
                    <el-button type="info" @click="batchMarkAsUnread">
                      标记未读
                    </el-button>
                    <el-button type="warning" @click="batchToggleImportant">
                      {{ getBatchImportantText }}
                    </el-button>
                    <el-button type="danger" @click="batchDeleteMessages">
                      批量删除
                    </el-button>
                    <span class="selected-count">已选择 {{ selectedMessages.length }} 条消息</span>
                    <el-button text @click="clearSelection">取消选择</el-button>
                  </div>

                  <!-- 单个操作按钮 -->
                  <div v-else class="single-actions">
                    <el-button
                        type="primary"
                        text
                        @click="markAllAsRead"
                        :disabled="unreadCount === 0"
                    >
                      全部标记为已读
                    </el-button>
                    <el-button
                        type="info"
                        text
                        @click="markAllAsUnread"
                        :disabled="messages.length === unreadCount"
                    >
                      全部标记为未读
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
              </div>

              <div class="messages-stats">
                <div 
                  class="stat-item" 
                  :class="{ active: messageFilter === 'all' }"
                  @click="messageFilter = 'all'"
                >
                  <span class="stat-label">全部消息</span>
                  <span class="stat-value total">{{ messages.length }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: messageFilter === 'unread' }"
                  @click="messageFilter = 'unread'"
                >
                  <span class="stat-label">未读消息</span>
                  <span class="stat-value unread">{{ unreadCount }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: messageFilter === 'important' }"
                  @click="messageFilter = 'important'"
                >
                  <span class="stat-label">重要消息</span>
                  <span class="stat-value important">{{ importantCount }}</span>
                </div>
              </div>

              <div class="messages-list">
                <div v-if="filteredMessages.length === 0" class="empty-state">
                  <el-icon><ChatDotRound /></el-icon>
                  <p>{{ getEmptyStateText }}</p>
                </div>

                <div
                    v-else
                    v-for="message in filteredMessages"
                    :key="message.id"
                    class="message-item"
                    :class="{
                    read: message.read,
                    unread: !message.read,
                    [message.type]: true,
                    important: message.important,
                    selected: selectedMessages.includes(message.id)
                  }"
                >
                  <!-- 选择框 -->
                  <div class="message-checkbox">
                    <el-checkbox
                        v-model="selectedMessages"
                        :label="message.id"
                        @click.stop
                    />
                  </div>

                  <div class="message-icon">
                    <el-icon v-if="message.type === 'system'"><InfoFilled /></el-icon>
                    <el-icon v-else-if="message.type === 'reservation'"><VideoCamera /></el-icon>
                    <el-icon v-else-if="message.type === 'contact'"><ChatDotRound /></el-icon>
                    <el-icon v-else-if="message.type === 'lecture'"><Microphone /></el-icon>
                    <el-icon v-else><Bell /></el-icon>
                  </div>

                  <div class="message-content" @click="toggleMessageSelect(message.id)">
                    <div class="message-header">
                      <div class="message-title-wrapper">
                        <!-- 重要标记 -->
                        <el-icon
                            v-if="message.important"
                            class="important-icon"
                            @click.stop="toggleImportant(message.id)"
                        >
                          <Star />
                        </el-icon>
                        <el-icon
                            v-else
                            class="not-important-icon"
                            @click.stop="toggleImportant(message.id)"
                        >
                          <Star />
                        </el-icon>
                        <span class="message-title">{{ message.title }}</span>
                      </div>
                      <span class="message-time">{{ message.time }}</span>
                    </div>
                    <div class="message-body">
                      {{ message.content }}
                    </div>
                  </div>

                  <!-- 操作按钮区域 - 悬停时显示 -->
                  <div class="message-actions">
                    <!-- 单个消息操作按钮 -->
                    <div class="action-buttons">
                      <el-button
                          v-if="!message.read"
                          type="success"
                          size="small"
                          @click="markAsRead(message.id)"
                          class="read-btn"
                      >
                        标记已读
                      </el-button>
                      <el-button
                          v-else
                          type="info"
                          size="small"
                          @click="markAsUnread(message.id)"
                          class="unread-btn"
                      >
                        标记未读
                      </el-button>

                      <div v-if="!message.read && (message.type === 'reservation' || message.type === 'lecture')" class="review-buttons">
                        <el-button
                            type="success"
                            size="small"
                            @click="approveMessage(message.id)"
                            class="approve-btn"
                        >
                          通过
                        </el-button>
                        <el-button
                            type="danger"
                            size="small"
                            @click="rejectMessage(message.id)"
                            class="reject-btn"
                        >
                          拒绝
                        </el-button>
                      </div>
                    </div>

                    <!-- 回复按钮 - 悬停显示 -->
                    <div class="reply-action">
                      <el-tooltip content="回复消息" placement="top">
                        <el-button
                            type="primary"
                            text
                            size="small"
                            @click="openReplyDialog(message)"
                            class="reply-btn"
                            :icon="ChatDotRound"
                        />
                      </el-tooltip>
                    </div>

                    <!-- 删除按钮 - 悬停显示 -->
                    <div class="delete-action">
                      <el-tooltip content="删除消息" placement="top">
                        <el-button
                            type="danger"
                            text
                            size="small"
                            @click="deleteMessage(message.id)"
                            class="delete-btn"
                            :icon="Delete"
                        />
                      </el-tooltip>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- 直播管理 -->
<!--            <div v-if="activeMenu === 'booths'" class="reservations-section">-->
<!--              <div class="reservations-header">-->
<!--                <h2 class="section-title">直播管理</h2>-->
<!--                <el-button type="primary" @click="createBooth">-->
<!--                  <el-icon><Plus /></el-icon>-->
<!--                  创建新摊位-->
<!--                </el-button>-->
<!--              </div>-->

              <div class="reservations-stats">
                <div class="stat-item">
                  <span class="stat-label">总直播场数</span>
                  <span class="stat-value total">{{ booths.length }}</span>
                </div>
                <div class="stat-item">
                  <span class="stat-label">大学已批准</span>
                  <span class="stat-value ongoing">{{ approvedBoothsCount }}</span>
                </div>
                <div class="stat-item">
                  <span class="stat-label">待大学审核</span>
                  <span class="stat-value reservations">{{ pendingUniversityApprovalCount }}</span>
                </div>
              </div>

              <div class="reservations-list">
                <div v-if="booths.length === 0" class="empty-state">
                  <el-icon><VideoCamera /></el-icon>
                  <p>暂无直播</p>
                  <el-button type="primary" @click="createBooth">立即创建</el-button>
                </div>
                <div
                    v-else
                    v-for="booth in booths"
                    :key="booth.id"
                    class="reservation-card"
                >
                  <div class="reservation-info">
                    <div class="reservation-header">
                      <h3 class="reservation-title">{{ booth.title }}</h3>
                      <div class="status-group">
                        <span class="reservation-status" :class="booth.status">
                          {{ getBoothStatusText(booth.status) }}
                        </span>
                        <span class="university-approval" :class="booth.universityApproval">
                          大学审核: {{ getApprovalStatusText(booth.universityApproval) }}
                        </span>
                      </div>
                    </div>
                    <p class="reservation-time">
                      <el-icon><Clock /></el-icon>
                      直播时间：{{ booth.schedule }}
                    </p>
                    <p class="reservation-desc">{{ booth.description }}</p>
                    <div class="reservation-meta">
                      <span class="meta-item">
                        <el-icon><User /></el-icon>
                        预约人数：{{ booth.reservations }}
                      </span>
                      <span class="meta-item">
                        <el-icon><View /></el-icon>
                        观看次数：{{ booth.views }}
                      </span>
                    </div>
                  </div>
                  <div class="reservation-actions">
                    <el-button
                        type="primary"
                        @click="editBooth(booth.id)"
                        :disabled="booth.universityApproval === 'approved'"
                    >
                      编辑
                    </el-button>
                    <el-button
                        v-if="booth.universityApproval === 'pending'"
                        @click="submitToUniversity(booth.id)"
                    >
                      提交大学审核
                    </el-button>
                    <el-button
                        v-if="booth.status === 'upcoming' && booth.universityApproval === 'approved'"
                        type="success"
                        @click="startLive(booth.id)"
                    >
                      开始直播
                    </el-button>
                    <el-button
                        v-if="booth.universityApproval !== 'approved'"
                        type="danger"
                        @click="deleteBooth(booth.id)"
                    >
                      删除
                    </el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 回复对话框 -->
            <el-dialog
                v-model="replyDialogVisible"
                title="回复消息"
                width="500px"
                :before-close="cancelReply"
            >
              <div class="reply-dialog">
                <div class="original-message">
                  <h4>原消息：</h4>
                  <p>{{ currentReplyMessage?.content }}</p>
                </div>
                <div class="reply-input">
                  <el-input
                      v-model="replyContent"
                      type="textarea"
                      :rows="4"
                      placeholder="请输入回复内容..."
                      maxlength="500"
                      show-word-limit
                  />
                </div>
              </div>
              <template #footer>
                <span class="dialog-footer">
                  <el-button @click="cancelReply">取消</el-button>
                  <el-button type="primary" @click="submitReply">
                    发送回复
                  </el-button>
                </span>
              </template>
            </el-dialog>

            <!-- 我的宣讲 -->
            <div v-if="activeMenu === 'lectures'" class="lectures-section">
              <h2 class="section-title">我的宣讲</h2>
              <div class="lectures-list">
                <div v-if="lectures.length === 0" class="empty-state">
                  <el-icon><Microphone /></el-icon>
                  <p>暂无宣讲记录</p>
                </div>
                <div
                    v-else
                    v-for="lecture in lectures"
                    :key="lecture.id"
                    class="lecture-card"
                >
                  <div class="lecture-info">
                    <h3 class="lecture-title">{{ lecture.title }}</h3>
                    <p class="lecture-time">
                      <el-icon><Clock /></el-icon>
                      {{ lecture.time }}
                    </p>
                    <div class="status-group">
                      <span class="lecture-status" :class="lecture.status">
                        {{ getStatusText(lecture.status) }}
                      </span>
                      <span class="university-approval" :class="lecture.universityApproval">
                        大学审核: {{ getApprovalStatusText(lecture.universityApproval) }}
                      </span>
                    </div>
                  </div>
                  <div class="lecture-actions">
                    <el-button
                        v-if="lecture.status === 'upcoming' && lecture.universityApproval !== 'approved'"
                        type="primary"
                        @click="editLecture(lecture.id)"
                    >
                      编辑
                    </el-button>
                    <el-button
                        v-if="lecture.universityApproval === 'pending'"
                        @click="submitLectureToUniversity(lecture.id)"
                    >
                      提交大学审核
                    </el-button>
                    <el-button
                        v-if="lecture.status === 'upcoming' && lecture.universityApproval !== 'approved'"
                        @click="cancelLecture(lecture.id)"
                    >
                      取消
                    </el-button>
                    <el-button
                        v-if="lecture.status === 'completed'"
                        @click="viewRecord(lecture.id)"
                    >
                      查看回放
                    </el-button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed, watch } from 'vue'
import { useRoute } from 'vue-router'
import { ElMessage, ElMessageBox, ElTooltip } from 'element-plus'
import {
  User,
  ChatDotRound,
  VideoCamera,
  Microphone,
  Clock,
  InfoFilled,
  Bell,
  Plus,
  View,
  Star,
  Delete
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 导入JSON数据
import collegeProfileData from '@/data/college-data/collegeProfileData.json'
import collegeBoothData from '@/data/college-data/collegeBoothData.json'
import collegeLectureData from '@/data/college-data/collegeLectureData.json'

// 当前激活的菜单
const activeMenu = ref('profile')

// 用户存储
const userStore = useMockUserStore()

// 学院信息 - 从JSON文件导入初始数据
const collegeInfo = reactive({ ...collegeProfileData.collegeInfo })

// 消息数据 - 从用户存储获取
const messages = computed(() => userStore.messages)

// 摊位数据 - 从JSON文件导入
const booths = ref([...collegeBoothData.booths])

// 宣讲数据 - 从JSON文件导入
const lectures = ref([...collegeLectureData.lectures])

// 消息相关状态变量
const selectedMessages = ref([])
const replyDialogVisible = ref(false)
const currentReplyMessage = ref(null)
const replyContent = ref('')
const messageFilter = ref('all') // 消息筛选：all, unread, important

// 计算属性
const unreadCount = computed(() => userStore.unreadMessageCount)

const importantCount = computed(() => {
  return messages.value.filter(message => message.important).length
})

const getBatchImportantText = computed(() => {
  const selectedImportantCount = messages.value
    .filter(message => selectedMessages.value.includes(message.id) && message.important)
    .length
  const totalSelected = selectedMessages.value.length
  
  if (selectedImportantCount === 0) {
    return '标记为重要'
  } else if (selectedImportantCount === totalSelected) {
    return '取消重要标记'
  } else {
    return '切换重要标记'
  }
})

const approvedBoothsCount = computed(() => {
  return booths.value.filter(booth => booth.universityApproval === 'approved').length
})

const pendingUniversityApprovalCount = computed(() => {
  return booths.value.filter(booth => booth.universityApproval === 'pending').length
})

// 过滤后的消息列表
const filteredMessages = computed(() => {
  switch (messageFilter.value) {
    case 'unread':
      return messages.value.filter(message => !message.read)
    case 'important':
      return messages.value.filter(message => message.important)
    default:
      return messages.value
  }
})

// 空状态文本
const getEmptyStateText = computed(() => {
  switch (messageFilter.value) {
    case 'unread':
      return '暂无未读消息'
    case 'important':
      return '暂无重要消息'
    default:
      return '暂无消息通知'
  }
})

// 摊位状态文本
const getBoothStatusText = (status) => {
  const statusMap = {
    'upcoming': '未开始',
    'live': '直播中',
    'completed': '已结束',
    'approved': '已批准',
    'pending': '待审核',
    'rejected': '已拒绝'
  }
  return statusMap[status] || '未知状态'
}

// 大学审核状态文本
const getApprovalStatusText = (status) => {
  const statusMap = {
    'approved': '已批准',
    'pending': '待审核',
    'rejected': '已拒绝'
  }
  return statusMap[status] || '未知状态'
}

// 摊位管理方法
const createBooth = () => {
  ElMessage.info('创建新摊位功能开发中...')
}

const editBooth = (id) => {
  ElMessage.info(`编辑摊位 ${id}`)
}

const submitToUniversity = (id) => {
  ElMessageBox.confirm('确定要提交给大学审核吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    const booth = booths.value.find(b => b.id === id)
    if (booth) {
      booth.universityApproval = 'pending'
      ElMessage.success('已提交大学审核')
    }
  })
}

const startLive = (id) => {
  ElMessageBox.confirm('确定要开始直播吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    const booth = booths.value.find(b => b.id === id)
    if (booth) {
      booth.status = 'live'
      ElMessage.success('直播已开始')
    }
  })
}

const deleteBooth = (id) => {
  ElMessageBox.confirm('确定要删除这个摊位吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    booths.value = booths.value.filter(booth => booth.id !== id)
    ElMessage.success('摊位删除成功')
  })
}

// 消息操作方法
const markAsRead = (messageId) => {
  userStore.markMessageAsRead(messageId)
  ElMessage.success('消息已标记为已读')
}

const markAsUnread = (messageId) => {
  userStore.markMessageAsUnread(messageId)
  ElMessage.success('消息已标记为未读')
}

const markAllAsRead = () => {
  userStore.markAllMessagesAsRead()
  ElMessage.success('所有消息已标记为已读')
}

const markAllAsUnread = () => {
  userStore.markAllMessagesAsUnread()
  ElMessage.success('所有消息已标记为未读')
}

const deleteMessage = (messageId) => {
  ElMessageBox.confirm('确定要删除这条消息吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    userStore.deleteMessage(messageId)
    ElMessage.success('消息删除成功')
  })
}

const clearAllMessages = () => {
  ElMessageBox.confirm('确定要清空所有消息吗？此操作不可恢复', '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    userStore.clearAllMessages()
    ElMessage.success('所有消息已清空')
  })
}

// 批量操作方法
const toggleMessageSelect = (messageId) => {
  const index = selectedMessages.value.indexOf(messageId)
  if (index > -1) {
    selectedMessages.value.splice(index, 1)
  } else {
    selectedMessages.value.push(messageId)
  }
}

const clearSelection = () => {
  selectedMessages.value = []
}

const batchMarkAsRead = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请先选择要操作的消息')
    return
  }
  
  userStore.batchMarkMessagesAsRead(selectedMessages.value)
  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为已读`)
  clearSelection()
}

const batchMarkAsUnread = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请先选择要操作的消息')
    return
  }
  
  userStore.batchMarkMessagesAsUnread(selectedMessages.value)
  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为未读`)
  clearSelection()
}

const batchToggleImportant = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请先选择要操作的消息')
    return
  }
  
  userStore.batchToggleMessagesImportant(selectedMessages.value)
  ElMessage.success(`已切换 ${selectedMessages.value.length} 条消息的重要标记`)
  clearSelection()
}

const batchDeleteMessages = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请先选择要删除的消息')
    return
  }
  
  ElMessageBox.confirm(`确定要删除选中的 ${selectedMessages.value.length} 条消息吗？`, '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    userStore.batchDeleteMessages(selectedMessages.value)
    ElMessage.success(`已删除 ${selectedMessages.value.length} 条消息`)
    clearSelection()
  })
}

// 单个消息重要标记切换
const toggleImportant = (messageId) => {
  userStore.toggleMessageImportant(messageId)
  const message = messages.value.find(m => m.id === messageId)
  if (message) {
    const action = message.important ? '取消重要标记' : '标记为重要'
    ElMessage.success(`消息已${action}`)
  }
}

// 宣讲相关消息操作
const approveMessage = (messageId) => {
  ElMessageBox.confirm('确定要通过此申请吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    userStore.markMessageAsRead(messageId)
    ElMessage.success('申请已通过')
  })
}

const rejectMessage = (messageId) => {
  ElMessageBox.confirm('确定要拒绝此申请吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    userStore.markMessageAsRead(messageId)
    ElMessage.success('申请已拒绝')
  })
}

// 回复相关方法
const openReplyDialog = (message) => {
  currentReplyMessage.value = message
  replyContent.value = ''
  replyDialogVisible.value = true
}

const submitReply = () => {
  if (!replyContent.value.trim()) {
    ElMessage.warning('请输入回复内容')
    return
  }
  
  ElMessage.success('回复已发送')
  replyDialogVisible.value = false
  replyContent.value = ''
}

const cancelReply = () => {
  replyDialogVisible.value = false
  replyContent.value = ''
}

const saveProfile = () => {
  localStorage.setItem('collegeInfo', JSON.stringify(collegeInfo))
  ElMessage.success('学院资料保存成功')
}

const resetForm = () => {
  ElMessage.info('已重置表单')
}

const submitForApproval = () => {
  ElMessageBox.confirm('确定要提交给大学审核吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    ElMessage.success('已提交大学审核，请等待审核结果')
  })
}

const editLecture = (id) => {
  ElMessage.info(`编辑宣讲 ${id}`)
}

const submitLectureToUniversity = (id) => {
  ElMessageBox.confirm('确定要提交给大学审核吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    const lecture = lectures.value.find(l => l.id === id)
    if (lecture) {
      lecture.universityApproval = 'pending'
      ElMessage.success('已提交大学审核')
    }
  })
}

const cancelLecture = (id) => {
  ElMessageBox.confirm('确定要取消宣讲吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    lectures.value = lectures.value.filter(item => item.id !== id)
    ElMessage.success('取消宣讲成功')
  })
}

const viewRecord = (id) => {
  ElMessage.info(`查看回放 ${id}`)
}

const getStatusText = (status) => {
  const statusMap = {
    'upcoming': '即将开始',
    'ongoing': '进行中',
    'completed': '已结束'
  }
  return statusMap[status] || '未知状态'
}

// 路由实例
const route = useRoute()

// 监听路由查询参数变化，自动切换到对应的tab
watch(
  () => route.query.activeMenu,
  (newActiveMenu) => {
    if (newActiveMenu && ['profile', 'messages'].includes(newActiveMenu)) {
      activeMenu.value = newActiveMenu
    }
  }
)

// 模拟数据加载
onMounted(() => {
  // 初始化时检查路由参数，设置正确的activeMenu
  if (route.query.activeMenu && ['profile', 'messages'].includes(route.query.activeMenu)) {
    activeMenu.value = route.query.activeMenu
  }
  
  const savedInfo = localStorage.getItem('collegeInfo')
  if (savedInfo) {
    Object.assign(collegeInfo, JSON.parse(savedInfo))
  }
})
</script>

<style scoped>
/* 页面基础样式 - 与UniversityProfile.vue一致 */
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
  display: flex;
  gap: 12px;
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

/* 修改标记已读按钮的字体颜色为黑色 */
.message-actions :deep(.el-button--primary) {
  color: #333333 !important;
}

.message-actions :deep(.el-button--primary:hover) {
  color: #000000 !important;
}

.message-actions :deep(.el-button--primary.is-disabled) {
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
  padding: 12px 20px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  min-width: 100px;
}

.stat-item:hover {
  background-color: #e6f7ff;
}

.stat-item.active {
  background-color: #1890ff;
}

.stat-item.active .stat-label {
  color: white;
}

.stat-item.active .stat-value {
  color: white;
}

.stat-label {
  font-size: 14px;
  color: #666;
  transition: color 0.3s ease;
}

.stat-value {
  font-size: 24px;
  font-weight: bold;
  transition: color 0.3s ease;
}

.stat-value.unread {
  color: #ff4d4f;
}

.stat-value.total {
  color: #1890ff;
}

.stat-value.important {
  color: #fa8c16;
}

.stat-value.ongoing {
  color: #67C23A;
}

.stat-value.reservations {
  color: #FF7800;
}

/* 消息列表 */
.messages-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
  width: 100%;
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
  width: 100%;
  box-sizing: border-box;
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

.message-item.lecture {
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
  overflow: hidden;
  word-wrap: break-word;
  word-break: break-word;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 8px;
  gap: 12px;
}

.message-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  flex: 1;
  min-width: 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.message-item.unread .message-title {
  color: #1890ff;
}

.message-time {
  font-size: 12px;
  color: #999;
  flex-shrink: 0;
  white-space: nowrap;
}

.message-body {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
  word-wrap: break-word;
  word-break: break-word;
}

/* 批量操作区域 */
.batch-actions {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 16px;
  background-color: #f0f7ff;
  border-radius: 8px;
  border: 1px solid #d1e9ff;
}

.single-actions {
  display: flex;
  gap: 12px;
}

.selected-count {
  font-size: 14px;
  color: #1890ff;
  font-weight: 500;
  margin: 0 8px;
}

/* 消息选择框 */
.message-checkbox {
  display: flex;
  align-items: center;
  margin-right: 8px;
}

/* 消息项选中状态 */
.message-item.selected {
  background-color: #f0f7ff;
  border-left-color: #1890ff;
  box-shadow: 0 2px 8px rgba(24, 144, 255, 0.2);
}

.message-item.important {
  background-color: #fff7e6;
  border-left-color: #fa8c16;
}

.message-item.important.selected {
  background-color: #fff1e6;
  border-left-color: #fa541c;
}

/* 消息标题区域 */
.message-title-wrapper {
  display: flex;
  align-items: center;
  gap: 8px;
}

.important-icon {
  color: #fa8c16;
  cursor: pointer;
  font-size: 16px;
}

.not-important-icon {
  color: #d9d9d9;
  cursor: pointer;
  font-size: 16px;
}

.important-icon:hover {
  color: #fa541c;
}

.not-important-icon:hover {
  color: #bfbfbf;
}

/* 消息操作区域 */
.message-actions {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-shrink: 0;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.message-item:hover .message-actions {
  opacity: 1;
}

.action-buttons {
  display: flex;
  gap: 4px;
}

.review-buttons {
  display: flex;
  gap: 4px;
}

.reply-action,
.delete-action {
  margin-left: 8px;
}

/* 回复对话框 */
.reply-dialog {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.original-message h4 {
  margin: 0 0 8px 0;
  font-size: 14px;
  color: #333;
}

.original-message p {
  margin: 0;
  padding: 12px;
  background-color: #f5f5f5;
  border-radius: 4px;
  font-size: 14px;
  color: #666;
  line-height: 1.5;
}

.reply-input {
  margin-top: 8px;
}

/* 重要消息统计 */
.stat-value.important {
  color: #fa8c16;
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

/* 预约卡片 */
.reservations-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.reservations-stats {
  display: flex;
  gap: 24px;
  margin-bottom: 24px;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
}

.reservations-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.reservation-card,
.lecture-card {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  margin-bottom: 16px;
  transition: box-shadow 0.3s;
}

.reservation-card:hover,
.lecture-card:hover {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.reservation-info,
.lecture-info {
  flex: 1;
}

.reservation-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 12px;
}

.status-group {
  display: flex;
  flex-direction: column;
  gap: 4px;
  align-items: flex-end;
}

.reservation-title,
.lecture-title {
  font-size: 18px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 8px 0;
}

.reservation-status,
.lecture-status {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.reservation-status.upcoming,
.lecture-status.upcoming {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.reservation-status.live,
.lecture-status.ongoing {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67C23A;
}

.reservation-status.completed,
.lecture-status.completed {
  background-color: rgba(144, 147, 153, 0.1);
  color: #909399;
}

.university-approval {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.university-approval.approved {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67C23A;
}

.university-approval.pending {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.university-approval.rejected {
  background-color: rgba(245, 108, 108, 0.1);
  color: #F56C6C;
}

.reservation-time,
.reservation-desc,
.lecture-time {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #666666;
  margin: 4px 0;
}

.reservation-time .el-icon,
.reservation-desc .el-icon,
.lecture-time .el-icon {
  font-size: 14px;
}

.reservation-desc {
  font-size: 14px;
  line-height: 1.5;
}

.reservation-meta {
  display: flex;
  gap: 16px;
  margin-top: 12px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #999;
}

.reservation-actions,
.lecture-actions {
  display: flex;
  gap: 12px;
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

:deep(.el-button--warning) {
  background-color: #E6A23C;
  border-color: #E6A23C;
}

:deep(.el-button--warning:hover) {
  background-color: #d9922a;
  border-color: #d9922a;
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

  .reservations-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .messages-stats,
  .reservations-stats {
    flex-direction: column;
    gap: 16px;
  }

  .message-item {
    flex-direction: column;
    gap: 12px;
    padding: 16px;
  }

  .message-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .message-title {
    white-space: normal;
    text-overflow: clip;
  }

  .message-time {
    align-self: flex-end;
  }

  .message-checkbox {
    align-self: flex-start;
  }

  .message-icon {
    align-self: center;
  }

  .message-actions {
    flex-direction: row;
    width: 100%;
    justify-content: flex-end;
  }

  .action-buttons {
    flex-direction: column;
    gap: 8px;
    width: 100%;
  }

  .action-buttons .el-button {
    width: 100%;
  }

  .reservation-card,
  .lecture-card {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .reservation-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .status-group {
    align-items: flex-start;
  }

  .reservation-actions,
  .lecture-actions {
    width: 100%;
    justify-content: flex-end;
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
}
</style>