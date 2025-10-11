<template>
  <div class="not-found">
    <div class="content">
      <div class="error-image">
        <img
          src="@/assets/404_images/404.png"
          alt="404 Error"
          class="main-image"
        />
        <img
          src="@/assets/404_images/404_cloud.png"
          alt="Cloud"
          class="cloud-image"
        />
      </div>

      <div class="error-content">
        <h1 class="error-title">404</h1>
        <h2 class="error-subtitle">抱歉，您访问的页面不存在</h2>
        <p class="error-description">
          可能是因为页面已删除、URL地址错误或者页面暂时不可用
        </p>

        <div class="action-buttons">
          <button class="back-btn" @click="goBack">
            <el-icon><ArrowLeft /></el-icon>
            返回上页
          </button>
          <button class="home-btn" @click="goHome">
            <el-icon><HomeFilled /></el-icon>
            回到首页
          </button>
        </div>

        <div class="quick-links">
          <h3>您可能在寻找：</h3>
          <div class="links-grid">
            <router-link to="/university" class="quick-link">
              <el-icon><School /></el-icon>
              <span>高校库</span>
            </router-link>
            <router-link to="/school" class="quick-link">
              <el-icon><Reading /></el-icon>
              <span>中学库</span>
            </router-link>
            <router-link to="/briefing" class="quick-link">
              <el-icon><VideoCameraFilled /></el-icon>
              <span>直播平台</span>
            </router-link>
            <router-link to="/lecture" class="quick-link">
              <el-icon><Document /></el-icon>
              <span>在线宣讲</span>
            </router-link>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'

const router = useRouter()

const goBack = () => {
  // 如果有历史记录，返回上一页
  if (window.history.length > 1) {
    router.go(-1)
  } else {
    // 否则回到首页
    goHome()
  }
}

const goHome = () => {
  router.push('/')
}
</script>

<style scoped>
.not-found {
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
  font-family: 'Noto Sans SC', sans-serif;
}

.content {
  text-align: center;
  max-width: 600px;
  width: 100%;
}

.error-image {
  position: relative;
  margin-bottom: 40px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.main-image {
  width: 300px;
  height: auto;
  max-width: 100%;
  filter: drop-shadow(0 10px 30px rgba(0, 0, 0, 0.2));
  animation: float 3s ease-in-out infinite;
}

.cloud-image {
  position: absolute;
  width: 80px;
  height: auto;
  opacity: 0.8;
  animation: float 4s ease-in-out infinite reverse;
}

.cloud-image:nth-child(2) {
  top: -20px;
  right: 100px;
  animation-delay: 1s;
}

.cloud-image:nth-child(3) {
  bottom: -20px;
  left: 80px;
  animation-delay: 2s;
}

@keyframes float {
  0%, 100% {
    transform: translateY(0px);
  }
  50% {
    transform: translateY(-20px);
  }
}

.error-content {
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
  border-radius: 20px;
  padding: 40px;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
}

.error-title {
  font-size: 72px;
  font-weight: 800;
  color: #e74c3c;
  margin: 0 0 16px 0;
  text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
  background: linear-gradient(45deg, #e74c3c, #c0392b);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.error-subtitle {
  font-size: 28px;
  font-weight: 600;
  color: #2c3e50;
  margin: 0 0 16px 0;
}

.error-description {
  font-size: 16px;
  color: #7f8c8d;
  line-height: 1.6;
  margin: 0 0 32px 0;
  max-width: 400px;
  margin-left: auto;
  margin-right: auto;
}

.action-buttons {
  display: flex;
  gap: 16px;
  justify-content: center;
  margin-bottom: 40px;
  flex-wrap: wrap;
}

.back-btn,
.home-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  border: none;
  border-radius: 25px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
}

.back-btn {
  background: rgba(255, 255, 255, 0.9);
  color: #34495e;
  border: 2px solid #bdc3c7;
}

.back-btn:hover {
  background: #ffffff;
  border-color: #95a5a6;
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.home-btn {
  background: linear-gradient(45deg, #3498db, #2980b9);
  color: white;
  border: 2px solid transparent;
}

.home-btn:hover {
  background: linear-gradient(45deg, #2980b9, #21618c);
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(52, 152, 219, 0.4);
}

.quick-links {
  text-align: left;
}

.quick-links h3 {
  font-size: 18px;
  color: #2c3e50;
  margin: 0 0 20px 0;
  text-align: center;
}

.links-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
  gap: 12px;
}

.quick-link {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  padding: 16px 12px;
  background: rgba(255, 255, 255, 0.8);
  border: 1px solid #e8f4f8;
  border-radius: 12px;
  text-decoration: none;
  color: #34495e;
  transition: all 0.3s ease;
}

.quick-link:hover {
  background: #ffffff;
  border-color: #3498db;
  color: #3498db;
  transform: translateY(-4px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
}

.quick-link .el-icon {
  font-size: 24px;
  margin-bottom: 4px;
}

.quick-link span {
  font-size: 14px;
  font-weight: 500;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .not-found {
    padding: 40px 20px;
  }

  .main-image {
    width: 240px;
  }

  .error-content {
    padding: 30px 20px;
  }

  .error-title {
    font-size: 56px;
  }

  .error-subtitle {
    font-size: 24px;
  }

  .error-description {
    font-size: 14px;
  }

  .action-buttons {
    flex-direction: column;
    align-items: center;
  }

  .back-btn,
  .home-btn {
    width: 200px;
    justify-content: center;
  }

  .links-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 480px) {
  .error-title {
    font-size: 48px;
  }

  .error-subtitle {
    font-size: 20px;
  }

  .links-grid {
    grid-template-columns: 1fr;
  }
}
</style>