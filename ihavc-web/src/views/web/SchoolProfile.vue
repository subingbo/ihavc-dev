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
                :class="{ active: activeMenu === 'stream-manage' }"
                @click="navigateToStreamManage"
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
              <div class="section-header">
                <h2 class="section-title">中学资料</h2>
                <el-button
                    v-if="!isEditing"
                    type="primary"
                    @click="startEditing"
                    class="edit-btn"
                >
                  <el-icon><Edit /></el-icon>
                  编辑资料
                </el-button>
              </div>

              <!-- 查看模式 -->
              <div v-if="!isEditing" class="info-display">
                <div class="school-overview">
                  <div class="school-header">
                    <div class="school-info-basic">
                      <h3 class="school-name">{{ schoolInfo.name || '未设置学校名称' }}</h3>
                      <div class="school-meta">
                        <div class="meta-item">
                          <span class="meta-label">学校代码</span>
                          <span class="meta-value">{{ schoolInfo.code || '未设置' }}</span>
                        </div>
                        <div class="meta-item">
                          <span class="meta-label">所在地区</span>
                          <span class="meta-value">{{ schoolInfo.region || '未设置' }}</span>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="school-details">
                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><User /></el-icon>
                        联系信息
                      </h4>
                      <div class="detail-content">
                        <div class="detail-item">
                          <div class="detail-label">联系人</div>
                          <div class="detail-value">{{ schoolInfo.contactPerson || '未设置' }}</div>
                        </div>
                        <div class="detail-item">
                          <div class="detail-label">联系电话</div>
                          <div class="detail-value">{{ schoolInfo.phone || '未设置' }}</div>
                        </div>
                        <div class="detail-item">
                          <div class="detail-label">邮箱</div>
                          <div class="detail-value">{{ schoolInfo.email || '未设置' }}</div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><InfoFilled /></el-icon>
                        学校简介
                      </h4>
                      <div class="detail-content">
                        <div class="detail-text description-text">
                          {{ schoolInfo.description || '暂无学校简介...' }}
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><ChatDotRound /></el-icon>
                        毕业生情况
                      </h4>
                      <div class="detail-content">
                        <div class="detail-text graduates-text">
                          {{ schoolInfo.graduates || '暂无毕业生情况信息...' }}
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 编辑模式 -->
              <div v-if="isEditing" class="info-card">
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
                    <el-button @click="cancelEditing">取消编辑</el-button>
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

            <!-- 直播管理 -->
            <div v-if="activeMenu === 'stream-manage'" class="stream-manage-section">
              <SchoolStreamManage />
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
  Clock,
  InfoFilled,
  Bell,
  CircleCheck,
  CircleClose,
  Edit,
  VideoCamera,
  Microphone,
  Star,
  Delete,
  Plus,
  RefreshRight,
  Close,
  Calendar,
  View,
  Location,
  DataAnalysis
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'
import SchoolStreamManage from '@/views/web/SchoolStreamManage.vue'

// 导入JSON数据
import schoolProfileData from '@/data/middleschool-data/schoolProfileData.json'

// 当前激活的菜单
const activeMenu = ref('profile')

// 编辑状态
const isEditing = ref(false)

// 备份中学信息，用于取消编辑时恢复
const schoolInfoBackup = ref({})

// 用户存储
const userStore = useMockUserStore()

// 中学信息 - 从JSON文件导入初始数据
const schoolInfo = reactive({ ...schoolProfileData.schoolInfo })

// 消息数据 - 从用户存储获取
const messages = computed(() => userStore.messages)

// 消息相关状态变量
const selectedMessages = ref([])
const replyDialogVisible = ref(false)
const currentReplyMessage = ref(null)
const replyContent = ref('')

// 消息过滤状态
const messageFilter = ref('all') // 'all', 'unread', 'important'

// 计算属性
const unreadCount = computed(() => userStore.unreadMessageCount)

// 重要消息统计
const importantCount = computed(() => {
  return messages.value.filter(msg => msg.important).length
})

