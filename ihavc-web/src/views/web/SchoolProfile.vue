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
              <span>广外中学</span>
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
              <span>在线咨询管理</span>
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
                <h2 class="section-title">中学资料管理</h2>
              </div>

              <div class="school-overview">
                <div class="school-header">
                  <div class="school-info-basic">
                    <!-- 校徽显示区域 -->
                    <div class="badge-preview-container">
                      <div class="badge-preview" @mouseenter="showMoreButton = true" @mouseleave="showMoreButton = false">
                        <div class="preview-circle">
                          <div v-if="schoolInfo.logo" class="logo-preview">
                            <img :src="schoolInfo.logo" alt="校徽" class="logo-image" />
                          </div>
                          <div v-else class="logo-placeholder">
                            <el-icon><School /></el-icon>
                            <span class="placeholder-text">暂无校徽</span>
                          </div>
                        </div>
                        <!-- 更多按钮（悬停显示） -->
                        <div v-if="showMoreButton" class="more-button-overlay">
                          <el-button 
                            type="primary" 
                            class="more-button"
                            @click="openUploadDialog"
                          >
                            <el-icon><More /></el-icon>
                            更多
                          </el-button>
                        </div>
                      </div>
                    </div>
                    <div class="school-info-text">
                      <h3 class="school-name">{{ schoolInfo.name || '未设置学校名称' }}</h3>
                    </div>
                  </div>
                  <!-- 学校代码和地区信息 -->
                  <div class="school-meta-bottom">
                    <div class="meta-item" @click="startEditing('code')">
                      <span class="meta-label">学校代码</span>
                      <span class="meta-value" v-if="editingField !== 'code'">{{ schoolInfo.code || '未设置' }}</span>
                      <el-input
                          v-else
                          v-model="schoolInfo.code"
                          placeholder="请输入学校代码"
                          clearable
                          size="small"
                          @blur="saveField('code')"
                          @keyup.enter="saveField('code')"
                      />
                    </div>
                    <div class="meta-item" @click="startEditing('region')">
                      <span class="meta-label">所在地区</span>
                      <span class="meta-value" v-if="editingField !== 'region'">{{ schoolInfo.region || '未设置' }}</span>
                      <el-input
                          v-else
                          v-model="schoolInfo.region"
                          placeholder="请输入所在地区"
                          clearable
                          size="small"
                          @blur="saveField('region')"
                          @keyup.enter="saveField('region')"
                      />
                    </div>
                  </div>
                </div>

                <div class="school-details">
                  <div class="detail-section">
                    <div class="contact-header">
                      <h4 class="detail-title">
                        <el-icon><User /></el-icon>
                        联系信息
                      </h4>
                      <div class="contact-actions">
                        <el-button type="primary" @click="handleImport" class="import-btn">
                          <el-icon><Upload /></el-icon>
                          一键导入
                        </el-button>
                        <el-button 
                          :type="schoolInfo.verified ? 'success' : 'warning'" 
                          class="verify-btn"
                          @click="toggleVerification"
                        >
                          <el-icon>
                            <SuccessFilled v-if="schoolInfo.verified" />
                            <WarningFilled v-else />
                          </el-icon>
                          {{ schoolInfo.verified ? '已认证' : '未认证' }}
                        </el-button>
                      </div>
                    </div>
                    <div class="detail-content">
                      <div class="detail-grid">
                        <div class="detail-item" @click="startEditing('contactPerson')">
                          <div class="detail-label">联系人</div>
                          <div class="detail-value" v-if="editingField !== 'contactPerson'">{{ schoolInfo.contactPerson || '未设置' }}</div>
                          <el-input
                              v-else
                              v-model="schoolInfo.contactPerson"
                              placeholder="请输入联系人姓名"
                              clearable
                              size="small"
                              @blur="saveField('contactPerson')"
                              @keyup.enter="saveField('contactPerson')"
                          />
                        </div>
                        <div class="detail-item" @click="startEditing('phone')">
                          <div class="detail-label">联系电话</div>
                          <div class="detail-value" v-if="editingField !== 'phone'">{{ schoolInfo.phone || '未设置' }}</div>
                          <el-input
                              v-else
                              v-model="schoolInfo.phone"
                              placeholder="请输入联系电话"
                              clearable
                              size="small"
                              @blur="saveField('phone')"
                              @keyup.enter="saveField('phone')"
                          />
                        </div>
                        <div class="detail-item" @click="startEditing('email')">
                          <div class="detail-label">邮箱</div>
                          <div class="detail-value" v-if="editingField !== 'email'">{{ schoolInfo.email || '未设置' }}</div>
                          <el-input
                              v-else
                              v-model="schoolInfo.email"
                              placeholder="请输入邮箱"
                              clearable
                              size="small"
                              @blur="saveField('email')"
                              @keyup.enter="saveField('email')"
                          />
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="detail-section">
                    <h4 class="detail-title">
                      <el-icon><InfoFilled /></el-icon>
                      学校简介
                    </h4>
                    <div class="detail-content">
                      <div class="detail-item full-width" @click="startEditing('description')">
                        <div class="detail-text description-text" v-if="editingField !== 'description'">
                          {{ schoolInfo.description || '暂无学校简介...' }}
                        </div>
                        <el-input
                            v-else
                            v-model="schoolInfo.description"
                            type="textarea"
                            :rows="3"
                            placeholder="请输入学校简介"
                            clearable
                            @blur="saveField('description')"
                            @keyup.enter="saveField('description')"
                        />
                      </div>
                    </div>
                  </div>

                  <div class="detail-section">
                    <h4 class="detail-title">
                      <el-icon><ChatDotRound /></el-icon>
                      毕业生情况
                    </h4>
                    <div class="detail-content">
                      <div class="detail-item full-width" @click="startEditing('graduates')">
                        <div class="detail-text graduates-text" v-if="editingField !== 'graduates'">
                          {{ schoolInfo.graduates || '暂无毕业生情况信息...' }}
                        </div>
                        <el-input
                            v-else
                            v-model="schoolInfo.graduates"
                            type="textarea"
                            :rows="3"
                            placeholder="请输入毕业生情况"
                            clearable
                            @blur="saveField('graduates')"
                            @keyup.enter="saveField('graduates')"
                        />
                      </div>
                    </div>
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

    <!-- 校徽上传弹窗 -->
    <el-dialog
        v-model="showBadgeDialog"
        title="上传校徽"
        width="500px"
        :close-on-click-modal="false"
    >
      <div class="badge-upload-dialog">
        <!-- 图片预览区域 -->
        <div class="preview-section">
          <div class="preview-title">图片预览</div>
          <div class="preview-container">
            <div v-if="dialogPreviewUrl" class="preview-image">
              <img :src="dialogPreviewUrl" alt="校徽预览" />
              <div class="preview-info">
                <div class="file-name">{{ dialogTempFile?.name }}</div>
                <div class="file-size">{{ formatFileSize(dialogTempFile?.size) }}</div>
              </div>
            </div>
            <div v-else class="preview-placeholder">
              <el-icon><Picture /></el-icon>
              <span>请选择图片进行预览</span>
            </div>
          </div>
        </div>

        <!-- 上传操作区域 -->
        <div class="upload-section">
          <div class="upload-title">上传操作</div>
          <div class="upload-actions">
            <el-button type="primary" @click="$refs.dialogFileInput.click()">
              <el-icon><FolderOpened /></el-icon>
              选择图片
            </el-button>
            <input
                type="file"
                ref="dialogFileInput"
                @change="handleDialogFileSelect"
                accept=".jpg,.jpeg,.png,.gif"
                style="display: none"
            />
            <el-button 
              type="success" 
              @click="submitDialogUpload" 
              :disabled="!dialogTempFile"
            >
              <el-icon><Check /></el-icon>
              保存校徽
            </el-button>
            <el-button @click="handleDialogReset">
              <el-icon><Refresh /></el-icon>
              重新选择
            </el-button>
          </div>
          <div v-if="dialogTempFile" class="upload-tips">
            <el-icon><InfoFilled /></el-icon>
            <span>已选择: {{ dialogTempFile.name }} ({{ formatFileSize(dialogTempFile.size) }})</span>
          </div>
        </div>

        <!-- 上传要求 -->
        <div class="upload-requirements">
          <div class="requirements-title">上传要求</div>
          <ul class="requirements-list">
            <li>支持格式：JPG、JPEG、PNG、GIF</li>
            <li>文件大小：不超过 2MB</li>
            <li>建议尺寸：200×200 像素以上</li>
            <li>建议比例：1:1 正方形</li>
          </ul>
        </div>
      </div>

      <template #footer>
        <span class="dialog-footer">
          <el-button @click="showBadgeDialog = false">取消</el-button>
          <el-button 
            type="primary" 
            @click="submitDialogUpload" 
            :disabled="!dialogTempFile"
          >
            确认上传
          </el-button>
        </span>
      </template>
    </el-dialog>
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
  DataAnalysis,
  School,
  Upload,
  Picture,
  Check,
  Refresh,
  SuccessFilled,
  WarningFilled,
  More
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

