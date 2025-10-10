<template>
  <div
    class="sidebar-stream-item"
    @click="handleClick"
  >
    <div class="stream-thumbnail">
      <img :src="stream.image" :alt="stream.title">
      <div class="thumbnail-overlay">{{ stream.duration || formatTime(stream.startTime) }}</div>
    </div>
    <div class="stream-details">
      <h4 class="stream-item-title">{{ stream.title }}</h4>
      <p class="stream-item-institution">{{ stream.institution }}</p>
      <div class="stream-item-stats">
        <span class="viewers-info">{{ stream.viewers }}</span>
        <span class="time">{{ stream.startTime || stream.time }}</span>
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
      image: String,
      viewers: String,
      duration: String,
      startTime: String,
      time: String,
      status: String
    })
  }
})

// 定义事件
const emit = defineEmits(['click'])

// 事件处理函数
const handleClick = () => {
  emit('click', props.stream)
}

// 格式化时间
const formatTime = (time) => {
  if (!time) return ''
  return time
}
</script>

<style scoped>
.sidebar-stream-item {
  display: flex;
  gap: 12px;
  padding: 15px;
  background: rgba(255, 255, 255, 0.8);
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid rgba(0, 0, 0, 0.05);
  position: relative;
  overflow: hidden;
}

.sidebar-stream-item::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 3px;
  height: 100%;
  background: transparent;
  transition: all 0.3s ease;
}

.sidebar-stream-item:hover {
  background: rgba(255, 109, 0, 0.1);
  border-color: rgba(255, 109, 0, 0.3);
  transform: translateX(5px);
  box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
}

.sidebar-stream-item:hover::before {
  background: #ff6d00;
}

.stream-thumbnail {
  width: 90px;
  height: 68px;
  border-radius: 10px;
  overflow: hidden;
  position: relative;
  flex-shrink: 0;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.stream-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.sidebar-stream-item:hover .stream-thumbnail img {
  transform: scale(1.05);
}

.thumbnail-overlay {
  position: absolute;
  bottom: 4px;
  right: 4px;
  background: rgba(0, 0, 0, 0.9);
  color: white;
  padding: 3px 8px;
  border-radius: 6px;
  font-size: 10px;
  font-weight: 500;
}

.stream-details {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

.stream-item-title {
  font-size: 14px;
  font-weight: 600;
  color: #212529;
  margin-bottom: 6px;
  line-height: 1.3;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.stream-item-institution {
  font-size: 12px;
  color: #ff6d00;
  margin-bottom: 8px;
  font-weight: 500;
}

.stream-item-stats {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 11px;
  color: rgba(33, 37, 41, 0.6);
}

.viewers-info {
  display: flex;
  align-items: center;
  gap: 4px;
}

.viewers-info::before {
  content: '👥';
  font-size: 10px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .sidebar-stream-item {
    padding: 12px;
    gap: 10px;
  }

  .stream-thumbnail {
    width: 70px;
    height: 52px;
  }

  .stream-item-title {
    font-size: 13px;
  }

  .stream-item-institution {
    font-size: 11px;
    margin-bottom: 6px;
  }

  .stream-item-stats {
    font-size: 10px;
  }
}
</style>