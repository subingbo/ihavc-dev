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