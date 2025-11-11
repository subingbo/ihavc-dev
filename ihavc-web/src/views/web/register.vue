<template>
  <div class="register-page">
    <!-- 注册内容 -->
    <div class="register-section">
      <div class="register-card">
        <div class="register-header">
          <h2>创建新账户</h2>
          <p>选择您的身份并填写信息完成注册</p>
        </div>

        <el-form
            ref="registerFormRef"
            :model="registerForm"
            :rules="rules"
            class="register-form"
            @submit.prevent="handleSubmit"
        >
          <!-- 用户名 -->
          <div class="form-item">
            <el-input
                v-model="registerForm.username"
                placeholder="请输入用户名"
                prefix-icon="User"
                clearable
                @keyup.enter="handleSubmit"
            />
          </div>

          <!-- 联系信息类型选择 -->
          <div class="form-item">
            <div class="contact-type-group">
              <el-radio-group v-model="contactType">
                <el-radio label="email">邮箱注册</el-radio>
                <el-radio label="phone">手机注册</el-radio>
              </el-radio-group>
            </div>
          </div>

          <!-- 邮箱 -->
          <div v-if="contactType === 'email'" class="form-item">
            <el-input
                v-model="registerForm.email"
                type="email"
                placeholder="请输入邮箱地址"
                prefix-icon="Message"
                clearable
                @keyup.enter="handleSubmit"
            />
          </div>

          <!-- 手机号 -->
          <div v-else class="form-item">
            <el-input
                v-model="registerForm.phone"
                placeholder="请输入手机号码"
                prefix-icon="Iphone"
                clearable
                @keyup.enter="handleSubmit"
            >
              <template #prepend>+86</template>
            </el-input>
          </div>

          <!-- 身份选择 - 下拉选择框 -->
          <div class="form-item">
            <el-select
                v-model="registerForm.identity"
                placeholder="请选择注册身份"
                class="identity-select"
                clearable
                @change="handleIdentityChange"
            >
              <el-option
                  label="高校用户"
                  value="university"
                  class="identity-option"
              >
                <div class="option-content">
                  <el-icon><School /></el-icon>
                  <span>高校</span>
                </div>
              </el-option>
              <el-option
                  label="学院用户"
                  value="college"
                  class="identity-option"
              >
                <div class="option-content">
                  <el-icon><OfficeBuilding /></el-icon>
                  <span>学院</span>
                </div>
              </el-option>
              <el-option
                  label="中学用户"
                  value="school"
                  class="identity-option"
              >
                <div class="option-content">
                  <el-icon><Reading /></el-icon>
                  <span>中学</span>
                </div>
              </el-option>
              <el-option
                  label="个人用户"
                  value="individual"
                  class="identity-option"
              >
                <div class="option-content">
                  <el-icon><User /></el-icon>
                  <span>个人</span>
                </div>
              </el-option>
            </el-select>
          </div>

          <!-- 根据身份显示额外字段 -->
          <template v-if="showOrganizationFields">
            <!-- 高校信息 -->
            <template v-if="registerForm.identity === 'university'">
              <div class="form-item">
                <el-input
                    v-model="registerForm.universityName"
                    placeholder="请输入高校名称"
                    prefix-icon="School"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.universityCode"
                    placeholder="请输入高校代码"
                    prefix-icon="Document"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.universityAddress"
                    placeholder="请输入高校地址"
                    prefix-icon="Location"
                    clearable
                />
              </div>
              <div class="form-row">
                <div class="form-item form-item-half">
                  <el-input
                      v-model="registerForm.contactPerson"
                      placeholder="请输入联系人姓名"
                      prefix-icon="User"
                      clearable
                  />
                </div>
                <div class="form-item form-item-half">
                  <el-input
                      v-model="registerForm.contactPhone"
                      placeholder="请输入联系人电话"
                      prefix-icon="Iphone"
                      clearable
                  />
                </div>
              </div>
            </template>

            <!-- 学院信息 -->
            <template v-else-if="registerForm.identity === 'college'">
              <div class="form-item">
                <el-input
                    v-model="registerForm.collegeName"
                    placeholder="请输入学院名称"
                    prefix-icon="OfficeBuilding"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.universityName"
                    placeholder="请输入所属高校名称"
                    prefix-icon="School"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.collegeCode"
                    placeholder="请输入学院代码"
                    prefix-icon="Document"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.major"
                    placeholder="请输入专业方向"
                    prefix-icon="Collection"
                    clearable
                />
              </div>
            </template>

            <!-- 中学信息 -->
            <template v-else-if="registerForm.identity === 'school'">
              <div class="form-item">
                <el-input
                    v-model="registerForm.schoolName"
                    placeholder="请输入中学名称"
                    prefix-icon="Reading"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.schoolCode"
                    placeholder="请输入学校代码"
                    prefix-icon="Document"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.schoolType"
                    placeholder="请输入学校类型（如：普通高中、职业高中等）"
                    prefix-icon="Help"
                    clearable
                />
              </div>
              <div class="form-item">
                <el-input
                    v-model="registerForm.schoolAddress"
                    placeholder="请输入学校地址"
                    prefix-icon="Location"
                    clearable
                />
              </div>
            </template>
          </template>

          <!-- 密码 -->
          <div class="form-item">
            <el-input
                v-model="registerForm.password"
                type="password"
                placeholder="请输入密码"
                prefix-icon="Lock"
                show-password
                clearable
                @keyup.enter="handleSubmit"
            />
          </div>

          <!-- 确认密码 -->
          <div class="form-item">
            <el-input
                v-model="registerForm.confirmPassword"
                type="password"
                placeholder="请再次输入密码"
                prefix-icon="Lock"
                show-password
                clearable
                @keyup.enter="handleSubmit"
            />
          </div>

          <!-- 统一认证通道 -->
          <div v-if="showUnifiedAuth" class="form-item">
            <el-button
                type="info"
                class="auth-btn"
                @click="handleUnifiedAuth"
                icon="Link"
            >
              统一认证通道
            </el-button>
          </div>

          <!-- 注册按钮 -->
          <div class="form-item">
            <el-button
                type="primary"
                class="register-btn"
                :loading="loading"
                @click="handleSubmit"
                :disabled="!registerForm.identity"
            >
              立即注册
            </el-button>
          </div>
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
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { useRouter, useRoute } from 'vue-router'
import {
  School,
  OfficeBuilding,
  Reading,
  User,
  Message,
  Document,
  Lock,
  Link,
  Iphone,
  Location,
  Collection,
  Help
} from '@element-plus/icons-vue'

