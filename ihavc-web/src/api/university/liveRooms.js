import request from '@/utils/request'

// 查询院校底下的所有直播间
export function getUniversityLiveRooms(universityId) {
  return request({
    url: `/system/university/liveRooms/${universityId}`,
    method: 'get'
  })
}