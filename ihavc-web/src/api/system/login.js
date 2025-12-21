import request from '@/utils/request'

/**
 * 用户登录
 * @param {Object} data 登录信息
 * @param {string} data.username 用户名
 * @param {string} data.password 密码
 * @param {string} data.code 验证码
 * @param {string} data.uuid 验证码唯一标识
 * @returns {Promise} 登录结果
 */
export function login(data) {
  return request({
    url: '/login',
    method: 'post',
    data: data
  })
}

/**
 * 退出登录
 * @returns {Promise} 退出结果
 */
export function logout() {
  return request({
    url: '/logout',
    method: 'post'
  })
}