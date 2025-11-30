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
              <span>高校用户资料</span>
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
                :class="{ active: activeMenu === 'reservations' }"
                @click="activeMenu = 'reservations'"
            >
              <el-icon><VideoCamera /></el-icon>
              <span>直播预约</span>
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
            <!-- 个人资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <div class="section-header">
                <h2 class="section-title">个人资料</h2>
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
                <div class="profile-overview">
                  <div class="avatar-section">
                    <div class="avatar-container">
                      <img :src="userInfo.avatar" alt="头像" class="avatar" />
                      <div class="avatar-status"></div>
                    </div>
                  </div>

                  <div class="basic-info">
                    <div class="info-item">
                      <div class="info-label">用户名</div>
                      <div class="info-value">{{ userInfo.name || '未设置' }}</div>
                    </div>

                    <div class="info-item">
                      <div class="info-label">邮箱</div>
                      <div class="info-value">{{ userInfo.email || '未设置' }}</div>
                    </div>

                    <div class="info-item">
                      <div class="info-label">手机号码</div>
                      <div class="info-value">{{ userInfo.phone || '未设置' }}</div>
                    </div>

                    <div class="info-item">
                      <div class="info-label">身份</div>
                      <div class="info-value">
                        <el-tag
                            :type="getIdentityTagType(userInfo.identity)"
                            size="small"
                        >
                          {{ getIdentityLabel(userInfo.identity) }}
                        </el-tag>
                      </div>
                    </div>

                    <div class="info-item full-width">
                      <div class="info-label">个人简介</div>
                      <div class="info-value bio-text">{{ userInfo.bio || '这个人很懒，什么都没有留下...' }}</div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 编辑模式 -->
              <div v-if="isEditing" class="info-card">
                <div class="info-form">
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">用户名</label>
                      <el-input
                          v-model="userInfo.name"
                          placeholder="请输入用户名"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">邮箱</label>
                      <el-input
                          v-model="userInfo.email"
                          placeholder="请输入邮箱"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">手机号码</label>
                      <el-input
                          v-model="userInfo.phone"
                          placeholder="请输入手机号码"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">身份</label>
                      <el-select
                          v-model="userInfo.identity"
                          placeholder="请选择身份"
                          style="width: 100%"
                      >
                        <el-option
                            v-for="item in identityOptions"
                            :key="item.value"
                            :label="item.label"
                            :value="item.value"
                        />
                      </el-select>
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">个人简介</label>
                      <el-input
                          v-model="userInfo.bio"
                          type="textarea"
                          :rows="4"
                          placeholder="请输入个人简介"
                          maxlength="200"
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

              <!-- 批量操作按钮区域 -->
              <div v-if="isSelecting" class="batch-actions">
                <div class="batch-info">
                  <span class="selected-count">已选择 {{ selectedMessages.length }} 条消息</span>
                </div>
                <div class="batch-buttons">
                  <el-button
                      type="primary"
                      text
                      @click="batchMarkAsRead"
                      :disabled="selectedMessages.length === 0"
                  >
                    标记已读
                  </el-button>
                  <el-button
                      type="primary"
                      text
                      @click="batchMarkAsUnread"
                      :disabled="selectedMessages.length === 0"
                  >
                    标记未读
                  </el-button>
                  <el-button
                      type="primary"
                      text
                      @click="batchToggleImportant"
                      :disabled="selectedMessages.length === 0"
                  >
                    {{ getBatchImportantText }}
                  </el-button>
                  <el-button
                      type="danger"
                      text
                      @click="batchDelete"
                      :disabled="selectedMessages.length === 0"
                  >
                    批量删除
                  </el-button>
                  <el-button text @click="clearSelection">取消选择</el-button>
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
                      unread: !message.read, 
                      important: message.important,
                      selected: selectedMessages.includes(message.id),
                      [message.type]: true 
                    }"
                >
                  <!-- 选择框 -->
                  <div class="message-checkbox">
                    <el-checkbox
                        v-model="selectedMessages"
                        :label="message.id"
                        @change="toggleMessageSelect"
                    />
                  </div>
                  
                  <div class="message-icon">
                    <el-icon v-if="message.type === 'system'"><InfoFilled /></el-icon>
                    <el-icon v-else-if="message.type === 'reservation'"><VideoCamera /></el-icon>
                    <el-icon v-else-if="message.type === 'contact'"><ChatDotRound /></el-icon>
                    <el-icon v-else-if="message.type === 'lecture'"><Microphone /></el-icon>
                    <el-icon v-else><Bell /></el-icon>
                  </div>
                  
                  <div class="message-content" @click="markAsRead(message.id)">
                    <div class="message-header">
                      <div class="message-title-wrapper">
                        <!-- 重要标记图标 -->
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
                  
                  <div class="message-actions">
                    <div class="action-buttons">
                      <el-button
                          v-if="!message.read"
                          type="primary"
                          text
                          size="small"
                          @click="markAsRead(message.id)"
                      >
                        标记已读
                      </el-button>
                      <el-button
                          v-else
                          type="primary"
                          text
                          size="small"
                          @click="markAsUnread(message.id)"
                      >
                        标记未读
                      </el-button>
                      
                      <!-- 宣讲相关操作 -->
                      <el-button
                          v-if="message.type === 'lecture' && message.status === 'pending'"
                          type="success"
                          size="small"
                          @click="approveMessage(message.id)"
                      >
                        通过
                      </el-button>
                      <el-button
                          v-if="message.type === 'lecture' && message.status === 'pending'"
                          type="danger"
                          size="small"
                          @click="rejectMessage(message.id)"
                      >
                        拒绝
                      </el-button>
                      
                      <el-button
                          type="danger"
                          text
                          size="small"
                          @click="deleteMessage(message.id)"
                      >
                        删除
                      </el-button>
                    </div>
                    
                    <!-- 回复按钮 -->
                    <div class="reply-action">
                      <el-button
                          v-if="message.type === 'contact'"
                          class="reply-btn"
                          size="small"
                          @click="openReplyDialog(message)"
                      >
                        回复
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
                  class="reply-dialog"
              >
                <div class="original-message">
                  <h4>原消息内容：</h4>
                  <p>{{ currentReplyMessage?.content }}</p>
                </div>
                <div class="reply-input">
                  <el-input
                      v-model="replyContent"
                      type="textarea"
                      :rows="4"
                      placeholder="请输入回复内容"
                      maxlength="500"
                      show-word-limit
                  />
                </div>
                <template #footer>
                  <div class="dialog-footer">
                    <el-button @click="cancelReply">取消</el-button>
                    <el-button type="primary" @click="submitReply">发送回复</el-button>
                  </div>
                </template>
              </el-dialog>
            </div>

            <!-- 直播预约 -->
            <div v-if="activeMenu === 'reservations'" class="reservations-section">
              <h2 class="section-title">直播预约</h2>
              <div class="reservations-list">
                <div v-if="reservations.length === 0" class="empty-state">
                  <el-icon><VideoCamera /></el-icon>
                  <p>暂无直播预约</p>
                </div>
                <div
                    v-else
                    v-for="reservation in reservations"
                    :key="reservation.id"
                    class="reservation-card"
                >
                  <div class="reservation-info">
                    <h3 class="reservation-title">{{ reservation.title }}</h3>
                    <p class="reservation-time">
                      <el-icon><Clock /></el-icon>
                      {{ reservation.time }}
                    </p>
                    <p class="reservation-university">
                      <el-icon><School /></el-icon>
                      {{ reservation.university }}
                    </p>
                  </div>
                  <div class="reservation-actions">
                    <el-button type="primary" @click="enterLive(reservation.id)">进入直播</el-button>
                    <el-button @click="cancelReservation(reservation.id)">取消预约</el-button>
                  </div>
                </div>
              </div>
            </div>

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
                    <p class="lecture-status" :class="lecture.status">
                      {{ getStatusText(lecture.status) }}
                    </p>
                  </div>
                  <div class="lecture-actions">
                    <el-button
                        v-if="lecture.status === 'upcoming'"
                        type="primary"
                        @click="editLecture(lecture.id)"
                    >
                      编辑
                    </el-button>
                    <el-button
                        v-if="lecture.status === 'upcoming'"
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
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed, watch } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  User,
  ChatDotRound,
  VideoCamera,
  Microphone,
  Clock,
  School,
  InfoFilled,
  Bell,
  Edit,
  Star,
  Delete
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 用户存储
const userStore = useMockUserStore()

