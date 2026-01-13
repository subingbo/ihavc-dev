<template>
  <div class="login-page">
    <!-- 登录内容 -->
    <div class="login-section">
      <div class="login-card">
        <div class="login-header">
          <h2>欢迎回来</h2>
          <p>登录您的账户继续使用</p>
        </div>

        <!-- 登录方式选项卡 -->
        <div class="login-method-tabs">
          <el-tabs v-model="activeLoginMethod" class="login-tabs">
            <el-tab-pane label="密码登录" name="password">
              <el-form
                  ref="passwordLoginFormRef"
                  :model="passwordLoginForm"
                  :rules="passwordRules"
                  class="login-form"
                  @submit.prevent="handlePasswordLogin"
              >
                <!-- 用户名/邮箱 -->
                <div class="form-item">
                  <el-input
                      v-model="passwordLoginForm.username"
                      placeholder="请输入用户名或邮箱地址"
                      prefix-icon="User"
                      clearable
                      @keyup.enter="handlePasswordLogin"
                  />
                </div>

                <!-- 密码 -->
                <div class="form-item">
                  <el-input
                      v-model="passwordLoginForm.password"
                      type="password"
                      placeholder="请输入密码"
                      prefix-icon="Lock"
                      show-password
                      clearable
                      @keyup.enter="handlePasswordLogin"
                  />
                </div>

                <!-- 身份选择 -->
                <div class="form-item">
                  <el-select
                      v-model="passwordLoginForm.identity"
                      placeholder="请选择登录身份"
                      class="identity-select"
                      clearable
                  >
                    <el-option
                        label="高校"
                        value="university"
                        class="identity-option"
                    >
                      <div class="option-content">
                        <el-icon><School /></el-icon>
                        <span>高校</span>
                      </div>
                    </el-option>
                    <el-option
                        label="学院"
                        value="college"
                        class="identity-option"
                    >
                      <div class="option-content">
                        <el-icon><OfficeBuilding /></el-icon>
                        <span>学院</span>
                      </div>
                    </el-option>
                    <el-option
                        label="中学"
                        value="middle_school"
                        class="identity-option"
                    >
                      <div class="option-content">
                        <el-icon><Reading /></el-icon>
                        <span>中学</span>
                      </div>
                    </el-option>
                    <el-option
                        label="个人"
                        value="ordinary"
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

                <!-- 记住密码和自动登录 -->
                <div class="login-options">
                  <el-checkbox v-model="passwordLoginForm.rememberMe">记住密码</el-checkbox>
                  <el-checkbox v-model="passwordLoginForm.autoLogin">自动登录</el-checkbox>
                </div>

                <!-- 登录按钮 -->
                <div class="form-item">
                  <el-button
                      type="primary"
                      class="login-btn"
                      :loading="loading"
                      @click="handlePasswordLogin"
                  >
                    立即登录
                  </el-button>
                </div>

                <!-- 忘记密码 -->
                <div class="forgot-password">
                  <el-link type="primary" :underline="false" @click="handleForgotPassword">
                    忘记密码？
                  </el-link>
                </div>
              </el-form>
            </el-tab-pane>

            <el-tab-pane label="手机验证码登录" name="sms">
              <el-form
                  ref="smsLoginFormRef"
                  :model="smsLoginForm"
                  :rules="smsRules"
                  class="login-form"
                  @submit.prevent="handleSmsLogin"
              >
                <!-- 手机号 -->
                <div class="form-item">
                  <el-input
                      v-model="smsLoginForm.phone"
                      placeholder="请输入手机号码"
                      prefix-icon="Iphone"
                      clearable
                      @keyup.enter="handleSmsLogin"
                  >
                    <template #prepend>
                      +86
                    </template>
                  </el-input>
                </div>

                <!-- 验证码 -->
                <div class="form-item">
                  <el-input
                      v-model="smsLoginForm.code"
                      placeholder="请输入验证码"
                      prefix-icon="Message"
                      clearable
                      @keyup.enter="handleSmsLogin"
                  >
                    <template #append>
                      <el-button
                          :disabled="countdown > 0"
                          @click="handleSendCode"
                          class="code-btn"
                      >
                        {{ countdown > 0 ? `${countdown}秒后重试` : '获取验证码' }}
                      </el-button>
                    </template>
                  </el-input>
                </div>

                <!-- 身份选择 -->
                <div class="form-item">
                  <el-select
                      v-model="smsLoginForm.identity"
                      placeholder="请选择登录身份"
                      class="identity-select"
                      clearable
                  >
                    <el-option
                        label="高校用户"
                        value="university"
                        class="identity-option"
                    >
                      <div class="option-content">
                        <el-icon><School /></el-icon>
                        <span>高校用户</span>
                      </div>
                    </el-option>
                    <el-option
                        label="高校学院用户"
                        value="college"
                        class="identity-option"
                    >
                      <div class="option-content">
                        <el-icon><OfficeBuilding /></el-icon>
                        <span>高校学院用户</span>
                      </div>
                    </el-option>
                    <el-option
                        label="中学用户"
                        value="middle_school"
                        class="identity-option"
                    >
                      <div class="option-content">
                        <el-icon><Reading /></el-icon>
                        <span>中学用户</span>
                      </div>
                    </el-option>
                    <el-option
                        label="普通用户"
                        value="ordinary"
                        class="identity-option"
                    >
                      <div class="option-content">
                        <el-icon><User /></el-icon>
                        <span>普通用户</span>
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

                <!-- 登录按钮 -->
                <div class="form-item">
                  <el-button
                      type="primary"
                      class="login-btn"
                      :loading="loading"
                      @click="handleSmsLogin"
                  >
                    立即登录
                  </el-button>
                </div>
              </el-form>
            </el-tab-pane>

            <el-tab-pane label="通行证登录" name="passcode">
              <el-form
                  ref="passcodeLoginFormRef"
                  :model="passcodeLoginForm"
                  :rules="passcodeRules"
                  class="login-form"
                  @submit.prevent="handlePasscodeLogin"
              >
                <!-- 通行证代码 -->
                <div class="form-item">
                  <el-input
                      v-model="passcodeLoginForm.passcode"
                      placeholder="请输入通行证代码"
                      prefix-icon="Key"
                      clearable
                      @keyup.enter="handlePasscodeLogin"
                  />
                </div>

                <!-- 登录按钮 -->
                <div class="form-item">
                  <el-button
                      type="primary"
                      class="login-btn"
                      :loading="loading"
                      @click="handlePasscodeLogin"
                  >
                    验证通行证
                  </el-button>
                </div>

                <!-- 通行证说明 -->
                <div class="passcode-info">
                  <p class="info-text">
                    <el-icon><InfoFilled /></el-icon>
                    通行证由学校管理人员发放，用于高校开放日临时登录
                  </p>
                </div>
              </el-form>
            </el-tab-pane>

            <el-tab-pane label="第三方登录" name="thirdParty">
              <div class="third-party-content">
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
            </el-tab-pane>
          </el-tabs>
        </div>

        <!-- 注册链接 -->
        <div class="register-link">
          <span>还没有账户？</span>
          <router-link to="/register" class="link-text">立即注册</router-link>
        </div>

        <!-- 返回首页链接 -->
        <div class="back-to-home">
          <router-link to="/" class="link-text">返回首页</router-link>
        </div>
      </div>
    </div>

    <!-- 通行证信息填写弹窗 -->
    <el-dialog
        v-model="showPasscodeInfoDialog"
        title="完善信息"
        width="600px"
        :close-on-click-modal="false"
        :close-on-press-escape="false"
        :show-close="false"
    >
      <el-form
          ref="passcodeInfoFormRef"
          :model="passcodeInfoForm"
          :rules="passcodeInfoRules"
          label-width="100px"
      >
        <el-form-item label="学校名称" prop="schoolName">
          <el-input
              v-model="passcodeInfoForm.schoolName"
              placeholder="请输入您所在的学校名称"
              clearable
          />
        </el-form-item>
        
        <el-form-item label="昵称" prop="nickname">
          <el-input
              v-model="passcodeInfoForm.nickname"
              placeholder="请输入您的昵称"
              clearable
          />
        </el-form-item>
        
        <el-form-item label="所属学院" prop="college">
          <el-select
              v-model="passcodeInfoForm.college"
              placeholder="请选择所属学院"
              clearable
              filterable
          >
            <el-option
                v-for="college in collegeOptions"
                :key="college.value"
                :label="college.label"
                :value="college.value"
            />
          </el-select>
        </el-form-item>
        
        <el-form-item label="负责专业" prop="major">
          <el-select
              v-model="passcodeInfoForm.major"
              placeholder="请选择负责专业"
              clearable
              filterable
          >
            <el-option
                v-for="major in majorOptions"
                :key="major.value"
                :label="major.label"
                :value="major.value"
            />
          </el-select>
        </el-form-item>
        
        <el-form-item label="手机号码" prop="phone">
          <el-input
              v-model="passcodeInfoForm.phone"
              placeholder="请输入您的手机号码"
              clearable
          >
            <template #prepend>+86</template>
          </el-input>
        </el-form-item>
        
        <el-form-item label="验证码" prop="verificationCode">
          <el-input
              v-model="passcodeInfoForm.verificationCode"
              placeholder="请输入验证码"
              clearable
          >
            <template #append>
              <el-button
                  :disabled="passcodeCountdown > 0"
                  @click="handlePasscodeSendCode"
                  class="code-btn"
              >
                {{ passcodeCountdown > 0 ? `${passcodeCountdown}秒后重试` : '获取验证码' }}
              </el-button>
            </template>
          </el-input>
        </el-form-item>
      </el-form>
      
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="handleCancelPasscodeInfo">取消</el-button>
          <el-button type="primary" @click="handleSubmitPasscodeInfo" :loading="passcodeLoading">
            确认提交
          </el-button>
        </div>
      </template>
    </el-dialog>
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
  Lock,
  Iphone,
  Message,
  Key,
  InfoFilled,
  Document
} from '@element-plus/icons-vue'
import useUserStore from '@/store/modules/user'
import lectureDataJson from '@/data/lectureData.json'

