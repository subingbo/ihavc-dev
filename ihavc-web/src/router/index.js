import { createWebHistory, createRouter } from 'vue-router'
/* Layout */
import Layout from '@/layout'
import WebLayout from '@/layout/components/WebLayout.vue'
// 导入路由守卫设置函数
import { setupRouterGuards } from './guards'

/**
 * Note: 路由配置项
 *
 * hidden: true                     // 当设置 true 的时候该路由不会再侧边栏出现 如401，login等页面，或者如一些编辑页面/edit/1
 * alwaysShow: true                 // 当你一个路由下面的 children 声明的路由大于1个时，自动会变成嵌套的模式--如组件页面
 *                                  // 只有一个时，会将那个子路由当做根路由显示在侧边栏--如引导页面
 *                                  // 若你想不管路由下面的 children 声明的个数都显示你的根路由
 *                                  // 你可以设置 alwaysShow: true，这样它就会忽略之前定义的规则，一直显示根路由
 * redirect: noRedirect             // 当设置 noRedirect 的时候该路由在面包屑导航中不可被点击
 * name:'router-name'               // 设定路由的名字，一定要填写不然使用<keep-alive>时会出现各种问题
 * query: '{"id": 1, "name": "ry"}' // 访问路由的默认传递参数
 * roles: ['admin', 'common']       // 访问路由的角色权限
 * permissions: ['a:a:a', 'b:b:b']  // 访问路由的菜单权限
 * meta : {
    noCache: true                   // 如果设置为true，则不会被 <keep-alive> 缓存(默认 false)
    title: 'title'                  // 设置该路由在侧边栏和面包屑中展示的名字
    icon: 'svg-name'                // 设置该路由的图标，对应路径src/assets/icons/svg
    breadcrumb: false               // 如果设置为false，则不会在breadcrumb面包屑中显示
    activeMenu: '/system/user'      // 当路由设置了该属性，则会高亮相对应的侧边栏。
  }
 */