// 当前激活的菜单
const activeMenu = ref('profile')

// 编辑状态
const isEditing = ref(false)

// 备份用户信息，用于取消编辑时恢复
const userInfoBackup = ref({})

// 用户信息
const userInfo = reactive({
  name: '用户昵称',
  email: 'user@example.com',
  phone: '138****8888',
  identity: 'individual',
  bio: '这个人很懒，什么都没有留下...',
  avatar: 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png'
})

// 身份选项
const identityOptions = [
  { value: 'university', label: '大学团体' },
  { value: 'school', label: '中学团体' },
  { value: 'individual', label: '个人' }
]

// 预约数据
const reservations = ref([])

// 宣讲数据
const lectures = ref([])

// 消息数据从用户存储中获取
const messages = computed(() => {
  return userStore.messages || []
})

// 计算未读消息数量
const unreadCount = computed(() => {
  return userStore.unreadMessageCount || 0
})

// 批量操作相关状态
const selectedMessages = ref([])
const isSelecting = computed(() => selectedMessages.value.length > 0)
const replyDialogVisible = ref(false)
const currentReplyMessage = ref(null)
const replyContent = ref('')

// 消息过滤状态
const messageFilter = ref('all') // 'all', 'unread', 'important'

// 计算重要消息数量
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

// 批量操作按钮文本
const getBatchImportantText = computed(() => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  return selectedImportantCount > 0 ? '取消重要标记' : '标记为重要'
})

