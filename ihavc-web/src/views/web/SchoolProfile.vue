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
                          type="primary"
                          text
                          size="small"
                          @click="markAsRead(message.id)"
                      >
                        标记已读
                      </el-button>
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
  Edit
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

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
</style>