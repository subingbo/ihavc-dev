

<template>
  <div class="home-page">
    <!-- 页面标题 -->
    <div class="page-header">
      <h1 class="page-title">欢迎访问升学资讯网</h1>
    </div>

    <!-- 主要内容 -->
    <div class="welcome-section">
      <div class="welcome-card">
        <h2>探索大学，规划未来</h2>
        <p>我们为您提供最全面的大学信息和升学指导</p>

        <div class="quick-links">
          <router-link to="/university" class="quick-link">
            <div class="link-icon">🎓</div>
            <h3>高校库</h3>
            <p>查询全国高校信息</p>
          </router-link>

          <router-link to="/contact" class="quick-link contact-link">
            <div class="link-icon">💬</div>
            <h3>高校沟通</h3>
            <p>直接与招生老师交流</p>
            <span class="live-badge">实时排队</span>
          </router-link>

          <router-link to="/briefing" class="quick-link">
            <div class="link-icon">📢</div>
            <h3>宣讲会</h3>
            <p>获取最新宣讲会信息</p>
          </router-link>

          <router-link to="/school" class="quick-link">
            <div class="link-icon">📚</div>
            <h3>中学库</h3>
            <p>查询广东省中学信息</p>
          </router-link>

          <div class="quick-link" @click="forceJump">
            <div class="link-icon">📰</div>
            <h3>资讯中心</h3>
          </div>
          </div>
      </div>
    </div>
  </div>
</template>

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

<script setup>
// 首页逻辑
</script>

<style scoped>

/* 页面基础样式 */
.home-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 60vh;
}

/* 页面标题 */
.page-header {
  background-color: white;
  padding: 24px 0;
  margin-bottom: 32px;
  border-bottom: 1px solid #E5E5E5;
}

.page-title {
  font-size: 32px;
  font-weight: bold;
  color: #333333;
  margin: 0;
  text-align: center;
}

/* 欢迎区域 */
.welcome-section {
  display: flex;
  justify-content: center;
  padding: 0 16px;
}

.welcome-card {
  background-color: white;
  border-radius: 12px;
  padding: 48px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  text-align: center;
  max-width: 800px;
  width: 100%;
}

.welcome-card h2 {
  font-size: 28px;
  color: #333333;
  margin-bottom: 16px;
}

.welcome-card p {
  font-size: 18px;
  color: #666666;
  margin-bottom: 48px;
}

/* 快速链接 */
.quick-links {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 24px;
  margin-top: 32px;
}

.quick-link {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 32px 24px;
  background-color: #F8F8F8;
  border-radius: 8px;
  text-decoration: none;
  transition: all 0.3s ease;
  cursor: pointer;
}

.quick-link:hover:not(.disabled) {
  background-color: #FF7800;
  color: white;
  transform: translateY(-4px);
  box-shadow: 0 8px 16px rgba(255, 120, 0, 0.2);
}

.quick-link.disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.link-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

.quick-link h3 {
  font-size: 20px;
  font-weight: bold;
  margin-bottom: 8px;
  color: #333333;
}

.quick-link:hover:not(.disabled) h3 {
  color: white;
}

.quick-link p {
  font-size: 14px;
  color: #666666;
  margin: 0;
}

.quick-link:hover:not(.disabled) p {
  color: rgba(255, 255, 255, 0.9);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .welcome-card {
    padding: 32px 24px;
  }

  .welcome-card h2 {
    font-size: 24px;
  }

  .welcome-card p {
    font-size: 16px;
  }

  .quick-links {
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
    gap: 16px;
  }

  .quick-link {
    padding: 24px 16px;
  }

  .link-icon {
    font-size: 36px;
  }

  .quick-link h3 {
    font-size: 18px;
  }
}

@media (max-width: 480px) {
  .page-title {
    font-size: 28px;
  }

  .welcome-card {
    padding: 24px 16px;
  }

  .quick-links {
    grid-template-columns: 1fr;
  }
}
</style>