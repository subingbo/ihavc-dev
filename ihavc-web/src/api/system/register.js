import request from '@/utils/request'

// 用户注册
export function register(data) {
  return request({
    url: '/register',
    method: 'post',
    headers: { isToken: false },
    data: data
  })
}

// 检查注册功能是否开启
export function checkRegisterEnabled() {
  return request({
    url: '/system/config/configKey/sys.account.registerUser',
    method: 'get',
    headers: { isToken: false }
  })
}

// 获取验证码
export function getCodeImg() {
  return request({
    url: '/captchaImage',
    method: 'get',
    timeout: 20000
  })
}