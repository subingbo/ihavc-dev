import request from '@/utils/publicRequest'

export function listCollegePublic(query) {
  return request({
    url: '/system/college/list',
    method: 'get',
    params: query,
    headers: { isToken: false }
  })
}
