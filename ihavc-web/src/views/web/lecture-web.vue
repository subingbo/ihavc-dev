<template>
  <div class="lecture-container">
    <!-- 页面标题 -->
    <div class="page-header">
      <h1 class="page-title">在线宣讲</h1>
    </div>

    <!-- 搜索和筛选区域 -->
    <div class="search-section">
      <div class="search-bar">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索学校名称或主题"
          prefix-icon="el-icon-search"
          class="search-input"
          @keyup.enter="handleSearch"
        />
      </div>
      <div class="filter-buttons">
        <el-button type="primary" plain @click="handleTodayFilter">
          <el-icon><Calendar /></el-icon>
          按日期筛选
        </el-button>
        <el-button type="primary" plain @click="handleSchoolFilter">
          <el-icon><School /></el-icon>
          按学校类型筛选
        </el-button>
      </div>
    </div>

    <!-- 学校宣讲列表 -->
    <div class="table-section">
      <el-table
        :data="filteredLectureList"
        style="width: 100%"
        class="lecture-table"
        :header-cell-style="{ background: '#f5f7fa', color: '#606266' }"
      >
        <el-table-column prop="schoolName" label="学校名称" width="200">
          <template #default="scope">
            <div class="school-name clickable" @click="goToLectureDetail(scope.row)">
              {{ scope.row.schoolName }}
            </div>
          </template>
        </el-table-column>
        
        <el-table-column prop="lectureTheme" label="宣讲主题" min-width="250">
          <template #default="scope">
            <div class="lecture-theme clickable" @click="goToLectureDetail(scope.row)">
              {{ scope.row.lectureTheme }}
            </div>
          </template>
        </el-table-column>
        
        <el-table-column prop="lectureTime" label="宣讲时间" width="180">
          <template #default="scope">
            <div class="lecture-time">
              <el-icon><Clock /></el-icon>
              {{ scope.row.lectureTime }}
            </div>
          </template>
        </el-table-column>
        
        <el-table-column label="操作" width="200" align="center">
          <template #default="scope">
            <el-button
              type="primary"
              size="small"
              plain
              @click="goToLectureDetail(scope.row)"
            >
              查看详情
            </el-button>
            <el-button
              type="warning"
              size="small"
              round
              @click="handleRegister(scope.row)"
            >
              报名参与
            </el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <!-- 分页 -->
    <div class="pagination-section">
      <el-pagination
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 50, 100]"
        :total="totalCount"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Calendar, School, Clock } from '@element-plus/icons-vue'

const router = useRouter()

// 响应式数据
const searchKeyword = ref('')
const currentPage = ref(1)
const pageSize = ref(10)
const totalCount = ref(0)

// 宣讲数据
const lectureList = ref([
  {
    id: 1,
    schoolName: '华南师范大学附属中学',
    lectureTheme: '探索STEM职业生涯',
    lectureTime: '2024年3月15日 14:00'
  },
  {
    id: 2,
    schoolName: '石门中学',
    lectureTheme: '艺术与人文学科展示',
    lectureTime: '2024年3月16日 15:30'
  },
  {
    id: 3,
    schoolName: '佛山市南海中学',
    lectureTheme: '商业与创业洞察',
    lectureTime: '2024年3月17日 16:00'
  },
  {
    id: 4,
    schoolName: '顺德一中',
    lectureTheme: '医学与健康科学概览',
    lectureTime: '2024年3月18日 14:30'
  },
  {
    id: 5,
    schoolName: '深圳中学',
    lectureTheme: '工程与技术未来',
    lectureTime: '2024年3月19日 15:00'
  }
])

// 计算属性 - 筛选后的列表
const filteredLectureList = computed(() => {
  if (!searchKeyword.value) {
    return lectureList.value
  }
  return lectureList.value.filter(item => 
    item.schoolName.toLowerCase().includes(searchKeyword.value.toLowerCase()) ||
    item.lectureTheme.toLowerCase().includes(searchKeyword.value.toLowerCase())
  )
})

// 方法
const goToLectureDetail = (lecture) => {
  console.log('跳转到宣讲详情页:', lecture.schoolName)
  router.push({
    name: 'LectureDetail',
    params: {
      id: lecture.id
    }
  })
}

const handleSearch = () => {
  currentPage.value = 1
  // 这里可以添加搜索逻辑
}

const handleTodayFilter = () => {
  ElMessage.info('按日期筛选功能')
  // 实现日期筛选逻辑
}

const handleSchoolFilter = () => {
  ElMessage.info('按学校类型筛选功能')
  // 实现学校类型筛选逻辑
}

const handleRegister = (row) => {
  ElMessageBox.confirm(
    `确定要报名参与 ${row.schoolName} 的宣讲活动吗？`,
    '确认报名',
    {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    ElMessage.success(`成功报名 ${row.schoolName} 的宣讲活动！`)
    // 这里可以添加报名逻辑
  }).catch(() => {
    ElMessage.info('已取消报名')
  })
}

const handleSizeChange = (val) => {
  pageSize.value = val
  currentPage.value = 1
  // 重新加载数据
}

const handleCurrentChange = (val) => {
  currentPage.value = val
  // 重新加载数据
}

// 生命周期
onMounted(() => {
  totalCount.value = lectureList.value.length
})
</script>

<style scoped>
/* 页面基础样式 */
.lecture-container {
  background-color: #F8F8F8;
  color: #333333;
}

/* 页面标题 */
.page-header {
  background-color: white;
  padding: 24px 0;
  margin-bottom: 24px;
  border-bottom: 1px solid #E5E5E5;
}

.page-title {
  font-size: 28px;
  font-weight: bold;
  color: #333333;
  margin: 0;
}

.search-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
  padding: 24px;
  background: white;
  border-radius: 4px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.search-bar {
  flex: 1;
  max-width: 400px;
}

.search-input {
  width: 100%;
}

.filter-buttons {
  display: flex;
  gap: 12px;
  margin-left: 20px;
}

.table-section {
  background: white;
  border-radius: 8px;
  padding: 20px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  margin-bottom: 20px;
}

.lecture-table {
  width: 100%;
}

.school-name {
  font-weight: 600;
  color: #303133;
}

.school-name.clickable {
  cursor: pointer;
  transition: color 0.2s ease;
}

.school-name.clickable:hover {
  color: #4299E1;
}

.lecture-theme {
  color: #606266;
  line-height: 1.4;
}

.lecture-theme.clickable {
  cursor: pointer;
  transition: color 0.2s ease;
}

.lecture-theme.clickable:hover {
  color: #4299E1;
}

.lecture-time {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #909399;
  font-size: 14px;
}

.pagination-section {
  display: flex;
  justify-content: center;
  padding: 20px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .search-section {
    flex-direction: column;
    gap: 15px;
  }
  
  .filter-buttons {
    margin-left: 0;
    width: 100%;
    justify-content: center;
  }
  
  .main-title {
    font-size: 2rem;
  }
  
  .lecture-container {
    padding: 10px;
  }
}

/* 表格行悬停效果 */
:deep(.el-table__row:hover > td) {
  background-color: #f5f7fa !important;
}

/* 按钮样式优化 */
:deep(.el-button--warning) {
  background-color: #e6a23c;
  border-color: #e6a23c;
  color: white;
}

:deep(.el-button--warning:hover) {
  background-color: #ebb563;
  border-color: #ebb563;
}
</style>