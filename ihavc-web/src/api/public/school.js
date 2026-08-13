import request from '@/utils/publicRequest'

export function listSchoolPublic(query) {
  return request({
    url: '/system/school/list',
    method: 'get',
    params: query,
    headers: { isToken: false }
  })
}

export function getSchoolPublic(schoolId) {
  return request({
    url: '/system/school/' + schoolId,
    method: 'get',
    headers: { isToken: false }
  })
}
