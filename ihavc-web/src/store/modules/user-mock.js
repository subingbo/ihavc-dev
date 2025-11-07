import router from '@/router'
import { ElMessageBox } from 'element-plus'
import { getToken, setToken, removeToken } from '@/utils/auth'
import { isHttp, isEmpty } from "@/utils/validate"
import defAva from '@/assets/images/profile.jpg'
import { mockLogin, getMockUserInfo, USER_TYPES } from '@/utils/user-mock'

const useMockUserStore = defineStore(
  'mockUser',
  {
    persist: {
      key: 'mock-user-state',
      storage: localStorage,
      paths: ['token', 'id', 'name', 'nickName', 'avatar', 'roles', 'permissions', 'userType', 'isLoggedIn']
    },
    state: () => ({
      token: getToken(),
      id: '',
      name: '',
      nickName: '',
      avatar: '',
      roles: [],
      permissions: [],
      userType: '', // 用户身份类型：ordinary, university, college, middle_school
      universityInfo: null, // 高校信息
      collegeInfo: null, // 学院信息
      schoolInfo: null, // 中学信息
      isLoggedIn: false // 登录状态
    }),
    getters: {
      // 获取用户中文名称
      userTypeDisplayName: (state) => {
        const typeNames = {
          [USER_TYPES.ORDINARY]: '普通用户',
          [USER_TYPES.UNIVERSITY]: '高校用户',
          [USER_TYPES.COLLEGE]: '高校学院用户',
          [USER_TYPES.MIDDLE_SCHOOL]: '中学用户'
        }
        return typeNames[state.userType] || '未知用户'
      },

      // 判断是否为高校相关用户
      isUniversityRelated: (state) => {
        return state.userType === USER_TYPES.UNIVERSITY || state.userType === USER_TYPES.COLLEGE
      },

      // 判断是否有管理权限
      hasAdminPermission: (state) => {
        return state.userType !== USER_TYPES.ORDINARY
      }
    },
    actions: {
      // 初始化状态 - 在应用启动时调用
      initState() {
        // 从localStorage恢复状态
        const savedToken = getToken();
        if (savedToken) {
          this.token = savedToken;
          this.isLoggedIn = true;
          // 尝试获取用户信息
          this.mockGetInfo().catch(() => {
            // 如果获取失败，清除token
            this.mockLogout();
          });
        }
      },
      
      // 模拟登录
      mockLogin(userInfo) {
        const username = userInfo.username.trim()
        const password = userInfo.password
        const identity = userInfo.identity

        return new Promise((resolve, reject) => {
          mockLogin(username, password, identity).then(res => {
            // 设置token
            setToken(res.token)
            this.token = res.token

            // 解析用户信息
            const user = res.user
            let avatar = user.avatar || ""
            if (!isHttp(avatar)) {
              avatar = (isEmpty(avatar)) ? defAva : import.meta.env.VITE_APP_BASE_API + avatar
            }

            // 设置基本信息
            this.id = user.userId
            this.name = user.userName
            this.nickName = user.nickName
            this.avatar = avatar
            this.userType = res.userType
            this.isLoggedIn = true

            // 设置角色和权限
            if (res.roles && res.roles.length > 0) {
              this.roles = res.roles
              this.permissions = res.permissions
            } else {
              this.roles = ['ROLE_DEFAULT']
              this.permissions = []
            }

            // 设置特定用户类型的信息
            if (res.universityInfo) {
              this.universityInfo = res.universityInfo
            }
            if (res.collegeInfo) {
              this.collegeInfo = res.collegeInfo
            }
            if (res.schoolInfo) {
              this.schoolInfo = res.schoolInfo
            }

            /* 初始密码提示 */
            if(res.isDefaultModifyPwd) {
              ElMessageBox.confirm('您的密码还是初始密码，请修改密码！',  '安全提示', {
                confirmButtonText: '确定',
                cancelButtonText: '取消',
                type: 'warning'
              }).then(() => {
                router.push({ name: 'Profile', params: { activeTab: 'resetPwd' } })
              }).catch(() => {})
            }

            /* 过期密码提示 */
            if(!res.isDefaultModifyPwd && res.isPasswordExpired) {
              ElMessageBox.confirm('您的密码已过期，请尽快修改密码！',  '安全提示', {
                confirmButtonText: '确定',
                cancelButtonText: '取消',
                type: 'warning'
              }).then(() => {
                router.push({ name: 'Profile', params: { activeTab: 'resetPwd' } })
              }).catch(() => {})
            }

            resolve(res)
          }).catch(error => {
            reject(error)
          })
        })
      },

      // 获取用户信息（模拟）
      mockGetInfo() {
        return new Promise((resolve, reject) => {
          if (!this.token) {
            reject(new Error('未登录'))
            return
          }

          try {
            // 根据当前用户类型获取对应的模拟数据
            const mockData = getMockUserInfo(this.userType)
            const user = mockData.user

            let avatar = user.avatar || ""
            if (!isHttp(avatar)) {
              avatar = (isEmpty(avatar)) ? defAva : import.meta.env.VITE_APP_BASE_API + avatar
            }

            // 更新用户信息
            this.id = user.userId
            this.name = user.userName
            this.nickName = user.nickName
            this.avatar = avatar

            if (mockData.roles && mockData.roles.length > 0) {
              this.roles = mockData.roles
              this.permissions = mockData.permissions
            } else {
              this.roles = ['ROLE_DEFAULT']
              this.permissions = []
            }

            resolve(mockData)
          } catch (error) {
            reject(error)
          }
        })
      },

      // 退出登录
      mockLogout() {
        return new Promise((resolve) => {
          this.token = ''
          this.id = ''
          this.name = ''
          this.nickName = ''
          this.avatar = ''
          this.roles = []
          this.permissions = []
          this.userType = ''
          this.universityInfo = null
          this.collegeInfo = null
          this.schoolInfo = null
          this.isLoggedIn = false

          removeToken()
          resolve()
        })
      },

      // 检查用户是否有特定权限
      hasPermission(permission) {
        if (!this.permissions || !Array.isArray(this.permissions)) {
          return false
        }

        // 超级管理员权限
        if (this.permissions.includes('*') || this.permissions.includes('system:admin')) {
          return true
        }

        // 精确匹配
        if (this.permissions.includes(permission)) {
          return true
        }

        // 通配符匹配
        const parts = permission.split(':')
        for (let i = parts.length - 1; i > 0; i--) {
          const wildcard = parts.slice(0, i).join(':') + ':*'
          if (this.permissions.includes(wildcard)) {
            return true
          }
        }

        return false
      },

      // 获取用户首页路由
      getHomeRoute() {
        const homeRoutes = {
          [USER_TYPES.ORDINARY]: '/profile',
          [USER_TYPES.UNIVERSITY]: '/university-profile',
          [USER_TYPES.COLLEGE]: '/college-profile',
          [USER_TYPES.MIDDLE_SCHOOL]: '/school-profile'
        }

        return homeRoutes[this.userType] || '/profile'
      }
    }
  }
)

export default useMockUserStore