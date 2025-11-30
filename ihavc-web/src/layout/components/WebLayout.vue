<template>
  <div class="web-layout" :class="{ 'dark-mode': isDarkMode }">
    <!-- 头部导航 -->
    <header class="header">
      <div class="container">
        <div class="header-content">
          <div class="header-left">
            <nav class="nav">
              <router-link
                  to="/"
                  class="nav-link"
                  :class="{ active: currentNav === 'home' }"
                  @click="setCurrentNav('home')"
              >
                首页
              </router-link>
              <router-link
                  to="/university"
                  class="nav-link"
                  :class="{ active: currentNav === 'universities' }"
                  @click="setCurrentNav('universities')"
              >
                高校
              </router-link>
              <router-link
                  to="/school"
                  class="nav-link"
                  :class="{ active: currentNav === 'schools' }"
                  @click="setCurrentNav('schools')"
              >
                中学
              </router-link>
              <router-link
                  to="/briefing"
                  class="nav-link"
                  :class="{ active: currentNav === 'seminars' }"
                  @click="setCurrentNav('seminars')"
              >
                院校直播
              </router-link>
              <router-link
                  to="/lecture"
                  class="nav-link"
                  :class="{ active: currentNav === 'lecture' }"
                  @click="setCurrentNav('lecture')"
              >
                中学在线咨询会
              </router-link>
              <router-link
                  to="/open-day"
                  class="nav-link"
                  :class="{ active: currentNav === 'open-day' }"
                  @click="setCurrentNav('open-day')"
              >
                高校开放日
              </router-link>
            </nav>
          </div>
          <div class="header-right">
            <!-- <div class="search-container">
              <input
                  v-model="searchKeyword"
                  class="search-input"
                  placeholder="查大学"
                  type="text"
                  @keyup.enter="handleSearch"
              />
              <button class="search-btn" @click="handleSearch">搜索</button>
            </div> -->
            <span class="location">广东 [切换]</span>
            
            <!-- 消息铃铛组件 -->
            <div v-if="isLoggedIn" class="message-bell">
              <el-dropdown @command="handleMessageCommand" trigger="click">
                <div class="bell-container" @click="goToMessagesPage">
                  <el-badge :value="unreadMessageCount" :max="99" class="bell-badge">
                    <el-icon class="bell-icon">
                      <BellFilled />
                    </el-icon>
                  </el-badge>
                </div>
                <template #dropdown>
                  <el-dropdown-menu class="message-dropdown">
                    <div class="message-header">
                      <span class="message-title">我的消息</span>
                      <span class="message-count">
                        <span class="unread-count">{{ unreadMessageCount }}</span>/{{ totalMessageCount }}
                      </span>
                    </div>
                    <el-dropdown-item divided class="message-item" v-if="recentMessages.length === 0">
                      <div class="empty-message">
                        <el-icon><ChatDotRound /></el-icon>
                        <span>暂无消息通知</span>
                      </div>
                    </el-dropdown-item>
                    <el-dropdown-item 
                      v-for="message in recentMessages" 
                      :key="message.id"
                      :class="{ 'unread-message': !message.read }"
                      class="message-item"
                      @click="handleMessageClick(message)"
                    >
                      <div class="message-content">
                        <div class="message-title-line">
                          <span class="message-type" :class="message.type">{{ getMessageTypeText(message.type) }}</span>
                          <span class="message-time">{{ formatMessageTime(message.time) }}</span>
                        </div>
                        <div class="message-text">{{ message.content }}</div>
                      </div>
                    </el-dropdown-item>
                    <el-dropdown-item divided class="view-all-messages">
                      <div @click="goToMessagesPage">
                        <el-icon><More /></el-icon>
                        <span>查看全部消息</span>
                      </div>
                    </el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>

            <!-- 动态显示用户头像或登录按钮 -->
            <div v-if="isLoggedIn" class="user-avatar-nav">
              <el-avatar :size="32" :src="userInfo.avatar || 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png'" />
              <el-dropdown @command="handleUserCommand">
                <span class="el-dropdown-link">
                  {{ userInfo.name || '用户' }}
                  <el-icon><ArrowDown /></el-icon>
                </span>
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item command="profile">个人资料</el-dropdown-item>
                    <!-- 中学用户管理入口 -->
                    <el-dropdown-item
                      v-if="userStore.userType === 'middle_school'"
                      command="school-manage"
                      :icon="Setting"
                    >
                      直播管理
                    </el-dropdown-item>
                    <el-dropdown-item command="settings">账户设置</el-dropdown-item>
                    <el-dropdown-item divided command="logout">退出登录</el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>
            <router-link v-else to="/login" class="login-btn">登录/注册</router-link>
          </div>
        </div>
      </div>
    </header>

    <!-- 主要内容区域 -->
    <main class="main-content">
      <div class="container">
        <slot />
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { BellFilled, ArrowDown, Setting, ChatDotRound, More } from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

