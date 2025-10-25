<template>
  <div class="register-page">
    <!-- 页面标题 -->
    <div class="page-header">
      <h1 class="page-title">用户注册</h1>
    </div>

    <!-- 注册内容 -->
    <div class="register-section">
      <div class="register-card">
        <div class="register-header">
          <h2>创建新账户</h2>
          <p>选择您的身份并填写信息完成注册</p>
        </div>

        <!-- 身份选择按钮 -->
        <div class="identity-buttons">
          <div
              class="identity-button"
              :class="{ active: registerForm.identity === 'university' }"
              @click="selectIdentity('university')"
          >
            <div class="button-icon">
              <el-icon><School /></el-icon>
            </div>
            <div class="button-content">
              <h3>大学注册</h3>
              <p>高校招生团队</p>
            </div>
          </div>

          <div
              class="identity-button"
              :class="{ active: registerForm.identity === 'college' }"
              @click="selectIdentity('college')"
          >
            <div class="button-icon">
              <el-icon><OfficeBuilding /></el-icon>
            </div>
            <div class="button-content">
              <h3>学院注册</h3>
              <p>学院招生团队</p>
            </div>
          </div>

          <div
              class="identity-button"
              :class="{ active: registerForm.identity === 'school' }"
              @click="selectIdentity('school')"
          >
            <div class="button-icon">
              <el-icon><Reading /></el-icon>
            </div>
            <div class="button-content">
              <h3>中学注册</h3>
              <p>中学教师团队</p>
            </div>
          </div>

          <div
              class="identity-button"
              :class="{ active: registerForm.identity === 'individual' }"
              @click="selectIdentity('individual')"
          >
            <div class="button-icon">
              <el-icon><User /></el-icon>
            </div>
            <div class="button-content">
              <h3>个人注册</h3>
              <p>学生/家长</p>
            </div>
          </div>
        </div>

        <el-form
            ref="registerFormRef"
            :model="registerForm"
            :rules="rules"
            label-width="100px"
            class="register-form"
            @submit.prevent="handleSubmit"
        >
          <!-- 用户名 -->
          <el-form-item label="用户名" prop="username">
            <el-input
                v-model="registerForm.username"
                placeholder="请输入用户名"
                prefix-icon="User"
                clearable
            />
          </el-form-item>

          <!-- 邮箱 -->
          <el-form-item label="邮箱" prop="email">
            <el-input
                v-model="registerForm.email"
                type="email"
                placeholder="请输入邮箱地址"
                prefix-icon="Message"
                clearable
            />
          </el-form-item>

          <!-- 根据身份显示额外字段 -->
          <template v-if="registerForm.identity === 'university'">
            <el-form-item label="高校名称" prop="organizationName">
              <el-input
                  v-model="registerForm.organizationName"
                  placeholder="请输入高校名称"
                  prefix-icon="School"
                  clearable
              />
            </el-form-item>
            <el-form-item label="高校代码" prop="organizationCode">
              <el-input
                  v-model="registerForm.organizationCode"
                  placeholder="请输入高校代码"
                  prefix-icon="Document"
                  clearable
              />
            </el-form-item>
          </template>

          <template v-else-if="registerForm.identity === 'college'">
            <el-form-item label="学院名称" prop="organizationName">
              <el-input
                  v-model="registerForm.organizationName"
                  placeholder="请输入学院名称"
                  prefix-icon="OfficeBuilding"
                  clearable
              />
            </el-form-item>
            <el-form-item label="学院代码" prop="organizationCode">
              <el-input
                  v-model="registerForm.organizationCode"
                  placeholder="请输入学院代码"
                  prefix-icon="Document"
                  clearable
              />
            </el-form-item>
          </template>

          <template v-else-if="registerForm.identity === 'school'">
            <el-form-item label="中学名称" prop="organizationName">
              <el-input
                  v-model="registerForm.organizationName"
                  placeholder="请输入中学名称"
                  prefix-icon="Reading"
                  clearable
              />
            </el-form-item>
            <el-form-item label="学校代码" prop="organizationCode">
              <el-input
                  v-model="registerForm.organizationCode"
                  placeholder="请输入学校代码"
                  prefix-icon="Document"
                  clearable
              />
            </el-form-item>
          </template>

          <!-- 密码 -->
          <el-form-item label="密码" prop="password">
            <el-input
                v-model="registerForm.password"
                type="password"
                placeholder="请输入密码"
                prefix-icon="Lock"
                show-password
                clearable
            />
          </el-form-item>

          <!-- 确认密码 -->
          <el-form-item label="确认密码" prop="confirmPassword">
            <el-input
                v-model="registerForm.confirmPassword"
                type="password"
                placeholder="请再次输入密码"
                prefix-icon="Lock"
                show-password
                clearable
            />
          </el-form-item>

          <!-- 提交按钮 -->
          <el-form-item>
            <el-button
                type="primary"
                class="register-btn"
                :loading="loading"
                @click="handleSubmit"
                :disabled="!registerForm.identity"
            >
              立即注册
            </el-button>
          </el-form-item>
        </el-form>

        <!-- 登录链接 -->
        <div class="login-link">
          <span>已有账户？</span>
          <router-link to="/login" class="link-text">立即登录</router-link>
        </div>

        <!-- 返回首页链接 -->
        <div class="back-to-home">
          <router-link to="/" class="link-text">返回首页</router-link>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { useRouter } from 'vue-router'
