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
              <span>高校资料</span>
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
                :class="{ active: activeMenu === 'booth' }"
                @click="activeMenu = 'booth'"
            >
              <el-icon><VideoCamera /></el-icon>
              <span>院校直播管理</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'lectures' }"
                @click="activeMenu = 'lectures'"
            >
              <el-icon><Microphone /></el-icon>
              <span>高校开放日管理</span>
            </div>
          </div>
        </div>

        <!-- 右侧内容区域 -->
        <div class="profile-main">
          <!-- 内容区域 -->
          <div class="content-area">
            <!-- 高校资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <h2 class="section-title">高校资料</h2>



              <div class="info-card">
                <div class="info-form">
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">高校名称</label>
                      <el-input
                          v-model="universityInfo.name"
                          placeholder="请输入高校名称"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">高校编号(国际或统一的招生编号)</label>
                      <el-input
                          v-model="universityInfo.code"
                          placeholder="请输入高校编号"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">所属部委(教育部，工信部等)</label>
                      <el-input
                          v-model="universityInfo.department"
                          placeholder="请输入院校所属部委"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">办学层次，本专科，中外合作</label>
                      <el-input
                          v-model="universityInfo.eucational_level"
                          placeholder="请输入办学层次"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">院校类型，综合，理工，财经，政法等</label>
                      <el-input
                          v-model="universityInfo.professional_type"
                          placeholder="请输入院校类型"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">办学类型，公办或民办</label>
                      <el-input
                          v-model="universityInfo.university_type"
                          placeholder="请输入办学类型"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">学校邮箱</label>
                      <el-input
                          v-model="universityInfo.email"
                          placeholder="请输入邮箱"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学校电话</label>
                      <el-input
                          v-model="universityInfo.phone"
                          placeholder="请输入电话"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">学校学校官网</label>
                      <el-input
                          v-model="universityInfo.web_address"
                          placeholder="请输入官网地址"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学校创建时间(年份)</label>
                      <el-input
                          v-model="universityInfo.build_year"
                          placeholder="请输入创建时间"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">学校占地面积</label>
                      <el-input
                          v-model="universityInfo.area"
                          placeholder="请输入占地面积"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学校主管部门(如教育部等)</label>
                      <el-input
                          v-model="universityInfo.leader"
                          placeholder="请输入主管部门"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">学校地址</label>
                      <el-input
                          v-model="universityInfo.address"
                          type="textarea"
                          :rows="1"
                          placeholder="请输入学校地址"
                          maxlength="50"
                          show-word-limit
                      />
                    </div>
                  </div>

                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">校徽图片在下方框内上传：</label>
<!--                      <el-input-->
<!--                          v-model="universityInfo.address"-->
<!--                          type="textarea"-->
<!--                          :rows="1"-->
<!--                          placeholder="请输入学校地址"-->
<!--                          maxlength="50"-->
<!--                          show-word-limit-->
<!--                      />-->
                    </div>
                  </div>

                  <!--              上传院校校徽的组件-->
                  <el-upload
                      class="avatar-uploader"
                      action="https://jsonplaceholder.typicode.com/posts/"
                      :show-file-list="false"
                      :on-success="handleAvatarSuccess"
                      :before-upload="beforeAvatarUpload">
                    <img v-if="imageUrl" :src="imageUrl" class="avatar">
                    <i v-else class="el-icon-plus avatar-uploader-icon"></i>
                  </el-upload>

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
                    <el-icon v-else-if="message.type === 'lecture'"><Microphone /></el-icon>
                    <el-icon v-else><Bell /></el-icon>
                  </div>
                  <div class="message-content">
                    <div class="message-header">
                      <span class="message-title" v-html="message.title"></span>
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
            <div v-if="activeMenu === 'booth'" class="reservations-section">
              <div class="reservations-stats">
                <div class="stat-item">
                  <span class="stat-label">总直播场数</span>
                  <span class="stat-value total">{{ booths.length }}</span>
                </div>
                <div class="stat-item">
                  <span class="stat-label">预约人数</span>
                  <span class="stat-value reservations">{{ totalReservations }}</span>
                </div>
                <div style="margin-left: 478px">
                  <el-button type="primary" @click="createBooth">
                    <el-icon><Plus /></el-icon>
                    新建直播
                  </el-button>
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
                    v-for="booth in college"
                    :key="booth.id"
                    class="reservation-card"
                >
                  <div class="reservation-info">
                    <div class="reservation-header">
                      <h3 class="reservation-title">{{ booth.title }}</h3>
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
                        :disabled="booth.status === 'live'"
                    >
                      编辑
                    </el-button>
                    <el-button
                        v-if="booth.status === 'upcoming'"
                        @click="startLive(booth.id)"
                    >
                      开始直播
                    </el-button>
                    <el-button
                        v-if="booth.status === 'live'"
                        type="success"
                        @click="enterLive(booth.id)"
                    >
                      进入直播
                    </el-button>
                    <el-button
                        v-if="booth.status !== 'live'"
                        type="danger"
                        @click="deleteBooth(booth.id)"
                    >
                      删除
                    </el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 高校开放日管理 -->
            <div v-if="activeMenu === 'lectures'" class="lectures-section">
              <div class="lectures-list">
                <div class="reservations-section">
                  <div class="reservations-stats">
                    <div class="stat-item">
                      <span class="stat-label">开放学院</span>
                      <span class="stat-value total">{{ booths.length }}</span>
                    </div>
                    <div class="stat-item">
                      <span class="stat-label">预约人数</span>
                      <span class="stat-value reservations">{{ totalReservations }}</span>
                    </div>
                    <div style="margin-left: 478px">
                      <el-button type="primary" @click="createBooth">
                        <el-icon><Plus /></el-icon>
                        新建学院咨询会
                      </el-button>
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
                        v-for="booth in college"
                        :key="booth.id"
                        class="reservation-card"
                    >
                      <div class="reservation-info">
                        <div class="reservation-header">
                          <h3 class="reservation-title">{{ booth.title }}</h3>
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
                            :disabled="booth.status === 'live'"
                        >
                          编辑
                        </el-button>
                        <el-button
                            v-if="booth.status === 'upcoming'"
                            @click="startLive(booth.id)"
                        >
                          开始直播
                        </el-button>
                        <el-button
                            v-if="booth.status === 'live'"
                            type="success"
                            @click="enterLive(booth.id)"
                        >
                          进入直播
                        </el-button>
                        <el-button
                            v-if="booth.status !== 'live'"
                            type="danger"
                            @click="deleteBooth(booth.id)"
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
  Microphone,
  Clock,
  InfoFilled,
  Bell,
  Plus,
  View,
  CircleCheck,
  CircleClose
} from '@element-plus/icons-vue'

