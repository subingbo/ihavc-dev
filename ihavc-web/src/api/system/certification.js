import request from '@/utils/request'

// 查询认证资料列表
export function listCertification(query) {
  return request({
    url: '/system/certification/list',
    method: 'get',
    params: query
  })
}

// 查询认证资料详细
export function getCertification(certId) {
  return request({
    url: '/system/certification/' + certId,
    method: 'get'
  })
}

// 新增认证资料
export function addCertification(data) {
  return request({
    url: '/system/certification',
    method: 'post',
    data: data
  })
}

// 修改认证资料
export function updateCertification(data) {
  return request({
    url: '/system/certification',
    method: 'put',
    data: data
  })
}

// 删除认证资料
export function delCertification(certIds) {
  return request({
    url: '/system/certification/' + certIds,
    method: 'delete'
  })
}

// 导出认证资料
export function exportCertification(query) {
  return request({
    url: '/system/certification/export',
    method: 'post',
    params: query,
    responseType: 'blob'
  })
}