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

// 新增认证资料（支持文件上传）
export function addCertification(file, messageId, certName, uploadUser, uploadUserId) {
  const formData = new FormData()
  formData.append('file', file)
  formData.append('messageId', messageId)
  if (certName) {
    formData.append('certName', certName)
  }
  if (uploadUser) {
    formData.append('uploadUser', uploadUser)
  }
  if (uploadUserId) {
    formData.append('uploadUserId', uploadUserId)
  }
  
  return request({
    url: '/system/certification',
    method: 'post',
    data: formData,
    headers: {
      'Content-Type': 'multipart/form-data',
      'repeatSubmit': false // 跳过重复提交检查
    }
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