// 标记单条消息为已读
const markAsRead = (messageId) => {
  userStore.markMessageAsRead(messageId)
  ElMessage.success('消息已标记为已读')
}

// 标记所有消息为已读
const markAllAsRead = () => {
  userStore.markAllMessagesAsRead()
  ElMessage.success('所有消息已标记为已读')
}

// 删除单条消息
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

// 清空所有消息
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

// 标记单条消息为未读
const markAsUnread = (messageId) => {
  userStore.markMessageAsUnread(messageId)
  ElMessage.success('消息已标记为未读')
}

// 标记所有消息为未读
const markAllAsUnread = () => {
  userStore.markAllMessagesAsUnread()
  ElMessage.success('所有消息已标记为未读')
}

// 切换消息选择状态
const toggleMessageSelect = () => {
  // 当有选中消息时，自动进入选择模式
}

// 清除选择
const clearSelection = () => {
  selectedMessages.value = []
}

// 批量标记已读
const batchMarkAsRead = () => {
  selectedMessages.value.forEach(id => {
    userStore.markMessageAsRead(id)
  })
  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为已读`)
  clearSelection()
}

// 批量标记未读
const batchMarkAsUnread = () => {
  selectedMessages.value.forEach(id => {
    userStore.markMessageAsUnread(id)
  })
  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为未读`)
  clearSelection()
}

// 批量切换重要标记
const batchToggleImportant = () => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  
  const shouldMarkImportant = selectedImportantCount === 0
  
  selectedMessages.value.forEach(id => {
    userStore.toggleMessageImportant(id)
  })
  
  ElMessage.success(`已${shouldMarkImportant ? '标记' : '取消'} ${selectedMessages.value.length} 条消息为重要`)
  clearSelection()
}

// 批量删除
const batchDelete = () => {
  ElMessageBox.confirm(`确定要删除选中的 ${selectedMessages.value.length} 条消息吗？`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    selectedMessages.value.forEach(id => {
      userStore.deleteMessage(id)
    })
    ElMessage.success(`已删除 ${selectedMessages.value.length} 条消息`)
    clearSelection()
  })
}

// 切换重要标记
const toggleImportant = (messageId) => {
  userStore.toggleMessageImportant(messageId)
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    ElMessage.success(`已${message.important ? '取消' : '标记'}重要标记`)
  }
}

// 通过宣讲
const approveMessage = (messageId) => {
  userStore.approveLecture(messageId)
  ElMessage.success('宣讲已通过')
}

