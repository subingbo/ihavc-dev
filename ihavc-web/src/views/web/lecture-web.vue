<template>
  <div class="lecture-page">
    <!-- 页面标题 -->
    <div class="page-header">
      <div class="container">
        <h1 class="page-title">在线宣讲会</h1>
      </div>
    </div>

    <!-- 主要内容 -->
    <div class="container">
      <!-- 顶部筛选栏 -->
      <div class="filter-header">
        <div class="search-section">
          <el-input
            v-model="searchKeyword"
            placeholder="搜索高校名称或宣讲主题"
            prefix-icon="Search"
            class="search-input"
            @keyup.enter="handleSearch"
          />
        </div>

        <div class="filter-section">
          <div class="filter-row">
            <div class="filter-item">
              <span class="filter-label">高校地区</span>
              <div class="filter-options">
                <a
                  class="filter-option"
                  :class="{ active: selectedCity === '' }"
                  @click="selectCity('')"
                >
                  全部
                </a>
                <a
                  v-for="city in cities"
                  :key="city"
                  class="filter-option"
                  :class="{ active: selectedCity === city }"
                  @click="selectCity(city)"
                >
                  {{ city }}
                </a>
              </div>
            </div>

            <div class="filter-item">
              <span class="filter-label">招聘对象</span>
              <div class="filter-options">
                <a
                  class="filter-option"
                  :class="{ active: selectedTarget === '' }"
                  @click="selectTarget('')"
                >
                  全部
                </a>
                <a
                  v-for="target in targets"
                  :key="target"
                  class="filter-option"
                  :class="{ active: selectedTarget === target }"
                  @click="selectTarget(target)"
                >
                  {{ target }}
                </a>
              </div>
            </div>
          </div>

          <div class="filter-row">
            <div class="filter-item">
              <span class="filter-label">举办时间</span>
              <div class="date-range-picker">
                <el-date-picker
                  v-model="startTime"
                  type="datetime"
                  placeholder="开始时间"
                  format="YYYY-MM-DD HH:mm"
                  value-format="YYYY-MM-DD HH:mm:ss"
                  class="date-picker"
                />
                <span class="date-separator">至</span>
                <el-date-picker
                  v-model="endTime"
                  type="datetime"
                  placeholder="结束时间"
                  format="YYYY-MM-DD HH:mm"
                  value-format="YYYY-MM-DD HH:mm:ss"
                  class="date-picker"
                />
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- 宣讲会列表 -->
      <div class="lecture-content">
        <div class="lecture-list">
          <div
            v-for="lecture in filteredLectureList"
            :key="lecture.id"
            class="lecture-card"
            @click="goToLectureDetail(lecture)"
          >
            <div class="lecture-header">
              <img class="school-logo" :src="lecture.schoolLogo" :alt="lecture.schoolName" />
              <div class="school-info">
                <h3 class="school-name">{{ lecture.schoolName }}</h3>
                <h4 class="lecture-title">{{ lecture.lectureTheme }}</h4>
              </div>
              <div class="lecture-status">
                <span class="status-tag" :class="getStatusClass(lecture.status)">
                  {{ lecture.status }}
                </span>
              </div>
            </div>

            <div class="lecture-details">
              <div class="detail-item">
                <span class="label">举办形式:</span>
                <span class="value">{{ lecture.format }}</span>
              </div>
              <div class="detail-item">
                <span class="label">举办时间:</span>
                <span class="value">{{ lecture.lectureTime }}</span>
              </div>
              <div class="detail-item">
                <span class="label">招聘对象:</span>
                <span class="value">{{ lecture.target }}</span>
              </div>
              <div class="detail-item">
                <span class="label">报名截止:</span>
                <span class="value">{{ lecture.deadline }}</span>
              </div>
            </div>
          </div>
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
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'

const router = useRouter()

