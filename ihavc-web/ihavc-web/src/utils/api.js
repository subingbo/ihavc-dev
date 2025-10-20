import axios from "axios";

// 简单的封装
const api = axios.create({
  baseURL: 'http://localhost:8080/',
  timeout: 10000, // 超时时间（毫秒）
  headers: {
    'Content-Type': 'application/json',
  },
})

// 请求拦截器 - 自动添加token
api.interceptors.request.use(
  (config) => {
    // 从localStorage获取token
    const token = localStorage.getItem('token')
    if (token) {
      config.headers['Authorization'] = 'Bearer ' + token
    }
    return config
  },
  (error) => {
    return Promise.reject(error)
  }
)

// 响应拦截器
api.interceptors.response.use(
  (response) => {
    const data = response.data

    if (data.code != 200) {
      console.error('请求错误：', data.message)
      return Promise.reject(data) // 请求错误
    }

    return data // 返回请求的数据
  },
  (error) => {
    if (error.response) {
      const { status } = error.response
      console.log('请求错误：', status);
    }

    return Promise.reject(error)
  }

)

export default api