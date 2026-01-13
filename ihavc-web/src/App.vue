<template>
  <router-view />
</template>

<script setup>
import useSettingsStore from '@/store/modules/settings'
import useUserStore from '@/store/modules/user'
import { handleThemeStyle } from '@/utils/theme'
import { getToken } from '@/utils/auth'
import { ElMessage } from 'element-plus'

onMounted(async () => {
  nextTick(() => {
    // 初始化主题样式
    handleThemeStyle(useSettingsStore().theme)
  })

  // 用户状态恢复：如果有 token 但没有用户信息，从后端恢复
  const userStore = useUserStore()
  const token = getToken()

  if (token && !userStore.name) {
    console.log('应用启动：检测到有token但无用户信息，正在从后端恢复...')
    try {
      await userStore.getInfo()
      console.log('用户信息恢复成功:', userStore.name)
    } catch (error) {
      console.error('恢复用户信息失败，token可能已过期:', error)
      // 如果获取失败，清除无效的token
      await userStore.logOut()
      ElMessage.warning('登录已过期，请重新登录')
    }
  }
})
</script>

<style>
#app .main-container {
  margin-left: 0;
}
</style>
