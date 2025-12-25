import router from '@/router'
import { ElMessageBox, } from 'element-plus'
import { login, logout, getInfo } from '@/api/login'
import { getToken, setToken, removeToken } from '@/utils/auth'
import { isHttp, isEmpty } from "@/utils/validate"
import defAva from '@/assets/images/profile.jpg'

const useUserStore = defineStore(
  'user',
  {
    persist: {
      key: 'user-state',
      storage: localStorage,
      paths: ['id', 'name', 'nickName', 'avatar', 'roles', 'permissions', 'identity', 'username', 'universityId', 'authStatus']
      // 不持久化token，因为token存储在cookie中
    },
    state: () => ({
      token: getToken(),
      id: '',
      name: '',
      nickName: '',
      avatar: '',
      roles: [],
      permissions: [],
      // 用户身份
      identity: '', // university, college, middle_school, ordinary, reviewer
      // 登录用户名（登录时用户填写的）
      username: '',
      // 高校用户ID（仅高校用户有）
      universityId: null,
      // 高校认证状态（仅高校用户有）
      authStatus: 'unverified' // unverified, verified
    }),
    actions: {
      // 登录
      login(userInfo) {
        const username = userInfo.username.trim()
        const password = userInfo.password
        const code = userInfo.code
        const uuid = userInfo.uuid

        // 保存登录时用户填写的用户名
        this.username = username
        return new Promise((resolve, reject) => {
          login(username, password, code, uuid).then(res => {
            // 根据响应格式处理
            if (res.code === 200 && res.token) {
              setToken(res.token)
              this.token = res.token

              // 直接从登录响应中设置用户信息（如果有的话）
              if (res.user) {
                const user = res.user
                let avatar = user.avatar || ""
                if (!isHttp(avatar)) {
                  avatar = (isEmpty(avatar)) ? defAva : import.meta.env.VITE_APP_BASE_API + avatar
                }

                this.id = user.userId || user.id
                this.name = user.userName || user.name
                this.nickName = user.nickName || user.nickname || username
                this.avatar = avatar

                if (res.roles && res.roles.length > 0) {
                  this.roles = res.roles
                  this.permissions = res.permissions || []
                } else {
                  this.roles = ['ROLE_DEFAULT']
                }

                              } else {
                // 如果响应中没有用户信息，使用用户名作为默认显示
                this.name = username
                this.nickName = username
                this.avatar = defAva
                this.roles = ['ROLE_DEFAULT']

                              }

              // 保存用户身份
              if (userInfo.identity) {
                this.identity = userInfo.identity
                              }
              // 保存高校用户ID（如果返回了dept_id且用户是高校用户）
              if (userInfo.identity === 'university' && res.dept_id) {
                this.universityId = res.dept_id
                              }

              // 强制触发响应式更新
              
              resolve()
            } else {
              reject(new Error(res.msg || '登录失败'))
            }
          }).catch(error => {
            reject(error)
          })
        })
      },

      // 设置用户身份
      setIdentity(identity) {
        this.identity = identity
      },

      // 设置高校用户ID
      setUniversityId(universityId) {
        this.universityId = universityId
      },

      // 设置高校认证状态
      setAuthStatus(status) {
        this.authStatus = status
      },

      // 获取高校认证状态
      getAuthStatus() {
        return this.authStatus || 'unverified'
      },
      // 获取用户信息
      getInfo() {
        return new Promise((resolve, reject) => {
          getInfo().then(res => {
            const user = res.user
            let avatar = user.avatar || ""
            if (!isHttp(avatar)) {
              avatar = (isEmpty(avatar)) ? defAva : import.meta.env.VITE_APP_BASE_API + avatar
            }
            if (res.roles && res.roles.length > 0) { // 验证返回的roles是否是一个非空数组
              this.roles = res.roles
              this.permissions = res.permissions
            } else {
              this.roles = ['ROLE_DEFAULT']
            }
            this.id = user.userId
            this.name = user.userName
            this.nickName = user.nickName
            this.avatar = avatar

            // 保存高校用户ID（如果当前用户是高校用户且后端返回了dept_id）
            // 注释：getInfo接口后端还未实现dept_id字段返回
            // if (this.identity === 'university' && res.dept_id) {
            //   this.universityId = res.dept_id
            //   console.log('从getInfo接口获取到dept_id，已保存为universityId:', this.universityId)
            // } else if (this.identity === 'university') {
            //   console.log('用户是高校身份，但getInfo接口未返回dept_id')
            // }
            /* 初始密码提示 */
            if(res.isDefaultModifyPwd) {
              ElMessageBox.confirm('您的密码还是初始密码，请修改密码！',  '安全提示', {  confirmButtonText: '确定',  cancelButtonText: '取消',  type: 'warning' }).then(() => {
                router.push({ name: 'Profile', params: { activeTab: 'resetPwd' } })
              }).catch(() => {})
            }
            /* 过期密码提示 */
            if(!res.isDefaultModifyPwd && res.isPasswordExpired) {
              ElMessageBox.confirm('您的密码已过期，请尽快修改密码！',  '安全提示', {  confirmButtonText: '确定',  cancelButtonText: '取消',  type: 'warning' }).then(() => {
                router.push({ name: 'Profile', params: { activeTab: 'resetPwd' } })
              }).catch(() => {})
            }
            resolve(res)
          }).catch(error => {
            reject(error)
          })
        })
      },
      // 退出系统
      logOut() {
        return new Promise((resolve, reject) => {
          logout(this.token).then(() => {
            this.token = ''
            this.id = ''
            this.name = ''
            this.nickName = ''
            this.avatar = ''
            this.roles = []
            this.permissions = []
            this.identity = ''
            this.username = ''
            this.universityId = null
            this.authStatus = 'unverified'
            removeToken()
            resolve()
          }).catch(error => {
            reject(error)
          })
        })
      }
    }
  })

export default useUserStore
