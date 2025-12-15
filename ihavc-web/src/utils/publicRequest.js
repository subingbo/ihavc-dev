import axios from 'axios'
import { ElNotification, ElMessage } from 'element-plus'
import errorCode from '@/utils/errorCode'
import { tansParams } from '@/utils/ruoyi'

// 是否显示重新登录
export let isRelogin = { show: false }

axios.defaults.headers['Content-Type'] = 'application/json;charset=utf-8'

// 创建axios实例 - 用于开放接口，不携带token
const service = axios.create({
  // axios中请求配置有baseURL选项，表示请求URL公共部分
  baseURL: import.meta.env.VITE_APP_BASE_API,
  // 超时
  timeout: 10000
})

// request拦截器
service.interceptors.request.use(async config => {
  // 开放接口默认不需要token，但是如果有token也会携带
  // 注意：可以通过config.headers.isToken = false来强制不携带token

  const isNoToken = (config.headers || {}).isToken === false

  // 如果没有明确禁止携带token，则检查并添加
  if (!isNoToken) {
    try {
      const { getToken } = await import('@/utils/auth')
      const token = getToken()
      if (token) {
        config.headers['Authorization'] = 'Bearer ' + token
      }
    } catch (error) {
      // 如果获取token失败，继续请求但不携带token
      console.log('获取token失败，继续请求')
    }
  }

  // get请求映射params参数
  if (config.method === 'get' && config.params) {
    let url = config.url + '?' + tansParams(config.params)
    url = url.slice(0, -1)
    config.params = {}
    config.url = url
  }

  return config
}, error => {
  console.log(error)
  Promise.reject(error)
})

// 响应拦截器
service.interceptors.response.use(res => {
  // 未设置状态码则默认成功状态
  // console.log(res);

  // 检查是否是直接的数组数据（开放接口）
  if (Array.isArray(res.data)) {
    // console.log('开放接口返回数组数据，直接返回')
    return Promise.resolve(res.data)
  }

  // console.log('原始响应:', res)
  // console.log('响应数据:', res.data)
  // console.log('响应code:', res.data?.code)

  // 检查响应数据结构
  let code, msg

  // 如果响应数据有 code 字段，说明是封装的响应格式
  if (res.data && typeof res.data === 'object' && 'code' in res.data) {
    code = res.data.code
    msg = errorCode[code] || res.data.msg || errorCode['default']
  } else {
    // 如果没有 code 字段，说明是直接的数据或者 HTTP 状态码就是成功标识
    code = res.status === 200 ? 200 : 0
    msg = res.data?.msg || errorCode['default']
  }

  // console.log(code);
  // 二进制数据则直接返回
  if (res.request.responseType === 'blob' || res.request.responseType === 'arraybuffer') {
    return res.data
  }
  if (code === 401) {
    // 对于开放接口，401错误不应该触发重新登录逻辑
    ElMessage({ message: '接口访问权限受限', type: 'error' })
    return Promise.reject(res)
  } else if (code === 500) {
    ElMessage({ message: msg, type: 'error' })
    return Promise.reject(res)
  } else if (code === 601) {
    ElMessage({ message: msg, type: 'warning' })
    return Promise.reject(res)
  } else if (code !== 200 && code !== 0) {
    // 只有当 code 不是 200（成功）也不是 0（无code字段的默认成功）时才报错
    ElNotification.error({ title: msg })
    return Promise.reject(res)
  } else {
    return Promise.resolve(res.data)
  }
},
  error => {
    console.log('err' + error)
    let { message } = error
    if (message == "Network Error") {
      message = "后端接口连接异常"
    } else if (message.includes("timeout")) {
      message = "系统接口请求超时"
    } else if (message.includes("Request failed with status code")) {
      message = "系统接口" + message.substr(message.length - 3) + "异常"
    }
    ElMessage({ message: message, type: 'error', duration: 5 * 1000 })
    return Promise.reject(error)
  }
)

// 通用下载方法
export async function download(url, params, filename, config) {
  const { ElLoading } = await import('element-plus')
  const { saveAs } = await import('file-saver')

  const downloadLoadingInstance = ElLoading.service({
    text: "正在下载数据，请稍候",
    background: "rgba(0, 0, 0, 0.7)",
  })
  return service.post(url, params, {
    transformRequest: [(params) => { return tansParams(params) }],
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    responseType: 'blob',
    ...config
  }).then(async (data) => {
    const { blobValidate } = await import('@/utils/ruoyi')
    const isBlob = blobValidate(data)
    if (isBlob) {
      const blob = new Blob([data])
      saveAs(blob, filename)
    } else {
      const resText = await data.text()
      const rspObj = JSON.parse(resText)
      const errMsg = errorCode[rspObj.code] || rspObj.msg || errorCode['default']
      ElMessage.error(errMsg)
    }
    downloadLoadingInstance.close()
  }).catch((r) => {
    console.error(r)
    ElMessage.error('下载文件出现错误，请联系管理员！')
    downloadLoadingInstance.close()
  })
}

export default service