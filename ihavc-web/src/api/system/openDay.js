import request from '@/utils/request'

// 查询院校开放日列表
export function listOpenDay(query) {
    return request({
        url: '/system/day/list',
        method: 'get',
        params: query
    })
}

// 导出院校开放日列表
export function exportOpenDay(query) {
    return request({
        url: '/system/day/export',
        method: 'post',
        data: query,
        responseType: 'blob'
    })
}

// 获取院校开放日详细信息
export function getOpenDay(id) {
    return request({
        url: '/system/day/' + id,
        method: 'get'
    })
}

// 新增院校开放日
export function addOpenDay(data) {
    return request({
        url: '/system/day',
        method: 'post',
        data: data
    })
}

// 修改院校开放日
export function updateOpenDay(data) {
    return request({
        url: '/system/day',
        method: 'put',
        data: data
    })
}

// 删除院校开放日
export function delOpenDay(ids) {
    return request({
        url: '/system/day/' + ids,
        method: 'delete'
    })
}

// 获取开放日详细信息及关联学院
export function getOpenDayDetailWithColleges(id) {
    return request({
        url: '/system/day/detailWithColleges/' + id,
        method: 'get'
    })
}

// 根据院校ID获取开放日直播间列表
export function getLiveRoomsByUniversityId(universityId) {
    return request({
        url: '/system/liveRoom/list',
        method: 'get',
        params: { universityId: universityId }
    })
}

// 根据直播间ID获取直播间详细信息
export function getLiveRoomDetail(id) {
    return request({
        url: '/system/liveRoom/' + id,
        method: 'get'
    })
}