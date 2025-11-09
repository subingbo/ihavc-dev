<template>
  <div class="university-manage">
    <!-- 页面标题 -->
    <div class="page-header">
      <h1 class="page-title">高校管理中心</h1>
      <p class="page-subtitle">管理直播间、开放日和宣讲活动</p>
    </div>

    <!-- 用户信息卡片 -->
    <el-card class="user-info-card" v-if="mockUserStore.universityInfo">
      <div class="user-info">
        <el-avatar
          :size="60"
          :src="mockUserStore.avatar"
          fit="cover"
        />
        <div class="info-content">
          <h3>{{ mockUserStore.nickName }}</h3>
          <p>{{ mockUserStore.universityInfo.universityName }}</p>
          <el-tag type="success">{{ mockUserStore.userTypeDisplayName }}</el-tag>
        </div>
      </div>
    </el-card>

    <!-- 管理模块选项卡 -->
    <el-card class="main-content">
      <el-tabs v-model="activeTab" type="border-card">
        <!-- 直播间管理 -->
        <el-tab-pane label="直播间管理" name="livestream">
          <template #label>
            <span class="tab-label">
              <el-icon><VideoCamera /></el-icon>
              直播间管理
            </span>
          </template>
          <LivestreamManage />
        </el-tab-pane>

        <!-- 高校开放日管理 -->
        <el-tab-pane label="高校开放日管理" name="openday">
          <template #label>
            <span class="tab-label">
              <el-icon><Calendar /></el-icon>
              高校开放日管理
            </span>
          </template>
          <OpenDayManage />
        </el-tab-pane>

        <!-- 中学宣讲管理 -->
        <el-tab-pane label="中学宣讲管理" name="lecture">
          <template #label>
            <span class="tab-label">
              <el-icon><Promotion /></el-icon>
              中学宣讲管理
            </span>
          </template>
          <LectureManage />
        </el-tab-pane>
      </el-tabs>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { VideoCamera, Calendar, Promotion } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'
import useMockUserStore from '@/store/modules/user-mock'
import LivestreamManage from './components/LivestreamManage.vue'
import OpenDayManage from './components/OpenDayManage.vue'
import LectureManage from './components/LectureManage.vue'

// 组件名称
defineOptions({
  name: 'UniversityManage'
})

// 状态管理
const mockUserStore = useMockUserStore()
const router = useRouter()
const route = useRoute()
const activeTab = ref('livestream')

// 处理查询参数设置活跃tab
const setActiveTabFromQuery = () => {
  const tabParam = route.query.tab
  if (tabParam && ['livestream', 'openday', 'lecture'].includes(tabParam)) {
    activeTab.value = tabParam
  }
}

// 页面初始化
onMounted(() => {
  // 路由守卫已经处理了权限检查，这里只需要做额外的验证
  if (!mockUserStore.isLoggedIn) {
    ElMessage.error('请先登录')
    router.push('/login')
    return
  }

  if (!mockUserStore.isUniversityRelated) {
    ElMessage.error('您没有权限访问此页面')
    // 跳转到用户对应的首页
    router.push(mockUserStore.getHomeRoute())
    return
  }

  // 处理查询参数
  setActiveTabFromQuery()
})

// 监听路由查询参数变化
watch(
  () => route.query.tab,
  (newTab) => {
    if (newTab && ['livestream', 'openday', 'lecture'].includes(newTab)) {
      activeTab.value = newTab
    }
  }
)
</script>

<style scoped>
.university-manage {
  padding: 20px;
  max-width: 1400px;
  margin: 0 auto;
  background-color: #f5f7fa;
  min-height: calc(100vh - 84px);
}

.page-header {
  text-align: center;
  margin-bottom: 30px;
}

.page-title {
  font-size: 32px;
  font-weight: 600;
  color: #FF7800;
  margin-bottom: 8px;
}

.page-subtitle {
  font-size: 16px;
  color: #7f8c8d;
  margin: 0;
}

.user-info-card {
  margin-bottom: 20px;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
}

.user-info {
  display: flex;
  align-items: center;
  gap: 20px;
}

.info-content h3 {
  margin: 0 0 8px 0;
  font-size: 18px;
  color: #FF7800;
}

.info-content p {
  margin: 0 0 8px 0;
  font-size: 16px;
  color: #7f8c8d;
}

.main-content {
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
}

.tab-label {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  font-weight: 500;
  color: #FF7800;
}

/* 橙色主题选项卡样式 */
:deep(.el-tabs--border-card > .el-tabs__header .el-tabs__item) {
  color: #666;
}

:deep(.el-tabs--border-card > .el-tabs__header .el-tabs__item.is-active) {
  color: #FF7800;
  background-color: #fff5f0;
}

:deep(.el-tabs--border-card > .el-tabs__header .el-tabs__item:hover) {
  color: #FF7800;
}

/* 选项卡内容区域样式 */
:deep(.el-tabs__content) {
  padding: 20px;
}

/* 主要按钮橙色主题 */
:deep(.el-button--primary) {
  background-color: #FF7800;
  border-color: #FF7800;
}

:deep(.el-button--primary:hover) {
  background-color: #E65C00;
  border-color: #E65C00;
}

:deep(.el-tag--success) {
  background-color: #fff5f0;
  border-color: #FF7800;
  color: #FF7800;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .university-manage {
    padding: 15px;
  }

  .page-title {
    font-size: 24px;
  }

  .user-info {
    flex-direction: column;
    text-align: center;
    gap: 15px;
  }

  .info-content {
    display: flex;
    flex-direction: column;
    align-items: center;
  }
}
</style>