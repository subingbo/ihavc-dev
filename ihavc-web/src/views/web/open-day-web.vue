<template>
  <div class="open-day-page">
    <!-- 页面标题 -->
    <!-- <div class="page-header">
      <div class="container">
        <h1 class="page-title">高校开放日</h1>
      </div>
    </div> -->

    <!-- 主要内容 -->
    <div class="container">
      <!-- 筛选板块 -->
      <div class="card school-library">
        <!-- 筛选条件 -->
        <div class="filter-section">
          <div class="filter-item">
            <span class="filter-label">院校所属:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedLocation === 'all' }"
                  href="#"
                  @click.prevent="selectedLocation = 'all'"
              >
                全部
              </a>
              <a
                  v-for="location in locations"
                  :key="location.id"
                  class="filter-option"
                  :class="{ active: selectedLocation === location.id }"
                  href="#"
                  @click.prevent="selectedLocation = location.id"
              >
                {{ location.name }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">办学性质:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedNature === 'all' }"
                  href="#"
                  @click.prevent="selectedNature = 'all'"
              >
                全部
              </a>
              <a
                  v-for="nature in schoolNatures"
                  :key="nature.id"
                  class="filter-option"
                  :class="{ active: selectedNature === nature.id }"
                  href="#"
                  @click.prevent="selectedNature = nature.id"
              >
                {{ nature.name }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">学校类别:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedCategory === 'all' }"
                  href="#"
                  @click.prevent="selectedCategory = 'all'"
              >
                全部
              </a>
              <a
                  v-for="category in schoolCategories"
                  :key="category.id"
                  class="filter-option"
                  :class="{ active: selectedCategory === category.id }"
                  href="#"
                  @click.prevent="selectedCategory = category.id"
              >
                {{ category.name }}
              </a>
            </div>
          </div>

          <!-- 举办时间 -->
          <div class="filter-item">
            <span class="filter-label">举办时间:</span>
            <div class="filter-options">
              <div class="date-range-picker">
                <el-date-picker
                  v-model="startTime"
                  type="datetime"
                  placeholder="开始时间"
                  format="YYYY-MM-DD HH:mm"
                  value-format="YYYY-MM-DD HH:mm:ss"
                  class="date-picker"
                  size="default"
                />
                <span class="date-separator">至</span>
                <el-date-picker
                  v-model="endTime"
                  type="datetime"
                  placeholder="结束时间"
                  format="YYYY-MM-DD HH:mm"
                  value-format="YYYY-MM-DD HH:mm:ss"
                  class="date-picker"
                  size="default"
                />
              </div>
            </div>
          </div>

          <!-- 已选筛选条件 -->
          <div v-if="hasActiveFilters" class="active-filters">
            <span class="filter-label">已选条件:</span>
            <div class="active-filter-tags">
              <span
                  v-for="filter in activeFilters"
                  :key="filter.type + filter.value"
                  class="active-filter-tag"
              >
                {{ filter.text }}
                <el-icon @click="removeFilter(filter.type, filter.value)"><Close /></el-icon>
              </span>
              <a href="#" @click.prevent="clearAllFilters" class="clear-all">清空所有</a>
            </div>
          </div>
        </div>
      </div>

      <!-- 开放日列表 -->
      <div class="open-day-content">
        <div class="open-day-list">
          <div
            v-for="openDay in filteredOpenDayList"
            :key="openDay.id"
            class="open-day-card"
            @click="goToOpenDayDetail(openDay)"
          >
            <div class="open-day-header">
              <img class="university-logo" :src="openDay.universityLogo" :alt="openDay.universityName" />
              <div class="university-info">
                <h3 class="university-name">{{ openDay.universityName }}</h3>
                <h4 class="open-day-title">{{ openDay.title }}</h4>
              </div>
              <div class="open-day-status">
                <span class="status-tag" :class="getStatusClass(openDay.status)">
                  {{ openDay.status }}
                </span>
              </div>
            </div>

            <div class="open-day-details">
              <div class="detail-item">
                <span class="label">举办时间:</span>
                <span class="value">{{ openDay.date }} {{ openDay.time }}</span>
              </div>
              <div class="detail-item">
                <span class="label">举办地点:</span>
                <span class="value">{{ openDay.location }}</span>
              </div>
              <div class="detail-item">
                <span class="label">面向对象:</span>
                <span class="value">{{ openDay.targetAudience }}</span>
              </div>
              <div class="detail-item">
                <span class="label">报名截止:</span>
                <span class="value">{{ openDay.deadline }}</span>
              </div>
              <div class="detail-item">
                <span class="label">活动容量:</span>
                <span class="value">{{ openDay.registeredCount }}/{{ openDay.capacity }}</span>
              </div>
            </div>

            <div class="open-day-highlights">
              <div class="highlights-title">活动亮点</div>
              <div class="highlights-list">
                <span
                  v-for="highlight in openDay.highlights"
                  :key="highlight"
                  class="highlight-tag"
                >
                  {{ highlight }}
                </span>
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
import { ElMessage } from 'element-plus'
import { Close } from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

// 从JSON获取高校数据
const universities = computed(() => lectureDataJson.universities || [])

const router = useRouter()

// 响应式数据
const searchKeyword = ref('')
const currentPage = ref(1)
const pageSize = ref(12)
const totalCount = ref(0)

// 筛选选项数据
const locations = ref([
  { id: 'beijing', name: '北京' },
  { id: 'shanghai', name: '上海' },
  { id: 'zhejiang', name: '浙江' },
  { id: 'jiangsu', name: '江苏' },
  { id: 'guangdong', name: '广东' }
])
const schoolNatures = ref([
  { id: 'public', name: '公办' },
  { id: 'private', name: '民办' },
  { id: 'cooperation', name: '中外合作' }
])
const schoolCategories = ref([
  { id: 'comprehensive', name: '综合类' },
  { id: 'science', name: '理工类' },
  { id: 'normal', name: '师范类' },
  { id: 'agriculture', name: '农林类' },
  { id: 'medicine', name: '医药类' },
  { id: 'finance', name: '财经类' },
  { id: 'politics', name: '政法类' },
  { id: 'art', name: '艺术类' },
  { id: 'sports', name: '体育类' }
])

// 选中状态
const selectedLocation = ref('all')
const selectedNature = ref('all')
const selectedCategory = ref('all')

// 时间筛选
const startTime = ref('')
const endTime = ref('')

// 开放日数据
const openDayList = ref([])

// 获取开放日数据
const getOpenDayList = () => {
  const list = []
  lectureDataJson.universities.forEach(university => {
    if (university.openDays && university.openDays.length > 0) {
      university.openDays.forEach(openDay => {
        list.push({
          ...openDay,
          universityName: university.name,
          universityLogo: university.logo,
          universityLocation: university.location,
          location: getLocationId(university.location),
          nature: getNatureId(university.nature || '公办'),
          category: getCategoryId(university.category || '综合类')
        })
      })
    }
  })
  return list
}

// 辅助方法：将地区名称转换为ID
const getLocationId = (locationName) => {
  const locationMap = {
    '北京': 'beijing',
    '上海': 'shanghai',
    '浙江': 'zhejiang',
    '江苏': 'jiangsu',
    '广东': 'guangdong'
  }
  return locationMap[locationName] || locationName
}

// 辅助方法：将办学性质转换为ID
const getNatureId = (natureName) => {
  const natureMap = {
    '公办': 'public',
    '民办': 'private',
    '中外合作': 'cooperation'
  }
  return natureMap[natureName] || natureName
}

// 辅助方法：将学校类别转换为ID
const getCategoryId = (categoryName) => {
  const categoryMap = {
    '综合类': 'comprehensive',
    '理工类': 'science',
    '师范类': 'normal',
    '农林类': 'agriculture',
    '医药类': 'medicine',
    '财经类': 'finance',
    '政法类': 'politics',
    '艺术类': 'art',
    '体育类': 'sports'
  }
  return categoryMap[categoryName] || categoryName
}

// 已激活的筛选条件
const activeFilters = computed(() => {
  const filters = []

  if (selectedLocation.value !== 'all') {
    const location = locations.value.find(loc => loc.id === selectedLocation.value)
    filters.push({
      type: 'location',
      value: selectedLocation.value,
      text: `地区: ${location ? location.name : selectedLocation.value}`
    })
  }

  if (selectedNature.value !== 'all') {
    const nature = schoolNatures.value.find(n => n.id === selectedNature.value)
    filters.push({
      type: 'nature',
      value: selectedNature.value,
      text: `性质: ${nature ? nature.name : selectedNature.value}`
    })
  }

  if (selectedCategory.value !== 'all') {
    const category = schoolCategories.value.find(c => c.id === selectedCategory.value)
    filters.push({
      type: 'category',
      value: selectedCategory.value,
      text: `类别: ${category ? category.name : selectedCategory.value}`
    })
  }

  if (startTime.value) {
    filters.push({
      type: 'startTime',
      value: startTime.value,
      text: `开始时间: ${startTime.value}`
    })
  }

  if (endTime.value) {
    filters.push({
      type: 'endTime',
      value: endTime.value,
      text: `结束时间: ${endTime.value}`
    })
  }

  return filters
})

// 是否有激活的筛选条件
const hasActiveFilters = computed(() => {
  return activeFilters.value.length > 0
})

// 计算属性 - 筛选后的列表
const filteredOpenDayList = computed(() => {
  let result = openDayList.value

  // 关键词搜索
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    result = result.filter(item =>
      item.universityName.toLowerCase().includes(keyword) ||
      item.title.toLowerCase().includes(keyword) ||
      item.description.toLowerCase().includes(keyword)
    )
  }

  // 根据地区筛选
  if (selectedLocation.value !== 'all') {
    result = result.filter(item => item.location === selectedLocation.value)
  }

  // 根据办学性质筛选
  if (selectedNature.value !== 'all') {
    result = result.filter(item => item.nature === selectedNature.value)
  }

  // 根据学校类别筛选
  if (selectedCategory.value !== 'all') {
    result = result.filter(item => item.category === selectedCategory.value)
  }

  // 时间范围筛选
  if (startTime.value || endTime.value) {
    result = result.filter(item => {
      const openDayDateTime = new Date(item.date.replace(/年|月|日/g, (match) => {
        return match === '年' ? '-' : match === '月' ? '-' : ' '
      }).trim())

      if (startTime.value && endTime.value) {
        const start = new Date(startTime.value)
        const end = new Date(endTime.value)
        return openDayDateTime >= start && openDayDateTime <= end
      } else if (startTime.value) {
        const start = new Date(startTime.value)
        return openDayDateTime >= start
      } else if (endTime.value) {
        const end = new Date(endTime.value)
        return openDayDateTime <= end
      }
      return true
    })
  }

  return result
})

const removeFilter = (type, value) => {
  switch(type) {
    case 'location':
      selectedLocation.value = 'all'
      break
    case 'nature':
      selectedNature.value = 'all'
      break
    case 'category':
      selectedCategory.value = 'all'
      break
    case 'startTime':
      startTime.value = ''
      break
    case 'endTime':
      endTime.value = ''
      break
  }
}

const clearAllFilters = () => {
  selectedLocation.value = 'all'
  selectedNature.value = 'all'
  selectedCategory.value = 'all'
  startTime.value = ''
  endTime.value = ''
}

// 状态样式方法
const getStatusClass = (status) => {
  switch (status) {
    case '报名中':
      return 'status-active'
    case '即将开始':
      return 'status-upcoming'
    case '已结束':
      return 'status-ended'
    default:
      return 'status-default'
  }
}

// 方法
const goToOpenDayDetail = (openDay) => {
  console.log('跳转到开放日详情页:', openDay.universityName)
  // 查找对应的高校ID
  const university = universities.value.find(u => u.name === openDay.universityName)
  const universityId = university ? university.id : openDay.id

  router.push({
    name: 'OpenDayDetail',
    params: {
      id: universityId
    },
    query: {
      university: openDay.universityName,
      location: openDay.universityLocation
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
}

const handleCurrentChange = (val) => {
  currentPage.value = val
}

// 生命周期
onMounted(() => {
  openDayList.value = getOpenDayList()
  totalCount.value = openDayList.value.length
})
</script>

<style scoped>
/* 页面基础样式 */
.open-day-page {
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

/* 卡片通用样式 */
.card {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  padding: 24px;
  margin-bottom: 24px;
}

/* 筛选区域样式 */
.filter-section {
  display: flex;
  flex-direction: column;
  gap: 16px;
  font-size: 14px;
}

.filter-item {
  display: flex;
  align-items: flex-start;
}

.filter-label {
  width: 80px;
  color: #666666;
  flex-shrink: 0;
  font-weight: 600;
}

.filter-options {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  align-items: center;
  flex: 1;
}

.filter-option {
  color: #333333;
  text-decoration: none;
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 0.3s;
  cursor: pointer;
}

.filter-option:hover,
.filter-option.active {
  color: #FF7800;
  background-color: rgba(255, 120, 0, 0.1);
}

/* 日期选择器样式 */
.date-range-picker {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
}

.date-picker {
  flex: 1;
}

.date-separator {
  color: #666666;
  font-weight: 500;
  white-space: nowrap;
}

/* 已激活筛选条件样式 */
.active-filters {
  display: flex;
  align-items: flex-start;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #e5e7eb;
}

.active-filter-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  align-items: center;
}

.active-filter-tag {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 4px 8px;
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.active-filter-tag .el-icon {
  cursor: pointer;
  font-size: 12px;
}

.clear-all {
  color: #666;
  font-size: 12px;
  text-decoration: none;
}

.clear-all:hover {
  color: #FF7800;
}


/* 开放日列表区域 */
.open-day-content {
  width: 100%;
}

.open-day-list {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  margin-bottom: 24px;
}

/* 开放日卡片 */
.open-day-card {
  background: white;
  border-radius: 12px;
  padding: 20px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.08);
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid #E5E5E5;
  display: flex;
  flex-direction: column;
  height: 100%;
}

.open-day-card:hover {
  box-shadow: 0 8px 24px rgba(255, 120, 0, 0.2);
  transform: translateY(-4px);
  border-color: #FF7800;
}

/* 开放日卡片头部 */
.open-day-header {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  margin-bottom: 16px;
}

.university-logo {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #F0F0F0;
  flex-shrink: 0;
}

.university-info {
  flex: 1;
  min-width: 0;
}

.university-name {
  font-size: 16px;
  font-weight: 700;
  color: #333333;
  margin: 0 0 6px 0;
  line-height: 1.3;
}

.university-name:hover {
  color: #FF7800;
}

.open-day-title {
  font-size: 14px;
  color: #666666;
  margin: 0;
  line-height: 1.4;
  font-weight: 500;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.open-day-status {
  flex-shrink: 0;
}

.status-tag {
  display: inline-block;
  padding: 6px 12px;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.3px;
  white-space: nowrap;
}

.status-active {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: #FFFFFF;
  border: none;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
}

.status-upcoming {
  background: linear-gradient(135deg, #4CAF50, #81C784);
  color: #FFFFFF;
  border: none;
  box-shadow: 0 2px 8px rgba(76, 175, 80, 0.3);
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

/* 开放日详细信息 */
.open-day-details {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding-top: 16px;
  border-top: 1px solid #F0F0F0;
  margin-bottom: 16px;
}

.detail-item {
  display: flex;
  align-items: center;
  font-size: 13px;
}

.detail-item .label {
  color: #FF7800;
  margin-right: 8px;
  flex-shrink: 0;
  font-weight: 500;
  min-width: 70px;
}

.detail-item .value {
  color: #333333;
  font-weight: 400;
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

/* 活动亮点 */
.open-day-highlights {
  margin-top: auto;
  padding-top: 12px;
  border-top: 1px solid #F5F5F5;
}

.highlights-title {
  font-size: 13px;
  font-weight: 600;
  color: #FF7800;
  margin-bottom: 8px;
}

.highlights-list {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.highlight-tag {
  display: inline-block;
  padding: 4px 8px;
  background-color: #FFF4E6;
  color: #FF7800;
  border-radius: 12px;
  font-size: 11px;
  font-weight: 500;
  border: 1px solid #FFE0B2;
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
  .open-day-list {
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

  .open-day-list {
    grid-template-columns: repeat(2, 1fr);
    gap: 16px;
  }
}

@media (max-width: 768px) {
  .container {
    padding: 0 12px;
  }

  .page-header {
    padding: 32px 0;
  }

  .page-title {
    font-size: 28px;
  }

  .page-subtitle {
    font-size: 14px;
  }

  .filter-header {
    padding: 20px;
    margin-bottom: 20px;
  }

  .filter-row {
    gap: 20px;
    flex-direction: column;
  }

  .open-day-header {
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

  .open-day-list {
    grid-template-columns: 1fr;
    gap: 16px;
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

  .page-subtitle {
    font-size: 13px;
  }

  .filter-header {
    padding: 16px;
  }

  .open-day-card {
    padding: 16px;
  }

  .university-logo {
    width: 40px;
    height: 40px;
  }

  .university-name {
    font-size: 15px;
  }

  .open-day-title {
    font-size: 13px;
  }

  .open-day-details {
    gap: 6px;
  }

  .detail-item {
    font-size: 12px;
  }

  .status-tag {
    font-size: 10px;
    padding: 4px 8px;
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