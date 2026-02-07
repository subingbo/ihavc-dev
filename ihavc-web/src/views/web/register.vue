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
              <el-option
                  label="资料审核员"
                  value="reviewer"
                  class="identity-option"
              >
                <div class="option-content">
                  <el-icon><Document /></el-icon>
                  <span>资料审核员</span>
                </div>
              </el-option>
            </el-select>
          </div>

          <!-- 手机号 -->
          <div class="form-item">
            <el-input
                v-model="registerForm.phone"
                placeholder="请输入手机号"
                prefix-icon="Iphone"
                clearable
                @keyup.enter="handleSubmit"
            />
          </div>

          <!-- 根据身份显示额外字段 -->
          <template v-if="showOrganizationFields">
            <!-- 高校信息 -->
            <template v-if="registerForm.identity === 'university'">
              <div class="form-item">
                <el-input
                    v-model="registerForm.deptName"
                    placeholder="请输入高校名称"
                    prefix-icon="School"
                    clearable
                />
              </div>
            </template>

            <!-- 学院信息 -->
            <template v-else-if="registerForm.identity === 'college'">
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
                    v-model="registerForm.collegeName"
                    placeholder="请输入学院名称"
                    prefix-icon="OfficeBuilding"
                    clearable
                />
              </div>
            </template>

            <!-- 中学信息 -->
            <template v-else-if="registerForm.identity === 'school'">
              <div class="form-item">
                <el-input
                    v-model="registerForm.deptName"
                    placeholder="请输入中学名称"
                    prefix-icon="Reading"
                    clearable
                />
              </div>
            </template>
          </template>

          <!-- 个人用户：用户名输入框 -->
          <template v-if="registerForm.identity === 'individual'">
            <div class="form-item">
              <el-input
                  v-model="registerForm.userName"
                  placeholder="请输入用户名"
                  prefix-icon="User"
                  clearable
              />
            </div>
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
 // 导入API函数
 import { register, checkRegisterEnabled } from '@/api/system/register'
 import { addUniversity, listUniversity } from '@/api/system/university'

