import Cookies from 'js-cookie'
import useUserStore from '../store/modules/user'

const TokenKey = 'Admin-Token'

export function getToken() {
  return Cookies.get(TokenKey)
}

export function setToken(token) {
  // 明确设置Cookie选项，确保在当前域名下可用
  const options = {
    expires: 7, // 7天过期
    path: '/', // 所有路径
  }

  return Cookies.set(TokenKey, token, options)
}

export function removeToken() {
  return Cookies.remove(TokenKey)
}