// 路由实例
const router = useRouter()

// 表单引用
const registerFormRef = ref()

// 加载状态
const loading = ref(false)

// 联系信息类型
const contactType = ref('email')

// 表单数据
const registerForm = reactive({
  username: '',
  email: '',
  phone: '',
  identity: '',
  // 高校信息
  universityName: '',
  universityCode: '',
  universityAddress: '',
  contactPerson: '',
  contactPhone: '',
  // 学院信息
  collegeName: '',
  collegeCode: '',
  major: '',
  universityName: '',
  // 中学信息
  schoolName: '',
  schoolCode: '',
  schoolType: '',
  schoolAddress: '',
  password: '',
  confirmPassword: ''
})

// 计算属性
const showOrganizationFields = computed(() => {
  return registerForm.identity && registerForm.identity !== 'individual'
})

const showUnifiedAuth = computed(() => {
  return registerForm.identity === 'university' ||
      registerForm.identity === 'college' ||
      registerForm.identity === 'school'
})

// 从路由参数初始化表单数据
const route = useRoute()
onMounted(() => {
  // 如果从统一认证页面返回，保留之前填写的信息
  if (route.query.identity) {
    registerForm.identity = route.query.identity
  }
  if (route.query.organizationName) {
    registerForm.organizationName = route.query.organizationName
  }
  if (route.query.organizationCode) {
    registerForm.organizationCode = route.query.organizationCode
  }
})

