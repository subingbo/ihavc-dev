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
                中学在线宣讲会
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
            <div class="search-container">
              <input
                  v-model="searchKeyword"
                  class="search-input"
                  placeholder="查大学"
                  type="text"
                  @keyup.enter="handleSearch"
              />
              <button class="search-btn" @click="handleSearch">搜索</button>
            </div>
            <span class="location">广东 [切换]</span>
            <el-icon><BellFilled /></el-icon>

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
                    <!-- 高校用户管理入口 -->
                    <el-dropdown-item
                      v-if="userStore.isUniversityRelated"
                      command="manage"
                      :icon="Setting"
                    >
                      管理中心
                    </el-dropdown-item>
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
import { BellFilled, ArrowDown, Setting } from '@element-plus/icons-vue'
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
    // 先尝试从userStore获取
    if (userStore.userInfo && Object.keys(userStore.userInfo).length > 0) {
      userInfo.value = userStore.userInfo
    } else {
      // 从localStorage获取
      const storedUserInfo = localStorage.getItem('userInfo')
      if (storedUserInfo) {
        userInfo.value = JSON.parse(storedUserInfo)
      }
    }
  } catch (error) {
    console.error('加载用户信息失败:', error)
  }
}

// 在组件挂载时加载用户信息
onMounted(() => {
  loadUserInfo()
  
  // 监听localStorage变化（简单实现）
  window.addEventListener('storage', (e) => {
    if (e.key === 'userInfo' || e.key === 'token') {
      loadUserInfo()
    }
  })
})

// 资料页面路径列表
const profilePaths = [
  '/profile',
  '/university-profile',
  '/school-profile',
  '/college-profile'
]

// 计算属性：判断是否已经登录
const isLoggedIn = computed(() => {
  return !!localStorage.getItem('token') || !!localStorage.getItem('userInfo') || userStore.isLoggedIn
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
    // 清除登录状态
    localStorage.removeItem('token')
    localStorage.removeItem('userInfo')
    
    // 清除store中的状态（使用正确的方法名）
    if (userStore && typeof userStore.mockLogout === 'function') {
      userStore.mockLogout()
    } else {
      // 手动重置用户信息
      userInfo.value = {}
    }

    ElMessage.success('退出登录成功')
    router.push('/login')
  }).catch(() => {
    // 用户取消操作
  })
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

  // 从本地存储加载用户信息
  const savedUserInfo = localStorage.getItem('userInfo')
  if (savedUserInfo) {
    userInfo.value = JSON.parse(savedUserInfo)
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
  width: 1200px;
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
</style>