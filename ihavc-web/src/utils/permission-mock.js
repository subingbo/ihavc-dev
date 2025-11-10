import useMockUserStore from '@/store/modules/user-mock'

/**
 * Mock用户权限管理工具
 * 用于检查Mock用户的权限和角色
 */

/**
 * 检查用户是否已登录
 * @returns {boolean} 是否已登录
 */
export function isAuthenticated() {
  const mockUserStore = useMockUserStore()
  return mockUserStore.isLoggedIn
}

/**
 * 检查用户是否为高校相关用户
 * @returns {boolean} 是否为高校相关用户
 */
export function isUniversityUser() {
  const mockUserStore = useMockUserStore()
  return mockUserStore.isUniversityRelated
}

/**
 * 检查用户是否有特定角色
 * @param {string|Array} roles - 角色或角色数组
 * @returns {boolean} 是否有权限
 */
export function hasMockRole(roles) {
  const mockUserStore = useMockUserStore()
  const userRole = mockUserStore.userType

  if (!userRole) return false

  if (Array.isArray(roles)) {
    return roles.includes(userRole)
  }

  return userRole === roles
}

/**
 * 检查用户是否有特定权限
 * @param {string|Array} permissions - 权限或权限数组
 * @returns {boolean} 是否有权限
 */
export function hasMockPermission(permissions) {
  const mockUserStore = useMockUserStore()

  if (!mockUserStore.permissions || mockUserStore.permissions.length === 0) {
    return false
  }

  if (Array.isArray(permissions)) {
    return permissions.some(permission => mockUserStore.hasPermission(permission))
  }

  return mockUserStore.hasPermission(permissions)
}

/**
 * 获取用户首页路由
 * @returns {string} 首页路由
 */
export function getUserHomeRoute() {
  const mockUserStore = useMockUserStore()
  return mockUserStore.getHomeRoute()
}

/**
 * 检查路由是否需要权限验证
 * @param {Object} route - 路由对象
 * @returns {boolean} 是否需要权限验证
 */
export function requiresAuth(route) {
  return route.meta && route.meta.requiresAuth === true
}

/**
 * 检查用户是否有访问路由的权限
 * @param {Object} route - 路由对象
 * @returns {boolean} 是否有权限访问
 */
export function canAccessRoute(route) {
  // 如果路由不需要权限，直接允许访问
  if (!requiresAuth(route)) {
    return true
  }

  // 检查用户是否已登录
  if (!isAuthenticated()) {
    return false
  }

  // 检查角色权限
  if (route.meta && route.meta.allowedRoles) {
    if (!hasMockRole(route.meta.allowedRoles)) {
      return false
    }
  }

  // 检查特定权限
  if (route.meta && route.meta.permissions) {
    if (!hasMockPermission(route.meta.permissions)) {
      return false
    }
  }

  return true
}

/**
 * 权限指令辅助函数（Mock版本）
 * 用于处理 v-permission-mock 指令
 */
export function checkMockPermission(el, binding) {
  const { value } = binding
  const hasAuth = hasMockPermission(value)

  if (!hasAuth) {
    // 移除DOM元素
    el.parentNode && el.parentNode.removeChild(el)
  }
}

/**
 * 角色指令辅助函数（Mock版本）
 * 用于处理 v-role-mock 指令
 */
export function checkMockRole(el, binding) {
  const { value } = binding
  const hasRoleAuth = hasMockRole(value)

  if (!hasRoleAuth) {
    // 移除DOM元素
    el.parentNode && el.parentNode.removeChild(el)
  }
}