// 生成UUID函数
const generateUUID = () => {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}
import {
  School,
  OfficeBuilding,
  Reading,
  User,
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

// 验证码相关状态
const captchaEnabled = ref(false)

// 表单数据
  const registerForm = reactive({
    phone: '',
    identity: '',
    deptName: '',
    collegeName: '', // 新增：学院名称字段（用于学院用户）
    universityName: '', // 新增：高校名称字段（用于学院用户）
    userName: '', // 新增：用户名字段（用于个人用户）
    password: '',
    confirmPassword: ''
  })

// 计算属性
const showOrganizationFields = computed(() => {
  return registerForm.identity && registerForm.identity !== 'individual'
})

// 从路由参数初始化表单数据
const route = useRoute()
onMounted(() => {
  // 如果从统一认证页面返回，保留之前填写的信息
  if (route.query.identity) {
    registerForm.identity = route.query.identity
 // 从路由参数中获取预填信息
  if (route.query.deptName) {
    registerForm.deptName = route.query.deptName
  }
  if (route.query.organizationCode) {
    registerForm.organizationCode = route.query.organizationCode
  }
  }

  // 初始化时检查注册功能是否开启
  // 注释：后端接口需要登录认证，与注册页面的未登录场景冲突，暂时禁用此检查
  // initRegister()
})

// 初始化注册功能
const initRegister = async () => {
  try {
    // 检查注册功能是否开启
    const result = await checkRegisterEnabled()
    if (result.data !== 'true') {
      ElMessage.warning('当前系统没有开启注册功能！')
      return
    }
  } catch (error) {
    console.error('初始化注册功能失败:', error)
  }
}

// 身份变更处理
const handleIdentityChange = (value) => {
  // 清空之前的组织信息和用户名
  registerForm.deptName = ''
  registerForm.collegeName = ''
  registerForm.universityName = ''
  registerForm.userName = ''
}

// 根据身份获取用户类型
const getIdentityUserType = (identity) => {
  switch (identity) {
    case 'university':
      return 0 // 高校用户
    case 'college':
      return 1 // 学院用户
    case 'school':
      return 2 // 中学用户
    case 'individual':
      return 3 // 个人用户
    case 'reviewer':
      return 4 // 资料审核员
    default:
      return 3 // 默认为个人用户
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
      return '/user-profile'
    case 'reviewer':
      return '/reviewer-profile'
    default:
      return '/user-profile'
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

// 手机号验证器（不需要验证）
const validatePhone = (rule, value, callback) => {
  // 手机号作为联系方式，不需要强制验证
  callback()
}

// 用户名验证器（根据身份类型验证）
const validateUsername = (rule, value, callback) => {
  // 用户名验证由后端处理，前端主要验证必填
  if (!value && registerForm.identity) {
    callback(new Error('请输入用户名'))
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

// 组织名称验证器
const validateDeptName = (rule, value, callback) => {
  // 学院用户不需要填写学校名称，使用学院名称代替
  if (registerForm.identity !== 'individual' && registerForm.identity !== 'college' && !value) {
    callback(new Error('请输入学校名称'))
  } else {
    callback()
  }
}

// 用户名验证器（个人用户）
const validateUserName = (rule, value, callback) => {
  if (registerForm.identity === 'individual' && !value) {
    callback(new Error('请输入用户名'))
  } else if (registerForm.identity === 'individual' && value && value.length < 2) {
    callback(new Error('用户名长度不能少于2位'))
  } else if (registerForm.identity === 'individual' && value && value.length > 20) {
    callback(new Error('用户名长度不能超过20位'))
  } else {
    callback()
  }
}

// 表单验证规则
const rules = reactive({
  phone: [
    { validator: validatePhone, trigger: 'blur' }
  ],
  identity: [
    { required: true, message: '请选择身份', trigger: 'change' }
  ],
  deptName: [
    { validator: validateDeptName, trigger: 'blur' }
  ],
  collegeName: [
    { validator: validateCollegeName, trigger: 'blur' }
  ],
  userName: [
    { validator: validateUserName, trigger: 'blur' }
  ],
  password: [
    { required: true, validator: validatePassword, trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, validator: validateConfirmPassword, trigger: 'blur' }
  ]
})

// 验证高校是否存在
const checkUniversityExists = async (universityName) => {
  try {
    const result = await listUniversity({ deptName: universityName })
    return result.data && result.data.rows && result.data.rows.length > 0
  } catch (error) {
    console.error('查询高校信息失败:', error)
    return false
  }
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

    // 如果是学院用户，先验证高校是否存在
    // 注释：已移除高校存在性检查，允许直接注册

    loading.value = true

    // 准备注册数据
    const registerData = {
      password: registerForm.password,
      uuid: generateUUID(),
      userType: getIdentityUserType(registerForm.identity)
    }

    // 添加身份和组织信息（作为扩展字段）
    registerData.identity = registerForm.identity
    
    // 设置用户名和deptName：根据身份类型设置不同的用户名
    if (registerForm.identity !== 'individual') {
      // 组织用户：使用组织名称作为用户名
      if (registerForm.identity === 'college') {
        // 学院用户：使用学院名称作为用户名和deptName，并添加高校信息
        registerData.username = registerForm.collegeName
        registerData.deptName = registerForm.collegeName
        registerData.collegeName = registerForm.collegeName
        registerData.universityName = registerForm.universityName
      } else {
        // 其他组织用户：使用deptName作为用户名
        registerData.username = registerForm.deptName
        registerData.deptName = registerForm.deptName
      }
    } else {
      // 个人用户：使用用户名字段作为用户名
      registerData.username = registerForm.userName
      registerData.deptName = registerForm.userName
    }
    
    // 添加手机号到注册数据
    registerData.phone = registerForm.phone

    console.log('注册信息:', registerData)

    // 调用注册 API
    const result = await register(registerData)
    
    if (result.code === 200) {
      // 如果是高校用户，从注册响应中获取universityId
      if (registerForm.identity === 'university' && result.data && result.data.universityId) {
        const universityId = result.data.universityId
        console.log('高校用户注册成功，获取到universityId:', universityId)
        
        // 保存universityId到本地存储，供登录后使用
        localStorage.setItem('universityId', universityId.toString())
        console.log('universityId已保存到本地存储:', universityId)
      }
      
      ElMessage.success('注册成功！即将跳转到登录页面...')
      
      // 保存注册信息到本地存储
      const userInfo = {
        phone: registerForm.phone,
        identity: registerForm.identity
      }
      
      // 如果是组织用户，保存组织名称作为用户名
      if (registerForm.identity !== 'individual') {
        if (registerForm.identity === 'college') {
          // 学院用户：保存学院名称作为用户名和deptName，以及高校信息
          userInfo.username = registerForm.collegeName
          userInfo.deptName = registerForm.collegeName
          userInfo.collegeName = registerForm.collegeName
          userInfo.universityName = registerForm.universityName
        } else {
          // 其他组织用户：保存deptName作为用户名
          userInfo.username = registerForm.deptName
          userInfo.deptName = registerForm.deptName
        }
      } else {
        // 个人用户，保存用户名
        userInfo.username = registerForm.userName
      }
      
      localStorage.setItem('userInfo', JSON.stringify(userInfo))

      // 跳转到登录页面
      setTimeout(() => {
        router.push('/login')
      }, 1500)
    } else {
      ElMessage.error(result.msg || '注册失败')
    }

  } catch (error) {
    console.error('注册失败:', error)
   
  } finally {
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