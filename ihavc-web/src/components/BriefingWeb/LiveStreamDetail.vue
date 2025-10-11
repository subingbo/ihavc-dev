<template>
  <div class="live-stream-detail">
    <!-- 数据加载状态 -->
    <div v-if="!streamData" class="loading-container">
      <div class="loading-message">正在加载直播数据...</div>
    </div>

    <!-- 主要内容 -->
    <div v-else class="main-container">
      <!-- 左侧主要内容区 -->
      <div class="left-section">
        <!-- 播放器区域 -->
        <div class="player-container">
          <div class="video-player">
            <div class="live-indicator">🔴 直播中</div>
            <div class="viewer-count">👥 {{ streamData.viewers }}人观看</div>
            <!-- 这里可以集成实际的播放器组件 -->
            <div class="player-placeholder">
              <img :src="streamData.image" :alt="streamData.title" class="stream-thumbnail">
              <div class="play-overlay">
                <button class="play-btn">▶️ 观看直播</button>
              </div>
            </div>
          </div>
        </div>

        <!-- 直播信息区域 -->
        <div class="stream-info">
          <h1 class="stream-title">{{ streamData.title }}</h1>
          <div class="stream-meta">
            <span class="institution-tag">{{ streamData.institution }}</span>
            <span class="stream-time">开播时间: {{ streamData.startTime }}</span>
          </div>
          <div class="stream-stats">
            <div class="stat-item">
              <span class="stat-number">{{ streamData.viewers }}</span>
              <span class="stat-label">观看人数</span>
            </div>
            <div class="stat-item">
              <span class="stat-number">{{ streamData.likes || '12.3万' }}</span>
              <span class="stat-label">点赞数</span>
            </div>
            <div class="stat-item">
              <span class="stat-number">{{ streamData.duration || '01:23:45' }}</span>
              <span class="stat-label">直播时长</span>
            </div>
          </div>

          <div class="stream-actions">
            <button class="action-btn primary-btn" @click="joinStream">
              <span class="btn-icon">🔴</span>
              立即观看
            </button>
            <button class="action-btn" @click="likeStream">
              <span class="btn-icon">👍</span>
              点赞
            </button>
            <button class="action-btn" @click="shareStream">
              <span class="btn-icon">📤</span>
              分享
            </button>
            <button class="action-btn" @click="bookmarkStream">
              <span class="btn-icon">⭐</span>
              收藏
            </button>
          </div>
        </div>

        <!-- 标签区域 -->
        <div class="tags-section">
          <h3>相关标签</h3>
          <div class="tags-container">
            <span
              v-for="tag in streamData.tags"
              :key="tag"
              class="tag"
              @click="searchByTag(tag)"
            >
              {{ tag }}
            </span>
          </div>
        </div>

        <!-- 直播介绍 -->
        <div class="description-section">
          <h3>直播介绍</h3>
          <div class="description-content">
            <p>{{ streamData.description }}</p>
          </div>
        </div>
      </div>

      <!-- 右侧边栏 -->
      <div class="right-section">
        <!-- 主播信息 -->
        <div class="host-info-card">
          <div class="host-avatar">
            <img :src="streamData.hostAvatar || '/default-avatar.png'" :alt="streamData.hostName">
          </div>
          <div class="host-details">
            <h4 class="host-name">{{ streamData.hostName || streamData.institution }}</h4>
            <p class="host-description">{{ streamData.hostDescription || '官方直播间' }}</p>
            <div class="host-stats">
              <span>粉丝: {{ streamData.followers || '8.6万' }}</span>
            </div>
          </div>
          <button class="follow-btn" :class="{ following: isFollowing }" @click="toggleFollow">
            {{ isFollowing ? '已关注' : '关注' }}
          </button>
        </div>

        <!-- 相关推荐 -->
        <div class="related-streams">
          <h3>相关推荐</h3>
          <div class="related-list">
            <RecommendedStreamCard
              v-for="stream in relatedStreams"
              :key="stream.id"
              :stream="stream"
              @click="handleRelatedStreamClick"
            />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import RecommendedStreamCard from './RecommendedStreamCard.vue'

const route = useRoute()
const router = useRouter()

