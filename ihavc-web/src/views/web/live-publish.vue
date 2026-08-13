<template>
  <div class="publish-page">
    <div class="container">
      <div class="page-header">
        <h1>推流控制</h1>
        <p>推流发生在你的电脑上：用摄像头/屏幕经浏览器推到服务器上的 SRS，或用 OBS 推 RTMP。服务器不会替你采集画面。</p>
      </div>

      <div v-if="!isLoggedIn" class="hint-card">
        请先
        <router-link to="/login">登录</router-link>
        后再推流。高校账号可用 <code>fudan</code> / <code>admin123</code>。
      </div>

      <div v-else-if="!canPublish" class="hint-card">
        当前账号无权推流，仅可观看。
      </div>

      <div v-if="loading" class="hint-card">正在加载直播间...</div>
      <el-empty v-else-if="isLoggedIn && canPublish && rooms.length === 0" description="暂无直播间" />

      <div class="room-list">
        <div v-for="room in rooms" :key="room.id" class="room-card">
          <div class="room-main">
            <img :src="room.coverUrl || room.universityLogo || '/images/default-university-logo.png'" alt="" />
            <div>
              <h3>{{ room.title || '未命名直播' }}</h3>
              <p>{{ room.universityName }} · {{ room.streamKey }}</p>
              <p class="status" :class="{ on: room.publishing }">{{ room.publishing ? '推流中' : '未推流' }}</p>
              <p class="obs">OBS 服务器 {{ room.rtmpServer }} ，密钥 {{ room.streamKey }}</p>
            </div>
          </div>
          <div class="room-actions">
            <el-button
              type="primary"
              :loading="busyId === room.id && action === 'camera'"
              :disabled="!!busyId || !canPublish || room.publishing"
              @click="handleStart(room, 'camera')"
            >摄像头推流</el-button>
            <el-button
              :loading="busyId === room.id && action === 'screen'"
              :disabled="!!busyId || !canPublish || room.publishing"
              @click="handleStart(room, 'screen')"
            >共享屏幕</el-button>
            <el-button
              type="danger"
              :loading="busyId === room.id && action === 'stop'"
              :disabled="!!busyId || !canPublish || !room.publishing"
              @click="handleStop(room)"
            >停止推流</el-button>
            <el-button @click="goWatch(room.id)">去观看</el-button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, onMounted, onUnmounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { listPublishRooms, startLivePublish, stopLivePublish } from '@/api/system/livePublish'
import { buildWhipUrl, startWhipPublish, stopWhipPublish } from '@/utils/whipPublish'
import useUserStore from '@/store/modules/user'
import { getToken } from '@/utils/auth'

const router = useRouter()
const userStore = useUserStore()
const rooms = ref([])
const loading = ref(false)
const busyId = ref(null)
const action = ref('')
let timer = null
const whipSessions = {}

const isLoggedIn = computed(() => !!getToken() || !!userStore.token)
const canPublish = computed(() => {
  if (!isLoggedIn.value) return false
  if (userStore.identity === 'ordinary' || userStore.userType === '3') return false
  return true
})

const loadRooms = async (silent = false) => {
  if (!isLoggedIn.value || !canPublish.value) {
    rooms.value = []
    return
  }
  if (!silent) loading.value = true
  try {
    const res = await listPublishRooms()
    rooms.value = res.data || []
  } catch (e) {
    if (!silent) {
      ElMessage.error(e.message || '加载直播间失败')
    }
  } finally {
    loading.value = false
  }
}

const handleStart = async (room, kind) => {
  busyId.value = room.id
  action.value = kind
  try {
    let mediaStream
    if (kind === 'screen') {
      try {
        mediaStream = await navigator.mediaDevices.getDisplayMedia({ video: true, audio: true })
      } catch (e) {
        mediaStream = await navigator.mediaDevices.getDisplayMedia({ video: true })
      }
    } else {
      mediaStream = await navigator.mediaDevices.getUserMedia({
        video: { facingMode: 'user' },
        audio: true
      })
    }
    whipSessions[room.id] = await startWhipPublish(buildWhipUrl(room.streamKey), mediaStream)
    await startLivePublish(room.id, 'browser')
    ElMessage.success('已从本机开始推流')
    await loadRooms(true)
  } catch (e) {
    stopWhipPublish(whipSessions[room.id])
    delete whipSessions[room.id]
    if (e && e.name === 'NotAllowedError') {
      ElMessage.error('请允许浏览器使用摄像头、麦克风或屏幕')
    }
  } finally {
    busyId.value = null
    action.value = ''
  }
}

const handleStop = async (room) => {
  busyId.value = room.id
  action.value = 'stop'
  try {
    stopWhipPublish(whipSessions[room.id])
    delete whipSessions[room.id]
    await stopLivePublish(room.id)
    ElMessage.success('已停止推流')
    await loadRooms(true)
  } catch (e) {
    // interceptor
  } finally {
    busyId.value = null
    action.value = ''
  }
}

const goWatch = (id) => {
  router.push({ name: 'LiveStreamDetail', params: { id } })
}

onMounted(() => {
  loadRooms()
  timer = setInterval(() => {
    if (!busyId.value) loadRooms(true)
  }, 8000)
})

onUnmounted(() => {
  if (timer) clearInterval(timer)
  Object.keys(whipSessions).forEach((id) => stopWhipPublish(whipSessions[id]))
})
</script>

<style scoped>
.publish-page {
  min-height: 70vh;
  background: #f7f8fa;
  padding: 24px 0 48px;
}
.container {
  max-width: 1080px;
  margin: 0 auto;
  padding: 0 16px;
}
.page-header h1 {
  margin: 0 0 8px;
}
.page-header p {
  color: #666;
  margin: 0 0 20px;
}
.hint-card {
  background: #fff;
  border-radius: 8px;
  padding: 16px 20px;
  margin-bottom: 16px;
}
.hint-card code {
  background: #f2f3f5;
  padding: 2px 6px;
  border-radius: 4px;
}
.room-card {
  background: #fff;
  border-radius: 10px;
  padding: 16px;
  margin-bottom: 12px;
  display: flex;
  justify-content: space-between;
  gap: 16px;
  align-items: center;
}
.room-main {
  display: flex;
  gap: 12px;
  align-items: center;
}
.room-main img {
  width: 64px;
  height: 64px;
  object-fit: cover;
  border-radius: 8px;
}
.room-main h3 {
  margin: 0 0 4px;
}
.room-main p {
  margin: 0;
  color: #888;
  font-size: 13px;
}
.obs {
  margin-top: 4px !important;
  font-size: 12px !important;
}
.status {
  color: #909399 !important;
}
.status.on {
  color: #d4380d !important;
}
.room-actions {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
  justify-content: flex-end;
  max-width: 420px;
}
</style>
