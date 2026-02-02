# 排队人数SSE功能测试指南

## 功能概述
本功能通过Server-Sent Events (SSE) 技术实现实时推送老师咨询排队人数给前端页面，确保用户能够及时了解当前排队情况。

## API端点

### 1. 订阅排队人数更新
- **URL**: `/system/queue/sse/subscribe/{liveId}/{teacherId}`
- **方法**: GET
- **参数**:
  - `{liveId}`: 直播间ID
  - `{teacherId}`: 老师ID
- **返回**: SSE流，实时推送排队人数更新

### 2. 手动推送排队人数
- **URL**: `/system/queue/sse/push/{liveId}/{teacherId}`
- **方法**: GET
- **参数**:
  - `{liveId}`: 直播间ID
  - `{teacherId}`: 老师ID
- **返回**: 手动触发向订阅客户端推送当前排队人数

### 3. 测试连接
- **URL**: `/test/sse/test-connection/{liveId}/{teacherId}`
- **方法**: GET
- **参数**:
  - `{liveId}`: 直播间ID
  - `{teacherId}`: 老师ID
- **返回**: 测试SSE连接功能

### 4. 发送测试消息
- **URL**: `/test/sse/send-test-message/{liveId}/{teacherId}`
- **方法**: GET
- **参数**:
  - `{liveId}`: 直播间ID
  - `{teacherId}`: 老师ID
- **返回**: 发送测试排队人数（999）

## 自动推送场景
排队人数会在以下操作后自动推送给订阅者：
1. 学生加入排队 (`/system/queue/join/{liveId}/{teacherId}`)
2. 学生退出排队 (`/system/queue/leave/{liveId}/{teacherId}`)
3. 老师开始咨询 (`/system/queue/start/{queueId}`)
4. 结束咨询 (`/system/queue/end/{queueId}`)

## 前端集成示例

### Vue组件集成
```javascript
// 创建SSE连接
const connectSse = () => {
  const url = `/api/system/queue/sse/subscribe/${liveId}/${teacherId}`;
  const eventSource = new EventSource(url);
  
  eventSource.onopen = () => {
    console.log('SSE连接已建立');
  };
  
  eventSource.onmessage = (event) => {
    const data = JSON.parse(event.data);
    // 更新排队人数显示
    queueCount.value = data.queueCount;
    lastUpdated.value = new Date(data.timestamp).toLocaleTimeString();
  };
  
  eventSource.addEventListener('queueCountUpdate', (event) => {
    const data = JSON.parse(event.data);
    // 处理排队人数更新事件
    handleQueueUpdate(data);
  });
  
  eventSource.onerror = (error) => {
    console.error('SSE连接错误:', error);
    eventSource.close();
  };
};
```

### 使用QueueCountSubscriber组件
```vue
<template>
  <QueueCountSubscriber 
    :live-id="1" 
    :teacher-id="6" 
    ref="queueSubscriberRef" 
  />
</template>

<script setup>
import QueueCountSubscriber from '@/components/QueueSSE/QueueCountSubscriber.vue';
import { ref } from 'vue';

const queueSubscriberRef = ref(null);

// 可以通过ref调用组件方法
const connect = () => {
  queueSubscriberRef.value.connectSSE();
};
</script>
```

## 测试步骤

### 1. 基础功能测试
1. 访问测试页面：`/queue-sse-test`
2. 输入直播间ID和老师ID（例如：直播间ID=1，老师ID=6）
3. 点击"连接SSE"按钮
4. 确认连接状态变为"已连接"
5. 点击"发送测试消息"验证消息推送功能

### 2. 自动推送测试
1. 确保SSE连接处于激活状态
2. 执行排队相关操作（如加入/退出排队）
3. 观察排队人数是否自动更新

### 3. 多客户端测试
1. 打开多个浏览器窗口/标签页
2. 订阅相同的直播间和老师
3. 执行排队操作
4. 验证所有订阅客户端都能收到更新

## 注意事项
- SSE连接具有24小时超时时间，长时间使用会自动重连
- 当用户执行排队相关操作时，系统会自动计算最新排队人数并推送给所有订阅者
- 前端应妥善处理连接断开和重连逻辑
- 在生产环境中应考虑适当的错误处理和用户体验优化

## 错误处理
- 连接失败：检查网络连接和API端点可达性
- 消息格式错误：确认后端返回的数据格式符合预期
- 连接断开：前端应实现自动重连机制