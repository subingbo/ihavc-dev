import request from '@/utils/request'

// 查询中学宣讲会的直播间列表
export function listLectureLives(query) {
  return request({
    url: '/system/lives/list',
    method: 'get',
    params: query
  })
}

// 查询中学宣讲会的直播间详细
export function getLectureLive(liveId) {
  return request({
    url: '/system/lives/' + liveId,
    method: 'get'
  })
}

// 新增中学宣讲会的直播间
export function addLectureLive(data) {
  return request({
    url: '/system/lives',
    method: 'post',
    data: data
  })
}

// 修改中学宣讲会的直播间
export function updateLectureLive(data) {
  return request({
    url: '/system/lives',
    method: 'put',
    data: data
  })
}

// 删除中学宣讲会的直播间
export function delLectureLive(liveId) {
  return request({
    url: '/system/lives/' + liveId,
    method: 'delete'
  })
}

// 大学报名中学宣讲会
export function universitySignUp(data) {
  return request({
    url: '/system/university/signUp',
    method: 'post',
    data: data
  })
}