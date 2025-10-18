<template>
  <div class="profile-page">
    <!-- 页面标题 -->
    <div class="page-header">
      <h1 class="page-title">个人中心</h1>
    </div>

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
              <span>个人资料</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'messages' }"
                @click="activeMenu = 'messages'"
            >
              <el-icon><ChatDotRound /></el-icon>
              <span>我的消息</span>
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
          <!-- 右上角用户信息 -->
          <div class="user-header">
            <div class="user-avatar">
              <el-avatar :size="40" :src="userInfo.avatar" />
              <div class="user-dropdown">
                <span class="user-name">{{ userInfo.name }}</span>
                <el-dropdown @command="handleUserCommand">
                  <span class="el-dropdown-link">
                    <el-icon><ArrowDown /></el-icon>
                  </span>
                  <template #dropdown>
                    <el-dropdown-menu>
                      <el-dropdown-item command="profile">个人资料</el-dropdown-item>
                      <el-dropdown-item command="settings">账户设置</el-dropdown-item>
                      <el-dropdown-item divided command="logout">退出登录</el-dropdown-item>
                    </el-dropdown-menu>
                  </template>
                </el-dropdown>
              </div>
            </div>
          </div>

          <!-- 内容区域 -->
          <div class="content-area">
            <!-- 个人资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <h2 class="section-title">个人资料</h2>
              <div class="info-card">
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
                    <el-button @click="resetForm">重置</el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 我的消息 -->
            <div v-if="activeMenu === 'messages'" class="messages-section">
              <h2 class="section-title">我的消息</h2>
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
                >
                  <div class="message-header">
                    <span class="message-title">{{ message.title }}</span>
                    <span class="message-time">{{ message.time }}</span>
                  </div>
                  <div class="message-content">
                    {{ message.content }}
                  </div>
                </div>
              </div>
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
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { useRouter } from 'vue-router'
import {
  User,
  ChatDotRound,
  VideoCamera,
  Microphone,
  ArrowDown,
  Clock,
  School
} from '@element-plus/icons-vue'

const router = useRouter()

// 当前激活的菜单
const activeMenu = ref('profile')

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

// 消息数据
const messages = ref([])

// 预约数据
const reservations = ref([])

// 宣讲数据
const lectures = ref([])

// 保存个人资料
const saveProfile = () => {
  ElMessage.success('个人资料保存成功')
}

// 重置表单
const resetForm = () => {
  // 这里应该重置为原始数据，简化处理
  ElMessage.info('已重置表单')
}

// 处理用户下拉菜单命令
const handleUserCommand = (command) => {
  if (command === 'logout') {
    handleLogout()
  } else if (command === 'profile') {
    activeMenu.value = 'profile'
  } else if (command === 'settings') {
    ElMessage.info('账户设置功能开发中...')
  }
}

// 退出登录
const handleLogout = () => {
  ElMessageBox.confirm('确定要退出登录吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    // 清除登录状态
    localStorage.removeItem('token')
    localStorage.removeItem('userInfo')

    ElMessage.success('退出登录成功')
    router.push('/login')
  }).catch(() => {
    // 用户取消操作
  })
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
  // 模拟加载消息数据
  // messages.value = [
  //   {
  //     id: 1,
  //     title: '系统通知',
  //     content: '您的直播预约已成功',
  //     time: '2023-10-01 10:00'
  //   }
  // ]

  // 模拟加载预约数据
  // reservations.value = [
  //   {
  //     id: 1,
  //     title: '复旦大学2024年招生政策解读',
  //     time: '2023-10-15 14:00',
  //     university: '复旦大学'
  //   }
  // ]

  // 模拟加载宣讲数据
  // lectures.value = [
  //   {
  //     id: 1,
  //     title: '华南师范大学附属中学招生宣讲',
  //     time: '2023-10-20 15:00',
  //     status: 'upcoming'
  //   }
  // ]
})
</script>

<style scoped>
/* 页面基础样式 */
.profile-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 80vh;
}

/* 页面标题 */
.page-header {
  background-color: white;
  padding: 24px 0;
  margin-bottom: 24px;
  border-bottom: 1px solid #E5E5E5;
}

.page-title {
  font-size: 32px;
  font-weight: bold;
  color: #333333;
  margin: 0;
  text-align: center;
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

/* 右侧内容区域 */
.profile-main {
  flex: 1;
  display: flex;
  flex-direction: column;
}

/* 用户头部 */
.user-header {
  display: flex;
  justify-content: flex-end;
  margin-bottom: 24px;
}

.user-avatar {
  display: flex;
  align-items: center;
  gap: 12px;
}

.user-dropdown {
  display: flex;
  align-items: center;
  gap: 8px;
}

.user-name {
  font-size: 14px;
  color: #333333;
}

.el-dropdown-link {
  cursor: pointer;
  color: #666666;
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

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999999;
}

.empty-state .el-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

.empty-state p {
  margin: 0;
  font-size: 16px;
}

/* 消息列表 */
.message-item {
  padding: 16px;
  border-bottom: 1px solid #E5E5E5;
  transition: background-color 0.3s;
}

.message-item:hover {
  background-color: #f9f9f9;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.message-title {
  font-weight: 600;
  color: #333333;
}

.message-time {
  font-size: 12px;
  color: #999999;
}

.message-content {
  color: #666666;
  line-height: 1.5;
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

  .form-row {
    flex-direction: column;
    gap: 16px;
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
  .page-title {
    font-size: 24px;
  }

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