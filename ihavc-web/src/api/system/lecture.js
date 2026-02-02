import request from '@/utils/request'

// 查询中学在线咨询会信息列表
export function listLecture(query) {
  return request({
    url: '/system/lecture/list',
    method: 'get',
    params: query
  })
}

// 查询中学在线咨询会信息列表
export function getMidschoolLectureInfo() {
  return request({
    url: '/system/lecture/getMidschoolLectureInfo',
    method: 'get',
  })
}

// 查询中学在线咨询会信息详细
export function getLecture(id) {
  return request({
    url: '/system/lecture/' + id,
    method: 'get'
  })
}

// 新增中学在线咨询会信息
export function addLecture(data) {
  return request({
    url: '/system/lecture',
    method: 'post',
    data: data
  })
}

// 修改中学在线咨询会信息
export function updateLecture(data) {
  return request({
    url: '/system/lecture',
    method: 'put',
    data: data
  })
}

// 删除中学在线咨询会信息
export function delLecture(id) {
  return request({
    url: '/system/lecture/' + id,
    method: 'delete'
  })
}

// 查询中学宣讲会下的所有院校直播间
export function getUniversityLecturesBySchool(lectureId) {
  return request({
    url: `/system/lecture/school/${lectureId}`,
    method: 'get'
  })
}

// 向院校发出邀请参加中学宣讲会
export function inviteUniversity(lectureId, universityIds) {
  return request({
    url: '/system/lecture/invite',
    method: 'post',
    params: {
      lectureId,
      'universityIds': universityIds
    },
    paramsSerializer: {
      indexes: null // 禁用数组索引，格式为 universityIds=1&universityIds=2
    }
  })
}

// 查询咨询会下参加的所有高校
export function getLectureUniversities(lectureId) {
  return request({
    url: '/system/lecture/universities',
    method: 'get',
    params: {
      lectureId
    }
  })
}

// 根据中学名查询所有宣讲会信息及参加的所有高校
export function getLecturesBySchoolName(schoolName) {
  return request({
    url: '/system/lecture/universities/bySchool',
    method: 'get',
    params: {
      schoolName
    }
  })
}

// 中学审核高校报名
export function reviewSignUp(data) {
  return request({
    url: '/system/lecture/reviewSignUp',
    method: 'post',
    data: data
  })
}
