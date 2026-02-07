import request from '@/utils/request'

// 新增院校老师
export function addTeacher(data) {
  return request({
    url: '/system/teacher',
    method: 'post',
    data: data
  })
}

// 新增院校老师并关联直播间
export function addTeacherWithLives(data) {
  return request({
    url: '/system/teacher/addWithLives',
    method: 'post',
    data: data
  })
}

// 删除院校老师及其关联
export function deleteTeacherWithLives(teacherIds) {
  // 将数组转换为逗号分隔的字符串作为路径参数
  const idsString = Array.isArray(teacherIds) ? teacherIds.join(',') : teacherIds
  return request({
    url: `/system/teacher/deleteWithLives/${idsString}`,
    method: 'delete'
  })
}

// 查询院校老师列表
export function listTeacher(query) {
  return request({
    url: '/system/teacher/list',
    method: 'get',
    params: query
  })
}

// 查询院校老师详细
export function getTeacher(teacherId) {
  return request({
    url: '/system/teacher/' + teacherId,
    method: 'get'
  })
}

// 修改院校老师
export function updateTeacher(data) {
  return request({
    url: '/system/teacher',
    method: 'put',
    data: data
  })
}

// 修改院校老师并更新直播间关联
export function updateTeacherWithLives(data) {
  return request({
    url: '/system/teacher/updateWithLives',
    method: 'put',
    data: data
  })
}

// 删除院校老师
export function delTeacher(teacherId) {
  return request({
    url: '/system/teacher/' + teacherId,
    method: 'delete'
  })
}

// 根据学院ID查询教师列表
export function listTeacherByCollegeId(collegeId) {
  return request({
    url: '/system/teacher/byCollege/' + collegeId,
    method: 'get'
  })
}