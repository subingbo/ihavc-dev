import router from './router'
import NProgress from 'nprogress'
import 'nprogress/nprogress.css'
import useUserStore from '@/store/modules/user'
import { getToken } from '@/utils/auth'

NProgress.configure({ showSpinner: false })

// 免登录白名单路由
const whiteList = ['/login', '/register', '/forgot-password']

router.beforeEach(async (to, from, next) => {
  NProgress.start()

  const userStore = useUserStore()

  // 判断用户是否已登录
  const hasToken = getToken()

  if (hasToken) {
    if (to.path === '/login') {
      // 已登录状态下，访问登录页会重定向到首页
      next({ path: '/' })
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