// 校徽上传相关状态
const showBadgeDialog = ref(false)
const fileInput = ref(null)
const tempFile = ref(null)

// 更多按钮显示状态
const showMoreButton = ref(false)

// 当前编辑的字段
const editingField = ref('')

// 一键导入功能
const handleImport = () => {
  ElMessageBox.confirm('确定要导入默认中学资料吗？这将覆盖当前所有设置', '一键导入', {
    confirmButtonText: '确定导入',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    // 导入默认数据
    Object.assign(schoolInfo, schoolProfileData.schoolInfo)
    ElMessage.success('中学资料导入成功')
  }).catch(() => {
    ElMessage.info('已取消导入操作')
  })
}

// 全部保存功能
const handleSaveAll = () => {
  // 保存所有当前编辑的字段
  if (editingField.value) {
    saveField(editingField.value)
  }
  
  // 模拟保存到服务器
  ElMessage.success('所有资料已保存成功')
  
  // 保存到本地存储
  localStorage.setItem('schoolInfo', JSON.stringify(schoolInfo))
}

// 认证状态切换
const toggleVerification = () => {
  if (schoolInfo.verified) {
    ElMessageBox.confirm('确定要取消认证吗？取消认证后学校资料将不再显示认证状态', '取消认证', {
      confirmButtonText: '确定取消',
      cancelButtonText: '保持认证',
      type: 'warning'
    }).then(() => {
      schoolInfo.verified = false
      ElMessage.success('认证已取消')
    }).catch(() => {
      ElMessage.info('保持认证状态')
    })
  } else {
    ElMessageBox.confirm('确定要申请认证吗？认证通过后学校资料将显示认证状态', '申请认证', {
      confirmButtonText: '确定申请',
      cancelButtonText: '取消',
      type: 'info'
    }).then(() => {
      schoolInfo.verified = true
      ElMessage.success('认证申请已提交，请等待审核')
    }).catch(() => {
      ElMessage.info('已取消认证申请')
    })
  }
}