// 公共路由
export const constantRoutes = [
  {
    path: '/',
    component: () => import('@/views/web/index.vue'),
    redirect: '/university',
    children: [
      {
        path: '',
        component: () => import('@/views/web/Home.vue'),
        name: 'Home',
        meta: { title: '首页' }
      },
      {
        path: 'university',
        component: () => import('@/views/web/university-web.vue'),
        name: 'University',
        meta: { title: '高校库' }
      },
      {
        path: 'university_info',
        component: () => import('@/views/web/university_info.vue'),
        name: 'university_info',
        meta: { title: '院校信息' }
      },
      {
        path: 'school',
        component: () => import('@/views/web/middle-school-web.vue'),
        name: 'School',
        meta: { title: '中学库' }
      },
      {
        path: 'school_info',
        name: 'school_info',
        component: () => import('@/views/web/middle-school-info.vue'),
        meta: { title: '中学信息' }
      },
      {
        path: 'contact',
        component: () => import('@/views/web/ContactUniversity.vue'),
        name: 'ContactUniversity',
        meta: { title: '高校沟通' }
      },
      {
        path: 'briefing',
        component: () => import('@/views/web/briefing-web.vue'),
        name: 'Briefing',
        meta: { title: '直播' },
      },
      {
        path: 'lecture',
        component: () => import('@/views/web/lecture-web.vue'),
        name: 'Lecture',
        meta: { title: '在线宣讲' },
      },
      {
        path: 'open-day',
        component: () => import('@/views/web/open-day-web.vue'),
        name: 'OpenDay',
        meta: { title: '高校开放日' },
      },
      {
        path: '/open-day/:id',
        name: 'OpenDayDetail',
        component: () => import('@/components/OpenDayWeb/OpenDayDetailFixed.vue'),
        props: true
      },
      // 高校开放日直播详情页
      {
        path: '/open-day-live/:collegeId',
        name: 'OpenDayLive',
        component: () => import("@/components/OpenDayWeb/OpenDayLive.vue"),
        props: true,
        meta: { title: '学院直播间' }
      },
      // 高校开放日在线聊天页面
      {
        path: '/open-day-chat/:collegeId',
        name: 'OpenDayChat',
        component: () => import("@/components/OpenDayWeb/OpenDayChatNew.vue"),
        props: true,
        meta: { title: '学院在线咨询' }
      },
      {
        path: '/lecture/:id',
        name: 'LectureDetail',
        component: () => import('@/components/LectureWeb/LectureDetailNew.vue'),
        props: true
      },
      // 视频直播详情页
      {
        path: '/live/:lectureId',
        name: 'VideoLive',
        component: () => import("@/components/LectureWeb/VideoLectureLive.vue"),
        props: true,
        meta: { title: '视频直播' }
      },
      // 教师端视频直播管理页面
      {
        path: '/live-teacher/:lectureId',
        name: 'VideoLiveTeacher',
        component: () => import("@/components/LectureWeb/VideoLectureForTeacher.vue"),
        props: true,
        meta: { title: '教师直播管理' }
      },
      // 聊天宣讲详情页
      {
        path: '/chat/:lectureId',
        name: 'ChatLectureDetail',
        component: () => import("@/components/LectureWeb/ChatLectureDetail.vue"),
        props: true,
        meta: { title: '在线聊天宣讲' }
      },
      // 直播的详情页
      {
        path: '/live-stream/:id',
        name: 'LiveStreamDetail',
        component: () => import("@/components/BriefingWeb/LiveStreamDetail.vue"),
        props: true
      },
      // 注册页面
      {
        path: 'register',
        component: () => import('@/views/web/register.vue'),
        name: 'Register',
        meta: { title: '用户注册' }
      },
      // 登录页面
      {
        path: 'login',
        component: () => import('@/views/web/login.vue'),
        name: 'Login',
        meta: { title: '用户登录' }
      },
      {
        path: 'profile',
        component: () => import('@/views/web/Profile.vue'),
        name: 'Profile',
        meta: {
          title: '个人资料',
          requiresAuth: true
        }
      },
      {
        path: 'university-profile',
        component: () => import('@/views/web/UniversityProfile.vue'),
        name: 'UniversityProfile',
        meta: {
          title: '高校资料',
          requiresAuth: true,
          allowedRoles: ['university', 'college', 'temp']
        }
      },{
        path: 'school-profile',
        component: () => import('@/views/web/SchoolProfile.vue'),
        name: 'SchoolProfile',
        meta: {
          title: '中学资料',
          requiresAuth: true,
          allowedRoles: ['middle_school']
        }
      }, {
        path: 'college-profile',
        component: () => import('@/views/web/CollegeProfile.vue'),
        name: 'CollegeProfile',
        meta: {
          title: '学院资料',
          requiresAuth: true,
          allowedRoles: ['college']
        }
      }, {
        path: 'school-stream-manage',
        component: () => import('@/views/web/SchoolStreamManage.vue'),
        name: 'SchoolStreamManage',
        meta: {
          title: '中学直播管理',
          requiresAuth: true,
          allowedRoles: ['middle_school']
        }
      },
      // 统一认证页面
      {        path: 'unified-auth',
        component: () => import('@/views/web/UnifiedAuth.vue'),
        name: 'UnifiedAuth',
        meta: { title: '统一认证' }
      },
      // 高校管理页面
      {
        path: 'university-manage',
        component: () => import('@/views/university/UniversityManage.vue'),
        name: 'UniversityManage',
        meta: {
          title: '高校管理中心',
          requiresAuth: true,
          allowedRoles: ['university', 'college']
        }
      }
    ]
  },
  {
    path: '/404',
    component: () => import('@/views/error/404.vue'),
    hidden: true
  },
  {
    path: "/:pathMatch(.*)*",
    redirect: '/404'
  }
]

// 动态路由，已清空
export const dynamicRoutes = []

const router = createRouter({
  history: createWebHistory(),
  routes: constantRoutes,
  scrollBehavior(to, from, savedPosition) {
    if (savedPosition) {
      return savedPosition
    }
    return { top: 0 }
  },
})

// 设置路由守卫
setupRouterGuards(router)

export default router
