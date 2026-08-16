// 直播间模块 API
import request from '@/utils/request'

// 查询直播间列表
export function listLiveRoom(query) {
  return request({
    url: '/system/room/list',
    method: 'get',
    params: query
  })
}

// 查询直播间详情
export function getLiveRoom(roomId) {
  return request({
    url: '/system/room/' + roomId,
    method: 'get'
  })
}

// 新增直播间
export function addLiveRoom(data) {
  return request({
    url: '/system/room',
    method: 'post',
    data: data
  })
}

// 修改直播间
export function updateLiveRoom(data) {
  return request({
    url: '/system/room',
    method: 'put',
    data: data
  })
}

// 删除直播间
export function delLiveRoom(roomId) {
  return request({
    url: '/system/room/' + roomId,
    method: 'delete'
  })
}

// 上传直播间封面
export function uploadCover(data) {
  return request({
    url: '/system/room/uploadCover',
    method: 'post',
    data: data
  })
}