// 过滤后的消息列表
const filteredMessages = computed(() => {
  switch (messageFilter.value) {
    case 'unread':
      return messages.value.filter(msg => !msg.read)
    case 'important':
      return messages.value.filter(msg => msg.important)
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

// 批量操作按钮文本动态计算
const getBatchImportantText = computed(() => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  
  if (selectedImportantCount === 0) {
    return '标记为重要'
  } else if (selectedImportantCount === selectedMessages.value.length) {
    return '取消重要标记'
  } else {
    return '切换重要标记'
  }
})



// 消息处理方法

// 单个消息操作方法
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
  selectedMessages.value.forEach(messageId => {
    userStore.markMessageAsRead(messageId)
  })
  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为已读`)
  clearSelection()
}

const batchMarkAsUnread = () => {
  selectedMessages.value.forEach(messageId => {
    userStore.markMessageAsUnread(messageId)
  })
  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为未读`)
  clearSelection()
}

const batchToggleImportant = () => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  
  const shouldMarkImportant = selectedImportantCount === 0
  
  selectedMessages.value.forEach(messageId => {
    const message = messages.value.find(msg => msg.id === messageId)
    if (message) {
      userStore.toggleMessageImportant(messageId)
    }
  })
  
  ElMessage.success(`已${shouldMarkImportant ? '标记' : '取消'} ${selectedMessages.value.length} 条消息为重要`)
  clearSelection()
}

const batchDeleteMessages = () => {
  ElMessageBox.confirm(`确定要删除选中的 ${selectedMessages.value.length} 条消息吗？`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    selectedMessages.value.forEach(messageId => {
      userStore.deleteMessage(messageId)
    })
    ElMessage.success(`已删除 ${selectedMessages.value.length} 条消息`)
    clearSelection()
  })
}

// 重要标记切换方法
const toggleImportant = (messageId) => {
  userStore.toggleMessageImportant(messageId)
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    ElMessage.success(`消息已${message.important ? '标记' : '取消'}为重要`)
  }
}

// 宣讲相关操作方法
const approveMessage = (messageId) => {
  userStore.markMessageAsRead(messageId)
  ElMessage.success('申请已通过')
}

const rejectMessage = (messageId) => {
  userStore.markMessageAsRead(messageId)
  ElMessage.success('申请已拒绝')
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
  
  // 模拟回复发送
  ElMessage.success('回复发送成功')
  replyDialogVisible.value = false
  replyContent.value = ''
  currentReplyMessage.value = null
}

const cancelReply = () => {
  replyDialogVisible.value = false
  replyContent.value = ''
  currentReplyMessage.value = null
}

// 开始编辑
const startEditing = () => {
  // 备份当前中学信息
  schoolInfoBackup.value = JSON.parse(JSON.stringify(schoolInfo))
  isEditing.value = true
}

// 取消编辑
const cancelEditing = () => {
  // 恢复备份的中学信息
  Object.assign(schoolInfo, schoolInfoBackup.value)
  isEditing.value = false
  ElMessage.info('已取消编辑')
}

const saveProfile = () => {
  localStorage.setItem('schoolInfo', JSON.stringify(schoolInfo))
  isEditing.value = false
  ElMessage.success('中学资料保存成功')
}

const resetForm = () => {
  // 重置为备份数据
  if (Object.keys(schoolInfoBackup.value).length > 0) {
    Object.assign(schoolInfo, schoolInfoBackup.value)
    ElMessage.info('已重置表单')
  }
}

// 导航到直播管理页面
const navigateToStreamManage = () => {
  activeMenu.value = 'stream-manage'
  // 这里可以添加路由跳转逻辑，如果需要跳转到独立页面
  // router.push('/school-stream-manage')
}

// 直播管理相关状态
const mockUserStore = useMockUserStore()
const selectedStatus = ref('all')
const streamStatusOptions = [
  { label: '即将开始', value: 'upcoming' },
  { label: '直播中', value: 'live' },
  { label: '已完成', value: 'completed' }
]