const route = useRoute()
const router = useRouter()
const userStore = useMockUserStore()

// 响应式数据
const isDarkMode = ref(false)
const currentNav = ref('home')
const searchKeyword = ref('')

// 从localStorage获取用户信息
const userInfo = ref({})

// 加载用户信息
const loadUserInfo = () => {
  try {
    // 从userStore获取用户信息
    if (userStore.isLoggedIn && (userStore.nickName || userStore.name)) {
      userInfo.value = {
        name: userStore.name,
        nickName: userStore.nickName,
        avatar: userStore.avatar,
        userType: userStore.userType,
        ...userStore
      }
    }
  } catch (error) {
    console.error('加载用户信息失败:', error)
  }
}

// 在组件挂载时加载用户信息
onMounted(() => {
  loadUserInfo()

  // 监听localStorage变化（Pinia持久化数据）
  window.addEventListener('storage', (e) => {
    if (e.key === 'mock-user-state') {
      loadUserInfo()
    }
  })
})

// 监听userStore状态变化
watch(() => userStore.isLoggedIn, (newValue) => {
  if (newValue) {
    loadUserInfo()
  } else {
    userInfo.value = {}
  }
})

// 监听userStore用户信息变化
watch(() => [userStore.nickName, userStore.name, userStore.avatar], () => {
  if (userStore.isLoggedIn) {
    loadUserInfo()
  }
}, { deep: true })

// 资料页面路径列表
const profilePaths = [
  '/profile',
  '/university-profile',
  '/school-profile',
  '/college-profile'
]

// 计算属性：判断是否已经登录
const isLoggedIn = computed(() => {
  // 确保token和登录状态的一致性
  return userStore.isLoggedIn && userStore.token
})

// 消息相关计算属性
const unreadMessageCount = computed(() => {
  return userStore.unreadMessageCount || 0
})

const totalMessageCount = computed(() => {
  return userStore.messages?.length || 0
})

const recentMessages = computed(() => {
  if (!userStore.messages || userStore.messages.length === 0) {
    return []
  }
  // 返回最新的5条消息
  return userStore.messages.slice(-5).reverse()
})

// 根据当前路由路径设置导航状态
const updateNavFromRoute = () => {
  const path = route.path
  if (path === '/') {
    currentNav.value = 'home'
  } else if (path === '/university' || path.startsWith('/university_info')) {
    currentNav.value = 'universities'
  } else if (path === '/school' || path.startsWith('/school_info')) {
    currentNav.value = 'schools'
  } else if (path === '/briefing') {
    currentNav.value = 'seminars'
  } else if (path === '/lecture') {
    currentNav.value = 'lecture'
  } else if (path === '/open-day') {
    currentNav.value = 'open-day'
  } else if (profilePaths.includes(path)) {
    currentNav.value = 'profile'
  }
}

// 处理用户下拉菜单命令
const handleUserCommand = (command) => {
  if (command === 'logout') {
    handleLogout()
  } else if (command === 'profile') {
    // 根据用户类型跳转到对应的个人资料页面
    if (userStore.userType === 'middle_school') {
      router.push('/school-profile')
    } else if (userStore.isUniversityRelated) {
      router.push('/university-profile')
    } else {
      router.push('/profile')
    }
  } else if (command === 'manage') {
    router.push('/university-manage')
  } else if (command === 'school-manage') {
    router.push('/school-stream-manage')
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
    // 清除store中的状态（这会自动清理Cookie和Pinia持久化数据）
    if (userStore && typeof userStore.mockLogout === 'function') {
      userStore.mockLogout()
    }

    // 手动重置用户信息
    userInfo.value = {}

    ElMessage.success('退出登录成功')
    router.push('/login')
  }).catch(() => {
    // 用户取消操作
  })
}

// 消息相关方法
const handleMessageCommand = (command) => {
  console.log('消息命令:', command)
}

const handleMessageClick = (message) => {
  // 标记消息为已读
  if (!message.read) {
    userStore.markMessageAsRead(message.id)
  }
  
  // 根据消息类型处理点击事件
  switch (message.type) {
    case 'system':
      ElMessage.info(`系统消息: ${message.content}`)
      break
    case 'notification':
      ElMessage.info(`通知消息: ${message.content}`)
      break
    case 'reminder':
      ElMessage.info(`提醒消息: ${message.content}`)
      break
    default:
      ElMessage.info(`消息内容: ${message.content}`)
  }
}

