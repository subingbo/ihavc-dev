import request from '@/utils/publicRequest'

// 查询宣讲会列表
export function listLecture(query) {
  return request({
    url: '/system/lecture/list',
    method: 'get',
    params: query
  })
}

// 查询宣讲会详情
export function getLectureDetail(lectureId) {
  return request({
    url: `/system/lecture/${lectureId}`,
    method: 'get'
  })
}

// 报名参加宣讲会
export function registerLecture(lectureId) {
  return request({
    url: `/system/lecture/register/${lectureId}`,
    method: 'post'
  })
}