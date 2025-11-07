/**
 * 用户模拟数据管理工具
 * 用于在开发阶段模拟不同用户类型的登录和数据返回
 */

// 导入用户数据
import ordinaryUserMock from '@/data/user-mock/ordinary-user.json'
import universityUserMock from '@/data/user-mock/university-user.json'
import collegeUserMock from '@/data/user-mock/college-user.json'
import middleSchoolUserMock from '@/data/user-mock/middle-school-user.json'

/**
 * 用户类型枚举
 */
export const USER_TYPES = {
  ORDINARY: 'ordinary',
  UNIVERSITY: 'university',
  COLLEGE: 'college',
  MIDDLE_SCHOOL: 'middle_school'
}

/**
 * 用户中文名称映射
 */
export const USER_TYPE_NAMES = {
  [USER_TYPES.ORDINARY]: '普通用户',
  [USER_TYPES.UNIVERSITY]: '高校用户',
  [USER_TYPES.COLLEGE]: '高校学院用户',
  [USER_TYPES.MIDDLE_SCHOOL]: '中学用户'
}

/**
 * 用户模拟数据映射
 */
const USER_MOCK_DATA = {
  [USER_TYPES.ORDINARY]: ordinaryUserMock,
  [USER_TYPES.UNIVERSITY]: universityUserMock,
  [USER_TYPES.COLLEGE]: collegeUserMock,
  [USER_TYPES.MIDDLE_SCHOOL]: middleSchoolUserMock
}

/**
 * 模拟登录验证
 * @param {string} username - 用户名
 * @param {string} password - 密码
 * @param {string} identity - 用户身份
 * @returns {Promise} 返回登录结果Promise
 */
export function mockLogin(username, password, identity) {
  return new Promise((resolve, reject) => {
    // 模拟网络延迟
    setTimeout(() => {
      // 验证身份和用户名密码
      const validAccounts = {
        ordinary: { username: 'ordinary', password: '123456' },
        university: { username: 'university', password: '123456' },
        college: { username: 'college', password: '123456' },
        middle_school: { username: 'middle_school', password: '123456' }
      }

      const validAccount = validAccounts[identity]

      if (!validAccount) {
        reject(new Error('请选择用户身份'))
        return
      }

      if (username !== validAccount.username || password !== validAccount.password) {
        reject(new Error('用户名或密码错误'))
        return
      }

      // 返回对应的模拟数据
      const userData = JSON.parse(JSON.stringify(USER_MOCK_DATA[identity]))
      resolve(userData)
    }, 1000) // 模拟1秒的网络延迟
  })
}

/**
 * 根据用户类型获取模拟用户信息
 * @param {string} userType - 用户类型
 * @returns {Object} 用户模拟数据
 */
export function getMockUserInfo(userType) {
  return USER_MOCK_DATA[userType] || USER_MOCK_DATA[USER_TYPES.ORDINARY]
}