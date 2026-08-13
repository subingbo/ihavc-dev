import request from '@/utils/request'

export function startLivePublish(roomId, source = 'browser') {
  return request({
    url: `/api/live/room/${roomId}/publish/start`,
    method: 'post',
    params: { source },
    timeout: 60000
  })
}

export function stopLivePublish(roomId) {
  return request({
    url: `/api/live/room/${roomId}/publish/stop`,
    method: 'post',
    timeout: 30000
  })
}

export function getLivePublishStatus(roomId) {
  return request({
    url: `/api/live/room/${roomId}/publish/status`,
    method: 'get'
  })
}

export function listPublishRooms() {
  return request({
    url: '/api/live/publish/rooms',
    method: 'get',
    timeout: 30000
  })
}
