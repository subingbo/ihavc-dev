<template>
  <div class="unified-auth-page">
    <div class="auth-container">
      <div class="auth-header">
        <h2>统一认证</h2>
        <p>通过学校/学院的统一认证系统进行身份验证</p>
      </div>

      <div class="auth-content">
        <!-- 身份信息展示 -->
        <div class="identity-info">
          <el-card class="info-card">
            <div class="info-item">
              <span class="label">认证类型：</span>
              <span class="value">{{ identityLabel }}</span>
            </div>
            <div v-if="organizationName" class="info-item">
              <span class="label">组织名称：</span>
              <span class="value">{{ organizationName }}</span>
            </div>
            <div v-if="organizationCode" class="info-item">
              <span class="label">组织代码：</span>
              <span class="value">{{ organizationCode }}</span>
            </div>
          </el-card>
        </div>

        <!-- 认证选项 -->
        <div class="auth-options">
          <el-card class="auth-option-card">
            <div class="auth-option" @click="startAuth('school')">
              <div class="option-icon">
                <el-icon class="icon-large"><School /></el-icon>
              </div>
              <div class="option-content">
                <h3>学校统一认证系统</h3>
                <p>使用您的学校账号密码进行登录认证</p>
              </div>
            </div>
          </el-card>

          <el-card class="auth-option-card">
            <div class="auth-option" @click="startAuth('edu')">
              <div class="option-icon">
                <el-icon class="icon-large"><OfficeBuilding /></el-icon>
              </div>
              <div class="option-content">
                <h3>教育网统一认证</h3>
                <p>使用教育网账号进行快速认证</p>
              </div>
            </div>
          </el-card>
        </div>

        <!-- 认证状态 -->
        <div v-if="authStatus" class="auth-status">
          <el-alert
            :title="authStatus.title"
            :description="authStatus.description"
            :type="authStatus.type"
            show-icon
            :closable="false"
          />
        </div>

        <!-- 操作按钮 -->
        <div class="auth-actions">
          <el-button type="primary" :loading="isLoading" @click="confirmAuth">
            确认认证
          </el-button>
          <el-button @click="backToRegister">
            返回注册
          </el-button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { School, OfficeBuilding } from '@element-plus/icons-vue'

const route = useRoute()
const router = useRouter()

// 认证状态
const isLoading = ref(false)
const selectedAuthMethod = ref('')
const authStatus = ref(null)

// 从路由参数获取信息
const identity = computed(() => route.query.identity || '')
const organizationName = computed(() => route.query.organizationName || '')
const organizationCode = computed(() => route.query.organizationCode || '')

// 身份标签映射
const identityLabel = computed(() => {
  const labels = {
    'university': '高校用户',
    'college': '学院用户',
    'school': '中学用户'
  }
  return labels[identity.value] || '未知身份'
})

// 开始认证
const startAuth = (method) => {
  selectedAuthMethod.value = method
  
  // 模拟认证准备
  authStatus.value = {
    title: '准备认证',
    description: `正在准备${method === 'school' ? '学校统一认证系统' : '教育网统一认证'}的连接...`,
    type: 'info'
  }
  
  // 模拟认证流程
  setTimeout(() => {
    authStatus.value = {
      title: '认证准备就绪',
      description: '请点击确认认证按钮继续',
      type: 'success'
    }
  }, 1000)
}

