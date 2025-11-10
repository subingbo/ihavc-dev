import router from './router'
import NProgress from 'nprogress'
import 'nprogress/nprogress.css'
import useMockUserStore from '@/store/modules/user-mock'
import { getToken } from '@/utils/auth'

NProgress.configure({ showSpinner: false })

// 免登录白名单路由
const whiteList = ['/login', '/register', '/forgot-password']

router.beforeEach(async (to, from, next) => {
  NProgress.start()

  const userStore = useMockUserStore()

  // 检查是否有token，如果有则初始化用户状态
  if (getToken() && !userStore.isLoggedIn) {
    await userStore.initState()
  }

  // 判断用户是否已登录 - 优先检查isLoggedIn状态，token作为辅助验证
  const isLoggedIn = userStore.isLoggedIn
  const hasToken = userStore.token
  const isAuthenticated = isLoggedIn && hasToken

  if (isAuthenticated) {
    // 已登录状态下，访问登录页会重定向到首页
    if (to.path === '/login') {
      const redirectPath = userStore.getHomeRoute()
      next({ path: redirectPath })
      NProgress.done()
    } else {
      // 已登录状态，直接放行
      next()
    }
  } else {
    // 未登录状态
    if (whiteList.includes(to.path)) {
      // 白名单路由，直接放行
      next()
    } else {
      // 非白名单路由，重定向到登录页
      next(`/login?redirect=${encodeURIComponent(to.fullPath)}`)
      NProgress.done()
    }
  }
})

router.afterEach(() => {
  NProgress.done()
})