// 校徽上传相关函数

// 打开上传弹窗
const openUploadDialog = () => {
  showBadgeDialog.value = true
}

// 关闭上传弹窗
const closeUploadDialog = () => {
  showBadgeDialog.value = false
  tempFile.value = null
}

// 触发文件选择
const triggerUpload = () => {
  try {
    // 更安全的实现，避免直接访问$refs.input
    if (!fileInput.value) {
      ElMessage.warning('上传组件尚未初始化，请稍后再试')
      return
    }

    fileInput.value.click()
    console.log('已触发文件选择对话框')
  } catch (error) {
    console.error('触发文件上传失败:', error)
    ElMessage.error('文件选择功能暂不可用，请稍后重试')
  }
}

// 处理文件选择
const handleFileSelect = (event) => {
  const file = event.target.files[0]
  if (!file) return

  try {
    console.log('开始处理选择的文件:', file)

    // 文件格式验证
    const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif']
    if (!validTypes.includes(file.type)) {
      ElMessage.error('请选择 JPG、JPEG、PNG 或 GIF 格式的图片')
      return false
    }

    // 文件大小验证 (2MB)
    const maxSize = 2 * 1024 * 1024
    if (file.size > maxSize) {
      ElMessage.error('文件大小不能超过 2MB')
      return false
    }

    // 保存文件
    tempFile.value = file

    // 创建预览URL
    const blobUrl = URL.createObjectURL(file)
    schoolInfo.previewLogo = blobUrl
    schoolInfo.logo = blobUrl

    // 提供明确的用户反馈
    ElMessage.success('图片已选择并显示预览')
    console.log('预览URL生成:', blobUrl)
  } catch (error) {
    console.error('图片预览生成失败:', error)
    ElMessage.error('图片预览失败，请重试')
  }
}

// 处理弹窗重置
const handleDialogReset = () => {
  tempFile.value = null
  if (fileInput.value) {
    fileInput.value.value = ''
  }
}

