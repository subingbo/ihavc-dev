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
                  <!-- 学校标识展示区域 -->
                  <div class="school-badge-section">
                    <div class="school-badge-display">
                      <div class="badge-preview">
                        <div v-if="schoolInfo.badge" class="badge-image">
                          <img :src="schoolInfo.badge" alt="学校标识" />
                        </div>
                        <div v-else class="badge-placeholder">
                          <el-icon><School /></el-icon>
                          <span>暂无学校标识</span>
                        </div>
                      </div>
                    </div>
                    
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
                        基本信息
                      </h4>
                      <div class="detail-content">
                        <div class="detail-item">
                          <div class="detail-label">学校名称</div>
                          <div class="detail-value">{{ schoolInfo.name || '未设置' }}</div>
                        </div>
                        <div class="detail-item">
                          <div class="detail-label">学校代码</div>
                          <div class="detail-value">{{ schoolInfo.code || '未设置' }}</div>
                        </div>
                        <div class="detail-item">
                          <div class="detail-label">所在地区</div>
                          <div class="detail-value">{{ schoolInfo.region || '未设置' }}</div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Phone /></el-icon>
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
                        <el-icon><Promotion /></el-icon>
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
                  <!-- 学校标识上传区域 -->
                  <div class="badge-upload-section">
                    <div class="upload-header">
                      <h4 class="upload-title">学校标识</h4>
                      <span class="upload-tip">建议尺寸：200×200px，支持 JPG、PNG 格式</span>
                    </div>
                    <div class="upload-content">
                      <div class="upload-preview">
                        <div v-if="schoolInfo.badge" class="badge-preview">
                          <img :src="schoolInfo.badge" alt="学校标识" />
                          <div class="badge-actions">
                            <el-button type="danger" size="small" @click="handleDeleteBadge">
                              <el-icon><Delete /></el-icon>
                              删除
                            </el-button>
                          </div>
                        </div>
                        <div v-else class="upload-placeholder">
                          <el-icon><School /></el-icon>
                          <span>点击上传学校标识</span>
                          <input
                              ref="fileInput"
                              type="file"
                              accept="image/*"
                              @change="handleFileSelect"
                              style="display: none"
                          />
                          <el-button type="primary" @click="triggerUpload">
                            <el-icon><Upload /></el-icon>
                            选择图片
                          </el-button>
                        </div>
                      </div>
                      <div v-if="tempFile" class="file-info">
                        <span class="file-name">{{ tempFile.name }}</span>
                        <el-button type="primary" size="small" @click="submitUpload">上传</el-button>
                      </div>
                    </div>
                  </div>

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
                      <el-tooltip content="标记已读" placement="top">
                        <el-button
                            type="primary"
                            text
                            size="small"
                            @click="markAsRead(message.id)"
                        >
                          <el-icon><Bell /></el-icon>
                        </el-button>
                      </el-tooltip>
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
                    <div class="hover-actions">
                      <el-tooltip content="回复" placement="top">
                        <el-button
                            type="primary"
                            text
                            size="small"
                            @click="openReplyDialog(message)"
                            class="reply-btn"
                        >
                          <el-icon><ChatDotRound /></el-icon>
                        </el-button>
                      </el-tooltip>
                      <el-tooltip content="删除" placement="top">
                        <el-button
                            type="danger"
                            text
                            size="small"
                            @click="deleteMessage(message.id)"
                            class="delete-btn"
                        >
                          <el-icon><CircleClose /></el-icon>
                        </el-button>
                      </el-tooltip>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            </div>
        </div>
      </div>
    </div>
  </div>

  <!-- 回复消息对话框 -->
  <el-dialog
    v-model="replyDialogVisible"
    title="回复消息"
    width="500px"
    :before-close="cancelReply"
  >
    <div class="reply-dialog-content">
      <div v-if="replyingMessage" class="original-message">
        <h4>原消息：</h4>
        <div class="message-preview">
          <p><strong>标题：</strong>{{ replyingMessage.title }}</p>
          <p><strong>内容：</strong>{{ replyingMessage.content }}</p>
          <p><strong>时间：</strong>{{ replyingMessage.time }}</p>
        </div>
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
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage, ElMessageBox, ElTooltip } from 'element-plus'
import {
  User,
  ChatDotRound,
  Clock,
  InfoFilled,
  Bell,
  CircleCheck,
  CircleClose,
  Edit,
  School,
  Phone,
  Promotion,
  Upload,
  Delete
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 导入JSON数据
import schoolProfileData from '@/data/middleschool-data/schoolProfileData.json'

// 当前激活的菜单
const activeMenu = ref('profile')

// 编辑状态
const isEditing = ref(false)

// 文件上传相关状态
const tempFile = ref(null)
const fileInput = ref(null)
const originalInfo = ref({})

// 备份中学信息，用于取消编辑时恢复
const schoolInfoBackup = ref({})

// 用户存储
const userStore = useMockUserStore()

// 中学信息 - 从JSON文件导入初始数据
const schoolInfo = reactive({ ...schoolProfileData.schoolInfo })

// 消息数据 - 从用户存储获取
const messages = computed(() => userStore.messages)

// 回复相关状态
const replyDialogVisible = ref(false)
const replyContent = ref('')
const replyingMessage = ref(null)

// 计算属性
const unreadCount = computed(() => userStore.unreadMessageCount)



// 消息处理方法
const approveMessage = (messageId) => {
  userStore.markMessageAsRead(messageId)
  ElMessage.success('申请已通过')
}

const rejectMessage = (messageId) => {
  userStore.markMessageAsRead(messageId)
  ElMessage.success('申请已拒绝')
}

const markAsRead = (messageId) => {
  userStore.markMessageAsRead(messageId)
  ElMessage.success('消息已标记为已读')
}

const markAllAsRead = () => {
  userStore.markAllMessagesAsRead()
  ElMessage.success('所有消息已标记为已读')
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

// 回复相关方法
const openReplyDialog = (message) => {
  replyingMessage.value = message
  replyContent.value = ''
  replyDialogVisible.value = true
}

const submitReply = () => {
  if (!replyContent.value.trim()) {
    ElMessage.warning('请输入回复内容')
    return
  }
  
  userStore.replyToMessage(replyingMessage.value.id, replyContent.value)
  ElMessage.success('回复发送成功')
  cancelReply()
}

const cancelReply = () => {
  replyDialogVisible.value = false
  replyContent.value = ''
  replyingMessage.value = null
}

// 开始编辑
const startEditing = () => {
  // 备份当前中学信息
  schoolInfoBackup.value = JSON.parse(JSON.stringify(schoolInfo))
  originalInfo.value = JSON.parse(JSON.stringify(schoolInfo))
  isEditing.value = true
}

// 取消编辑
const cancelEditing = () => {
  // 恢复备份的中学信息
  Object.assign(schoolInfo, schoolInfoBackup.value)
  tempFile.value = null
  isEditing.value = false
  ElMessage.info('已取消编辑')
}

// 保存资料
const saveProfile = () => {
  if (tempFile.value) {
    ElMessage.warning('请先上传选中的图片')
    return
  }
  
  localStorage.setItem('schoolInfo', JSON.stringify(schoolInfo))
  isEditing.value = false
  tempFile.value = null
  ElMessage.success('中学资料保存成功')
}

// 触发文件上传
const triggerUpload = () => {
  fileInput.value?.click()
}

// 处理文件选择
const handleFileSelect = (event) => {
  const file = event.target.files[0]
  if (file) {
    if (file.size > 5 * 1024 * 1024) {
      ElMessage.error('文件大小不能超过5MB')
      return
    }
    if (!file.type.startsWith('image/')) {
      ElMessage.error('请选择图片文件')
      return
    }
    tempFile.value = file
  }
}

// 提交上传
const submitUpload = () => {
  if (!tempFile.value) {
    ElMessage.warning('请先选择图片')
    return
  }
  
  // 模拟上传过程
  const reader = new FileReader()
  reader.onload = (e) => {
    schoolInfo.badge = e.target.result
    tempFile.value = null
    ElMessage.success('学校标识上传成功')
  }
  reader.readAsDataURL(tempFile.value)
}

// 删除标识
const handleDeleteBadge = () => {
  ElMessageBox.confirm('确定要删除学校标识吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    schoolInfo.badge = ''
    ElMessage.success('学校标识已删除')
  })
}

const resetForm = () => {
  // 重置为备份数据
  if (Object.keys(schoolInfoBackup.value).length > 0) {
    Object.assign(schoolInfo, schoolInfoBackup.value)
    tempFile.value = null
    ElMessage.info('已重置表单')
  }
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

/* 学校标识展示区域 */
.school-badge-section {
  display: flex;
  align-items: center;
  gap: 32px;
  padding: 32px;
  background: #f8f9fa;
  border-bottom: 1px solid #e5e5e5;
}

.school-badge-display {
  flex-shrink: 0;
}

.badge-preview {
  position: relative;
  width: 120px;
  height: 120px;
  border-radius: 12px;
  overflow: hidden;
  background: #fff;
  border: 2px solid #e5e5e5;
}

.badge-preview img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.badge-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  width: 120px;
  height: 120px;
  border: 2px dashed #d9d9d9;
  border-radius: 12px;
  background: #fafafa;
  color: #999;
  gap: 8px;
}

.badge-placeholder .el-icon {
  font-size: 32px;
  color: #ccc;
}

.badge-placeholder span {
  font-size: 12px;
  text-align: center;
}

.school-info-basic {
  flex: 1;
}

.school-name {
  font-size: 28px;
  font-weight: 700;
  margin: 0 0 16px 0;
  color: #333333;
}

.school-meta {
  display: flex;
  gap: 32px;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  flex-direction: column;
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

/* 编辑模式样式 */
.badge-upload-section {
  margin-bottom: 32px;
  padding: 24px;
  background: #f8f9fa;
  border-radius: 8px;
  border: 1px solid #e5e5e5;
}

.upload-header {
  margin-bottom: 16px;
}

.upload-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 8px 0;
}

.upload-tip {
  font-size: 12px;
  color: #999;
}

.upload-content {
  display: flex;
  align-items: flex-start;
  gap: 24px;
}

.upload-preview {
  flex-shrink: 0;
}

.upload-preview .badge-preview {
  width: 120px;
  height: 120px;
  margin-bottom: 12px;
}

.badge-actions {
  display: flex;
  justify-content: center;
  margin-top: 8px;
}

.upload-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  width: 120px;
  height: 120px;
  border: 2px dashed #d9d9d9;
  border-radius: 12px;
  background: #fafafa;
  color: #999;
  gap: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.upload-placeholder:hover {
  border-color: #FF7800;
  color: #FF7800;
}

.upload-placeholder .el-icon {
  font-size: 32px;
}

.upload-placeholder span {
  font-size: 12px;
  text-align: center;
}

.file-info {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px;
  background: #fff;
  border: 1px solid #e5e5e5;
  border-radius: 6px;
}

.file-name {
  font-size: 14px;
  color: #333;
  flex: 1;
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

/* 回复对话框样式 */
.reply-dialog-content {
  padding: 0 8px;
}

.original-message {
  margin-bottom: 20px;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 6px;
  border-left: 4px solid #FF7800;
}

.original-message h4 {
  margin: 0 0 12px 0;
  font-size: 14px;
  font-weight: 600;
  color: #333;
}

.message-preview p {
  margin: 4px 0;
  font-size: 13px;
  line-height: 1.4;
}

.message-preview strong {
  color: #666;
  min-width: 50px;
  display: inline-block;
}

.reply-input {
  margin-top: 16px;
}

.reply-input :deep(.el-textarea__inner) {
  resize: vertical;
  min-height: 100px;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}

/* 消息操作区域样式 */
.hover-actions {
  display: flex;
  gap: 8px;
}

.hover-actions .el-button {
  opacity: 0.7;
  transition: opacity 0.3s ease;
}

.hover-actions .el-button:hover {
  opacity: 1;
}
</style>