// 模拟直播数据
const mockStreams = ref([
  {
    id: 1,
    title: '2024年春季招生宣讲会',
    status: 'upcoming',
    startTime: '2024-03-15 14:00',
    speaker: '张校长',
    duration: 120,
    platform: '腾讯会议',
    description: '详细介绍我校2024年春季招生政策、专业设置和校园环境',
    thumbnail: '/stream1.jpg',
    viewCount: 0
  },
  {
    id: 2,
    title: '校园开放日直播',
    status: 'live',
    startTime: '2024-03-10 09:00',
    speaker: '李老师',
    duration: 180,
    platform: '抖音直播',
    description: '实时展示校园环境、教学设施和学生活动',
    thumbnail: '/stream2.jpg',
    viewCount: 156
  },
  {
    id: 3,
    title: '2023年秋季招生总结',
    status: 'completed',
    startTime: '2023-12-20 10:00',
    speaker: '王主任',
    duration: 90,
    platform: 'B站直播',
    description: '回顾2023年秋季招生情况，分享成功经验',
    thumbnail: '/stream3.jpg',
    viewCount: 234
  }
])

// 计算属性
const filteredStreams = computed(() => {
  if (selectedStatus.value === 'all') {
    return mockStreams.value
  }
  return mockStreams.value.filter(stream => stream.status === selectedStatus.value)
})

const stats = computed(() => {
  const upcoming = mockStreams.value.filter(s => s.status === 'upcoming').length
  const live = mockStreams.value.filter(s => s.status === 'live').length
  const completed = mockStreams.value.filter(s => s.status === 'completed').length
  const total = mockStreams.value.length
  
  return { upcoming, live, completed, total }
})

const hasActiveFilters = computed(() => {
  return selectedStatus.value !== 'all'
})

const activeFilters = computed(() => {
  const filters = []
  if (selectedStatus.value !== 'all') {
    const statusOption = streamStatusOptions.find(opt => opt.value === selectedStatus.value)
    if (statusOption) {
      filters.push({
        type: 'status',
        value: selectedStatus.value,
        text: `状态: ${statusOption.label}`
      })
    }
  }
  return filters
})

// 直播管理方法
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

const getStreamStatusText = (status) => {
  const statusMap = {
    upcoming: '即将开始',
    live: '直播中',
    completed: '已完成'
  }
  return statusMap[status] || status
}

const createStream = () => {
  ElMessage.info('创建宣讲会功能正在开发中...')
}

const refreshStreams = () => {
  ElMessage.success('直播列表已刷新')
}

const approveStream = (streamId) => {
  ElMessage.success(`已通过直播ID: ${streamId}`)
}

const rejectStream = (streamId) => {
  ElMessage.warning(`已拒绝直播ID: ${streamId}`)
}