// 从路由参数获取直播ID
const streamId = computed(() => parseInt(route.params.id))

// 状态管理
const isFollowing = ref(false)

// 模拟直播数据
const getData = [
{
  id: 1,
  title: '北京大学2024年招生宣讲会',
  institution: '北京大学',
  description: '北京大学招生办公室为广大考生和家长详细介绍2024年招生政策、专业设置、培养方案等重要信息。本次直播将包含以下内容：1. 招生政策解读；2. 各专业详细介绍；3. 培养方案说明；4. 就业前景分析；5. 问答互动环节。',
  image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
  viewers: '2.3万',
  likes: '12.3万',
  startTime: '2024-03-15 14:00',
  duration: '01:23:45',
  status: 'live',
  tags: ['招生政策', '专业介绍', '答疑解惑', '北京大学', '高考'],
  hostName: '北京大学招生办',
  hostDescription: '官方直播间',
  hostAvatar: '/pku-logo.png',
  followers: '8.6万'
},
{
  id: 2,
  title: '清华大学2024年招生宣讲会',
  institution: '清华大学',
  description: '清华大学招生办公室为广大考生和家长详细介绍2024年招生政策、专业设置、培养方案等重要信息。本次直播将包含以下内容：1. 招生政策解读；2. 各专业详细介绍；3. 培养方案说明；4. 就业前景分析；5. 问答互动环节。',
  image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
  viewers: '2.3万',
  likes: '12.3万',
  startTime: '2024-03-15 14:00',
  duration: '01:23:45',
  status: 'live',
  tags: ['招生政策', '专业介绍', '答疑解惑', '清华大学', '高考'],
  hostName: '清华大学招生办',
  hostDescription: '官方直播间',
  hostAvatar: '/pku-logo.png',
  followers: '8.6万'
},
{
        id: 6,
        title: '华中科技大学工程专业介绍',
        institution: '华中科技大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
        status: '即将开始'
    },
    {
        id: 7,
        title: '西安交通大学医学院宣讲',
        institution: '西安交通大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
        status: '回放'
    },
    {
        id: 8,
        title: '南京大学文科专业解读',
        institution: '南京大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
        status: '直播中'
    },
    {
        id: 9,
        title: '浙江大学计算机学院',
        institution: '浙江大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
        status: '预约中'
    },
    {
        id: 10,
        title: '同济大学建筑学院',
        institution: '同济大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
        status: '即将开始'
    }
]

// 直播数据（将通过loadStreamData函数动态加载）
const streamData = ref(null)

// 相关推荐数据
const relatedStreams = ref([
  {
    id: 2,
    title: '清华大学招生宣讲会',
    institution: '清华大学',
    image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
    viewers: '1.8万',
    status: 'live'
  },
  {
    id: 3,
    title: '复旦大学专业介绍',
    institution: '复旦大学',
    image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
    viewers: '1.2万',
    status: 'upcoming'
  },
  {
    id: 4,
    title: '上海交通大学招生咨询',
    institution: '上海交通大学',
    image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
    viewers: '9500',
    status: 'replay'
  }
])

// 方法
const joinStream = () => {
  console.log('加入直播:', streamData.value.title)
  // 这里可以添加打开播放器的逻辑
}

const likeStream = () => {
  console.log('点赞直播:', streamData.value.title)
}

const shareStream = () => {
  console.log('分享直播:', streamData.value.title)
  // 可以添加复制链接等分享逻辑
}

const bookmarkStream = () => {
  console.log('收藏直播:', streamData.value.title)
}

const toggleFollow = () => {
  isFollowing.value = !isFollowing.value
  console.log(isFollowing.value ? '已关注' : '取消关注')
}

const switchStream = (stream) => {
  console.log('切换到直播:', stream.title)
  // 可以添加路由跳转或更新数据的逻辑
}

const searchByTag = (tag) => {
  console.log('按标签搜索:', tag)
  // 可以添加搜索逻辑
}

// 处理相关推荐直播卡片点击事件
const handleRelatedStreamClick = (stream) => {
  console.log('点击相关推荐直播:', stream.title)
  // 跳转到对应直播详情页
  router.push({
    name: 'LiveStreamDetail',
    params: {
      id: stream.id
    }
  })
}

