<template>
  <div class="login-page">
    <!-- 页面标题 -->
    <div class="page-header">
      <h1 class="page-title">用户登录</h1>
    </div>

    <!-- 登录内容 -->
    <div class="login-section">
      <div class="login-card">
        <div class="login-header">
          <h2>欢迎回来</h2>
          <p>选择您的身份登录系统</p>
        </div>

        <!-- 身份选择按钮 -->
        <div class="identity-buttons">
          <div
              class="identity-button"
              :class="{ active: selectedIdentity === 'university' }"
              @click="selectIdentity('university')"
          >
            <div class="button-icon">
              <el-icon><School /></el-icon>
            </div>
            <div class="button-content">
              <h3>大学登录</h3>
              <p>高校招生团队入口</p>
            </div>
          </div>

          <div
              class="identity-button"
              :class="{ active: selectedIdentity === 'college' }"
              @click="selectIdentity('college')"
          >
            <div class="button-icon">
              <el-icon><OfficeBuilding /></el-icon>
            </div>
            <div class="button-content">
              <h3>学院登录</h3>
              <p>学院招生团队入口</p>
            </div>
          </div>

          <div
              class="identity-button"
              :class="{ active: selectedIdentity === 'school' }"
              @click="selectIdentity('school')"
          >
            <div class="button-icon">
              <el-icon><Reading /></el-icon>
            </div>
            <div class="button-content">
              <h3>中学登录</h3>
              <p>中学教师团队入口</p>
            </div>
          </div>

          <div
              class="identity-button"
              :class="{ active: selectedIdentity === 'individual' }"
              @click="selectIdentity('individual')"
          >
            <div class="button-icon">
              <el-icon><User /></el-icon>
            </div>
            <div class="button-content">
              <h3>个人登录</h3>
              <p>学生/家长入口</p>
            </div>
          </div>
        </div>

        <el-form
            ref="loginFormRef"
            :model="loginForm"
            :rules="rules"
            class="login-form"
            @submit.prevent="handleLogin"
        >
          <!-- 用户名/邮箱 -->
          <div class="form-item">
            <el-input
                v-model="loginForm.username"
                placeholder="请输入用户名或邮箱地址"
                prefix-icon="User"
                clearable
                @keyup.enter="handleLogin"
                class="login-input-username"
            />
          </div>

          <!-- 密码 -->
          <div class="form-item">
            <el-input
                v-model="loginForm.password"
                type="password"
                placeholder="请输入密码"
                prefix-icon="Lock"
                show-password
                clearable
                @keyup.enter="handleLogin"
            />
          </div>

          <!-- 记住密码和自动登录 -->
          <div class="login-options">
            <el-checkbox v-model="loginForm.rememberMe">记住密码</el-checkbox>
            <el-checkbox v-model="loginForm.autoLogin">自动登录</el-checkbox>
          </div>

          <!-- 忘记密码 -->
          <div class="forgot-password">
            <el-link type="primary" :underline="false" @click="handleForgotPassword">
              忘记密码？
            </el-link>
          </div>

          <!-- 登录按钮 -->
          <div class="form-item">
            <el-button
                type="primary"
                class="login-btn"
                :loading="loading"
                @click="handleLogin"
                :disabled="!selectedIdentity"
            >
              立即登录
            </el-button>
          </div>
        </el-form>

        <!-- 注册链接 -->
        <div class="register-link">
          <span>还没有账户？</span>
          <router-link to="/register" class="link-text">立即注册</router-link>
        </div>

        <!-- 返回首页链接 -->
        <div class="back-to-home">
          <router-link to="/" class="link-text">返回首页</router-link>
        </div>

        <!-- 第三方登录 -->
        <div class="third-party-login">
          <div class="divider">
            <span>或使用其他方式登录</span>
          </div>
          <div class="social-login">
            <el-button class="social-btn wechat-btn" @click="handleWechatLogin">
              <svg class="social-icon" viewBox="0 0 24 24" fill="#07C160">
                <path d="M8.691 2.188C3.891 2.188 0 5.476 0 9.53c0 2.212 1.17 4.203 3.002 5.55a.59.59 0 0 1 .213.665l-.39 1.48c-.019.07-.048.141-.048.213 0 .163.13.295.29.295a.326.326 0 0 0 .167-.054l1.903-1.114a.864.864 0 0 1 .717-.098 10.16 10.16 0 0 0 2.837.403c.276 0 .543-.027.811-.05-.857-2.578.157-4.972 1.932-6.446 1.703-1.415 4.882-1.786 7.267-.736-.847-3.206-4.468-5.647-8.91-5.647zM5.785 5.991c.642 0 1.162.529 1.162 1.18 0 .652-.52 1.18-1.162 1.18-.642 0-1.162-.528-1.162-1.18 0-.651.52-1.18 1.162-1.18zm5.813 0c.642 0 1.162.529 1.162 1.18 0 .652-.52 1.18-1.162 1.18-.642 0-1.162-.528-1.162-1.18 0-.651.52-1.18 1.162-1.18zm5.34 2.867c-1.797-.052-3.746.512-5.28 1.786-1.72 1.428-2.687 3.72-1.78 6.22.942 2.453 3.666 4.229 6.884 4.229.826 0 1.622-.12 2.361-.336a.722.722 0 0 1 .598.082l1.584.926a.272.272 0 0 0 .14.047c.134 0 .24-.111.24-.247 0-.06-.023-.12-.038-.177l-.327-1.233a.582.582 0 0 1-.023-.156.49.49 0 0 1 .201-.398C23.024 18.48 24 16.82 24 14.98c0-3.21-2.931-5.837-6.656-6.088V8.89c-.135-.01-.27-.027-.407-.03zm-2.53 3.274c.535 0 .969.44.969.982 0 .542-.434.982-.969.982s-.969-.44-.969-.982c0-.542.434-.982.969-.982zm4.844 0c.535 0 .969.44.969.982 0 .542-.434.982-.969.982s-.969-.44-.969-.982c0-.542.434-.982.969-.982z"/>
              </svg>
              微信登录
            </el-button>
            <el-button class="social-btn qq-btn" @click="handleQQLogin">
              <svg class="social-icon" viewBox="0 0 24 24" fill="#12B7F5">
                <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 3c1.66 0 3 1.34 3 3s-1.34 3-3 3-3-1.34-3-3 1.34-3 3-3zm0 14.2c-2.5 0-4.71-1.28-6-3.22.03-1.99 4-3.08 6-3.08 1.99 0 5.97 1.09 6 3.08-1.29 1.94-3.5 3.22-6 3.22z"/>
              </svg>
              QQ登录
            </el-button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { useRouter } from 'vue-router'
