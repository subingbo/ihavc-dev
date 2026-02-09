import request from '@/utils/request'

// 查询院校开放日和学院关联表列表
export function listOpenDayCollege(query) {
    return request({
        url: '/system/opendaycollege/list',
        method: 'get',
        params: query
    })
}

// 导出院校开放日和学院关联表列表
export function exportOpenDayCollege(query) {
    return request({
        url: '/system/opendaycollege/export',
        method: 'post',
        data: query,
        responseType: 'blob'
    })
}

// 获取院校开放日和学院关联表详细信息
export function getOpenDayCollege(openDayId) {
    return request({
        url: '/system/opendaycollege/' + openDayId,
        method: 'get'
    })
}

// 新增院校开放日和学院关联表
export function addOpenDayCollege(data) {
    return request({
        url: '/system/opendaycollege',
        method: 'post',
        data: data
    })
}

// 修改院校开放日和学院关联表
export function updateOpenDayCollege(data) {
    return request({
        url: '/system/opendaycollege',
        method: 'put',
        data: data
    })
}

// 删除院校开放日和学院关联表
export function delOpenDayCollege(openDayIds) {
    return request({
        url: '/system/opendaycollege/' + openDayIds,
        method: 'delete'
    })
}

// 删除特定开放日下的特定学院关联关系
export function delOpenDayCollegeByOpenDayAndCollege(openDayId, collegeId) {
    return request({
        url: '/system/opendaycollege/byOpenDayAndCollege/' + openDayId + '/' + collegeId,
        method: 'delete'
    })
}