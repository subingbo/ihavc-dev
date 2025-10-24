# LectureDetail 组件 JSON 数据使用说明

## 概述

LectureDetail 组件已支持传入 JSON 格式的学校宣讲数据，提供了更灵活的数据管理方式。

## JSON 数据结构

### 基本格式

```json
{
  "schools": [
    {
      "id": 1,
      "name": "学校名称",
      "location": "学校位置",
      "type": "学校类型",
      "level": "学校级别",
      "category": "学校类别",
      "foundedYear": "建校年份",
      "studentCount": "学生数量",
      "address": "详细地址",
      "website": "学校官网",
      "phone": "联系电话",
      "email": "联系邮箱",
      "tags": ["标签1", "标签2"],
      "carouselSlides": [
        {
          "image": "图片URL",
          "title": "图片标题"
        }
      ],
      "lectures": {
        "videoLectures": [
          {
            "id": 1,
            "universityName": "大学名称",
            "universityLogo": "大学Logo URL",
            "title": "宣讲标题",
            "time": "宣讲时间",
            "speaker": "主讲人",
            "description": "宣讲描述",
            "status": "状态",
            "statusClass": "状态样式类",
            "day": "日期",
            "month": "月份",
            "isRegistered": "是否已报名"
          }
        ],
        "chatLectures": [
          // 同 videoLectures 结构
        ]
      }
    }
  ]
}
```

### 字段说明

#### 学校基本信息

| 字段 | 类型 | 必需 | 说明 |
|------|------|------|------|
| id | Number | 是 | 学校唯一标识 |
| name | String | 是 | 学校名称 |
| location | String | 否 | 学校位置 |
| type | String | 否 | 学校类型（公办/民办） |
| level | String | 否 | 学校级别（省重点/市重点等） |
| category | String | 否 | 学校类别（完全中学/高中/初中） |
| foundedYear | String | 否 | 建校年份 |
| studentCount | String | 否 | 学生数量 |
| address | String | 否 | 详细地址 |
| website | String | 否 | 学校官网URL |
| phone | String | 否 | 联系电话 |
| email | String | 否 | 联系邮箱 |
| tags | Array | 否 | 学校标签数组 |

#### 轮播图片

| 字段 | 类型 | 必需 | 说明 |
|------|------|------|------|
| carouselSlides | Array | 否 | 轮播图片数组 |
| image | String | 是 | 图片URL |
| title | String | 是 | 图片标题 |

#### 宣讲信息

| 字段 | 类型 | 必需 | 说明 |
|------|------|------|------|
| lectures | Object | 否 | 宣讲信息对象 |
| videoLectures | Array | 否 | 视频宣讲数组 |
| chatLectures | Array | 否 | 聊天宣讲数组 |
| id | Number | 是 | 宣讲唯一标识 |
| universityName | String | 是 | 大学名称 |
| universityLogo | String | 是 | 大学Logo URL |
| title | String | 是 | 宣讲标题 |
| time | String | 是 | 宣讲时间 |
| speaker | String | 是 | 主讲人 |
| description | String | 是 | 宣讲描述 |
| status | String | 是 | 宣讲状态（报名中/即将开始/已结束） |
| statusClass | String | 是 | 状态样式类（registering/upcoming/ended） |
| day | String | 是 | 日期（如："15"） |
| month | String | 是 | 月份（如："3月"） |
| isRegistered | Boolean | 是 | 是否已报名 |

## 使用方式

### 1. 通过路由参数使用（默认方式）

```vue
<template>
  <LectureDetail :id="1" />
</template>
```

组件会根据 id 从内置数据库中查找对应学校数据。

### 2. 直接传入 JSON 数据

```vue
<script setup>
import { ref } from 'vue'
import LectureDetail from './LectureDetailNew.vue'

const schoolData = ref({
  id: 1,
  name: "示例中学",
  location: "广东广州",
  // ... 其他数据
})
</script>

<template>
  <LectureDetail :id="1" :school-data="schoolData" />
</template>
```

### 3. 从外部 JSON 文件加载

```vue
<script setup>
import { ref, onMounted } from 'vue'
import LectureDetail from './LectureDetailNew.vue'
import lectureData from '@/data/lectureData.json'

const schoolData = ref(null)

onMounted(() => {
  // 从 JSON 文件中查找指定学校
  const school = lectureData.schools.find(s => s.id === 1)
  if (school) {
    schoolData.value = school
  }
})
</script>

<template>
  <LectureDetail v-if="schoolData" :id="1" :school-data="schoolData" />
  <div v-else>加载中...</div>
</template>
```

## 组件 Props

| 属性 | 类型 | 默认值 | 必需 | 说明 |
|------|------|--------|------|------|
| id | String/Number | - | 是 | 学校ID或标识符 |
| schoolData | Object | null | 否 | 学校数据对象 |

## 数据适配

组件支持两种数据格式：

1. **新格式（推荐）**：包含 `lectures` 对象，其中包含 `videoLectures` 和 `chatLectures`
2. **旧格式**：直接包含 `videoLectures` 和 `chatLectures` 属性

组件会自动检测并适配数据格式。

## 示例文件

- `src/data/lectureData.json` - 完整的示例数据文件
- `src/components/LectureWeb/LectureDetailExample.vue` - 使用示例组件

## 注意事项

1. **数据完整性**：确保传入的 JSON 数据包含组件所需的必需字段
2. **图片URL**：建议使用HTTPS协议的图片链接
3. **状态一致性**：`status` 和 `statusClass` 应保持对应关系
4. **日期格式**：`day` 和 `month` 字段要确保正确的显示格式
5. **ID唯一性**：确保学校和宣讲的ID在数据集中是唯一的

## 扩展建议

1. **数据验证**：可以添加数据验证逻辑确保数据格式正确
2. **错误处理**：添加数据加载失败的错误处理
3. **数据缓存**：可以考虑对远程数据进行缓存
4. **动态更新**：支持实时更新宣讲状态和报名信息