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
                  <el-badge :value="totalNotificationCount" :max="99" class="bell-badge">
                    <el-icon class="bell-icon">
                      <BellFilled />
                    </el-icon>
                  </el-badge>
                </div>
                <template #dropdown>
                  <el-dropdown-menu class="message-dropdown">
                    <div class="message-header">
                      <span class="message-title">我的通知</span>
                      <span class="message-count">
                        <span class="unread-count">{{ totalNotificationCount }}</span>/{{ totalMessageCount + pendingCertificationCount }}
                      </span>
                    </div>
                    
                    <!-- 审核资料通知 -->
                    <el-dropdown-item 
                      v-if="userStore.identity === 'reviewer' && pendingCertificationCount > 0"
                      class="message-item certification-notification"
                      @click="goToReviewerProfile"
                    >
                      <div class="message-content">
                        <div class="message-title-line">
                          <span class="message-type certification">审核</span>
                          <span class="message-time">待处理</span>
                        </div>
                        <div class="message-text">有 {{ pendingCertificationCount }} 个认证申请等待审核</div>
                      </div>
                    </el-dropdown-item>
                    
                    <el-dropdown-item divided class="message-item" v-if="recentMessages.length === 0 && pendingCertificationCount === 0">
                      <div class="empty-message">
                        <el-icon><ChatDotRound /></el-icon>
                        <span>暂无通知</span>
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
                    <!-- 中学用户管理入口 -->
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
import useUserStore from '@/store/modules/user'
import { getToken } from '@/utils/auth'
import { getUniversity } from '@/api/system/university'
import { listMessage, markAsRead } from '@/api/system/message'
import { listCertification } from '@/api/system/certification'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

// 响应式数据
const isDarkMode = ref(false)
const currentNav = ref('home')
const searchKeyword = ref('')
const universityInfo = ref(null)

// 直接使用计算属性从userStore获取用户信息
const userInfo = computed(() => {
  // 如果是高校用户且已获取到大学信息，显示大学名称
  const displayName = userStore.identity === 'university' && universityInfo.value 
    ? universityInfo.value.name 
    : userStore.name || userStore.nickName || userStore.username || '用户'
  
  return {
    name: displayName,
    nickName: userStore.nickName,
    avatar: userStore.avatar,
    id: userStore.id,
    roles: userStore.roles,
    identity: userStore.identity
  }
})

// 资料页面路径列表
const profilePaths = [
  '/user-profile',
  '/university-profile',
  '/school-profile',
  '/college-profile'
]

// 计算属性：判断是否已经登录
const isLoggedIn = computed(() => {
  const hasToken = !!getToken()
  const hasUserInfo = !!(userStore.name || userStore.nickName)
  return hasToken && hasUserInfo
})

// 消息相关数据
const messages = ref([])

// 审核资料相关数据
const certificationApplications = ref([])

// 审核资料数量计算属性
const pendingCertificationCount = computed(() => {
  if (userStore.identity !== 'reviewer') {
    return 0
  }
  return certificationApplications.value.filter(app => app.status === 'pending').length
})

// 合并通知数量（消息 + 审核资料）
const totalNotificationCount = computed(() => {
  const messageCount = messages.value.filter(msg => !msg.read).length
  const certCount = pendingCertificationCount.value
  return messageCount + certCount
})

// 消息相关计算属性
const unreadMessageCount = computed(() => {
  return messages.value.filter(msg => !msg.read).length
})

const totalMessageCount = computed(() => {
  return messages.value.length
})

const recentMessages = computed(() => {
  // 显示最近5条消息
  return messages.value.slice(0, 5)
})

// 获取大学信息
const fetchUniversityInfo = async () => {
  try {
    // 检查是否是高校用户且有大学ID
    if (userStore.identity === 'university' && userStore.universityId) {
      console.log('开始获取大学信息...')
      const response = await getUniversity(userStore.universityId)
      console.log('大学信息API响应:', response)
      
      if (response && response.data) {
        universityInfo.value = response.data
        console.log('成功获取大学信息:', universityInfo.value.name)
      }
    }
  } catch (error) {
    console.error('获取大学信息失败:', error)
  }
}