// 提交弹窗上传
const submitUpload = async () => {
  if (!tempFile.value) {
    ElMessage.warning('请先选择图片')
    return
  }

  try {
    // 显示上传中状态
    ElMessage.info('正在保存校徽，请稍候...')

    console.log('开始保存校徽文件:', tempFile.value.name)

    // 直接使用预览URL作为logo URL（模拟环境下）
    schoolInfo.logo = schoolInfo.previewLogo

    // 保存到本地存储 - 这是关键，确保用户能看到变更
    localStorage.setItem('schoolInfo', JSON.stringify(schoolInfo))

    // 获取中学ID
    const schoolId = schoolInfo.id || 1

    // 尝试调用后端API（但无论成功失败都保持本地更新）
    try {
      if (schoolInfo.logo) {
        // 更新校徽
        console.log('尝试更新校徽到服务器...')
        // await updateBadge(schoolId, tempFile.value)
      } else {
        // 新增校徽
        console.log('尝试上传新校徽到服务器...')
        // await uploadBadge(tempFile.value, schoolId)
      }
    } catch (apiError) {
      console.log('服务器同步失败，使用本地模式:', apiError)
    }

    // 成功提示
    ElMessage.success('校徽已成功保存')

    // 清理预览URL避免内存泄漏
    if (schoolInfo.previewLogo) {
      URL.revokeObjectURL(schoolInfo.previewLogo)
      schoolInfo.previewLogo = null
      console.log('预览URL已清理')
    }

    // 确保上传按钮状态正确更新
    tempFile.value = null
    console.log('校徽保存完成，临时文件已清除')
  } catch (error) {
    console.error('校徽处理失败:', error)
    ElMessage.error('校徽保存失败，请稍后重试')
  } finally {
    // 确保临时文件总是被重置
    tempFile.value = null
    console.log('保存操作结束，临时文件已重置')
  }
}

// 删除校徽
const removeLogo = () => {
  ElMessageBox.confirm('确定要删除校徽吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    schoolInfo.logo = ''
    ElMessage.success('校徽删除成功')
  })
}

// 格式化文件大小
const formatFileSize = (bytes) => {
  if (bytes === 0) return '0 Bytes'
  const k = 1024
  const sizes = ['Bytes', 'KB', 'MB', 'GB']
  const i = Math.floor(Math.log(bytes) / Math.log(k))
  return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i]
}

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

// 编辑状态管理

// 开始编辑字段
const startEditing = (fieldName) => {
  editingField.value = fieldName
}

// 取消编辑
const cancelEditing = () => {
  editingField.value = ''
}

// 保存字段编辑
const saveField = (fieldName) => {
  // 这里可以添加字段验证逻辑
  editingField.value = ''
  localStorage.setItem('schoolInfo', JSON.stringify(schoolInfo))
  ElMessage.success('修改已保存')
}

const saveProfile = () => {
  localStorage.setItem('schoolInfo', JSON.stringify(schoolInfo))
  ElMessage.success('中学资料保存成功')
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

/* 操作按钮区域 */
.action-buttons {
  display: flex;
  gap: 12px;
  align-items: center;
}

.action-buttons .el-button {
  display: flex;
  align-items: center;
  gap: 6px;
  transition: all 0.3s ease;
}

.action-buttons .el-button:hover {
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
}

.action-buttons .auth-btn.el-button--success {
  background-color: #67C23A;
  border-color: #67C23A;
}

.action-buttons .auth-btn.el-button--success:hover {
  background-color: #5daf34;
  border-color: #5daf34;
}

.action-buttons .auth-btn.el-button--warning {
  background-color: #FF7800;
  border-color: #FF7800;
}

.action-buttons .auth-btn.el-button--warning:hover {
  background-color: #e66a00;
  border-color: #e66a00;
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
  padding: 8px 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.meta-item:hover {
  background-color: #f8f9fa;
  border-color: #e9ecef;
  transform: translateY(-1px);
}

.meta-item:active {
  background-color: #e9ecef;
  transform: translateY(0);
}

.meta-label {
  font-size: 12px;
  opacity: 0.9;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  transition: color 0.3s ease;
}

.meta-value {
  font-size: 16px;
  font-weight: 600;
  min-height: 24px;
  transition: color 0.3s ease;
}

.meta-item:hover .meta-value {
  color: #FF7800;
}

/* 学校代码和地区编辑输入框样式 */
.meta-item .el-input {
  width: 100%;
}

.meta-item .el-input:hover {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

.meta-item .el-input:focus-within {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.2);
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

/* 联系信息头部样式 */
.contact-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 12px;
  border-bottom: 2px solid #f0f0f0;
}

.contact-actions {
  display: flex;
  gap: 12px;
  align-items: center;
}

.detail-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 25px;
  font-weight: 600;
  color: #333;
  margin: 0;
  transition: all 0.3s ease;
}

.detail-title:hover {
  color: #FF7800;
  border-bottom-color: #FF7800;
}

.detail-title .el-icon {
  color: #FF7800;
  font-size: 20px;
  transition: transform 0.3s ease;
}

.detail-title:hover .el-icon {
  transform: scale(1.1);
}

.detail-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.detail-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 24px;
}

