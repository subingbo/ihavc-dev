import Cookies from 'js-cookie'
import useMockUserStore from '../store/modules/user-mock'

const TokenKey = 'Admin-Token'

// export function getToken() {
//   return Cookies.get(TokenKey)
// }

export function getToken() {
  const userStore = useMockUserStore()
  return userStore.token
}


export function setToken(token) {
  return Cookies.set(TokenKey, token)
}

export function removeToken() {
  return Cookies.remove(TokenKey)
}
