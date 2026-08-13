import request from '@/utils/publicRequest'

export function listOpenDayPublic(query) {
  return request({
    url: '/system/day/list',
    method: 'get',
    params: query,
    headers: { isToken: false }
  })
}

export function getOpenDayPublic(id) {
  return request({
    url: '/system/day/' + id,
    method: 'get',
    headers: { isToken: false }
  })
}

export function getOpenDayDetailWithCollegesPublic(id) {
  return request({
    url: '/system/day/detailWithColleges/' + id,
    method: 'get',
    headers: { isToken: false }
  })
}

export function getOpenDayDetailWithUniversityPublic(id) {
  return request({
    url: '/system/day/detailWithUniversity/' + id,
    method: 'get',
    headers: { isToken: false }
  })
}