// 加载数据的函数
const loadStreamData = () => {
  const data = getData.find(item => item.id === streamId.value)
  if (data) {
    streamData.value = data
    console.log('已加载直播数据:', data.title)
  } else {
    console.error('未找到对应的直播数据，ID:', streamId.value)
    // 可以跳转到404页面或返回列表页
    router.push('/briefing-web')
  }
}

// 监听路由参数变化
watch(streamId, (newId) => {
  if (newId) {
    loadStreamData()
  }
}, { immediate: true })

onMounted(() => {
  console.log('直播详情页已加载，路由参数ID:', streamId.value)
  loadStreamData()
})
</script>

<style scoped>
.live-stream-detail {
  min-height: 100vh;
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  padding: 20px;
}

.loading-container {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 50vh;
}

.loading-message {
  background: rgba(255, 255, 255, 0.9);
  padding: 20px 40px;
  border-radius: 15px;
  font-size: 16px;
  color: #ff6d00;
  backdrop-filter: blur(10px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.main-container {
  max-width: 1400px;
  margin: 0 auto;
  display: flex;
  gap: 20px;
}

.left-section {
  flex: 1;
  min-width: 0;
}

.right-section {
  width: 320px;
  flex-shrink: 0;
}

/* 播放器区域 */
.player-container {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  overflow: hidden;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}

.video-player {
  position: relative;
  width: 100%;
  padding-bottom: 56.25%; /* 16:9 比例 */
  background: #000;
}

.stream-thumbnail {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.live-indicator {
  position: absolute;
  top: 15px;
  left: 15px;
  background: linear-gradient(45deg, #ff4444, #ff6666);
  color: white;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: bold;
  animation: pulse 2s infinite;
  box-shadow: 0 2px 10px rgba(255, 68, 68, 0.4);
  z-index: 10;
}

.viewer-count {
  position: absolute;
  top: 15px;
  right: 15px;
  background: rgba(0, 0, 0, 0.8);
  color: white;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  backdrop-filter: blur(10px);
  z-index: 10;
}

.play-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(0, 0, 0, 0.3);
  cursor: pointer;
  transition: background 0.3s ease;
}

.play-overlay:hover {
  background: rgba(0, 0, 0, 0.5);
}

.play-btn {
  background: rgba(255, 109, 0, 0.9);
  border: none;
  color: white;
  padding: 15px 30px;
  border-radius: 30px;
  font-size: 18px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 20px rgba(255, 109, 0, 0.4);
}

.play-btn:hover {
  background: rgba(255, 109, 0, 1);
  transform: scale(1.05);
}

@keyframes pulse {
  0% { opacity: 1; transform: scale(1); }
  50% { opacity: 0.8; transform: scale(1.05); }
  100% { opacity: 1; transform: scale(1); }
}

/* 直播信息区域 */
.stream-info {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 25px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}

.stream-title {
  font-size: 24px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 15px;
  line-height: 1.3;
}

.stream-meta {
  display: flex;
  gap: 15px;
  margin-bottom: 20px;
  flex-wrap: wrap;
}

.institution-tag {
  background: rgba(255, 109, 0, 0.1);
  color: #ff6d00;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 14px;
  font-weight: 500;
  border: 1px solid rgba(255, 109, 0, 0.3);
}

.stream-time {
  color: rgba(33, 37, 41, 0.7);
  font-size: 14px;
}

.stream-stats {
  display: flex;
  gap: 30px;
  margin-bottom: 25px;
  padding: 20px 0;
  border-top: 1px solid rgba(0, 0, 0, 0.1);
  border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.stat-item {
  text-align: center;
}

.stat-number {
  display: block;
  font-size: 20px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 5px;
}

.stat-label {
  font-size: 12px;
  color: rgba(33, 37, 41, 0.6);
}

.stream-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  border-radius: 25px;
  border: 1px solid rgba(0, 0, 0, 0.1);
  background: rgba(255, 255, 255, 0.8);
  color: rgba(33, 37, 41, 0.8);
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  transition: all 0.3s ease;
  backdrop-filter: blur(10px);
}

.action-btn:hover {
  background: rgba(255, 255, 255, 1);
  color: #212529;
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.primary-btn {
  background: linear-gradient(45deg, #ff6d00, #ff8f00);
  color: white;
  border: none;
  box-shadow: 0 4px 15px rgba(255, 109, 0, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(45deg, #e65100, #f57c00);
  box-shadow: 0 6px 20px rgba(255, 109, 0, 0.6);
}

.btn-icon {
  font-size: 16px;
}

/* 标签区域 */
.tags-section {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px 25px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}

.tags-section h3 {
  font-size: 16px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 15px;
}

.tags-container {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}

.tag {
  background: rgba(255, 109, 0, 0.1);
  color: #ff6d00;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  border: 1px solid rgba(255, 109, 0, 0.3);
  cursor: pointer;
  transition: all 0.3s ease;
}

.tag:hover {
  background: rgba(255, 109, 0, 0.2);
  transform: translateY(-1px);
}

/* 描述区域 */
.description-section {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px 25px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.description-section h3 {
  font-size: 16px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 15px;
}

.description-content {
  line-height: 1.6;
  color: rgba(33, 37, 41, 0.8);
  font-size: 14px;
}

/* 右侧边栏 */
.host-info-card {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
  display: flex;
  gap: 15px;
  align-items: center;
}

.host-avatar {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  overflow: hidden;
  flex-shrink: 0;
}

.host-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.host-details {
  flex: 1;
  min-width: 0;
}

.host-name {
  font-size: 16px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 5px;
}

.host-description {
  font-size: 12px;
  color: rgba(33, 37, 41, 0.6);
  margin-bottom: 8px;
}

.host-stats {
  font-size: 12px;
  color: rgba(33, 37, 41, 0.6);
}

.follow-btn {
  padding: 8px 16px;
  border-radius: 20px;
  border: 1px solid #ff6d00;
  background: transparent;
  color: #ff6d00;
  font-size: 12px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  flex-shrink: 0;
}

.follow-btn:hover {
  background: rgba(255, 109, 0, 0.1);
}

.follow-btn.following {
  background: #ff6d00;
  color: white;
}

/* 相关推荐 */
.related-streams {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  padding: 20px;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.related-streams h3 {
  font-size: 16px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 15px;
  padding-bottom: 10px;
  border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.related-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.related-item {
  display: flex;
  gap: 12px;
  cursor: pointer;
  padding: 10px;
  border-radius: 10px;
  transition: all 0.3s ease;
}

.related-item:hover {
  background: rgba(255, 109, 0, 0.1);
}

.related-thumbnail {
  width: 80px;
  height: 60px;
  border-radius: 8px;
  overflow: hidden;
  position: relative;
  flex-shrink: 0;
}

.related-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.related-status {
  position: absolute;
  bottom: 4px;
  right: 4px;
  background: rgba(0, 0, 0, 0.9);
  color: white;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 10px;
  font-weight: 500;
}

.status-live {
  background: rgba(255, 68, 68, 0.9);
}

.status-upcoming {
  background: rgba(255, 109, 0, 0.9);
}

.status-replay {
  background: rgba(108, 117, 125, 0.9);
}

.related-info {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.related-title {
  font-size: 14px;
  font-weight: 600;
  color: #212529;
  margin-bottom: 5px;
  line-height: 1.3;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.related-institution {
  font-size: 12px;
  color: #ff6d00;
  margin-bottom: 5px;
  font-weight: 500;
}

.related-stats {
  font-size: 11px;
  color: rgba(33, 37, 41, 0.6);
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .main-container {
    flex-direction: column;
  }

  .right-section {
    width: 100%;
  }

  .host-info-card {
    flex-direction: column;
    text-align: center;
  }

  .stream-stats {
    justify-content: space-around;
  }
}

@media (max-width: 768px) {
  .live-stream-detail {
    padding: 10px;
  }

  .stream-title {
    font-size: 20px;
  }

  .stream-actions {
    justify-content: center;
  }

  .action-btn {
    flex: 1;
    justify-content: center;
    min-width: 120px;
  }
}

@media (max-width: 480px) {
  .stream-stats {
    gap: 15px;
  }

  .stat-number {
    font-size: 16px;
  }

  .play-btn {
    padding: 12px 24px;
    font-size: 16px;
  }
}
</style>