// 响应式数据
const searchKeyword = ref('')
const currentPage = ref(1)
const pageSize = ref(10)
const totalCount = ref(0)

// 筛选条件
const selectedCity = ref('')
const selectedTarget = ref('')
const startTime = ref('')
const endTime = ref('')

// 筛选选项数据
const cities = ref(['广州', '深圳', '珠海', '汕头', '佛山', '韶关', '湛江', '肇庆', '江门', '茂名', '惠州', '梅州', '汕尾', '河源', '阳江', '清远', '东莞', '中山', '潮州', '揭阳', '云浮'])
const targets = ref(['高中生', '大学生', '研究生', '社会人士'])

// 宣讲数据
const lectureList = ref([
  {
    id: 1,
    schoolName: '华南师范大学附属中学',
    schoolLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    lectureTheme: '探索STEM职业生涯，开启科学探索之旅',
    format: '线上宣讲',
    lectureTime: '2024年3月15日 14:00',
    target: '高中生',
    deadline: '2024年3月14日 18:00',
    status: '报名中',
    city: '广州'
  },
  {
    id: 2,
    schoolName: '石门中学',
    schoolLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    lectureTheme: '艺术与人文学科展示，培养创造性思维',
    format: '线下宣讲',
    lectureTime: '2024年3月16日 15:30',
    target: '高中生',
    deadline: '2024年3月15日 20:00',
    status: '报名中',
    city: '佛山'
  },
  {
    id: 3,
    schoolName: '佛山市南海中学',
    schoolLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    lectureTheme: '商业与创业洞察，培养未来商业领袖',
    format: '线上宣讲',
    lectureTime: '2024年3月17日 16:00',
    target: '大学生',
    deadline: '2024年3月10日 12:00',
    status: '已结束',
    city: '佛山'
  },
  {
    id: 4,
    schoolName: '顺德一中',
    schoolLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    lectureTheme: '医学与健康科学概览，探索生命奥秘',
    format: '线上宣讲',
    lectureTime: '2024年3月18日 14:30',
    target: '高中生',
    deadline: '2024年3月17日 22:00',
    status: '报名中',
    city: '佛山'
  },
  {
    id: 5,
    schoolName: '深圳中学',
    schoolLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    lectureTheme: '工程与技术未来，创新科技发展',
    format: '线下宣讲',
    lectureTime: '2024年3月19日 15:00',
    target: '高中生',
    deadline: '2024年3月18 18:00',
    status: '报名中',
    city: '深圳'
  },
  {
    id: 6,
    schoolName: '广东省实验中学',
    schoolLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    lectureTheme: '国际教育理念与升学路径规划',
    format: '线上宣讲',
    lectureTime: '2024年3月20日 19:00',
    target: '高中生',
    deadline: '2024年3月19日 23:00',
    status: '报名中',
    city: '广州'
  },
  {
    id: 7,
    schoolName: '广州市执信中学',
    schoolLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    lectureTheme: '人文社科素养培养与综合能力提升',
    format: '线下宣讲',
    lectureTime: '2024年3月21日 14:00',
    target: '大学生',
    deadline: '2024年3月20日 15:00',
    status: '报名中',
    city: '广州'
  }
])

// 计算属性 - 筛选后的列表
const filteredLectureList = computed(() => {
  let result = lectureList.value

  // 关键词搜索
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    result = result.filter(item =>
      item.schoolName.toLowerCase().includes(keyword) ||
      item.lectureTheme.toLowerCase().includes(keyword)
    )
  }

  // 地区筛选
  if (selectedCity.value) {
    result = result.filter(item => item.city === selectedCity.value)
  }

  // 时间范围筛选
  if (startTime.value || endTime.value) {
    result = result.filter(item => {
      const lectureDateTime = new Date(item.lectureTime.replace(/年|月|日/g, (match) => {
        return match === '年' ? '-' : match === '月' ? '-' : ' '
      }).trim())

      if (startTime.value && endTime.value) {
        const start = new Date(startTime.value)
        const end = new Date(endTime.value)
        return lectureDateTime >= start && lectureDateTime <= end
      } else if (startTime.value) {
        const start = new Date(startTime.value)
        return lectureDateTime >= start
      } else if (endTime.value) {
        const end = new Date(endTime.value)
        return lectureDateTime <= end
      }
      return true
    })
  }

  // 招聘对象筛选
  if (selectedTarget.value) {
    result = result.filter(item => item.target === selectedTarget.value)
  }

  return result
})

