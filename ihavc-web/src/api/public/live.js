import request from '@/utils/publicRequest'

// 查询活跃直播间列表
export function getActiveLiveRooms(query) {
  return request({
    url: '/api/live/rooms/active',
    method: 'get',
    params: query,
    headers: { isToken: false }
  })
}

// 查询热门直播间列表
export function getHotLiveRooms(query) {
  return request({
    url: '/api/live/rooms/hot',
    method: 'get',
    params: query
  })
}

// 查询直播间详情
export function getLiveRoomDetail(roomId) {
  return request({
    url: `/api/live/room/${roomId}`,
    method: 'get',
    headers: { isToken: false }
  })
}

// 增加观看人数
export function addViewCount(roomId) {
  return request({
    url: `/api/live/room/${roomId}/view`,
    method: 'post'
  })
}