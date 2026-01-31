import request from '@/utils/request'

// 查询中学信息列表
export function listSchool(query) {
    return request({
        url: '/system/school/list',
        method: 'get',
        params: query
    })
}

// 导出中学信息列表
export function exportSchool(query) {
    return request({
        url: '/system/school/export',
        method: 'post',
        data: query,
        responseType: 'blob'
    })
}

// 获取中学信息详细信息
export function getSchool(schoolId) {
    return request({
        url: '/system/school/' + schoolId,
        method: 'get'
    })
}

// 获取中学信息及其宣讲会列表
export function getSchoolWithLectures(schoolId) {
    return request({
        url: '/system/school/withLectures/' + schoolId,
        method: 'get'
    })
}

// 新增中学信息
export function addSchool(data) {
    return request({
        url: '/system/school',
        method: 'post',
        data: data
    })
}

// 修改中学信息
export function updateSchool(data) {
    return request({
        url: '/system/school',
        method: 'put',
        data: data
    })
}

// 删除中学信息
export function delSchool(schoolIds) {
    // 将数组转换为逗号分隔的字符串作为路径参数
    const idsString = Array.isArray(schoolIds) ? schoolIds.join(',') : schoolIds
    return request({
        url: '/system/school/' + idsString,
        method: 'delete'
    })
}

// 校徽上传
export function uploadBadge(file, id) {
    const formData = new FormData()
    formData.append('file', file)
    formData.append('id', id)
    return request({
        url: '/system/school/uploadBadge',
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data'
        }
    })
}

// 更新中学校徽
export function updateBadge(schoolId, file) {
    const formData = new FormData()
    formData.append('file', file)
    return request({
        url: `/system/school/updateBadge/${schoolId}`,
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data'
        }
    })
}

// 删除中学校徽
export function deleteBadge(schoolId) {
    return request({
        url: `/system/school/deleteBadge/${schoolId}`,
        method: 'delete'
    })
}

// 校徽上传（带token认证）
export function uploadBadgeWithToken(file, schoolId, token) {
    const formData = new FormData()
    formData.append('file', file)
    formData.append('id', schoolId)
    return request({
        url: '/system/school/uploadBadge',
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'Authorization': 'Bearer ' + token
        }
    })
}

// 更新中学校徽（带token认证）
export function updateBadgeWithToken(schoolId, file, token) {
    const formData = new FormData()
    formData.append('file', file)
    return request({
        url: `/system/school/updateBadge/${schoolId}`,
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'Authorization': 'Bearer ' + token
        }
    })
}

// 删除中学校徽（带token认证）
export function deleteBadgeWithToken(schoolId, token) {
    return request({
        url: `/system/school/deleteBadge/${schoolId}`,
        method: 'delete',
        headers: {
            'Authorization': 'Bearer ' + token
        }
    })
}