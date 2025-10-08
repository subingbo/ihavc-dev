import router from './router'
import NProgress from 'nprogress'
import 'nprogress/nprogress.css'

NProgress.configure({ showSpinner: false })

router.beforeEach((to, from, next) => {
  NProgress.start()
  // 允许所有路由访问，不做权限拦截
  next()
})

router.afterEach(() => {
  NProgress.done()
})
