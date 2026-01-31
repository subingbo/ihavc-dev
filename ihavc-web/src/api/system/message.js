import request from '@/utils/request'

// 查询消息列表
export function listMessage(query) {
    return request({
        url: '/system/message/list',
        method: 'get',
        params: query
    })
}

// 查询消息详细
export function getMessage(messageId) {
    return request({
        url: '/system/message/' + messageId,
        method: 'get'
    })
}

// 新增消息
export function addMessage(data) {
    return request({
        url: '/system/message',
        method: 'post',
        data: data
    })
}

// 修改消息
export function updateMessage(data) {
    return request({
        url: '/system/message',
        method: 'put',
        data: data
    })
}

// 删除消息
export function delMessage(messageId) {
    return request({
        url: '/system/message/' + messageId,
        method: 'delete'
    })
}

// 标记消息为已读
export function markAsRead(messageId) {
    return request({
        url: '/system/message/markAsRead/' + messageId,
        method: 'put'
    })
}

// 批量标记消息为已读
export function batchMarkAsRead(messageIds) {
    return request({
        url: '/system/message/batchMarkAsRead',
        method: 'put',
        data: messageIds
    })
}

// 批量发送消息
export function batchMessage(data) {
    return request({
        url: '/system/message/batch',
        method: 'post',
        data: data
    })
}

// 批量删除消息
export function batchDelMessage(messageIds) {
    return request({
        url: '/system/message/' + messageIds.join(','),
        method: 'delete'
    })
}