// 身份变更处理
const handleIdentityChange = (value) => {
  // 清空之前的组织信息
  if (value !== 'university') {
    registerForm.universityName = ''
    registerForm.universityCode = ''
    registerForm.universityAddress = ''
    registerForm.contactPerson = ''
    registerForm.contactPhone = ''
  }
  if (value !== 'college') {
    registerForm.collegeName = ''
    registerForm.collegeCode = ''
    registerForm.major = ''
    registerForm.universityName = ''
  }
  if (value !== 'school') {
    registerForm.schoolName = ''
    registerForm.schoolCode = ''
    registerForm.schoolType = ''
    registerForm.schoolAddress = ''
  }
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

// 邮箱验证器
const validateEmail = (rule, value, callback) => {
  if (contactType.value === 'email') {
    if (!value) {
      callback(new Error('请输入邮箱地址'))
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value)) {
      callback(new Error('请输入正确的邮箱地址'))
    } else {
      callback()
    }
  } else {
    callback()
  }
}

// 手机号验证器
const validatePhone = (rule, value, callback) => {
  if (contactType.value === 'phone') {
    if (!value) {
      callback(new Error('请输入手机号码'))
    } else if (!/^1[3-9]\d{9}$/.test(value)) {
      callback(new Error('请输入正确的手机号码'))
    } else {
      callback()
    }
  } else {
    callback()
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

// 高校名称验证器
const validateUniversityName = (rule, value, callback) => {
  if (registerForm.identity === 'university' && !value) {
    callback(new Error('请输入高校名称'))
  } else {
    callback()
  }
}

// 高校代码验证器
const validateUniversityCode = (rule, value, callback) => {
  if (registerForm.identity === 'university' && !value) {
    callback(new Error('请输入高校代码'))
  } else {
    callback()
  }
}

// 学院名称验证器
const validateCollegeName = (rule, value, callback) => {
  if (registerForm.identity === 'college' && !value) {
    callback(new Error('请输入学院名称'))
  } else {
    callback()
  }
}

// 学院代码验证器
const validateCollegeCode = (rule, value, callback) => {
  if (registerForm.identity === 'college' && !value) {
    callback(new Error('请输入学院代码'))
  } else {
    callback()
  }
}

// 中学名称验证器
const validateSchoolName = (rule, value, callback) => {
  if (registerForm.identity === 'school' && !value) {
    callback(new Error('请输入中学名称'))
  } else {
    callback()
  }
}

// 中学代码验证器
const validateSchoolCode = (rule, value, callback) => {
  if (registerForm.identity === 'school' && !value) {
    callback(new Error('请输入学校代码'))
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
    { validator: validateEmail, trigger: 'blur' }
  ],
  phone: [
    { validator: validatePhone, trigger: 'blur' }
  ],
  identity: [
    { required: true, message: '请选择身份', trigger: 'change' }
  ],
  universityName: [
    { validator: validateUniversityName, trigger: 'blur' }
  ],
  universityCode: [
    { validator: validateUniversityCode, trigger: 'blur' }
  ],
  collegeName: [
    { validator: validateCollegeName, trigger: 'blur' }
  ],
  collegeCode: [
    { validator: validateCollegeCode, trigger: 'blur' }
  ],
  schoolName: [
    { validator: validateSchoolName, trigger: 'blur' }
  ],
  schoolCode: [
    { validator: validateSchoolCode, trigger: 'blur' }
  ],
  password: [
    { required: true, validator: validatePassword, trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, validator: validateConfirmPassword, trigger: 'blur' }
  ]
})

// 统一认证通道处理
const handleUnifiedAuth = () => {
  // 这里可以根据不同身份跳转到不同的统一认证页面
  let authUrl = '/unified-auth'

  // 根据身份设置不同的认证参数
  const authParams = {
    identity: registerForm.identity,
    organizationName: registerForm.organizationName || '',
    organizationCode: registerForm.organizationCode || ''
  }

  // 构建带参数的URL
  const queryString = new URLSearchParams(authParams).toString()
  const fullAuthUrl = `${authUrl}?${queryString}`

  console.log('跳转到统一认证通道:', fullAuthUrl)
  ElMessage.info('正在跳转到统一认证通道...')

  // 跳转到统一认证页面
  router.push(fullAuthUrl)
}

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

    // 准备注册数据
    const registerData = {
      username: registerForm.username,
      identity: registerForm.identity,
      password: registerForm.password,
      contactType: contactType.value,
      ...(contactType.value === 'email' && { email: registerForm.email }),
      ...(contactType.value === 'phone' && { phone: registerForm.phone })
    }

    // 添加组织信息
    if (registerForm.identity === 'university') {
      registerData.universityName = registerForm.universityName
      registerData.universityCode = registerForm.universityCode
      registerData.universityAddress = registerForm.universityAddress
      registerData.contactPerson = registerForm.contactPerson
      registerData.contactPhone = registerForm.contactPhone
    } else if (registerForm.identity === 'college') {
      registerData.collegeName = registerForm.collegeName
      registerData.universityName = registerForm.universityName
      registerData.collegeCode = registerForm.collegeCode
      registerData.major = registerForm.major
    } else if (registerForm.identity === 'school') {
      registerData.schoolName = registerForm.schoolName
      registerData.schoolCode = registerForm.schoolCode
      registerData.schoolType = registerForm.schoolType
      registerData.schoolAddress = registerForm.schoolAddress
    }

    console.log('注册信息:', registerData)

    // 模拟注册请求
    setTimeout(() => {
      loading.value = false
      ElMessage.success('注册成功！即将跳转到资料页面...')

      // 保存注册信息到本地存储
      const userInfo = {
        username: registerForm.username,
        identity: registerForm.identity,
        ...(contactType.value === 'email' && { email: registerForm.email }),
        ...(contactType.value === 'phone' && { phone: registerForm.phone })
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
  max-width: 600px;
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
  flex-direction: column;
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

/* 表单样式 */
.register-form {
  margin-bottom: 24px;
  width: 100%;
}

.form-item {
  margin-bottom: 20px;
}

/* 联系信息类型选择 */
.contact-type-group {
  width: 100%;
  display: flex;
  justify-content: center;
  gap: 40px;
  margin-bottom: 10px;
}

:deep(.el-radio__label) {
  font-size: 14px;
  color: #666666;
}

:deep(.el-radio__input.is-checked .el-radio__inner) {
  background-color: #FF7800;
  border-color: #FF7800;
}

:deep(.el-radio__input.is-checked+.el-radio__label) {
  color: #FF7800;
}

/* 表单行布局 */
.form-row {
  display: flex;
  gap: 16px;
}

.form-item-half {
  flex: 1;
}

:deep(.el-input__wrapper) {
  border-radius: 8px;
  padding: 12px 16px;
}

:deep(.el-input__inner) {
  font-size: 16px;
}

/* 身份选择下拉框 */
.identity-select {
  width: 100%;
}

:deep(.identity-select .el-input__wrapper) {
  border-radius: 8px;
  padding: 12px 16px;
}

:deep(.identity-select .el-input__inner) {
  font-size: 16px;
}

.identity-option {
  padding: 8px 12px;
}

.option-content {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #333333;
}

.option-content .el-icon {
  font-size: 16px;
  color: #666666;
}

:deep(.el-select-dropdown__item.selected) {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

:deep(.el-select-dropdown__item.selected .option-content .el-icon) {
  color: #FF7800;
}

:deep(.el-select-dropdown__item.hover) {
  background-color: rgba(255, 120, 0, 0.05);
}

/* 统一认证按钮 */
.auth-btn {
  width: 100%;
  height: 48px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 8px;
  background-color: #409EFF;
  border-color: #409EFF;
  transition: all 0.3s ease;
  margin: auto;
}

.auth-btn:hover {
  background-color: #66B1FF;
  border-color: #66B1FF;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.3);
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
  margin: auto;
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

  :deep(.el-input__inner) {
    font-size: 14px;
  }

  .contact-type-group {
    gap: 20px;
  }

  .form-row {
    flex-direction: column;
    gap: 0;
  }
}

@media (max-width: 480px) {
  .register-card {
    padding: 24px 16px;
    margin: 0 8px;
  }

  .form-item {
    margin-bottom: 16px;
  }

  .register-btn {
    height: 44px;
    font-size: 15px;
  }

  .contact-type-group {
    flex-direction: column;
    gap: 12px;
  }
}

/* Element Plus 主题色覆盖 */
:deep(.el-button--info) {
  background-color: #409EFF;
  border-color: #409EFF;
}

:deep(.el-button--info:hover) {
  background-color: #66B1FF;
  border-color: #66B1FF;
}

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

:deep(.el-select .el-input.is-focus .el-input__wrapper) {
  box-shadow: 0 0 0 1px #FF7800 inset;
  border-color: #FF7800;
}
</style>