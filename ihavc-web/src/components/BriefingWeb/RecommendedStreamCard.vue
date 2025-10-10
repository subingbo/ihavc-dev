<template>
  <div
    class="recommended-stream-card"
    @click="handleClick"
  >
    <div class="recommended-thumbnail">
      <img :src="stream.image" :alt="stream.title">
      <div class="status-badge" :class="`status-${statusClass}`">
        {{ statusText }}
      </div>
    </div>
    <div class="recommended-info">
      <h4 class="recommended-title">{{ stream.title }}</h4>
      <p class="recommended-institution">{{ stream.institution }}</p>
    </div>
  </div>
</template>

<script setup>
import { defineProps, defineEmits, computed } from 'vue'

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
      status: String,
      statusText: String
    })
  }
})

// 定义事件
const emit = defineEmits(['click'])

// 计算状态样式类
const statusClass = computed(() => {
  const status = props.stream.status || props.stream.statusText || ''

  if (status.includes('直播中')) return 'live'
  if (status.includes('即将开始') || status.includes('预约中')) return 'upcoming'
  if (status.includes('回放')) return 'replay'
  if (status.includes('预约')) return 'booking'

  return 'live' // 默认状态
})

// 获取状态文本
const statusText = computed(() => {
  return props.stream.statusText || props.stream.status || '直播中'
})

// 事件处理函数
const handleClick = () => {
  emit('click', props.stream)
}
</script>

<style scoped>
.recommended-stream-card {
  background: rgba(255, 255, 255, 0.8);
  border-radius: 15px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid rgba(0, 0, 0, 0.05);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

.recommended-stream-card:hover {
  background: rgba(255, 109, 0, 0.1);
  border-color: rgba(255, 109, 0, 0.3);
  transform: translateY(-8px);
  box-shadow: 0 12px 35px rgba(0, 0, 0, 0.15);
}

.recommended-thumbnail {
  width: 100%;
  height: 130px;
  position: relative;
  overflow: hidden;
}

.recommended-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.recommended-stream-card:hover .recommended-thumbnail img {
  transform: scale(1.1);
}

.status-badge {
  position: absolute;
  top: 10px;
  left: 10px;
  padding: 5px 10px;
  border-radius: 15px;
  font-size: 11px;
  font-weight: bold;
  color: white;
  backdrop-filter: blur(10px);
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
}

.status-live {
  background: linear-gradient(45deg, #ff4444, #ff6666);
}

.status-upcoming {
  background: linear-gradient(45deg, #ff6d00, #ff8f00);
}

.status-replay {
  background: linear-gradient(45deg, #666, #888);
}

.status-booking {
  background: linear-gradient(45deg, #4CAF50, #66BB6A);
}

.recommended-info {
  padding: 18px;
}

.recommended-title {
  font-size: 15px;
  font-weight: 600;
  color: #212529;
  margin-bottom: 8px;
  line-height: 1.3;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.recommended-institution {
  font-size: 13px;
  color: #ff6d00;
  font-weight: 500;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .recommended-thumbnail {
    height: 110px;
  }

  .recommended-info {
    padding: 15px;
  }

  .recommended-title {
    font-size: 14px;
    margin-bottom: 6px;
  }

  .recommended-institution {
    font-size: 12px;
  }
}

@media (max-width: 480px) {
  .recommended-thumbnail {
    height: 90px;
  }

  .recommended-info {
    padding: 12px;
  }

  .recommended-title {
    font-size: 13px;
    -webkit-line-clamp: 1;
  }

  .recommended-institution {
    font-size: 11px;
  }

  .status-badge {
    font-size: 10px;
    padding: 4px 8px;
  }
}
</style>