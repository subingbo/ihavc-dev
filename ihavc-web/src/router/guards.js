import { ElMessage } from 'element-plus'
import useUserStore from '@/store/modules/user'
import { getToken } from '@/utils/auth'

/**
 * 设置路由守卫
 * @param {Router} routerInstance - Vue Router 实例
 */
export function setupRouterGuards(routerInstance) {
  // 白名单路由（不需要登录就可以访问的基础功能页面）
  const whiteList = [
    '/login',
    '/register',
    '/',
    '/university',
    '/school',
    '/university_info',
    '/school_info',
    '/contact',
    '/briefing',
    '/lecture',
    '/open-day',
    '/user-profile',
    '/404',
    '/open-day/:id',
    '/open-day-live/:collegeId',
    '/open-day-chat/:collegeId',
    '/lecture/:id',
    '/live/:lectureId',
    '/chat/:lectureId',
    '/live-stream/:id',
    '/live-publish'
  ]

  // 路由前置守卫
  routerInstance.beforeEach(async (to, from, next) => {
    // 设置页面标题
    if (to.meta.title) {
      document.title = `${to.meta.title} - IHAVC高校招生平台`
    }

    // 获取token
    const token = getToken()
    const userStore = useUserStore()

    // 如果有token，说明用户已登录
    if (token) {
      if (to.path === '/login') {
        // 已登录用户访问登录页，重定向到首页
        next({ path: '/' })
      } else {
        // 检查是否在白名单中
        const isInWhitelist = whiteList.some(path => {
          if (path.includes(':')) {
            // 处理带参数的路由模式
            const pathRegex = new RegExp(path.replace(/:[^/]+/g, '[^/]+'))
            return pathRegex.test(to.path)
          }
          return to.path === path || to.path.startsWith(path + '/')
        })

        if (isInWhitelist) {
          // 白名单路由直接放行，不验证token
          next()
        } else {
          // 确保用户信息已加载
          if (!userStore.name) {
            try {
              await userStore.getInfo()
            } catch (error) {
              // 获取用户信息失败，可能是token过期
              ElMessage.error('登录状态已过期，请重新登录')
              await userStore.logOut()
              next(`/login?redirect=${to.path}`)
              return
            }
          }

          next()
        }
      }
    } else {
      // 没有token
      // 检查是否在白名单中（支持带参数的路由）
      const isInWhitelist = whiteList.some(path => {
        if (path.includes(':')) {
          // 处理带参数的路由模式
          const pathRegex = new RegExp(path.replace(/:[^/]+/g, '[^/]+'))
          return pathRegex.test(to.path)
        }
        return to.path === path || to.path.startsWith(path + '/')
      })

      // 检查路由是否需要登录权限
      if (to.meta && to.meta.requiresAuth) {
        // 需要权限但未登录，重定向到登录页
        ElMessage.warning('请先登录')
        next(`/login?redirect=${to.path}`)
        return
      }

      if (isInWhitelist) {
        // 在白名单中，直接放行
        next()
      } else {
        // 不在白名单中且不需要权限，也放行（允许访问基础功能）
        next()
      }
    }
  })

  // 路由后置守卫
  routerInstance.afterEach((to, from) => {
    // 页面访问统计等后续处理
  })

  // 路由错误处理
  routerInstance.onError((error) => {
    console.error('路由错误:', error)
    ElMessage.error('页面加载失败，请稍后重试')
  })
}