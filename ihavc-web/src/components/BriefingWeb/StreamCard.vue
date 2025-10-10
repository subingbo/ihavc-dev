<template>
  <div class="stream-card">
    <div class="stream-video">
      <img :src="stream.image" :alt="stream.title">
      <div class="live-indicator">🔴 直播中</div>
      <div class="viewer-count">👥 {{ stream.viewers }}人观看</div>
    </div>

    <div class="stream-info">
      <h2 class="stream-title">{{ stream.title }}</h2>
      <p class="stream-institution">{{ stream.institution }}</p>
      <p class="stream-description">{{ stream.description }}</p>
      <div class="stream-tags">
        <span v-for="tag in stream.tags" :key="tag" class="tag">{{ tag }}</span>
      </div>
      <div class="stream-actions">
        <button class="action-btn join-btn" @click="handleJoinStream">立即观看</button>
        <button class="action-btn bookmark-btn" @click="handleBookmarkStream">收藏</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { defineProps, defineEmits } from 'vue'

// 定义组件属性
const props = defineProps({
  stream: {
    type: Object,
    required: true,
    default: () => ({
      id: Number,
      title: String,
      institution: String,
      description: String,
      image: String,
      viewers: String,
      tags: Array,
      status: String
    })
  }
})

// 定义事件
const emit = defineEmits(['join-stream', 'bookmark-stream'])

// 事件处理函数
const handleJoinStream = () => {
  emit('join-stream', props.stream)
}

const handleBookmarkStream = () => {
  emit('bookmark-stream', props.stream)
}
</script>

<style scoped>
.stream-card {
  background: rgba(255, 255, 255, 0.9);
  border-radius: 15px;
  overflow: hidden;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 0, 0, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.stream-video {
  width: 100%;
  height: 400px;
  background: #000;
  position: relative;
  overflow: hidden;
}

.stream-video img {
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
}

@keyframes pulse {
  0% { opacity: 1; transform: scale(1); }
  50% { opacity: 0.8; transform: scale(1.05); }
  100% { opacity: 1; transform: scale(1); }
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
  border: 1px solid rgba(255, 255, 255, 0.1);
}

.stream-info {
  padding: 25px;
}

.stream-title {
  font-size: 22px;
  font-weight: bold;
  color: #212529;
  margin-bottom: 10px;
  line-height: 1.3;
}

.stream-institution {
  color: #ff6d00;
  font-size: 16px;
  margin-bottom: 15px;
  font-weight: 500;
}

.stream-description {
  color: rgba(33, 37, 41, 0.8);
  font-size: 14px;
  line-height: 1.6;
  margin-bottom: 20px;
}

.stream-tags {
  display: flex;
  gap: 10px;
  margin-bottom: 25px;
  flex-wrap: wrap;
}

.tag {
  background: rgba(255, 109, 0, 0.1);
  color: #ff6d00;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  border: 1px solid rgba(255, 109, 0, 0.3);
  transition: all 0.3s ease;
}

.tag:hover {
  background: rgba(255, 109, 0, 0.2);
  transform: translateY(-1px);
}

.stream-actions {
  display: flex;
  gap: 15px;
}

.action-btn {
  padding: 12px 24px;
  border-radius: 25px;
  border: none;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.join-btn {
  background: linear-gradient(45deg, #ff6d00, #ff8f00);
  color: white;
  box-shadow: 0 4px 15px rgba(255, 109, 0, 0.4);
}

.join-btn:hover {
  background: linear-gradient(45deg, #e65100, #f57c00);
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(255, 109, 0, 0.6);
}

.bookmark-btn {
  background: rgba(255, 255, 255, 0.8);
  color: rgba(33, 37, 41, 0.8);
  border: 1px solid rgba(0, 0, 0, 0.1);
}

.bookmark-btn:hover {
  background: rgba(255, 255, 255, 1);
  color: #212529;
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .stream-video {
    height: 250px;
  }

  .stream-info {
    padding: 20px;
  }

  .stream-title {
    font-size: 18px;
  }

  .stream-actions {
    flex-direction: column;
    gap: 10px;
  }

  .action-btn {
    width: 100%;
  }
}
</style>