const router = useRouter()
const userStore = useUserStore()

// 登录方式选项卡
const activeLoginMethod = ref('password')

// 表单引用
const passwordLoginFormRef = ref()
const smsLoginFormRef = ref()
const passcodeLoginFormRef = ref()
const passcodeInfoFormRef = ref()

// 加载状态
const loading = ref(false)
const passcodeLoading = ref(false)

// 倒计时
const countdown = ref(0)
const passcodeCountdown = ref(0)

// 密码登录表单数据
const passwordLoginForm = reactive({
  username: '',
  password: '',
  identity: '',
  rememberMe: false,
  autoLogin: false
})

// 短信登录表单数据
const smsLoginForm = reactive({
  phone: '',
  code: '',
  identity: ''
})

// 通行证登录表单数据
const passcodeLoginForm = reactive({
  passcode: ''
})

// 通行证信息填写表单数据
const passcodeInfoForm = reactive({
  schoolName: '',
  nickname: '',
  college: '',
  major: '',
  phone: '',
  verificationCode: ''
})

// 通行证信息填写弹窗显示状态
const showPasscodeInfoDialog = ref(false)

// 学院选项数据
const collegeOptions = ref([
  { label: '计算机科学与技术学院', value: 'computer_science' },
  { label: '电子信息工程学院', value: 'electronic_engineering' },
  { label: '机械工程学院', value: 'mechanical_engineering' },
  { label: '材料科学与工程学院', value: 'materials_science' },
  { label: '土木工程学院', value: 'civil_engineering' },
  { label: '化学工程学院', value: 'chemical_engineering' },
  { label: '经济管理学院', value: 'economics_management' },
  { label: '法学院', value: 'law' },
  { label: '文学院', value: 'literature' },
  { label: '理学院', value: 'science' },
  { label: '医学院', value: 'medical' },
  { label: '艺术学院', value: 'art' }
])

