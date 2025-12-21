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

// //保存院校用户信息
// export async function saveProfile(data) {
//     return request({
//         url: '/system/university/add',
//         method: 'post',
//         data: data
//     })
// }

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

// 上传校徽
export function uploadBadge(file, universityId) {
    const formData = new FormData();
    formData.append('file', file);
    formData.append('id', universityId);
    
    return request({
        url: '/system/university/uploadBadge',
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'isToken': false // 临时绕过token验证
        }
    })
}

// 更新大学校徽
export function updateBadge(universityId, file) {
    const formData = new FormData();
    formData.append('file', file);
    
    return request({
        url: '/system/university/updateBadge/' + universityId,
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'isToken': false // 临时绕过token验证
        }
    })
}

// 删除大学校徽
export function deleteBadge(universityId) {
    return request({
        url: '/system/university/deleteBadge/' + universityId,
        method: 'delete',
        headers: {
            'isToken': false // 临时绕过token验证
        }
    })
}

// 保存高校资料
export function saveUniversityProfile(data) {
    return request({
        url: '/system/university',
        method: 'put',
        data: data
    })
}

// 带token认证的校徽上传
export function uploadBadgeWithToken(file, universityId, token) {
    const formData = new FormData()
    formData.append('file', file)
    formData.append('id', universityId)
    
    return request({
        url: '/system/university/uploadBadge',
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'Authorization': `Bearer ${token}`
        }
    })
}

// 带token认证的校徽更新
export function updateBadgeWithToken(universityId, file, token) {
    const formData = new FormData()
    formData.append('file', file)
    
    return request({
        url: `/system/university/updateBadge/${universityId}`,
        method: 'post',
        data: formData,
        headers: {
            'Content-Type': 'multipart/form-data',
            'Authorization': `Bearer ${token}`
        }
    })
}

// 带token认证的校徽删除
export function deleteBadgeWithToken(universityId, token) {
    return request({
        url: `/system/university/deleteBadge/${universityId}`,
        method: 'delete',
        headers: {
            'Authorization': `Bearer ${token}`
        }
    })
}
