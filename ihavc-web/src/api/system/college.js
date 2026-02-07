import request from '@/utils/request'

// 查询学院信息列表
export function listCollege(query) {
    return request({
        url: '/system/college/list',
        method: 'get',
        params: query
    })
}

// 导出学院信息列表
export function exportCollege(query) {
    return request({
        url: '/system/college/export',
        method: 'post',
        data: query,
        responseType: 'blob'
    })
}

// 获取学院信息详细信息
export function getCollege(collegeId) {
    return request({
        url: '/system/college/' + collegeId,
        method: 'get'
    })
}

// 新增学院信息
export function addCollege(data) {
    return request({
        url: '/system/college',
        method: 'post',
        data: data
    })
}

// 修改学院信息
export function updateCollege(data) {
    return request({
        url: '/system/college',
        method: 'put',
        data: data
    })
}

// 删除学院信息（支持批量删除）
export function delCollege(collegeIds) {
    // 如果传入的是数组，转换为逗号分隔的字符串
    const ids = Array.isArray(collegeIds) ? collegeIds.join(',') : collegeIds;
    return request({
        url: '/system/college/' + ids,
        method: 'delete'
    })
}

// 上传院徽
export function uploadBadge(file, collegeId) {
    const formData = new FormData();
    formData.append('file', file);
    formData.append('collegeId', collegeId);
    
    return request({
        url: '/system/college/uploadBadge',
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data'
        }
    })
}

// 更新学院院徽
export function updateBadge(collegeId, file) {
    const formData = new FormData();
    formData.append('file', file);
    
    return request({
        url: '/system/college/updateBadge/' + collegeId,
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data'
        }
    })
}

// 删除学院院徽
export function deleteBadge(collegeId) {
    return request({
        url: '/system/college/deleteBadge/' + collegeId,
        method: 'delete'
    })
}

// 保存学院资料
export function saveCollegeProfile(data) {
    return request({
        url: '/system/college',
        method: 'put',
        data: data
    })
}

// 带token认证的院徽上传
export function uploadBadgeWithToken(file, collegeId, token) {
    const formData = new FormData()
    formData.append('file', file)
    formData.append('collegeId', collegeId)
    
    return request({
        url: '/system/college/uploadBadge',
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'Authorization': `Bearer ${token}`
        }
    })
}

// 带token认证的院徽更新
export function updateBadgeWithToken(collegeId, file, token) {
    const formData = new FormData()
    formData.append('file', file)
    
    return request({
        url: `/system/college/updateBadge/${collegeId}`,
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'Authorization': `Bearer ${token}`
        }
    })
}

// 带token认证的院徽删除
export function deleteBadgeWithToken(collegeId, token) {
    return request({
        url: `/system/college/deleteBadge/${collegeId}`,
        method: 'delete',
        headers: {
            'Authorization': `Bearer ${token}`
        }
    })
}

// 批量指派教师到开放日
export function batchAssign(assignDto) {
    return request({
        url: '/system/college/batchAssign',
        method: 'post',
        data: assignDto
    })
}

// 查询学院参加的开放日详细信息
export function getOpenDaysByCollege(collegeId) {
    return request({
        url: '/system/college/openDays/' + collegeId,
        method: 'get'
    })
}