/**
 * 用户模拟数据管理工具
 * 用于在开发阶段模拟不同用户类型的登录和数据返回
 */

// 导入用户数据
import ordinaryUserMock from '@/data/user-mock/ordinary-user.json'
import universityUserMock from '@/data/user-mock/university-user.json'
import collegeUserMock from '@/data/user-mock/college-user.json'
import middleSchoolUserMock from '@/data/user-mock/middle-school-user.json'
import tempUserMock from '@/data/user-mock/temp-user.json'
import reviewerUserMock from '@/data/user-mock/reviewer-user.json'

/**
 * 用户类型枚举
 */
export const USER_TYPES = {
  ORDINARY: 'ordinary',
  UNIVERSITY: 'university',
  COLLEGE: 'college',
  MIDDLE_SCHOOL: 'middle_school',
  TEMP: 'temp',
  REVIEWER: 'reviewer'
}

/**
 * 用户中文名称映射
 */
export const USER_TYPE_NAMES = {
  [USER_TYPES.ORDINARY]: '普通用户',
  [USER_TYPES.UNIVERSITY]: '高校用户',
  [USER_TYPES.COLLEGE]: '高校学院用户',
  [USER_TYPES.MIDDLE_SCHOOL]: '中学用户',
  [USER_TYPES.TEMP]: '临时访客',
  [USER_TYPES.REVIEWER]: '资料审核员'
}

/**
 * 用户模拟数据映射
 */
const USER_MOCK_DATA = {
  [USER_TYPES.ORDINARY]: ordinaryUserMock,
  [USER_TYPES.UNIVERSITY]: universityUserMock,
  [USER_TYPES.COLLEGE]: collegeUserMock,
  [USER_TYPES.MIDDLE_SCHOOL]: middleSchoolUserMock,
  [USER_TYPES.TEMP]: tempUserMock,
  [USER_TYPES.REVIEWER]: reviewerUserMock
}

/**
 * 模拟登录验证
 * @param {string} username - 用户名
 * @param {string} password - 密码
 * @param {string} identity - 用户身份
 * @param {Object} options - 额外选项（如临时账号信息）
 * @returns {Promise} 返回登录结果Promise
 */
export function mockLogin(username, password, identity, options = {}) {
  return new Promise((resolve, reject) => {
    // 模拟网络延迟
    setTimeout(() => {
      // 检查是否为临时账号
      if (options.isTemporary) {
        // 临时账号直接创建，不验证用户名密码
        const tempUserData = createTemporaryUser(username, identity, options)
        resolve(tempUserData)
        return
      }

      // 验证身份和用户名密码（常规账号）
      const validAccounts = {
        ordinary: { username: 'ordinary', password: '123456' },
        university: { username: 'university', password: '123456' },
        college: { username: 'college', password: '123456' },
        middle_school: { username: 'middle_school', password: '123456' },
        reviewer: { username: 'reviewer', password: '123456' }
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
 * 创建临时用户数据
 * @param {string} username - 用户名
 * @param {string} identity - 用户身份
 * @param {Object} options - 临时账号信息
 * @returns {Object} 临时用户数据
 */
function createTemporaryUser(username, identity, options) {
  // 临时账号使用专门的权限配置，只具有查看权限
  const baseData = JSON.parse(JSON.stringify(tempUserMock))
  
  // 生成唯一的用户ID
  const tempUserId = `temp_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
  
  // 更新用户信息
  baseData.user.userId = tempUserId
  baseData.user.userName = username
  baseData.user.nickName = options.college ? `${options.college}临时用户` : '临时用户'
  baseData.user.phone = options.phone || ''
  
  // 设置用户类型为temp，表示临时账号
  baseData.userType = 'temp'
  
  // 设置临时账号标识
  baseData.isTemporary = true
  baseData.tempInfo = {
    passcode: options.passcode,
    college: options.college,
    major: options.major,
    phone: options.phone,
    createdTime: new Date().toISOString()
  }
  
  return baseData
}

/**
 * 根据用户类型获取模拟用户信息
 * @param {string} userType - 用户类型
 * @returns {Object} 用户模拟数据
 */
export function getMockUserInfo(userType) {
  return USER_MOCK_DATA[userType] || USER_MOCK_DATA[USER_TYPES.ORDINARY]
}