// 拒绝宣讲
const rejectMessage = (messageId) => {
  userStore.rejectLecture(messageId)
  ElMessage.success('宣讲已拒绝')
}

// 打开回复对话框
const openReplyDialog = (message) => {
  currentReplyMessage.value = message
  replyContent.value = ''
  replyDialogVisible.value = true
}

// 提交回复
const submitReply = async () => {
  if (!replyContent.value.trim()) {
    ElMessage.warning('请输入回复内容')
    return
  }
  
  try {
    // 模拟API调用发送回复
    // 在实际项目中，这里应该调用真实的API接口
    // await api.sendReply({
    //   messageId: currentReplyMessage.value.id,
    //   content: replyContent.value.trim()
    // })
    
    // 模拟发送回复到用户存储
    if (currentReplyMessage.value) {
      userStore.replyToMessage(currentReplyMessage.value.id, replyContent.value.trim())
    }
    
    ElMessage.success('回复已发送')
    replyDialogVisible.value = false
    replyContent.value = ''
    currentReplyMessage.value = null
  } catch (error) {
    console.error('发送回复失败:', error)
    ElMessage.error('回复发送失败，请稍后重试')
  }
}

// 取消回复
const cancelReply = () => {
  replyDialogVisible.value = false
  replyContent.value = ''
}

// 开始编辑
const startEditing = () => {
  // 备份当前用户信息
  userInfoBackup.value = JSON.parse(JSON.stringify(userInfo))
  isEditing.value = true
}

// 取消编辑
const cancelEditing = () => {
  // 恢复备份的用户信息
  Object.assign(userInfo, userInfoBackup.value)
  isEditing.value = false
  ElMessage.info('已取消编辑')
}

// 保存个人资料
const saveProfile = () => {
  // 保存到本地存储
  localStorage.setItem('userInfo', JSON.stringify(userInfo))
  isEditing.value = false
  ElMessage.success('个人资料保存成功')
}

// 重置表单
const resetForm = () => {
  // 重置为备份数据
  if (Object.keys(userInfoBackup.value).length > 0) {
    Object.assign(userInfo, userInfoBackup.value)
    ElMessage.info('已重置表单')
  }
}

// 获取身份标签
const getIdentityLabel = (identity) => {
  const option = identityOptions.find(item => item.value === identity)
  return option ? option.label : '未知身份'
}

// 获取身份标签类型
const getIdentityTagType = (identity) => {
  const typeMap = {
    'university': 'primary',
    'school': 'success',
    'individual': 'info'
  }
  return typeMap[identity] || 'info'
}

// 进入直播
const enterLive = (id) => {
  ElMessage.info(`进入直播 ${id}`)
}

// 取消预约
const cancelReservation = (id) => {
  ElMessageBox.confirm('确定要取消预约吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    reservations.value = reservations.value.filter(item => item.id !== id)
    ElMessage.success('取消预约成功')
  })
}

// 编辑宣讲
const editLecture = (id) => {
  ElMessage.info(`编辑宣讲 ${id}`)
}

// 取消宣讲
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

// 查看回放
const viewRecord = (id) => {
  ElMessage.info(`查看回放 ${id}`)
}

// 获取状态文本
const getStatusText = (status) => {
  const statusMap = {
    'upcoming': '即将开始',
    'ongoing': '进行中',
    'completed': '已结束'
  }
  return statusMap[status] || '未知状态'
}