import {
  School,
  OfficeBuilding,
  Reading,
  User,
  Lock
} from '@element-plus/icons-vue'

const router = useRouter()

// 表单引用
const loginFormRef = ref()

// 加载状态
const loading = ref(false)

// 选中的身份
const selectedIdentity = ref('')

// 表单数据
const loginForm = reactive({
  username: '',
  password: '',
  rememberMe: false,
  autoLogin: false
})

// 表单验证规则
const rules = reactive({
  username: [
    { required: true, message: '请输入用户名或邮箱', trigger: 'blur' },
    { min: 2, max: 50, message: '长度在 2 到 50 个字符', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, message: '密码长度不能少于6位', trigger: 'blur' }
  ]
})

// 选择身份
const selectIdentity = (identity) => {
  selectedIdentity.value = identity
}

// 计算身份对应的重定向路径
const getRedirectPath = () => {
  switch (selectedIdentity.value) {
    case 'university':
      return '/university-profile'
    case 'college':
      return '/college-profile'
    case 'school':
      return '/school-profile'
    case 'individual':
      return '/profile'
    default:
      return '/profile'
  }
}

// 登录处理
const handleLogin = async () => {
  if (!selectedIdentity.value) {
    ElMessage.warning('请选择登录身份')
    return
  }

  if (!loginFormRef.value) return

  try {
    await loginFormRef.value.validate()
    loading.value = true

    // 判断输入的是用户名还是邮箱
    const isEmail = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(loginForm.username)
    const loginData = {
      [isEmail ? 'email' : 'username']: loginForm.username,
      password: loginForm.password,
      rememberMe: loginForm.rememberMe,
      autoLogin: loginForm.autoLogin,
      identity: selectedIdentity.value
    }

    console.log('登录信息：', loginData)

    // 模拟登录请求
    setTimeout(() => {
      loading.value = false

      // 模拟登录成功
      if (loginForm.username && loginForm.password) {
        ElMessage.success('登录成功！')

        // 保存登录状态
        if (loginForm.rememberMe) {
          localStorage.setItem('rememberMe', 'true')
          localStorage.setItem('username', loginForm.username)
        } else {
          localStorage.removeItem('rememberMe')
          localStorage.removeItem('username')
        }

        // 保存身份信息
        localStorage.setItem('userIdentity', selectedIdentity.value)

        // 根据身份跳转到对应的资料页面
        const redirectPath = getRedirectPath()
        console.log('跳转路径:', redirectPath)
        router.push(redirectPath)
      } else {
        ElMessage.error('用户名或密码错误')
      }
    }, 1500)

  } catch (error) {
    console.log('表单验证失败:', error)
  }
}

