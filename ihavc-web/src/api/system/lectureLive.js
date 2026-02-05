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

// 学生加入排队
export function joinQueue(liveId, teacherId) {
  return request({
    url: `/system/queue/join/${liveId}/${teacherId}`,
    method: 'post'
  })
}

// 学生退出排队
export function leaveQueue(liveId, teacherId) {
  return request({
    url: `/system/queue/leave/${liveId}/${teacherId}`,
    method: 'post'
  })
}

// 获取老师当前排队人数
export function getQueueCount(liveId, teacherId) {
  return request({
    url: `/system/queue/count/${liveId}/${teacherId}`,
    method: 'get'
  })
}

// 获取当前用户在指定直播间的排队列表
export function getCurrentUserQueueList(liveId) {
  return request({
    url: `/system/queue/user/${liveId}`,
    method: 'get'
  })
}