// 获取审核资料数据
const fetchCertificationApplications = async () => {
  try {
    if (!isLoggedIn.value || userStore.identity !== 'reviewer') {
      console.log('用户未登录或不是审核员，跳过审核资料获取')
      certificationApplications.value = []
      return
    }
    
    console.log('开始获取审核资料...')
    const response = await listCertification({})
    console.log('审核资料API返回的原始数据:', response)
    
    if (response.rows && response.rows.length > 0) {
      console.log('审核资料列表:', response.rows)
      
      // 改进的分组逻辑：按用户ID和消息ID组合分组
      const applicationsMap = new Map()
      
      response.rows.forEach(item => {
        // 使用用户ID和消息ID的组合作为唯一标识
        const userId = item.uploadUserId || 'unknown'
        const messageId = item.messageId || 'unknown'
        const applicationKey = `${userId}_${messageId}`
        
        if (!applicationsMap.has(applicationKey)) {
          applicationsMap.set(applicationKey, {
            id: applicationKey,
            userId: userId,
            universityName: getUniversityName(item) || '未知学校',
            applicantName: item.uploadUser || '未知用户',
            submitTime: item.createTime ? new Date(item.createTime).toLocaleString() : '未知时间',
            status: 'pending', // 审核资料默认状态为待审核
            materials: []
          })
        }
        
        // 添加材料到对应的申请
        const application = applicationsMap.get(applicationKey)
        if (application) {
          application.materials.push({
            id: item.certId,
            name: item.certName || '认证资料',
            certId: item.certId
          })
        }
      })
      
      // 转换为数组
      certificationApplications.value = Array.from(applicationsMap.values())
      
      console.log('转换后的审核申请数据:', certificationApplications.value)
      console.log('待审核申请数量:', pendingCertificationCount.value)
    } else {
      certificationApplications.value = []
      console.log('未获取到审核资料数据')
    }
  } catch (error) {
    console.error('获取审核资料失败:', error)
    certificationApplications.value = []
  }
}

// 获取高校名称的辅助函数
const getUniversityName = (certification) => {
  // 优先使用uploadUser字段，如果包含高校信息
  if (certification.uploadUser && certification.uploadUser.includes('大学')) {
    return certification.uploadUser
  }
  
  // 根据toDept字段推断高校名称
  if (certification.toDept === '0') {
    return '高校认证申请'
  } else if (certification.toDept === '1') {
    return '学院认证申请'
  } else if (certification.toDept === '2') {
    return '中学认证申请'
  } else if (certification.toDept === '3') {
    return '个人认证申请'
  } else if (certification.toDept === '4') {
    return '审核员认证申请'
  }
  
  return '未知学校'
}

// 获取消息数据
const fetchMessages = async () => {
  try {
    console.log('开始获取消息...')
    console.log('登录状态:', isLoggedIn.value)
    console.log('用户信息:', {
      id: userStore.id,
      name: userStore.name,
      username: userStore.username,
      identity: userStore.identity
    })
    
    if (!isLoggedIn.value) {
      console.log('用户未登录，跳过消息获取')
      return
    }
    
    // 构建与UniversityProfile页面一致的查询参数
    const currentUser = userStore.username || userStore.name
    const currentUniversity = userStore.identity === 'university' ? 
      (universityInfo.value?.name || userStore.username || '大学用户') : 
      (userStore.name || userStore.username || '用户')
    
    const queryParams = {
      pageNum: 1,
      pageSize: 50,
      userId: userStore.id,
      userType: userStore.identity,
      userName: currentUser,
      universityName: userStore.identity === 'university' ? currentUniversity : undefined,
      toDept: getToDeptByIdentity(userStore.identity),
      toName: currentUniversity,
      toUniversity: userStore.identity === 'university' ? currentUniversity : undefined
    }
    
    console.log('消息API请求参数:', queryParams)
    
    const response = await listMessage(queryParams)
    console.log('消息API完整响应:', response)

    if (response && response.code === 200 && response.rows) {
      console.log('获取到消息数据:', response.rows)
      messages.value = response.rows.map(message => ({
        id: message.messageId,
        title: message.title,
        content: message.content,
        time: message.createTime,
        type: message.type || 'system',
        read: message.status === '1' // 将字符串状态转换为布尔值
      }))
      
      console.log('成功获取消息数量:', messages.value.length)
      console.log('未读消息数量:', unreadMessageCount.value)
    } else {
      messages.value = []
      console.log('未获取到消息数据, response:', response)
    }
  } catch (error) {
    console.error('获取消息失败:', error)
    messages.value = []
  }
}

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

// 加载所有通知数据
const loadAllNotifications = async () => {
  await fetchMessages()
  await fetchCertificationApplications()
}

// 监听登录状态变化，自动刷新通知数据
watch(isLoggedIn, (newVal) => {
  if (newVal) {
    loadAllNotifications()
  } else {
    messages.value = []
    certificationApplications.value = []
  }
})

// 页面加载时获取数据
onMounted(() => {
  updateNavFromRoute()
  fetchUniversityInfo()
  
  // 如果已登录，加载通知数据
  if (isLoggedIn.value) {
    loadAllNotifications()
  }
})

