import request from '@/utils/publicRequest'

// 查询院校信息列表 - 开放接口
export function listUniversityPublic(query) {
    return request({
        url: '/system/university/list',
        method: 'get',
        params: query
    })
}

// 查询院校信息详细 - 开放接口
export function getUniversityPublic(universityId) {
    return request({
        url: '/system/university/' + universityId,
        method: 'get'
    })
}

// 获取所有院校信息 - 开放接口（支持分页）
export function getAllUniversityInfo(params) {
    return request({
        url: '/system/university/getAllInfo',
        method: 'get',
        params: params
    })
}

// 导出院校信息列表 - 开放接口
export function exportUniversityPublic(query) {
    return request({
        url: '/system/university/export',
        method: 'post',
        data: query
    })
}