// 专业选项数据
const majorOptions = ref([
  { label: '计算机科学与技术', value: 'computer_science' },
  { label: '软件工程', value: 'software_engineering' },
  { label: '人工智能', value: 'artificial_intelligence' },
  { label: '数据科学与大数据技术', value: 'data_science' },
  { label: '电子信息工程', value: 'electronic_information' },
  { label: '通信工程', value: 'communication_engineering' },
  { label: '自动化', value: 'automation' },
  { label: '机械工程', value: 'mechanical_engineering' },
  { label: '材料科学与工程', value: 'materials_science' },
  { label: '土木工程', value: 'civil_engineering' },
  { label: '化学工程与工艺', value: 'chemical_engineering' },
  { label: '经济学', value: 'economics' },
  { label: '工商管理', value: 'business_administration' },
  { label: '法学', value: 'law' },
  { label: '临床医学', value: 'clinical_medicine' },
  { label: '护理学', value: 'nursing' }
])

// 通行证信息验证规则
const passcodeInfoRules = reactive({
  schoolName: [
    { required: true, message: '请输入学校名称', trigger: 'blur' },
    { min: 2, max: 50, message: '学校名称长度在 2 到 50 个字符', trigger: 'blur' }
  ],
  nickname: [
    { required: true, message: '请输入昵称', trigger: 'blur' },
    { min: 2, max: 20, message: '昵称长度在 2 到 20 个字符', trigger: 'blur' }
  ],
  college: [
    { required: true, message: '请选择所属学院', trigger: 'change' }
  ],
  major: [
    { required: true, message: '请选择负责专业', trigger: 'change' }
  ],
  phone: [
    { required: true, message: '请输入手机号码', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号码', trigger: 'blur' }
  ],
  verificationCode: [
    { required: true, message: '请输入验证码', trigger: 'blur' },
    { pattern: /^\d{6}$/, message: '验证码为6位数字', trigger: 'blur' }
  ]
})

// 密码登录验证规则
const passwordRules = reactive({
  username: [
    { required: true, message: '请输入用户名或邮箱', trigger: 'blur' },
    { min: 2, max: 50, message: '长度在 2 到 50 个字符', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, message: '密码长度不能少于6位', trigger: 'blur' }
  ],
  identity: [
    { required: true, message: '请选择登录身份', trigger: 'change' }
  ]
})

// 短信登录验证规则
const smsRules = reactive({
  phone: [
    { required: true, message: '请输入手机号码', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号码', trigger: 'blur' }
  ],
  code: [
    { required: true, message: '请输入验证码', trigger: 'blur' },
    { pattern: /^\d{6}$/, message: '验证码为6位数字', trigger: 'blur' }
  ],
  identity: [
    { required: true, message: '请选择登录身份', trigger: 'change' }
  ]
})

// 通行证登录验证规则
const passcodeRules = reactive({
  passcode: [
    { required: true, message: '请输入通行证代码', trigger: 'blur' },
    { min: 6, max: 12, message: '通行证代码长度为6-12位', trigger: 'blur' }
  ]
})

// 获取身份类型标签
const getIdentityLabel = (identity) => {
  const identityLabels = {
    'university': '高校',
    'college': '学院', 
    'middle_school': '中学',
    'ordinary': '个人',
    'reviewer': '资料审核员'
  }
  return identityLabels[identity] || '未知身份'
}

// 将后端userType数字映射为前端identity字符串
const mapUserTypeToIdentity = (userType) => {
  const userTypeMap = {
    '0': 'university', // 高校用户
    '1': 'college',    // 学院用户
    '2': 'middle_school', // 中学用户
    '3': 'ordinary',   // 个人用户
    '4': 'reviewer'    // 资料审核员
  }
  return userTypeMap[userType] || 'ordinary'
}

// 获取后端userType对应的中文标签
const getUserTypeLabel = (userType) => {
  const userTypeLabels = {
    '0': '高校用户',
    '1': '学院用户',
    '2': '中学用户',
    '3': '个人用户',
    '4': '资料审核员'
  }
  return userTypeLabels[userType] || '未知用户类型'
}

// 密码登录处理
const handlePasswordLogin = async () => {
  if (!passwordLoginFormRef.value) return

  try {
    await passwordLoginFormRef.value.validate()
    loading.value = true

    // 准备登录数据
    const loginData = {
      username: passwordLoginForm.username,
      password: passwordLoginForm.password,
      code: '',
      uuid: '',
      identity: passwordLoginForm.identity
    }

    console.log('密码登录信息：', loginData)

    // 调用真正的登录接口
    try {
      await userStore.login(loginData)

      // 检查是否保存了universityId（仅高校用户）
      if (userStore.identity === 'university' && userStore.universityId) {
        console.log('高校用户登录成功，已保存universityId:', userStore.universityId)
      } else if (userStore.identity === 'university') {
        console.log('高校用户登录成功，但后端未返回universityId')
        
        // 尝试从localStorage加载universityId（适用于刚注册的高校用户）
        const savedUniversityId = localStorage.getItem('universityId')
        if (savedUniversityId) {
          userStore.setUniversityId(savedUniversityId)
          console.log('从localStorage加载universityId:', savedUniversityId)
          // 清除localStorage中的universityId，避免重复使用
          localStorage.removeItem('universityId')
        }
      }
      
      // 检查是否保存了schoolId（仅中学用户）
      if (userStore.identity === 'middle_school' && userStore.schoolId) {
        console.log('中学用户登录成功，已保存schoolId:', userStore.schoolId)
      } else if (userStore.identity === 'middle_school') {
        console.log('中学用户登录成功，但后端未返回schoolId')
        
        // 尝试从localStorage加载schoolId（适用于刚注册的中学用户）
        const savedSchoolId = localStorage.getItem('schoolId')
        if (savedSchoolId) {
          userStore.setSchoolId(savedSchoolId)
          console.log('从localStorage加载schoolId:', savedSchoolId)
          // 清除localStorage中的schoolId，避免重复使用
          localStorage.removeItem('schoolId')
        }
      }
      
      // 获取用户信息后跳转
      await userStore.getInfo()

      // 验证用户选择的身份类型是否与实际用户类型匹配
      const actualIdentity = mapUserTypeToIdentity(userStore.userType)
      if (passwordLoginForm.identity !== actualIdentity) {
        ElMessage.error(`登录失败：您选择的身份类型（${getIdentityLabel(passwordLoginForm.identity)}）与您的实际用户类型（${getUserTypeLabel(userStore.userType)}）不匹配`)
        // 强制清除所有登录状态
        userStore.token = ''
        userStore.id = ''
        userStore.name = ''
        userStore.nickName = ''
        userStore.avatar = ''
        userStore.roles = []
        userStore.permissions = []
        userStore.identity = ''
        userStore.userType = ''
        userStore.username = ''
        userStore.universityId = null
        userStore.schoolId = null
        userStore.authStatus = 'unverified'
        
        // 清除token
        removeToken()
        
        loading.value = false
        
        // 清除所有本地存储的状态
        localStorage.removeItem('rememberMe')
        localStorage.removeItem('username')
        localStorage.removeItem('identity')
        
        // 直接重定向到首页，确保导航栏状态正确
        router.push('/')
        return
      }

      ElMessage.success('登录成功！')

      // 保存登录状态
      if (passwordLoginForm.rememberMe) {
        localStorage.setItem('rememberMe', 'true')
        localStorage.setItem('username', passwordLoginForm.username)
        localStorage.setItem('identity', passwordLoginForm.identity)
      } else {
        localStorage.removeItem('rememberMe')
        localStorage.removeItem('username')
        localStorage.removeItem('identity')
      }

      // 根据用户身份跳转到不同页面
      let redirectPath = '/'
      switch (userStore.identity) {
        case 'university':
          redirectPath = '/university-profile'
          break
        case 'college':
          redirectPath = '/college-profile'
          break
        case 'middle_school':
          redirectPath = '/school-profile'
          break
        case 'reviewer':
          redirectPath = '/university-profile'
          break
        case 'ordinary':
          redirectPath = '/user-profile'
          break
        default:
          redirectPath = '/'
      }

      router.push(redirectPath)

    } catch (loginError) {
      ElMessage.error(loginError.message || '登录失败')
      console.error('登录错误:', loginError)
    }

  } catch (error) {
    console.log('表单验证失败:', error)
  } finally {
    loading.value = false
  }
}

// 短信登录处理
const handleSmsLogin = async () => {
  if (!smsLoginFormRef.value) return

  try {
    await smsLoginFormRef.value.validate()
    loading.value = true

    // 准备登录数据
    const loginData = {
      phone: smsLoginForm.phone,
      code: smsLoginForm.code,
      identity: smsLoginForm.identity
    }

    console.log('短信登录信息：', loginData)

    // 调用真正的登录接口
    try {
      await userStore.login(loginData)

      // 检查是否保存了universityId（仅高校用户）
      if (userStore.identity === 'university' && userStore.universityId) {
        console.log('高校用户登录成功，已保存universityId:', userStore.universityId)
      } else if (userStore.identity === 'university') {
        console.log('高校用户登录成功，但后端未返回universityId')
        
        // 尝试从localStorage加载universityId（适用于刚注册的高校用户）
        const savedUniversityId = localStorage.getItem('universityId')
        if (savedUniversityId) {
          userStore.setUniversityId(savedUniversityId)
          console.log('从localStorage加载universityId:', savedUniversityId)
          // 清除localStorage中的universityId，避免重复使用
          localStorage.removeItem('universityId')
        }
      }

      // 检查是否保存了schoolId（仅中学用户）
      if (userStore.identity === 'middle_school' && userStore.schoolId) {
        console.log('中学用户登录成功，已保存schoolId:', userStore.schoolId)
      } else if (userStore.identity === 'middle_school') {
        console.log('中学用户登录成功，但后端未返回schoolId')
        
        // 尝试从localStorage加载schoolId（适用于刚注册的中学用户）
        const savedSchoolId = localStorage.getItem('schoolId')
        if (savedSchoolId) {
          userStore.setSchoolId(savedSchoolId)
          console.log('从localStorage加载schoolId:', savedSchoolId)
          // 清除localStorage中的schoolId，避免重复使用
          localStorage.removeItem('schoolId')
        }
      }

      // 获取用户信息后跳转
      await userStore.getInfo()

      // 验证用户选择的身份类型是否与实际用户类型匹配
      const actualIdentity = mapUserTypeToIdentity(userStore.userType)
      if (smsLoginForm.identity !== actualIdentity) {
        ElMessage.error(`登录失败：您选择的身份类型（${getIdentityLabel(smsLoginForm.identity)}）与您的实际用户类型（${getUserTypeLabel(userStore.userType)}）不匹配`)
        // 强制清除所有登录状态
        userStore.token = ''
        userStore.id = ''
        userStore.name = ''
        userStore.nickName = ''
        userStore.avatar = ''
        userStore.roles = []
        userStore.permissions = []
        userStore.identity = ''
        userStore.userType = ''
        userStore.username = ''
        userStore.universityId = null
        userStore.schoolId = null
        userStore.authStatus = 'unverified'
        
        // 清除token
        removeToken()
        
        loading.value = false
        
        // 清除所有本地存储的状态
        localStorage.removeItem('rememberMe')
        localStorage.removeItem('phone')
        localStorage.removeItem('identity')
        
        // 直接重定向到首页，确保导航栏状态正确
        router.push('/')
        return
      }

      ElMessage.success('登录成功！')

      // 保存登录状态
      localStorage.setItem('rememberMe', 'true')
      localStorage.setItem('phone', smsLoginForm.phone)
      localStorage.setItem('identity', smsLoginForm.identity)

      // 根据用户身份跳转到不同页面
      let redirectPath = '/'
      switch (userStore.identity) {
        case 'university':
          redirectPath = '/university-profile'
          break
        case 'college':
          redirectPath = '/college-profile'
          break
        case 'middle_school':
          redirectPath = '/school-profile'
          break
        case 'reviewer':
          redirectPath = '/university-profile'
          break
        case 'ordinary':
          redirectPath = '/user-profile'
          break
        default:
          redirectPath = '/'
      }

      router.push(redirectPath)

    } catch (loginError) {
      ElMessage.error(loginError.message || '登录失败')
      console.error('登录错误:', loginError)
    }

  } catch (error) {
    console.log('表单验证失败:', error)
    loading.value = false
  }
}

// 发送验证码
const handleSendCode = async () => {
  if (!smsLoginForm.phone) {
    ElMessage.warning('请输入手机号码')
    return
  }

  // 验证手机号格式
  const phoneReg = /^1[3-9]\d{9}$/
  if (!phoneReg.test(smsLoginForm.phone)) {
    ElMessage.warning('请输入正确的手机号码')
    return
  }

  // 开始倒计时
  countdown.value = 60
  const timer = setInterval(() => {
    countdown.value--
    if (countdown.value <= 0) {
      clearInterval(timer)
    }
  }, 1000)

  // 模拟发送验证码
  ElMessage.success('验证码已发送')
  console.log('发送验证码到:', smsLoginForm.phone)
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

// 通行证登录处理
const handlePasscodeLogin = async () => {
  if (!passcodeLoginFormRef.value) return

  try {
    await passcodeLoginFormRef.value.validate()
    loading.value = true

    // 模拟通行证验证
    console.log('通行证验证:', passcodeLoginForm.passcode)

    // 验证通行证有效性
    const isValidPasscode = await validatePasscode(passcodeLoginForm.passcode)
    
    if (isValidPasscode) {
      // 通行证有效，显示信息填写弹窗
      showPasscodeInfoForm()
    } else {
      ElMessage.error('通行证无效或已过期')
    }

  } catch (error) {
    console.log('表单验证失败:', error)
  } finally {
    loading.value = false
  }
}

// 验证通行证
const validatePasscode = async (passcode) => {
  // 模拟API调用验证通行证
  // 这里应该调用后端API验证通行证的有效性
  return new Promise((resolve) => {
    setTimeout(() => {
      // 模拟验证逻辑：假设以"OPEN"开头的通行证有效
      const isValid = passcode.startsWith('OPEN')
      resolve(isValid)
    }, 500)
  })
}

// 显示通行证信息填写弹窗
const showPasscodeInfoForm = () => {
  // 重置表单数据
  Object.assign(passcodeInfoForm, {
    schoolName: '',
    nickname: '',
    college: '',
    major: '',
    phone: '',
    verificationCode: ''
  })
  
  // 显示弹窗
  showPasscodeInfoDialog.value = true
}

// 通行证信息发送验证码
const handlePasscodeSendCode = async () => {
  if (!passcodeInfoForm.phone) {
    ElMessage.warning('请输入手机号码')
    return
  }

  // 验证手机号格式
  const phoneReg = /^1[3-9]\d{9}$/
  if (!phoneReg.test(passcodeInfoForm.phone)) {
    ElMessage.warning('请输入正确的手机号码')
    return
  }

  // 开始倒计时
  passcodeCountdown.value = 60
  const timer = setInterval(() => {
    passcodeCountdown.value--
    if (passcodeCountdown.value <= 0) {
      clearInterval(timer)
    }
  }, 1000)

  // 模拟发送验证码
  ElMessage.success('验证码已发送到您的手机')
  console.log('发送验证码到:', passcodeInfoForm.phone)
}

// 取消通行证信息填写
const handleCancelPasscodeInfo = () => {
  showPasscodeInfoDialog.value = false
  ElMessage.info('已取消通行证登录')
}

// 提交通行证信息
const handleSubmitPasscodeInfo = async () => {
  if (!passcodeInfoFormRef.value) return

  try {
    await passcodeInfoFormRef.value.validate()
    passcodeLoading.value = true

    // 模拟验证码验证
    const isCodeValid = await verifyPasscodeVerificationCode(passcodeInfoForm.verificationCode)
    
    if (isCodeValid) {
      // 创建临时用户数据（使用高校用户身份，但限制为只读权限）
      const tempUserData = {
        username: `temp_${Date.now()}`,
        identity: 'university',
        isTemporary: true,
        schoolName: passcodeInfoForm.schoolName,
        nickname: passcodeInfoForm.nickname,
        college: passcodeInfoForm.college,
        major: passcodeInfoForm.major,
        phone: passcodeInfoForm.phone,
        passcode: passcodeLoginForm.passcode
      }

      // 模拟登录成功
      ElMessage.success('临时账号创建成功！欢迎参加高校开放日')
      
      // 关闭弹窗
      showPasscodeInfoDialog.value = false
      
      // 根据学校名称查找对应的大学ID
      const universityId = findUniversityIdByName(passcodeInfoForm.schoolName)
      
      if (universityId) {
        // 跳转到对应学校的开放日详情页面
        router.push(`/open-day/${universityId}`)
      } else {
        // 如果找不到对应的大学ID，跳转到开放日列表页面
        ElMessage.warning(`未找到"${passcodeInfoForm.schoolName}"的开放日信息，已跳转到开放日列表`)
        router.push('/open-day')
      }
    } else {
      ElMessage.error('验证码错误，请重新输入')
    }

  } catch (error) {
    console.log('表单验证失败:', error)
  } finally {
    passcodeLoading.value = false
  }
}

// 根据学校名称查找大学ID
const findUniversityIdByName = (universityName) => {
  // 导入lectureData.json数据
  const universities = lectureDataJson.universities || []
  
  // 精确匹配学校名称
  const university = universities.find(u => u.name === universityName)
  
  if (university) {
    return university.id
  }
  
  // 如果精确匹配失败，尝试模糊匹配
  const fuzzyMatch = universities.find(u => 
    u.name.includes(universityName) || universityName.includes(u.name)
  )
  
  return fuzzyMatch ? fuzzyMatch.id : null
}

// 验证通行证验证码
const verifyPasscodeVerificationCode = async (code) => {
  // 模拟API调用验证验证码
  return new Promise((resolve) => {
    setTimeout(() => {
      // 模拟验证逻辑：假设验证码为"123456"
      const isValid = code === '123456'
      resolve(isValid)
    }, 500)
  })
}

// 页面加载时检查记住的登录信息
onMounted(() => {
  const rememberMe = localStorage.getItem('rememberMe')
  const savedUsername = localStorage.getItem('username')
  const savedIdentity = localStorage.getItem('identity')

  if (rememberMe === 'true' && savedUsername) {
    passwordLoginForm.rememberMe = true
    passwordLoginForm.username = savedUsername
    if (savedIdentity) {
      passwordLoginForm.identity = savedIdentity
    }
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
  max-width: 600px;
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

/* 登录方式选项卡 */
.login-method-tabs {
  width: 100%;
  margin-bottom: 24px;
}

.login-tabs {
  width: 100%;
}

:deep(.el-tabs__nav-wrap::after) {
  background-color: #E5E5E5;
}

:deep(.el-tabs__item) {
  font-size: 16px;
  font-weight: 500;
  color: #666666;
}

:deep(.el-tabs__item.is-active) {
  color: #FF7800;
  font-weight: 600;
}

:deep(.el-tabs__active-bar) {
  background-color: #FF7800;
}

/* 表单样式 */
.login-form {
  margin-bottom: 24px;
  width: 100%;
}

.form-item {
  margin-bottom: 20px;
}

:deep(.el-input__wrapper) {
  border-radius: 8px;
  padding: 12px 16px;
}

:deep(.el-input__inner) {
  font-size: 16px;
}

/* 验证码按钮 */
.code-btn {
  background-color: #FF7800;
  border-color: #FF7800;
  color: white;
  font-size: 14px;
}

.code-btn:hover {
  background-color: #FF6600;
  border-color: #FF6600;
}

.code-btn:disabled {
  background-color: #cccccc;
  border-color: #cccccc;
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
  text-align: center;
  margin-top: 16px;
  padding: 0 8px;
}

:deep(.el-link--primary) {
  color: #FF7800;
  font-size: 14px;
}

:deep(.el-link--primary:hover) {
  color: #FF6600;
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

.login-btn:hover {
  background-color: #FF6600;
  border-color: #FF6600;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.3);
}

/* 第三方登录内容 */
.third-party-content {
  padding: 20px 0;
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

/* 通行证信息 */
.passcode-info {
  margin-top: 16px;
  padding: 12px;
  background-color: #f0f9ff;
  border-radius: 8px;
  border: 1px solid #e1f5fe;
}

.info-text {
  margin: 0;
  font-size: 14px;
  color: #0288d1;
  display: flex;
  align-items: center;
  gap: 8px;
}

.info-text .el-icon {
  color: #0288d1;
  font-size: 16px;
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

  .form-item {
    margin-bottom: 16px;
  }

  .login-btn {
    height: 44px;
    font-size: 15px;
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

:deep(.el-checkbox__input.is-checked .el-checkbox__inner) {
  background-color: #FF7800;
  border-color: #FF7800;
}

:deep(.el-checkbox__input.is-checked+.el-checkbox__label) {
  color: #FF7800;
}

:deep(.el-select .el-input.is-focus .el-input__wrapper) {
  box-shadow: 0 0 0 1px #FF7800 inset;
  border-color: #FF7800;
}
</style>