// 处理用户下拉菜单命令
const handleUserCommand = (command) => {
  if (command === 'logout') {
    handleLogout()
  } else if (command === 'profile') {
    // 根据用户身份跳转到对应的资料页面
    const identity = userInfo.value.identity || userStore.identity
    switch (identity) {
      case 'university':
        router.push('/university-profile')
        break
      case 'college':
        router.push('/college-profile')
        break
      case 'middle_school':
        router.push('/school-profile')
        break
      case 'reviewer':
        router.push('/reviewer-profile')
        break
      case 'ordinary':
        router.push('/user-profile')
        break
      default:
        router.push('/university-profile')
    }
  } else if (command === 'manage') {
    router.push('/university-manage')
    } else if (command === 'settings') {
    // 根据用户身份跳转到对应的资料页面
    const identity = userInfo.value.identity || userStore.identity
    switch (identity) {
      case 'university':
        router.push('/university-profile?activeMenu=settings')
        break
      case 'college':
        router.push('/college-profile?activeMenu=settings')
        break
      case 'middle_school':
        router.push('/school-profile?activeMenu=settings')
        break
      case 'reviewer':
        router.push('/reviewer-profile?activeMenu=settings')
        break
      case 'ordinary':
        router.push('/profile?activeMenu=settings')
        break
      default:
        router.push('/university-profile?activeMenu=settings')
    }
  }
}

// 退出登录
const handleLogout = () => {
  ElMessageBox.confirm('确定要退出登录吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    // 调用logout方法
    try {
      await userStore.logOut()
      ElMessage.success('退出登录成功')
      router.push('/login')
    } catch (error) {
      console.error('退出登录失败:', error)
      ElMessage.error('退出登录失败')
    }
  }).catch(() => {
    // 用户取消操作
  })
}

// 消息相关方法
const handleMessageCommand = (command) => {
  console.log('消息命令:', command)
}

// 处理消息点击
const handleMessageClick = async (message) => {
  try {
    // 根据消息类型处理不同的跳转逻辑
    switch (message.type) {
      case 'lecture':
        router.push('/lecture')
        break
      case 'reservation':
        router.push('/briefing')
        break
      case 'contact':
        router.push('/communication')
        break
      default:
        // 默认跳转到消息页面
        goToMessagesPage()
    }
  } catch (error) {
    console.error('处理消息点击失败:', error)
    ElMessage.error('处理消息失败')
  }
}

const goToMessagesPage = () => {
  // 根据用户身份跳转到对应的资料页面
  const identity = userInfo.value.identity || userStore.identity
  switch (identity) {
    case 'university':
      router.push('/university-profile?activeMenu=messages')
      break
    case 'college':
      router.push('/college-profile?activeMenu=messages')
      break
    case 'middle_school':
      router.push('/school-profile?activeMenu=messages')
      break
    case 'reviewer':
      router.push('/reviewer-profile?activeMenu=messages')
      break
    case 'ordinary':
      router.push('/profile?activeMenu=messages')
      break
    default:
      router.push('/university-profile?activeMenu=messages')
  }
}

// 跳转到审核员资料页面（审核功能）
const goToReviewerProfile = () => {
  router.push('/reviewer-profile?activeMenu=review')
}

// 根据用户身份获取部门代码
const getToDeptByIdentity = (identity) => {
  const deptMap = {
    'university': '0', // 高校用户
    'college': '1',    // 学院用户
    'middle_school': '2', // 中学用户
    'ordinary': '2',   // 普通用户
    'reviewer': '3'    // 审核员
  }
  return deptMap[identity] || '2'
}

const getMessageTypeText = (type) => {
  const typeMap = {
    'system': '系统',
    'notification': '通知',
    'lecture': '宣讲',
    'reservation': '预约',
    'contact': '沟通',
    'info': '资讯'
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
watch(() => route.path, (newPath, oldPath) => {
  updateNavFromRoute()
}, { immediate: true })

// 监听登录状态变化
watch(isLoggedIn, (newVal) => {
  if (newVal) {
    // 用户登录后获取消息数据
    fetchMessages()
  } else {
    // 用户退出登录后清空消息数据
    messages.value = []
  }
})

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
  
  // 如果是高校用户，先获取大学信息再获取消息
  if (userStore.identity === 'university' && userStore.universityId) {
    fetchUniversityInfo().then(() => {
      // 大学信息获取完成后获取消息
      fetchMessages()
    }).catch(error => {
      console.error('获取大学信息失败:', error)
      // 即使获取大学信息失败，也尝试获取消息
      fetchMessages()
    })
  } else {
    // 非高校用户直接获取消息
    fetchMessages()
  }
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

.message-type.lecture {
  background-color: #FFF0F6;
  color: #EB2F96;
}

.dark-mode .message-type.lecture {
  background-color: #2A0D14;
  color: #F759AB;
}

.message-type.reservation {
  background-color: #F0F5FF;
  color: #2F54EB;
}

.dark-mode .message-type.reservation {
  background-color: #131629;
  color: #597EF7;
}

.message-type.contact {
  background-color: #FFF7E6;
  color: #FA8C16;
}

.dark-mode .message-type.contact {
  background-color: #2B2111;
  color: #FFA940;
}

.message-type.info {
  background-color: #F6FFED;
  color: #52C41A;
}

.dark-mode .message-type.info {
  background-color: #162312;
  color: #73D13D;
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