// 筛选方法
const selectCity = (city) => {
  selectedCity.value = city
  currentPage.value = 1
}

const selectTarget = (target) => {
  selectedTarget.value = target
  currentPage.value = 1
}

// 状态样式方法
const getStatusClass = (status) => {
  switch (status) {
    case '报名中':
      return 'status-active'
    case '已结束':
      return 'status-ended'
    default:
      return 'status-default'
  }
}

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
  // 搜索逻辑已在计算属性中处理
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
.lecture-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 100vh;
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

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
}

/* 顶部筛选栏 */
.filter-header {
  background: white;
  border-radius: 8px;
  padding: 24px;
  margin-bottom: 24px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.search-section {
  margin-bottom: 20px;
}

.search-input {
  max-width: 400px;
}

/* 筛选区域 */
.filter-section {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.filter-row {
  display: flex;
  gap: 40px;
  flex-wrap: wrap;
}

.filter-item {
  min-width: 200px;
  flex: 1;
}

.filter-label {
  font-weight: 600;
  color: #FF7800;
  font-size: 14px;
  margin-bottom: 12px;
  display: block;
}

.filter-options {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

/* 日期选择器样式 */
.date-range-picker {
  display: flex;
  align-items: center;
  gap: 12px;
}

.date-picker {
  flex: 1;
}

.date-separator {
  color: #666666;
  font-weight: 500;
  white-space: nowrap;
}

.filter-option {
  color: #666666;
  text-decoration: none;
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s;
  border: 1px solid #E5E5E5;
  background-color: #FFFFFF;
}

.filter-option:hover {
  color: #FF7800;
  background-color: #FFF4E6;
  border-color: #FF7800;
  transform: translateY(-1px);
}

.filter-option.active {
  color: #FFFFFF;
  background-color: #FF7800;
  border-color: #FF7800;
  font-weight: 500;
}

/* 宣讲会列表区域 */
.lecture-content {
  width: 100%;
}

.lecture-list {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
  margin-bottom: 24px;
}

/* 宣讲会卡片 */
.lecture-card {
  background: white;
  border-radius: 6px;
  padding: 16px;
  box-shadow: 0 1px 4px rgba(0,0,0,0.08);
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid #E5E5E5;
  display: flex;
  flex-direction: column;
  height: 100%;
}

.lecture-card:hover {
  box-shadow: 0 4px 16px rgba(255, 120, 0, 0.2);
  transform: translateY(-2px);
}

/* 宣讲会卡片头部 */
.lecture-header {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  margin-bottom: 12px;
}

.school-logo {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
  border: 1px solid #F0F0F0;
  flex-shrink: 0;
}

.school-info {
  flex: 1;
  min-width: 0;
}

.school-name {
  font-size: 14px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 4px 0;
  line-height: 1.3;
}

.school-name:hover {
  color: #FF7800;
}

.lecture-title {
  font-size: 13px;
  color: #666666;
  margin: 0;
  line-height: 1.4;
  font-weight: 400;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.lecture-status {
  flex-shrink: 0;
}

.status-tag {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 10px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.3px;
  white-space: nowrap;
}

.status-active {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: #FFFFFF;
  border: none;
  box-shadow: 0 2px 4px rgba(255, 120, 0, 0.3);
}

.status-ended {
  background-color: #F5F5F5;
  color: #999999;
  border: 1px solid #D9D9D9;
}

.status-default {
  background-color: #FFF1F0;
  color: #FF4D4F;
  border: 1px solid #FFCCC7;
}

/* 宣讲会详细信息 */
.lecture-details {
  display: flex;
  flex-direction: column;
  gap: 6px;
  padding-top: 12px;
  border-top: 1px solid #F0F0F0;
  margin-top: auto;
}

.detail-item {
  display: flex;
  align-items: center;
  font-size: 12px;
}

.detail-item .label {
  color: #FF7800;
  margin-right: 6px;
  flex-shrink: 0;
  font-weight: 500;
}

.detail-item .value {
  color: #333333;
  font-weight: 400;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

/* 分页区域 */
.pagination-section {
  display: flex;
  justify-content: center;
  padding: 24px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

/* 响应式设计 */
@media (max-width: 1200px) {
  .lecture-list {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 1024px) {
  .filter-row {
    flex-direction: column;
    gap: 20px;
  }

  .filter-item {
    min-width: auto;
  }

  .lecture-list {
    grid-template-columns: repeat(2, 1fr);
    gap: 14px;
  }
}

@media (max-width: 768px) {
  .container {
    padding: 0 12px;
  }

  .filter-header {
    padding: 20px;
    margin-bottom: 20px;
  }

  .filter-row {
    gap: 20px;
    flex-direction: column;
  }

  .lecture-header {
    flex-direction: column;
    align-items: center;
    text-align: center;
    gap: 12px;
  }

  .filter-options {
    gap: 6px;
  }

  .filter-option {
    padding: 4px 8px;
    font-size: 13px;
  }

  .search-input {
    max-width: 100%;
  }

  .lecture-list {
    grid-template-columns: 1fr;
    gap: 12px;
  }

  .date-range-picker {
    flex-direction: column;
    align-items: stretch;
    gap: 8px;
  }

  .date-separator {
    display: none;
  }
}

@media (max-width: 480px) {
  .page-title {
    font-size: 24px;
  }

  .filter-header {
    padding: 16px;
  }

  .lecture-card {
    padding: 12px;
  }

  .school-logo {
    width: 35px;
    height: 35px;
  }

  .school-name {
    font-size: 13px;
  }

  .lecture-title {
    font-size: 12px;
  }

  .lecture-details {
    gap: 4px;
  }

  .detail-item {
    font-size: 11px;
  }

  .status-tag {
    font-size: 9px;
    padding: 3px 6px;
  }

  .filter-row {
    gap: 16px;
  }

  .filter-item {
    margin-bottom: 8px;
  }
}

/* Element Plus 组件样式优化 */
:deep(.el-input__wrapper) {
  border-radius: 8px;
  border: 1px solid #E5E5E5;
  transition: all 0.3s ease;
}

:deep(.el-input__wrapper:hover) {
  border-color: #FF7800;
}

:deep(.el-input__wrapper.is-focus) {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

:deep(.el-pagination) {
  --el-pagination-button-border-radius: 6px;
  --el-pagination-hover-color: #FF7800;
}

:deep(.el-pagination .el-pager li) {
  border-radius: 6px;
  transition: all 0.3s ease;
}

:deep(.el-pagination .el-pager li:hover) {
  color: #FF7800;
  background-color: #FFF4E6;
}

:deep(.el-pagination .el-pager li.is-active) {
  background-color: #FF7800;
  color: #FFFFFF;
}

:deep(.el-pagination .btn-prev),
:deep(.el-pagination .btn-next) {
  border-radius: 6px;
  transition: all 0.3s ease;
}

:deep(.el-pagination .btn-prev:hover),
:deep(.el-pagination .btn-next:hover) {
  color: #FF7800;
}

:deep(.el-pager li.is-active) {
  background: linear-gradient(135deg, #FF7800, #FF9D4D) !important;
}
</style>