const goToMessagesPage = () => {
  // 根据用户类型跳转到对应的消息页面
  if (userStore.userType === 'middle_school') {
    router.push('/school-profile')
  } else if (userStore.isUniversityRelated) {
    router.push('/university-profile')
  } else {
    router.push('/profile')
  }
}

const getMessageTypeText = (type) => {
  const typeMap = {
    'system': '系统',
    'notification': '通知',
    'reminder': '提醒'
  }
  return typeMap[type] || '消息'
}

const formatMessageTime = (time) => {
  if (!time) return ''
  
  const messageTime = new Date(time)
  const now = new Date()
  const diff = now.getTime() - messageTime.getTime()
  
  // 计算时间差
  const minutes = Math.floor(diff / (1000 * 60))
  const hours = Math.floor(diff / (1000 * 60 * 60))
  const days = Math.floor(diff / (1000 * 60 * 60 * 24))
  
  if (minutes < 1) {
    return '刚刚'
  } else if (minutes < 60) {
    return `${minutes}分钟前`
  } else if (hours < 24) {
    return `${hours}小时前`
  } else if (days < 7) {
    return `${days}天前`
  } else {
    return messageTime.toLocaleDateString()
  }
}

// 监听路由变化
watch(() => route.path, updateNavFromRoute, { immediate: true })

// 方法
const setCurrentNav = (nav) => {
  currentNav.value = nav
}

const handleSearch = () => {
  console.log('搜索关键词:', searchKeyword.value)
  // 执行搜索逻辑
}

onMounted(() => {
  updateNavFromRoute()
})
</script>

<style scoped>
/* 基础样式 */
.web-layout {
  font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
  background-color: #F8F8F8;
  color: #333333;
  min-height: 100vh;
}

.dark-mode {
  background-color: #1A202C;
}

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
}

/* 头部样式 */
.header {
  background-color: white;
  border-bottom: 1px solid #E5E5E5;
  position: sticky;
  top: 0;
  z-index: 100;
  backdrop-filter: blur(10px);
  background-color: rgba(255, 255, 255, 0.95);
}

.dark-mode .header {
  border-bottom-color: #333333;
  background-color: rgba(24, 24, 27, 0.95);
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 0;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 32px;
}

.nav {
  display: flex;
  align-items: center;
  gap: 32px;
}

.nav-link {
  color: #333333;
  text-decoration: none;
  font-size: 16px;
  font-weight: 500;
  transition: color 0.3s ease;
}

.dark-mode .nav-link {
  color: #E0E0E0;
}

.nav-link:hover,
.nav-link.active {
  color: #FF7800;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 16px;
}

.search-container {
  position: relative;
  width: 340px;
}

.search-input {
  width: 100%;
  padding: 8px 40px 8px 12px;
  border: 1px solid #E5E5E5;
  border-radius: 4px;
  background-color: white;
  font-size: 14px;
  transition: border-color 0.3s ease;
}

.dark-mode .search-input {
  border-color: #333333;
  background-color: #1E1E1E;
  color: #E0E0E0;
}

.search-input:focus {
  outline: none;
  border-color: #FF7800;
}

.search-btn {
  position: absolute;
  right: 0;
  top: 0;
  height: 100%;
  padding: 0 16px;
  background-color: #FF7800;
  color: white;
  border: none;
  border-radius: 0 4px 4px 0;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.search-btn:hover {
  background-color: #E65C00;
}

.location {
  font-size: 14px;
  color: #666666;
  cursor: pointer;
}

.dark-mode .location {
  color: #A0A0A0;
}

.location:hover {
  color: #FF7800;
}

.el-icon {
  font-size: 20px;
  color: #666666;
  cursor: pointer;
}

.dark-mode .el-icon {
  color: #A0A0A0;
}

.el-icon:hover {
  color: #FF7800;
}

.login-btn {
  display: inline-block;
  padding: 8px 16px;
  color: #FF7800;
  border: 1px solid #FF7800;
  border-radius: 4px;
  background: transparent;
  text-decoration: none;
  font-size: 14px;
  transition: all 0.3s ease;
}

.login-btn:hover {
  background-color: #FF7800;
  color: white;
  text-decoration: none;
}

/* 用户头像导航样式 */
.user-avatar-nav {
  display: flex;
  align-items: center;
  gap: 8px;
}

.el-dropdown-link {
  display: flex;
  align-items: center;
  gap: 4px;
  cursor: pointer;
  color: #333333;
  font-size: 14px;
}

.dark-mode .el-dropdown-link {
  color: #E0E0E0;
}

.el-dropdown-link:hover {
  color: #FF7800;
}

/* 主要内容区域 */
.main-content {
  padding: 24px 0;
  min-height: calc(100vh - 73px);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    gap: 16px;
  }

  .header-left {
    flex-direction: column;
    gap: 16px;
    width: 100%;
  }

  .search-container {
    width: 100%;
  }

  .nav {
    flex-wrap: wrap;
    gap: 16px;
    justify-content: center;
  }

  .header-right {
    width: 100%;
    justify-content: center;
    flex-wrap: wrap;
  }

  .location {
    display: none;
  }

  .user-avatar-nav {
    flex-direction: column;
    gap: 4px;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 12px;
  }

  .nav {
    gap: 12px;
  }

  .nav-link {
    font-size: 14px;
  }

  .search-container {
    width: 100%;
  }

  .header-right {
    gap: 8px;
  }

  .login-btn {
    padding: 6px 12px;
    font-size: 14px;
  }
}