// 忘记密码处理
const handleForgotPassword = () => {
  ElMessage.info('密码重置功能开发中...')
}

// 微信登录处理
const handleWechatLogin = () => {
  ElMessage.info('微信登录功能开发中...')
}

// QQ登录处理
const handleQQLogin = () => {
  ElMessage.info('QQ登录功能开发中...')
}

// 页面加载时检查记住的登录信息
onMounted(() => {
  const rememberMe = localStorage.getItem('rememberMe')
  const savedUsername = localStorage.getItem('username')

  if (rememberMe === 'true' && savedUsername) {
    loginForm.rememberMe = true
    loginForm.username = savedUsername
  }
})
</script>

<style scoped>
/* 页面基础样式 */
.login-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 80vh;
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

/* 登录区域 */
.login-section {
  display: flex;
  justify-content: center;
  padding: 0 16px 48px;
}

.login-card {
  background-color: white;
  border-radius: 12px;
  padding: 48px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  max-width: 500px;
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
  flex-direction: column;
}

/* 登录头部 */
.login-header {
  text-align: center;
  margin-bottom: 40px;
}

.login-header h2 {
  font-size: 28px;
  color: #333333;
  margin-bottom: 12px;
  font-weight: bold;
}

.login-header p {
  font-size: 16px;
  color: #666666;
  margin: 0;
}

/* 身份选择按钮 */
.identity-buttons {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
  margin-bottom: 32px;
  width: 100%;
}

.identity-button {
  display: flex;
  align-items: center;
  padding: 16px;
  border: 2px solid #E5E5E5;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  background-color: #fafafa;
}

.identity-button:hover {
  border-color: #FF7800;
  background-color: rgba(255, 120, 0, 0.05);
  transform: translateY(-2px);
}

.identity-button.active {
  border-color: #FF7800;
  background-color: rgba(255, 120, 0, 0.1);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.2);
}

.button-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  background-color: white;
  border-radius: 8px;
  margin-right: 12px;
  flex-shrink: 0;
}

.identity-button.active .button-icon {
  background-color: #FF7800;
  color: white;
}

.button-icon .el-icon {
  font-size: 20px;
}

.button-content h3 {
  font-size: 14px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 4px 0;
}

.button-content p {
  font-size: 12px;
  color: #666666;
  margin: 0;
}

.identity-button.active .button-content h3 {
  color: #FF7800;
}

/* 表单样式 */
.login-form {
  margin-bottom: 24px;
  width: 100%;
}

.form-item {
  margin-bottom: 20px;
}

.login-input-username {
  margin-bottom: 16px;
}

:deep(.el-form-item__label) {
  font-weight: 600;
  color: #333333;
}

:deep(.el-input__wrapper) {
  border-radius: 8px;
  padding: 12px 16px;
}

:deep(.el-input__inner) {
  font-size: 16px;
}

/* 登录选项 */
.login-options {
  display: flex;
  justify-content: space-between;
  margin-bottom: 16px;
  padding: 0 8px;
}

:deep(.el-checkbox__label) {
  font-size: 14px;
  color: #666666;
}

/* 忘记密码 */
.forgot-password {
  text-align: right;
  margin-bottom: 24px;
  padding: 0 8px;
}

:deep(.el-link--primary) {
  color: #FF7800;
  font-size: 14px;
}

:deep(.el-link--primary:hover) {
  color: #FF6600;
}

:deep(.el-form-item) {
  justify-content: center;
  align-items: center;
}