// 确认认证
const confirmAuth = async () => {
  if (!selectedAuthMethod.value) {
    ElMessage.warning('请先选择一种认证方式')
    return
  }
  
  isLoading.value = true
  
  try {
    // 模拟认证请求
    await new Promise(resolve => setTimeout(resolve, 2000))
    
    // 保存认证信息
    const authInfo = {
      identity: identity.value,
      organizationName: organizationName.value,
      organizationCode: organizationCode.value,
      authMethod: selectedAuthMethod.value,
      authenticated: true,
      authTime: new Date().toISOString()
    }
    localStorage.setItem('unifiedAuthInfo', JSON.stringify(authInfo))
    
    // 认证成功提示
    authStatus.value = {
      title: '认证成功',
      description: '您已成功通过统一认证系统验证',
      type: 'success'
    }
    
    ElMessage.success('认证成功！即将跳转到资料完善页面...')
    
    // 跳转到对应的资料页面
    setTimeout(() => {
      let redirectPath = '/user-profile'
      switch (identity.value) {
        case 'university':
          redirectPath = '/university-profile'
          break
        case 'college':
          redirectPath = '/college-profile'
          break
        case 'school':
          redirectPath = '/school-profile'
          break
      }
      router.push(redirectPath)
    }, 1500)
    
  } catch (error) {
    console.error('认证失败:', error)
    authStatus.value = {
      title: '认证失败',
      description: '认证过程中出现错误，请稍后重试',
      type: 'error'
    }
    ElMessage.error('认证失败，请稍后重试')
  } finally {
    isLoading.value = false
  }
}

// 返回注册页面
const backToRegister = () => {
  // 传递回之前填写的信息
  router.push({
    path: '/register',
    query: {
      identity: identity.value,
      organizationName: organizationName.value,
      organizationCode: organizationCode.value
    }
  })
}

// 页面加载时检查参数
onMounted(() => {
  if (!identity.value) {
    ElMessage.warning('缺少必要的认证参数')
    setTimeout(() => {
      router.push('/register')
    }, 1500)
  }
})
</script>

<style scoped>
.unified-auth-page {
  background-color: #F8F8F8;
  min-height: 100vh;
  padding: 40px 0;
}

.auth-container {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 20px;
}

.auth-header {
  text-align: center;
  margin-bottom: 40px;
}

.auth-header h2 {
  font-size: 32px;
  color: #333333;
  margin-bottom: 12px;
  font-weight: bold;
}

.auth-header p {
  font-size: 16px;
  color: #666666;
  margin: 0;
}

.auth-content {
  display: flex;
  flex-direction: column;
  gap: 30px;
}

.identity-info {
  width: 100%;
}

.info-card {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.info-item {
  display: flex;
  align-items: center;
  margin-bottom: 16px;
}

.info-item:last-child {
  margin-bottom: 0;
}

.label {
  font-weight: 600;
  color: #666666;
  width: 100px;
  flex-shrink: 0;
}

.value {
  color: #333333;
  font-size: 16px;
}

.auth-options {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.auth-option-card {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  transition: all 0.3s ease;
}

.auth-option-card:hover {
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
}

.auth-option {
  display: flex;
  align-items: center;
  padding: 20px;
  cursor: pointer;
  transition: all 0.3s ease;
  border-radius: 12px;
}

.auth-option:hover {
  background-color: #f5f7fa;
}

.option-icon {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  background-color: #f0f9ff;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 20px;
  flex-shrink: 0;
}

.icon-large {
  font-size: 32px;
  color: #409EFF;
}

.option-content h3 {
  margin: 0 0 8px 0;
  font-size: 18px;
  color: #333333;
}

.option-content p {
  margin: 0;
  font-size: 14px;
  color: #666666;
}

.auth-status {
  margin: 20px 0;
}

.auth-actions {
  display: flex;
  gap: 20px;
  justify-content: center;
  margin-top: 20px;
}

.auth-actions .el-button {
  min-width: 120px;
  height: 48px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 8px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .auth-header h2 {
    font-size: 28px;
  }
  
  .auth-option {
    flex-direction: column;
    text-align: center;
    padding: 24px;
  }
  
  .option-icon {
    margin-right: 0;
    margin-bottom: 16px;
  }
  
  .auth-actions {
    flex-direction: column;
  }
  
  .auth-actions .el-button {
    width: 100%;
  }
}

@media (max-width: 480px) {
  .unified-auth-page {
    padding: 20px 0;
  }
  
  .auth-header h2 {
    font-size: 24px;
  }
  
  .auth-header p {
    font-size: 14px;
  }
  
  .info-item {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .label {
    margin-bottom: 4px;
  }
}
</style>