import request from '@/utils/request'

// 查询院校信息列表
export function listUniversity(query) {
    return request({
        url: '/system/university/list',
        method: 'get',
        params: query
    })
}

// 查询院校信息详细
export function getUniversity(universityId) {
    return request({
        url: '/system/university/' + universityId,
        method: 'get'
    })
}

// 新增院校信息
export function addUniversity(data) {
    return request({
        url: '/system/university/add',
        method: 'post',
        data: data
    })
}

// 修改院校信息
export function updateUniversity(data) {
    return request({
        url: '/system/university',
        method: 'put',
        data: data
    })
}

// 删除院校信息
export function delUniversity(universityId) {
    return request({
        url: '/system/university/' + universityId,
        method: 'delete'
    })
}