.detail-item {
  display: flex;
  flex-direction: column;
  gap: 6px;
  padding: 8px 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.detail-item:hover {
  background-color: #f8f9fa;
  border-color: #e9ecef;
  transform: translateY(-1px);
}

.detail-item:active {
  background-color: #e9ecef;
  transform: translateY(0);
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
  line-height: 3;
  min-height: 24px;
  transition: color 0.3s ease;
}

.detail-item:hover .detail-value {
  color: #FF7800;
}

/* 编辑输入框样式 */
.detail-edit {
  width: 100%;
  transition: all 0.3s ease;
}

.detail-edit .el-input {
  width: 50%;
  max-width: 500px;
}

.detail-edit .el-input:hover {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

.detail-edit .el-input:focus-within {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.2);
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

/* 校徽相关样式 */
.logo-container {
  display: flex;
  align-items: flex-start;
  gap: 24px;
  margin-bottom: 24px;
}

.logo-preview {
  width: 120px;
  height: 120px;
  border-radius: 8px;
  border: 2px dashed #DCDFE6;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  background-color: #F8F9FA;
  flex-shrink: 0;
}

.logo-preview img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.logo-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #909399;
}

.logo-placeholder .el-icon {
  font-size: 32px;
  color: #C0C4CC;
}

.logo-placeholder span {
  font-size: 14px;
}

.logo-actions {
  display: flex;
  flex-direction: column;
  gap: 12px;
  flex: 1;
}

.logo-actions-row {
  display: flex;
  gap: 12px;
}

.logo-info {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.school-info-text {
  flex: 1;
}

/* 查看模式校徽和学校信息布局 */
.school-info-basic {
  display: flex;
  align-items: flex-start;
  gap: 24px;
  text-align: left;
}

.badge-preview-container {
  flex-shrink: 0;
}

/* 圆形预览框样式 */
.preview-circle {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  border: 2px dashed #DCDFE6;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  background-color: #F8F9FA;
  margin: 0 0 16px;
}

.preview-circle img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.preview-circle .el-icon {
  font-size: 48px;
  color: #C0C4CC;
}

/* 更多按钮样式 */
.badge-preview {
  position: relative;
  display: inline-block;
}

.more-button-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 120px;
  height: 120px;
  display: flex;
  align-items: center;
  justify-content: center;
  background-color: rgba(0, 0, 0, 0.5);
  border-radius: 50%;
  opacity: 0;
  transition: opacity 0.3s ease;
  pointer-events: none;
}

.badge-preview:hover .more-button-overlay {
  opacity: 1;
  pointer-events: auto;
}

.more-button {
  background-color: #FF7800;
  border-color: #FF7800;
  color: white;
  border-radius: 20px;
  padding: 8px 16px;
  font-size: 12px;
  pointer-events: auto;
}

.more-button:hover {
  background-color: #e66a00;
  border-color: #e66a00;
}

/* 学校代码和地区信息底部样式 */
.school-meta-bottom {
  display: flex;
  justify-content: center;
  gap: 32px;
  flex-wrap: wrap;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #E5E5E5;
}

.school-meta-bottom .meta-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.school-meta-bottom .meta-label {
  font-size: 12px;
  opacity: 0.9;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  color: #666;
}

.school-meta-bottom .meta-value {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

/* 上传弹窗样式 */
.dialog-content {
  padding: 0 20px;
}

.preview-section {
  margin-bottom: 24px;
}

.preview-container {
  display: flex;
  justify-content: center;
}

.preview-area {
  text-align: center;
}

.image-preview {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
}

.preview-image {
  max-width: 100%;
  max-height: 200px;
  object-fit: contain;
  border-radius: 8px;
}

.file-info {
  text-align: center;
}

.file-name {
  font-weight: 600;
  color: #333;
  margin-bottom: 4px;
  word-break: break-all;
}

.file-size {
  font-size: 12px;
  color: #909399;
}

.preview-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  color: #909399;
}

.placeholder-text {
  font-size: 14px;
}

.upload-actions {
  display: flex;
  justify-content: center;
  gap: 12px;
  margin-bottom: 24px;
}

.upload-requirements {
  background-color: #F8F9FA;
  border-radius: 8px;
  padding: 16px;
  margin-bottom: 24px;
}

.upload-requirements h4 {
  margin: 0 0 8px 0;
  font-size: 14px;
  font-weight: 600;
  color: #333;
}

.upload-requirements ul {
  margin: 0;
  padding-left: 20px;
  color: #666;
  font-size: 13px;
  line-height: 1.5;
}

.upload-requirements li {
  margin-bottom: 4px;
}

/* 校徽上传区域样式 */
.badge-upload-section {
  margin-bottom: 30px;
  padding: 20px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.badge-actions {
  margin-top: 20px;
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.badge-actions .el-button {
  padding: 8px 16px;
}

.avatar-uploader .el-upload {
  border: 1px dashed #dcdfe6;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}

.avatar-uploader .el-upload:hover {
  border-color: #409eff;
}

.avatar {
  width: 120px;
  height: 120px;
  display: block;
  object-fit: contain;
  border-radius: 6px;
  border: 1px solid #dcdfe6;
}

.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 120px;
  height: 120px;
  border: 1px dashed #dcdfe6;
  border-radius: 50%;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  cursor: pointer;
  transition: all 0.3s ease;
  gap: 10px;
}

.avatar {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  object-fit: cover;
}

.avatar-uploader {
  cursor: pointer;
  display: inline-block;
}

.avatar-uploader-icon div {
  font-size: 14px;
  line-height: 1.2;
}

.avatar-uploader-icon:hover {
  border-color: #409eff;
  color: #409eff;
}

.file-info {
  margin-top: 10px;
  font-size: 14px;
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

  /* 移动端校徽样式适配 */
  .school-info-basic {
    flex-direction: column;
    align-items: center;
    gap: 16px;
    text-align: center;
  }

  .logo-container {
    flex-direction: column;
    align-items: center;
    gap: 16px;
  }

  .logo-preview {
    width: 100px;
    height: 100px;
  }

  .preview-circle {
    width: 100px;
    height: 100px;
  }

  .preview-circle .el-icon {
    font-size: 36px;
  }

  .logo-actions {
    width: 100%;
    align-items: center;
  }

  .logo-actions-row {
    flex-direction: column;
    width: 100%;
  }

  .logo-actions-row .el-button {
    width: 100%;
  }

  .preview-image {
    max-height: 150px;
  }

  .upload-actions {
    flex-direction: column;
    gap: 8px;
  }

  .upload-actions .el-button {
    width: 100%;
  }

  /* 移动端更多按钮样式适配 */
  .more-button-overlay {
    width: 100px;
    height: 100px;
  }
  
  .more-button {
    padding: 6px 12px;
    font-size: 11px;
  }

  .school-meta-bottom {
    flex-direction: column;
    gap: 16px;
    margin-top: 12px;
    padding-top: 12px;
  }

  .school-meta-bottom .meta-item {
    align-items: center;
  }

  .school-meta-bottom .meta-label {
    font-size: 11px;
  }

  .school-meta-bottom .meta-value {
    font-size: 14px;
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

  /* 小屏幕校徽样式适配 */
  .logo-preview {
    width: 80px;
    height: 80px;
  }

  .preview-circle {
    width: 80px;
    height: 80px;
  }

  .preview-circle .el-icon {
    font-size: 32px;
  }

  .preview-image {
    max-height: 120px;
  }

  .placeholder-text {
    font-size: 12px;
  }

  /* 小屏幕更多按钮样式适配 */
  .more-button-overlay {
    width: 80px;
    height: 80px;
  }
  
  .more-button {
    padding: 4px 8px;
    font-size: 10px;
    border-radius: 16px;
  }

  .school-meta-bottom {
    gap: 12px;
    margin-top: 8px;
    padding-top: 8px;
  }

  .school-meta-bottom .meta-label {
    font-size: 10px;
  }

  .school-meta-bottom .meta-value {
    font-size: 12px;
  }
}
</style>