import { defineStore } from 'pinia'
import router from '@/router'
import { ElMessageBox } from 'element-plus'
import { getToken, setToken, removeToken } from '@/utils/auth'
import { isHttp, isEmpty } from "@/utils/validate"
import defAva from '@/assets/images/profile.jpg'
import { mockLogin, getMockUserInfo, USER_TYPES } from '@/utils/user-mock'
import messagesData from '@/data/user-mock/messages.json'
import collegeMessagesData from '@/data/college-data/collegeMessages.json'
import schoolMessagesData from '@/data/middleschool-data/schoolMessages.json'
import universityMessagesData from '@/data/university-data/universityMessages.json'

const useMockUserStore = defineStore(
  'mockUser',
  {
    persist: {
      key: 'mock-user-state',
      storage: localStorage,
      paths: ['id', 'name', 'nickName', 'avatar', 'roles', 'permissions', 'userType', 'isLoggedIn', 'universityInfo', 'collegeInfo', 'schoolInfo', 'messages', 'unreadMessageCount']
      // 移除token，只使用Cookie存储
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
      isLoggedIn: false, // 登录状态
      messages: [], // 用户消息列表
      unreadMessageCount: 0 // 未读消息数量
    }),
    getters: {
      // 获取用户中文名称
      userTypeDisplayName: (state) => {
        const typeNames = {
          [USER_TYPES.ORDINARY]: '普通用户',
          [USER_TYPES.UNIVERSITY]: '高校用户',
          [USER_TYPES.COLLEGE]: '高校学院用户',
          [USER_TYPES.MIDDLE_SCHOOL]: '中学用户',
          [USER_TYPES.TEMP]: '临时访客'
        }
        return typeNames[state.userType] || '未知用户'
      },

      // 判断是否为高校相关用户
      isUniversityRelated: (state) => {
        return state.userType === USER_TYPES.UNIVERSITY || state.userType === USER_TYPES.COLLEGE || state.userType === USER_TYPES.TEMP
      },

      // 判断是否有管理权限
      hasAdminPermission: (state) => {
        return state.userType !== USER_TYPES.ORDINARY
      },

      // 获取未读消息数量
      unreadMessagesCount: (state) => {
        if (!state.messages || !Array.isArray(state.messages)) {
          return 0
        }
        return state.messages.filter(msg => !msg.read).length
      },

      // 获取重要消息数量
      importantMessageCount: (state) => {
        if (!state.messages || !Array.isArray(state.messages)) {
          return 0
        }
        return state.messages.filter(msg => msg.important).length
      },

      // 获取总消息数量
      totalMessageCount: (state) => {
        if (!state.messages || !Array.isArray(state.messages)) {
          return 0
        }
        return state.messages.length
      }
    },
    actions: {
      // 初始化状态 - 在应用启动时调用
      initState() {
        // 只从Cookie获取token
        const token = getToken();

        if (token) {
          this.token = token;
          // 只有在有持久化数据的情况下才设置登录状态
          if (this.userType || this.name || this.nickName) {
            this.isLoggedIn = true;

            // 如果用户类型为空但有token，尝试获取用户信息
            if (!this.userType) {
              this.mockGetInfo().catch(() => {
                // 如果获取失败，只清除登录状态，保留token
                this.isLoggedIn = false;
                // 不完全清除token，让用户可以重新尝试
                console.warn('获取用户信息失败，请重新登录');
              });
            }
          } else {
            // 有token但没有持久化用户数据，保持未登录状态
            this.isLoggedIn = false;
          }
        } else {
          // 没有token，确保状态是清空的
          this.clearUserState();
        }
      },

      // 清除用户状态的辅助方法
      clearUserState() {
        this.id = '';
        this.name = '';
        this.nickName = '';
        this.avatar = '';
        this.roles = [];
        this.permissions = [];
        this.userType = '';
        this.universityInfo = null;
        this.collegeInfo = null;
        this.schoolInfo = null;
        this.isLoggedIn = false;
        this.messages = [];
        this.unreadMessageCount = 0;
      },
      
      // 模拟登录
      mockLogin(userInfo) {
        const username = userInfo.username.trim()
        const password = userInfo.password
        const identity = userInfo.identity
        const isTemporary = userInfo.isTemporary || false
        const tempInfo = {
          passcode: userInfo.passcode,
          college: userInfo.college,
          major: userInfo.major,
          phone: userInfo.phone
        }

        return new Promise((resolve, reject) => {
          mockLogin(username, password, identity, {
            isTemporary,
            ...tempInfo
          }).then(res => {
            // 设置token到Cookie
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

            // 根据用户类型加载不同的消息数据
            let userMessages = []
            
            switch (this.userType) {
              case USER_TYPES.UNIVERSITY:
                if (universityMessagesData && universityMessagesData.messages) {
                  userMessages = universityMessagesData.messages
                }
                break
              case USER_TYPES.COLLEGE:
                if (collegeMessagesData && collegeMessagesData.messages) {
                  userMessages = collegeMessagesData.messages
                }
                break
              case USER_TYPES.MIDDLE_SCHOOL:
                if (schoolMessagesData && schoolMessagesData.messages) {
                  userMessages = schoolMessagesData.messages
                }
                break
              case USER_TYPES.TEMP:
                // 临时访客使用高校用户的消息数据（只读权限）
                if (universityMessagesData && universityMessagesData.messages) {
                  userMessages = universityMessagesData.messages
                }
                break
              default:
                // 个人用户使用默认消息数据
                if (messagesData && messagesData.messages) {
                  userMessages = messagesData.messages
                }
            }
            
            this.messages = userMessages
            this.unreadMessageCount = this.messages.filter(msg => !msg.read).length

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
          // 使用辅助方法清除状态
          this.clearUserState();

          // 清除token
          this.token = '';

          // 清除Cookie中的token
          removeToken();
          resolve();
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
          [USER_TYPES.MIDDLE_SCHOOL]: '/school-profile',
          [USER_TYPES.TEMP]: '/university-profile'
        }

        return homeRoutes[this.userType] || '/profile'
      },

      // 消息管理相关actions
      
      // 设置消息列表
      setMessages(messages) {
        this.messages = messages || [];
        this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
      },

      // 添加新消息
      addMessage(message) {
        if (!this.messages) {
          this.messages = [];
        }
        
        // 确保消息有唯一ID
        const newMessage = {
          id: Date.now() + Math.random(),
          ...message,
          time: message.time || new Date().toLocaleString('zh-CN')
        };
        
        this.messages.unshift(newMessage); // 新消息放在最前面
        this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
      },

      // 标记消息为已读
      markMessageAsRead(messageId) {
        if (!this.messages) return;
        
        const message = this.messages.find(msg => msg.id === messageId);
        if (message && !message.read) {
          message.read = true;
          this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
        }
      },

      // 标记所有消息为已读
      markAllMessagesAsRead() {
        if (!this.messages) return;
        
        this.messages.forEach(msg => {
          msg.read = true;
        });
        this.unreadMessageCount = 0;
      },

      // 标记消息为未读
      markMessageAsUnread(messageId) {
        if (!this.messages) return;
        
        const message = this.messages.find(msg => msg.id === messageId);
        if (message && message.read) {
          message.read = false;
          this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
        }
      },

      // 标记所有消息为未读
      markAllMessagesAsUnread() {
        if (!this.messages) return;
        
        this.messages.forEach(msg => {
          msg.read = false;
        });
        this.unreadMessageCount = this.messages.length;
      },

      // 切换消息重要标记
      toggleMessageImportant(messageId) {
        if (!this.messages) return;
        
        const message = this.messages.find(msg => msg.id === messageId);
        if (message) {
          message.important = !message.important;
        }
      },

      // 批量标记消息为已读
      batchMarkMessagesAsRead(messageIds) {
        if (!this.messages || !Array.isArray(messageIds)) return;
        
        messageIds.forEach(id => {
          const message = this.messages.find(msg => msg.id === id);
          if (message && !message.read) {
            message.read = true;
          }
        });
        this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
      },

      // 批量标记消息为未读
      batchMarkMessagesAsUnread(messageIds) {
        if (!this.messages || !Array.isArray(messageIds)) return;
        
        messageIds.forEach(id => {
          const message = this.messages.find(msg => msg.id === id);
          if (message && message.read) {
            message.read = false;
          }
        });
        this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
      },

      // 批量切换消息重要标记
      batchToggleMessageImportant(messageIds) {
        if (!this.messages || !Array.isArray(messageIds)) return;
        
        messageIds.forEach(id => {
          const message = this.messages.find(msg => msg.id === id);
          if (message) {
            message.important = !message.important;
          }
        });
      },

      // 批量删除消息
      batchDeleteMessages(messageIds) {
        if (!this.messages || !Array.isArray(messageIds)) return;
        
        this.messages = this.messages.filter(msg => !messageIds.includes(msg.id));
        this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
      },

      // 批准消息
      approveMessage(messageId) {
        if (!this.messages) return;
        
        const message = this.messages.find(msg => msg.id === messageId);
        if (message) {
          message.approved = true;
          message.status = 'approved';
        }
      },

      // 拒绝消息
      rejectMessage(messageId) {
        if (!this.messages) return;
        
        const message = this.messages.find(msg => msg.id === messageId);
        if (message) {
          message.approved = false;
          message.status = 'rejected';
        }
      },

      // 删除消息
      deleteMessage(messageId) {
        if (!this.messages) return;
        
        this.messages = this.messages.filter(msg => msg.id !== messageId);
        this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
      },

      // 清空所有消息
      clearAllMessages() {
        this.messages = [];
        this.unreadMessageCount = 0;
      },

      // 获取未读消息数量
      getUnreadMessageCount() {
        return this.unreadMessageCount;
      },

      // 回复消息
      replyToMessage(messageId, replyContent) {
        if (!this.messages) return;
        
        const originalMessage = this.messages.find(msg => msg.id === messageId);
        if (!originalMessage) return;
        
        // 创建回复消息
        const replyMessage = {
          id: Date.now() + Math.random(),
          title: `回复：${originalMessage.title}`,
          content: replyContent,
          time: new Date().toLocaleString('zh-CN'),
          type: 'reply',
          read: false,
          originalMessageId: messageId,
          replyTo: originalMessage.title
        };
        
        // 将回复消息添加到消息列表
        this.messages.unshift(replyMessage);
        this.unreadMessageCount = this.messages.filter(msg => !msg.read).length;
        
        return replyMessage;
      }
    }
  }
)

export default useMockUserStore