/* 登录按钮 */
.login-btn {
  width: 100%;
  height: 48px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 8px;
  background-color: #FF7800;
  border-color: #FF7800;
  transition: all 0.3s ease;
  margin: auto;
}

.login-btn:hover:not(:disabled) {
  background-color: #FF6600;
  border-color: #FF6600;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.3);
}

.login-btn:disabled {
  background-color: #cccccc;
  border-color: #cccccc;
  cursor: not-allowed;
  transform: none;
  box-shadow: none;
}

/* 注册链接 */
.register-link {
  text-align: center;
  font-size: 14px;
  color: #666666;
  margin-bottom: 16px;
}

/* 返回首页链接 */
.back-to-home {
  text-align: center;
  font-size: 14px;
  color: #666666;
  margin-bottom: 32px;
}

.link-text {
  color: #FF7800;
  text-decoration: none;
  font-weight: 600;
  margin-left: 4px;
  transition: color 0.3s ease;
}

.link-text:hover {
  color: #FF6600;
  text-decoration: underline;
}

/* 第三方登录 */
.third-party-login {
  border-top: 1px solid #E5E5E5;
  padding-top: 24px;
  width: 100%;
}

.divider {
  text-align: center;
  position: relative;
  margin-bottom: 24px;
}

.divider::before {
  content: '';
  position: absolute;
  top: 50%;
  left: 0;
  right: 0;
  height: 1px;
  background-color: #E5E5E5;
  z-index: 1;
}

.divider span {
  background-color: white;
  padding: 0 16px;
  color: #999999;
  font-size: 14px;
  position: relative;
  z-index: 2;
}

.social-login {
  display: flex;
  gap: 16px;
  justify-content: center;
}

.social-btn {
  flex: 1;
  height: 44px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  border: 1px solid #E5E5E5;
  background-color: white;
  color: #666666;
  transition: all 0.3s ease;
}

.social-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.wechat-btn:hover {
  background-color: #F0F9F0;
  border-color: #07C160;
  color: #07C160;
}

.qq-btn:hover {
  background-color: #F0F8FF;
  border-color: #12B7F5;
  color: #12B7F5;
}

.social-icon {
  width: 18px;
  height: 18px;
  margin-right: 8px;
  vertical-align: middle;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .login-card {
    padding: 32px 24px;
  }

  .login-header h2 {
    font-size: 24px;
  }

  .login-header p {
    font-size: 14px;
  }

  .page-title {
    font-size: 28px;
  }

  .identity-buttons {
    grid-template-columns: 1fr;
    gap: 12px;
  }

  .identity-button {
    padding: 12px;
  }

  .button-icon {
    width: 36px;
    height: 36px;
    margin-right: 10px;
  }

  .button-icon .el-icon {
    font-size: 18px;
  }

  :deep(.el-form-item__label) {
    font-size: 14px;
  }

  :deep(.el-input__inner) {
    font-size: 14px;
  }

  .login-options {
    flex-direction: column;
    gap: 12px;
  }

  .social-login {
    flex-direction: column;
  }

  .social-btn {
    width: 100%;
  }
}

@media (max-width: 480px) {
  .login-card {
    padding: 24px 16px;
    margin: 0 8px;
  }

  .page-title {
    font-size: 24px;
  }

  .form-item {
    margin-bottom: 16px;
  }

  .login-btn {
    height: 44px;
    font-size: 15px;
  }

  .identity-button {
    flex-direction: column;
    text-align: center;
    padding: 16px 12px;
  }

  .button-icon {
    margin-right: 0;
    margin-bottom: 8px;
  }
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

:deep(.el-form-item.is-error .el-input__wrapper) {
  border-color: #F56C6C;
  box-shadow: 0 0 0 1px rgba(245, 108, 108, 0.2) inset;
}

:deep(.el-form-item.is-success .el-input__wrapper) {
  border-color: #67C23A;
  box-shadow: 0 0 0 1px rgba(103, 194, 58, 0.2) inset;
}

:deep(.el-checkbox__input.is-checked .el-checkbox__inner) {
  background-color: #FF7800;
  border-color: #FF7800;
}

:deep(.el-checkbox__input.is-checked+.el-checkbox__label) {
  color: #FF7800;
}
</style>