import {
  School,
  OfficeBuilding,
  Reading,
  User,
  Message,
  Document,
  Lock
} from '@element-plus/icons-vue'

// 路由实例
const router = useRouter()

// 表单引用
const registerFormRef = ref()

// 加载状态
const loading = ref(false)

// 表单数据
const registerForm = reactive({
  username: '',
  email: '',
  identity: '',
  organizationName: '',
  organizationCode: '',
  password: '',
  confirmPassword: ''
})

// 选择身份
const selectIdentity = (identity) => {
  registerForm.identity = identity
  // 清空组织相关字段
  registerForm.organizationName = ''
  registerForm.organizationCode = ''
}

// 计算身份对应的重定向路径
const getRedirectPath = () => {
  switch (registerForm.identity) {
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

// 密码验证器
const validatePassword = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请输入密码'))
  } else if (value.length < 6) {
    callback(new Error('密码长度不能少于6位'))
  } else {
    callback()
  }
}

// 确认密码验证器
const validateConfirmPassword = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请再次输入密码'))
  } else if (value !== registerForm.password) {
    callback(new Error('两次输入密码不一致'))
  } else {
    callback()
  }
}

// 组织名称验证器
const validateOrganizationName = (rule, value, callback) => {
  if ((registerForm.identity === 'university' || registerForm.identity === 'college' || registerForm.identity === 'school') && !value) {
    callback(new Error('请输入组织名称'))
  } else {
    callback()
  }
}

// 组织代码验证器
const validateOrganizationCode = (rule, value, callback) => {
  if ((registerForm.identity === 'university' || registerForm.identity === 'college' || registerForm.identity === 'school') && !value) {
    callback(new Error('请输入组织代码'))
  } else {
    callback()
  }
}

// 表单验证规则
const rules = reactive({
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { min: 2, max: 20, message: '用户名长度在 2 到 20 个字符', trigger: 'blur' }
  ],
  email: [
    { required: true, message: '请输入邮箱地址', trigger: 'blur' },
    { type: 'email', message: '请输入正确的邮箱地址', trigger: 'blur' }
  ],
  identity: [
    { required: true, message: '请选择身份', trigger: 'change' }
  ],
  organizationName: [
    { validator: validateOrganizationName, trigger: 'blur' }
  ],
  organizationCode: [
    { validator: validateOrganizationCode, trigger: 'blur' }
  ],
  password: [
    { required: true, validator: validatePassword, trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, validator: validateConfirmPassword, trigger: 'blur' }
  ]
})

// 提交表单
const handleSubmit = async () => {
  if (!registerForm.identity) {
    ElMessage.warning('请选择注册身份')
    return
  }

  if (!registerFormRef.value) return

  try {
    // 验证表单
    const valid = await registerFormRef.value.validate()
    if (!valid) return

    loading.value = true

    // 模拟注册请求
    setTimeout(() => {
      loading.value = false
      ElMessage.success('注册成功！即将跳转到资料页面...')

      // 保存注册信息到本地存储
      const userInfo = {
        username: registerForm.username,
        email: registerForm.email,
        identity: registerForm.identity,
        organizationName: registerForm.organizationName,
        organizationCode: registerForm.organizationCode
      }
      localStorage.setItem('userInfo', JSON.stringify(userInfo))

      // 根据身份跳转到不同的资料页面
      const redirectPath = getRedirectPath()
      console.log('跳转路径:', redirectPath)
      router.push(redirectPath)

    }, 1500)

  } catch (error) {
    console.log('表单验证失败:', error)
    loading.value = false
  }
}
</script>

<style scoped>
/* 页面基础样式 */
.register-page {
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

/* 注册区域 */
.register-section {
  display: flex;
  justify-content: center;
  padding: 0 16px 48px;
}

.register-card {
  background-color: white;
  border-radius: 12px;
  padding: 48px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  max-width: 500px;
  width: 100%;
}

/* 注册头部 */
.register-header {
  text-align: center;
  margin-bottom: 40px;
}

.register-header h2 {
  font-size: 28px;
  color: #333333;
  margin-bottom: 12px;
  font-weight: bold;
}

.register-header p {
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
.register-form {
  margin-bottom: 24px;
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

:deep(.el-select .el-input__wrapper) {
  cursor: pointer;
}

/* 注册按钮 */
.register-btn {
  width: 100%;
  height: 48px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 8px;
  background-color: #FF7800;
  border-color: #FF7800;
  transition: all 0.3s ease;
}

.register-btn:hover:not(:disabled) {
  background-color: #FF6600;
  border-color: #FF6600;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.3);
}

.register-btn:disabled {
  background-color: #cccccc;
  border-color: #cccccc;
  cursor: not-allowed;
  transform: none;
  box-shadow: none;
}

/* 登录链接 */
.login-link {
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

/* 响应式设计 */
@media (max-width: 768px) {
  .register-card {
    padding: 32px 24px;
  }

  .register-header h2 {
    font-size: 24px;
  }

  .register-header p {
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
}

@media (max-width: 480px) {
  .register-card {
    padding: 24px 16px;
    margin: 0 8px;
  }

  .page-title {
    font-size: 24px;
  }

  :deep(.el-form-item) {
    margin-bottom: 20px;
  }

  .register-btn {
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
</style>