/* 消息铃铛组件样式 */
.message-bell {
  position: relative;
}

.bell-container {
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  padding: 4px;
  border-radius: 4px;
  transition: background-color 0.3s ease;
}

.bell-container:hover {
  background-color: rgba(255, 120, 0, 0.1);
}

.bell-badge {
  display: flex;
  align-items: center;
  justify-content: center;
}

.bell-icon {
  font-size: 20px;
  color: #666666;
  transition: color 0.3s ease;
}

.dark-mode .bell-icon {
  color: #A0A0A0;
}

.bell-container:hover .bell-icon {
  color: #FF7800;
}

/* 消息下拉菜单样式 */
.message-dropdown {
  width: 320px;
  max-height: 400px;
  overflow-y: auto;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 16px;
  border-bottom: 1px solid #E5E5E5;
  background-color: #F8F8F8;
}

.dark-mode .message-header {
  border-bottom-color: #333333;
  background-color: #1E1E1E;
}

.message-title {
  font-size: 16px;
  font-weight: 600;
  color: #333333;
}

.dark-mode .message-title {
  color: #E0E0E0;
}

.message-count {
  font-size: 14px;
  color: #666666;
}

.dark-mode .message-count {
  color: #A0A0A0;
}

.unread-count {
  color: #FF7800;
  font-weight: 600;
}

.message-item {
  padding: 12px 16px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.message-item:hover {
  background-color: #F5F5F5;
}

.dark-mode .message-item:hover {
  background-color: #2A2A2A;
}

.unread-message {
  background-color: #FFF8E6;
}

.dark-mode .unread-message {
  background-color: #2A2A2A;
}

.empty-message {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 24px 16px;
  color: #999999;
  text-align: center;
}

.dark-mode .empty-message {
  color: #666666;
}

.empty-message .el-icon {
  font-size: 32px;
  margin-bottom: 8px;
}

.message-content {
  width: 100%;
}

.message-title-line {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 4px;
}

.message-type {
  font-size: 12px;
  padding: 2px 6px;
  border-radius: 3px;
  font-weight: 500;
}

.message-type.system {
  background-color: #E6F7FF;
  color: #1890FF;
}

.dark-mode .message-type.system {
  background-color: #15395B;
  color: #40A9FF;
}

.message-type.notification {
  background-color: #F6FFED;
  color: #52C41A;
}

.dark-mode .message-type.notification {
  background-color: #162312;
  color: #73D13D;
}

.message-type.reminder {
  background-color: #FFF7E6;
  color: #FA8C16;
}

.dark-mode .message-type.reminder {
  background-color: #2B2111;
  color: #FFA940;
}

.message-time {
  font-size: 12px;
  color: #999999;
}

.dark-mode .message-time {
  color: #666666;
}

.message-text {
  font-size: 14px;
  color: #333333;
  line-height: 1.4;
  word-break: break-all;
}

.dark-mode .message-text {
  color: #E0E0E0;
}

.view-all-messages {
  text-align: center;
  padding: 8px 16px;
}

.view-all-messages .el-icon {
  margin-right: 4px;
}

.view-all-messages:hover {
  color: #FF7800;
}

/* WebLayout的大屏幕响应式优化 - 保持合适的内边距 */
@media (min-width: 1400px) {
  .container {
    max-width: 1400px !important;
    padding: 0 32px;
  }
}

@media (min-width: 1600px) {
  .container {
    max-width: 1500px !important;
    padding: 0 40px;
  }
}

@media (min-width: 1920px) {
  .container {
    max-width: 1600px !important;
    padding: 0 48px;
  }
}

@media (min-width: 2560px) {
  .container {
    max-width: 1800px !important;
    padding: 0 80px;
  }
}
</style>