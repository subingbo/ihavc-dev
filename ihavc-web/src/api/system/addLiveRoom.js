// 直播间管理模块
import request from '@/utils/request'

// 创建直播间
export function addLiveRoom(formData) {
  return request({
    url: '/system/room',
    method: 'post',
    data: formData
    // 不设置 Content-Type，让浏览器自动设置正确的 multipart/form-data 和 boundary
  })
}