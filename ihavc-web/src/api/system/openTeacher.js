import request from '@/utils/request'

// 查询开放日老师关联表列表
export function listOpenTeacher(query) {
  return request({
    url: '/system/openTeacher/list',
    method: 'get',
    params: query
  })
}

// 导出开放日老师关联表列表
export function exportOpenTeacher(query) {
  return request({
    url: '/system/openTeacher/export',
    method: 'post',
    data: query,
    responseType: 'blob'
  })
}

// 获取开放日老师关联表详细信息
export function getOpenTeacher(openId) {
  return request({
    url: '/system/openTeacher/' + openId,
    method: 'get'
  })
}

// 新增开放日老师关联表
export function addOpenTeacher(data) {
  return request({
    url: '/system/openTeacher',
    method: 'post',
    data: data
  })
}

// 修改开放日老师关联表
export function updateOpenTeacher(data) {
  return request({
    url: '/system/openTeacher',
    method: 'put',
    data: data
  })
}

// 删除开放日老师关联表
export function delOpenTeacher(openIds) {
  return request({
    url: '/system/openTeacher/' + openIds,
    method: 'delete'
  })
}

// 删除特定开放日下的特定老师关联关系
export function delOpenTeacherByOpenDayAndTeacher(openDayId, teacherId) {
  return request({
    url: '/system/openTeacher/byOpenDayAndTeacher/' + openDayId + '/' + teacherId,
    method: 'delete'
  })
}