import {addUniversity} from '@/api/system/university.js'

// 导入JSON数据
import universityProfileData from '@/data/university-data/universityProfileData.json'
import universityBoothData from '@/data/university-data/universityBoothData.json'
import universityLectureData from '@/data/university-data/universityLectureData.json'

// 当前激活的菜单
const activeMenu = ref('profile')

// 高校信息 - 从JSON文件导入初始数据
const universityInfo = reactive({ ...universityProfileData.universityInfo })

// 消息数据 - 从JSON文件导入
const messages = ref([...universityProfileData.messages])

// 直播数据 - 从JSON文件导入
const booths = ref([...universityBoothData.booths])
const college = ref([...universityBoothData.college])

// 宣讲数据 - 从JSON文件导入
const lectures = ref([...universityLectureData.lectures])

// 计算属性
const unreadCount = computed(() => {
  return messages.value.filter(msg => !msg.read).length
})

const activeBoothsCount = computed(() => {
  return booths.value.filter(booth => booth.status === 'live').length
})

const totalReservations = computed(() => {
  return booths.value.reduce((total, booth) => total + booth.reservations, 0)
})

// 直播状态文本
const getBoothStatusText = (status) => {
  const statusMap = {
    'upcoming': '未开始',
    'live': '直播中',
    'completed': '已结束'
  }
  return statusMap[status] || '未知状态'
}

// 直播管理方法
const createBooth = () => {
  ElMessage.info('创建新直播功能开发中...')
}

const editBooth = (id) => {
  ElMessage.info(`编辑直播 ${id}`)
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

const enterLive = (id) => {
  ElMessage.info(`进入直播 ${id}`)
}

const deleteBooth = (id) => {
  ElMessageBox.confirm('确定要删除这个直播吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    booths.value = booths.value.filter(booth => booth.id !== id)
    ElMessage.success('直播删除成功')
  })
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

const markAsRead = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.read = true
    ElMessage.success('消息已标记为已读')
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

const saveProfile = (universityInfo) => {
  localStorage.setItem('universityInfo', JSON.stringify(universityInfo))
  addUniversity(universityInfo);
  ElMessage.success('高校资料保存成功')
}

const resetForm = () => {
  ElMessage.info('已重置表单')
}

const editLecture = (id) => {
  ElMessage.info(`编辑宣讲 ${id}`)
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

// 模拟数据加载
onMounted(() => {
  const savedInfo = localStorage.getItem('universityInfo')
  if (savedInfo) {
    Object.assign(universityInfo, JSON.parse(savedInfo))
  }
})

// export default {
//   data() {
//     return {
//       imageUrl: ''
//     };
//   },
//   methods: {
//     handleAvatarSuccess(res, file) {
//       this.imageUrl = URL.createObjectURL(file.raw);
//     },
//     beforeAvatarUpload(file) {
//       const isJPG = file.type === 'image/jpeg';
//       const isLt2M = file.size / 1024 / 1024 < 2;
//
//       if (!isJPG) {
//         this.$message.error('上传头像图片只能是 JPG 格式!');
//       }
//       if (!isLt2M) {
//         this.$message.error('上传头像图片大小不能超过 2MB!');
//       }
//       return isJPG && isLt2M;
//     }
//   }
// }
</script>

<style>

.avatar-uploader .el-upload {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}
.avatar-uploader .el-upload:hover {
  border-color: #409EFF;
}
.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 178px;
  height: 178px;
  line-height: 178px;
  text-align: center;
}
.avatar {
  width: 178px;
  height: 178px;
  display: block;
}

/* 页面基础样式 - 与Profile.vue完全一致 */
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
  align-items: center;
  margin-bottom: 12px;
}

.reservation-title,
.lecture-title {
  font-size: 18px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 8px 0;
}

.reservation-status {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.reservation-status.upcoming {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.reservation-status.live {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67C23A;
}

.reservation-status.completed {
  background-color: rgba(144, 147, 153, 0.1);
  color: #909399;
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