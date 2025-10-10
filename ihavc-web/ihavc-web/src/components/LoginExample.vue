<template>
  <div class="login-container">
    <h2>登录示例</h2>
    <form @submit.prevent="handleLogin">
      <div class="form-group">
        <label>用户名:</label>
        <input 
          v-model="loginForm.username" 
          type="text" 
          placeholder="请输入用户名"
          required
        />
      </div>
      
      <div class="form-group">
        <label>密码:</label>
        <input 
          v-model="loginForm.password" 
          type="password" 
          placeholder="请输入密码"
          required
        />
      </div>
      
      <div class="form-group">
        <label>验证码:</label>
        <div class="captcha-container">
          <input 
            v-model="loginForm.code" 
            type="text" 
            placeholder="请输入验证码"
            required
          />
          <img 
            v-if="captchaImg" 
            :src="captchaImg" 
            @click="getCaptcha"
            class="captcha-img"
            alt="验证码"
          />
          <button type="button" @click="getCaptcha">刷新验证码</button>
        </div>
      </div>
      
      <button type="submit" :disabled="loading">
        {{ loading ? '登录中...' : '登录' }}
      </button>
    </form>
    
    <div v-if="message" class="message" :class="messageType">
      {{ message }}
    </div>
    
    <div v-if="token" class="token-info">
      <h3>登录成功！</h3>
      <p><strong>获取到的JWT Token:</strong></p>
      <textarea readonly :value="token" class="token-display"></textarea>
      <p class="token-explanation">
        这个token已经自动保存到localStorage中，后续的API请求会自动携带这个token进行认证。
      </p>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '../utils/api'

const loginForm = ref({
  username: '',
  password: '',
  code: '',
  uuid: ''
})

const captchaImg = ref('')
const loading = ref(false)
const message = ref('')
const messageType = ref('')
const token = ref('')

// 获取验证码
const getCaptcha = async () => {
  try {
    const response = await api.get('/captchaImage')
    if (response.code === 200) {
      captchaImg.value = `data:image/jpeg;base64,${response.img}`
      loginForm.value.uuid = response.uuid
    }
  } catch (error) {
    console.error('获取验证码失败:', error)
    showMessage('获取验证码失败', 'error')
  }
}

// 处理登录
const handleLogin = async () => {
  loading.value = true
  message.value = ''
  
  try {
    const response = await api.post('/login', {
      username: loginForm.value.username,
      password: loginForm.value.password,
      code: loginForm.value.code,
      uuid: loginForm.value.uuid
    })
    
    if (response.code === 200) {
      token.value = response.token
      // 保存token到localStorage
      localStorage.setItem('token', response.token)
      showMessage('登录成功！', 'success')
    } else {
      showMessage(response.msg || '登录失败', 'error')
    }
  } catch (error) {
    console.error('登录失败:', error)
    showMessage(error.msg || '登录失败', 'error')
    // 登录失败后刷新验证码
    getCaptcha()
  } finally {
    loading.value = false
  }
}

// 显示消息
const showMessage = (msg, type) => {
  message.value = msg
  messageType.value = type
  setTimeout(() => {
    message.value = ''
  }, 5000)
}

// 组件挂载时获取验证码
onMounted(() => {
  getCaptcha()
})
</script>

<style scoped>
.login-container {
  max-width: 400px;
  margin: 50px auto;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 8px;
  background-color: #f9f9f9;
}

.form-group {
  margin-bottom: 15px;
}

.form-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.form-group input {
  width: 100%;
  padding: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.captcha-container {
  display: flex;
  align-items: center;
  gap: 10px;
}

.captcha-container input {
  flex: 1;
}

.captcha-img {
  height: 40px;
  cursor: pointer;
  border: 1px solid #ccc;
}

button {
  width: 100%;
  padding: 10px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover:not(:disabled) {
  background-color: #0056b3;
}

button:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.message {
  margin-top: 15px;
  padding: 10px;
  border-radius: 4px;
  text-align: center;
}

.message.success {
  background-color: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.message.error {
  background-color: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}

.token-info {
  margin-top: 20px;
  padding: 15px;
  background-color: #e7f3ff;
  border: 1px solid #b3d9ff;
  border-radius: 4px;
}

.token-display {
  width: 100%;
  height: 100px;
  padding: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-family: monospace;
  font-size: 12px;
  resize: vertical;
  box-sizing: border-box;
}

.token-explanation {
  margin-top: 10px;
  font-size: 14px;
  color: #666;
  font-style: italic;
}
</style>