// 创建新直播
const createNewStream = () => {
  ElMessage.info('创建新直播功能正在开发中...')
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

/* 区域头部 */
.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.section-header .section-title {
  margin-bottom: 0;
  padding-bottom: 0;
  border-bottom: none;
}

.edit-btn {
  display: flex;
  align-items: center;
  gap: 6px;
}

/* 查看模式样式 */
.info-display {
  max-width: 900px;
}

.school-overview {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.school-header {
  background: #f8f9fa;
  color: #333333;
  padding: 32px;
  text-align: center;
  border-bottom: 1px solid #e5e5e5;
}

.school-name {
  font-size: 28px;
  font-weight: 700;
  margin: 0 0 16px 0;
  color: #333333;
}

.school-meta {
  display: flex;
  justify-content: center;
  gap: 32px;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.meta-label {
  font-size: 12px;
  opacity: 0.9;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.meta-value {
  font-size: 16px;
  font-weight: 600;
}

.school-details {
  padding: 32px;
}

.detail-section {
  margin-bottom: 32px;
}

.detail-section:last-child {
  margin-bottom: 0;
}

.detail-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 20px 0;
  padding-bottom: 12px;
  border-bottom: 2px solid #f0f0f0;
}

.detail-title .el-icon {
  color: #FF7800;
  font-size: 20px;
}

.detail-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.detail-item {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.detail-label {
  font-size: 14px;
  font-weight: 600;
  color: #666;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.detail-value {
  font-size: 16px;
  color: #333;
  line-height: 1.5;
}

.detail-text {
  font-size: 16px;
  color: #333;
  line-height: 1.6;
  padding: 20px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
}

.description-text {
  font-style: italic;
}

.graduates-text {
  background-color: #f0f7ff;
  border-left-color: #1890ff;
  font-style: italic;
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

/* 批量操作按钮区域 */
.batch-actions {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 16px;
  background-color: #f0f7ff;
  border: 1px solid #1890ff;
  border-radius: 8px;
}

.batch-actions .selected-count {
  font-size: 14px;
  color: #1890ff;
  font-weight: 500;
}

.single-actions {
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

.stat-value.important {
  color: #FF7800;
}

/* 消息统计项激活状态 */
.stat-item {
  cursor: pointer;
  padding: 12px 16px;
  border-radius: 8px;
  transition: all 0.3s ease;
}

.stat-item:hover {
  background-color: #e6f7ff;
}

.stat-item.active {
  background-color: #1890ff;
  color: white;
}

.stat-item.active .stat-label {
  color: white;
}

.stat-item.active .stat-value {
  color: white;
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
  position: relative;
  width: 100%;
  box-sizing: border-box;
}

.message-item:hover {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
  transform: translateY(-1px);
}

/* 消息选择框 */
.message-checkbox {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  flex-shrink: 0;
}

/* 消息项状态样式 */
.message-item.selected {
  background-color: #f0f7ff;
  border-color: #1890ff;
}

.message-item.important {
  border-left-color: #FF7800;
}

.message-item.selected.important {
  background-color: #fff7e6;
  border-color: #FF7800;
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
  cursor: pointer;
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

/* 消息标题区域 */
.message-title-wrapper {
  display: flex;
  align-items: center;
  gap: 8px;
  flex: 1;
  min-width: 0;
}

/* 重要标记图标 */
.important-icon {
  color: #FF7800;
  cursor: pointer;
  transition: all 0.3s ease;
}

.important-icon:hover {
  transform: scale(1.2);
}

.not-important-icon {
  color: #ccc;
  cursor: pointer;
  transition: all 0.3s ease;
}

.not-important-icon:hover {
  color: #FF7800;
  transform: scale(1.2);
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

/* 消息操作 */
.message-actions {
  display: flex;
  flex-direction: row;
  gap: 8px;
  flex-shrink: 0;
  align-items: center;
  opacity: 0;
  transition: all 0.3s ease;
}

.message-item:hover .message-actions {
  opacity: 1;
}

.action-buttons {
  display: flex;
  flex-direction: row;
  gap: 8px;
  align-items: center;
}

/* 回复按钮和删除按钮水平排列 */
.reply-action,
.delete-action {
  margin-top: 0;
}

.reply-btn {
  background-color: #1890ff;
  border-color: #1890ff;
  color: white;
}

.reply-btn:hover {
  background-color: #40a9ff;
  border-color: #40a9ff;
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

/* 回复对话框样式 */
.reply-dialog {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.original-message h4 {
  margin: 0 0 8px 0;
  font-size: 14px;
  color: #666;
}

.original-message p {
  margin: 0;
  padding: 12px;
  background-color: #f5f5f5;
  border-radius: 4px;
  font-size: 14px;
  line-height: 1.5;
}

.reply-input {
  margin-top: 8px;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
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

  .section-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .school-header {
    padding: 24px 20px;
  }

  .school-name {
    font-size: 24px;
  }

  .school-meta {
    gap: 20px;
  }

  .school-details {
    padding: 24px 20px;
  }

  .detail-section {
    margin-bottom: 24px;
  }

  .detail-content {
    gap: 12px;
  }

  .detail-text {
    padding: 16px;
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