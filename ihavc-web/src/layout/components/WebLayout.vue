<template>
  <div class="web-layout" :class="{ 'dark-mode': isDarkMode }">
    <!-- 头部导航 -->
    <header class="header">
      <div class="container">
        <div class="header-content">
          <div class="header-left">
            <div class="logo">
              <img
                  class="logo-img"
                  src="https://lh3.googleusercontent.com/aida-public/AB6AXuBmbpyxtjllUfRN48Ylc60GF4ZJQ_PZzaGMGOwhj4a9naZB3iPABoAJ26mO_EGIaPk8FCmc-7DzOv_oyXCkC7Ha1PM7pXisRfccmUWj9AmiAXbM9CsvG8iI0iL1FxzMPi4s_RvT7SsR-D7ysF9OWMMuRt9rkvwmH6AWlhP2BQseWzIkTpFppCSPqgbznu9rmMDNeLACSuKCTEFJHYF0_FgJ35YtahQxCKO9pcpGg04E1-XF4KOC-CInCGL-o4yG6m2B2qEf33gVSafV"
                  alt="Logo"
              />
            </div>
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
                直播
              </router-link>
              <div
                  class="nav-link"
                  style="cursor:pointer"
                  :class="{ active: currentNav === 'news' }"

                  @click="setCurrentNav('news');forceJump()"
              >
                在线宣讲
              </div>
            </nav>
          </div>
          <div class="header-right">
            <div class="search-container">
              <input
                  v-model="searchKeyword"
                  class="search-input"
                  placeholder="查大学、查专业、问报考"
                  type="text"
                  @keyup.enter="handleSearch"
              />
              <button class="search-btn" @click="handleSearch">搜索</button>
            </div>
            <span class="location">广东 [切换]</span>
            <el-icon><BellFilled /></el-icon>
            <button class="login-btn" @click="handleLogin">登录/注册</button>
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
import { useRoute } from 'vue-router'

const route = useRoute()

// 响应式数据
const isDarkMode = ref(false)
const currentNav = ref('home')
const searchKeyword = ref('')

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

const handleLogin = () => {
  console.log('登录/注册')
}

onMounted(() => {
  updateNavFromRoute()
})
</script>

<script>
export default{
methods:{

forceJump()
{
window.location.assign('/message-center.html')
console.log("11")
}
}
}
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
  background-color: #18181b;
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

.logo-img {
  height: 32px;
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
  padding: 8px 16px;
  color: #FF7800;
  border: 1px solid #FF7800;
  border-radius: 4px;
  background: transparent;
  cursor: pointer;
  transition: all 0.3s ease;
}

.login-btn:hover {
  background-color: #FF7800;
  color: white;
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
