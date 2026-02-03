import { ref, onUnmounted } from 'vue'
import { ElMessage } from 'element-plus'

/**
 * 老师排队人数SSE订阅管理
 * 用于实时订阅和更新老师的排队人数
 */
export function useQueueSSE() {
  // 存储每个老师的SSE连接和EventSource
  const sseConnections = ref(new Map()) // Map<teacherId, EventSource>
  // 存储每个老师的排队人数
  const queueCounts = ref(new Map()) // Map<teacherId, number>

  /**
   * 订阅指定老师的排队人数更新
   * @param {number} liveId 直播间ID
   * @param {number} teacherId 老师ID
   */
  const subscribeQueueCount = (liveId, teacherId) => {
    // 如果已经订阅了该老师的SSE，先取消订阅
    if (sseConnections.value.has(teacherId)) {
      unsubscribeQueueCount(teacherId)
    }

    try {
      // 构建SSE URL
      const sseUrl = `${import.meta.env.VITE_APP_BASE_API}/system/queue/sse/subscribe/${liveId}/${teacherId}`

      // 创建EventSource连接
      const eventSource = new EventSource(sseUrl)

      // 监听消息事件
      eventSource.addEventListener('queueCountUpdate', (event) => {
        try {
          const data = JSON.parse(event.data)
          if (data.teacherId === teacherId) {
            queueCounts.value.set(teacherId, data.queueCount)
          }
        } catch (error) {
          console.error('解析SSE消息失败:', error)
        }
      })

      // 监听连接打开事件
      eventSource.onopen = () => {
        console.log(`SSE连接已建立: 老师ID ${teacherId}`)
      }

      // 监听错误事件
      eventSource.onerror = (error) => {
        console.error(`SSE连接错误: 老师ID ${teacherId}`, error)
        // 如果连接断开，尝试重连
        if (eventSource.readyState === EventSource.CLOSED) {
          sseConnections.value.delete(teacherId)
        }
      }

      // 保存连接
      sseConnections.value.set(teacherId, eventSource)

    } catch (error) {
      console.error('创建SSE连接失败:', error)
      ElMessage.error('无法连接到排队人数更新服务')
    }
  }

  /**
   * 取消订阅指定老师的排队人数更新
   * @param {number} teacherId 老师ID
   */
  const unsubscribeQueueCount = (teacherId) => {
    const eventSource = sseConnections.value.get(teacherId)
    if (eventSource) {
      eventSource.close()
      sseConnections.value.delete(teacherId)
      console.log(`SSE连接已关闭: 老师ID ${teacherId}`)
    }
  }

  /**
   * 取消所有SSE订阅
   */
  const unsubscribeAll = () => {
    sseConnections.value.forEach((eventSource, teacherId) => {
      eventSource.close()
      console.log(`SSE连接已关闭: 老师ID ${teacherId}`)
    })
    sseConnections.value.clear()
  }

  /**
   * 获取指定老师的排队人数
   * @param {number} teacherId 老师ID
   * @returns {number} 排队人数
   */
  const getQueueCount = (teacherId) => {
    return queueCounts.value.get(teacherId) || 0
  }

  /**
   * 批量订阅多个老师的排队人数更新
   * @param {number} liveId 直播间ID
   * @param {Array} teachers 老师列表
   */
  const subscribeMultipleTeachers = (liveId, teachers) => {
    teachers.forEach(teacher => {
      if (teacher.id) {
        subscribeQueueCount(liveId, teacher.id)
      }
    })
  }

  // 组件卸载时自动清理所有SSE连接
  onUnmounted(() => {
    unsubscribeAll()
  })

  return {
    queueCounts,
    subscribeQueueCount,
    unsubscribeQueueCount,
    unsubscribeAll,
    getQueueCount,
    subscribeMultipleTeachers
  }
}
