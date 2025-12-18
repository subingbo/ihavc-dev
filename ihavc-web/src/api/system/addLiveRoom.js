// 直播间管理模块
import request from '@/utils/request'

// 创建直播间
export function addLiveRoom(query) {
  return request({
    url: '/api/live/room',
    method: 'post',
    data: query
  })
}