// 模拟数据加载
onMounted(() => {
  // 从本地存储加载用户信息
  const savedUserInfo = localStorage.getItem('userInfo')
  if (savedUserInfo) {
    Object.assign(userInfo, JSON.parse(savedUserInfo))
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
  max-width: 800px;
}

.profile-overview {
  display: flex;
  gap: 40px;
  align-items: flex-start;
}

.avatar-section {
  flex-shrink: 0;
}

.avatar-container {
  position: relative;
  width: 120px;
  height: 120px;
}

.avatar {
  width: 100%;
  height: 100%;
  border-radius: 50%;
  object-fit: cover;
  border: 4px solid #fff;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.avatar-status {
  position: absolute;
  bottom: 8px;
  right: 8px;
  width: 20px;
  height: 20px;
  background-color: #67C23A;
  border-radius: 50%;
  border: 3px solid #fff;
}

.basic-info {
  flex: 1;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 24px;
  align-items: start;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.info-item.full-width {
  grid-column: 1 / -1;
}

.info-label {
  font-size: 14px;
  font-weight: 600;
  color: #666;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.info-value {
  font-size: 16px;
  color: #333;
  line-height: 1.5;
}

.bio-text {
  line-height: 1.6;
  padding: 12px 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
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

.messages-actions :deep(.el-button--primary) {
  color: #333333 !important;
}

.messages-actions :deep(.el-button--primary:hover) {
  color: #000000 !important;
}

.messages-actions :deep(.el-button--primary.is-disabled) {
  color: #C0C4CC !important;
}

/* 批量操作按钮区域 */
.batch-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px;
  background-color: #f0f7ff;
  border: 1px solid #1890ff;
  border-radius: 8px;
  margin-bottom: 24px;
}

.batch-info {
  display: flex;
  align-items: center;
}

.selected-count {
  font-size: 14px;
  color: #1890ff;
  font-weight: 500;
}

.batch-buttons {
  display: flex;
  gap: 12px;
}

/* 批量按钮样式 */
.batch-buttons .el-button {
  font-size: 14px;
  padding: 8px 16px;
}

.batch-buttons .el-button--primary {
  background-color: #1890ff;
  border-color: #1890ff;
}

.batch-buttons .el-button--primary:hover {
  background-color: #40a9ff;
  border-color: #40a9ff;
}

.batch-buttons .el-button--warning {
  background-color: #FF7800;
  border-color: #FF7800;
}

.batch-buttons .el-button--warning:hover {
  background-color: #ff9c33;
  border-color: #ff9c33;
}

.batch-buttons .el-button--danger {
  background-color: #ff4d4f;
  border-color: #ff4d4f;
}

.batch-buttons .el-button--danger:hover {
  background-color: #ff7875;
  border-color: #ff7875;
}

/* 修改标记按钮的字体颜色为白色，确保在所有状态下都可见 */
.message-actions :deep(.el-button--primary) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--primary:hover) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--primary.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
}

/* 确保批量操作按钮中的主要按钮也有正确的字体颜色 */
.batch-buttons :deep(.el-button--primary) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--primary:hover) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--primary.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
}

/* 确保批量操作按钮中的危险按钮也有正确的字体颜色 */
.batch-buttons :deep(.el-button--danger) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--danger:hover) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--danger.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
}

/* 确保消息操作区域中的危险按钮也有正确的字体颜色 */
.message-actions :deep(.el-button--danger) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--danger:hover) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--danger.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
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
}

.message-item {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  padding: 20px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  border: 1px solid #e5e7eb;
  border-left: 4px solid #e5e7eb;
  transition: all 0.3s ease;
  position: relative;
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
  border-color: #FF7800;
}

.message-item.selected.important {
  background-color: #fff7e6;
  border-color: #FF7800;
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
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

/* 消息标题区域 */
.message-title-wrapper {
  display: flex;
  align-items: center;
  gap: 8px;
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
  opacity: 0;
  transition: all 0.3s ease;
}

.message-item:hover .message-actions {
  opacity: 1;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

/* 回复按钮样式 */
.reply-action {
  margin-top: 4px;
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

/* 删除按钮样式 */
.delete-action {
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

/* 预约卡片 */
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

.reservation-title,
.lecture-title {
  font-size: 18px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 8px 0;
}

.reservation-time,
.reservation-university,
.lecture-time {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #666666;
  margin: 4px 0;
}

.reservation-time .el-icon,
.reservation-university .el-icon,
.lecture-time .el-icon {
  font-size: 14px;
}

.lecture-status {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.lecture-status.upcoming {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.lecture-status.ongoing {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67C23A;
}

.lecture-status.completed {
  background-color: rgba(144, 147, 153, 0.1);
  color: #909399;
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

  .profile-overview {
    flex-direction: column;
    gap: 24px;
  }

  .avatar-container {
    width: 100px;
    height: 100px;
    margin: 0 auto;
  }

  .basic-info {
    grid-template-columns: 1fr;
    gap: 20px;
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

  .reservation-card,
  .lecture-card {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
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