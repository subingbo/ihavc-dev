<template>
  <div class="school-page">
    <!-- 主要内容 -->
    <div class="container">
      <!-- 高校库 -->
      <div class="card school-library">
        <!-- 筛选条件 -->
        <div class="filter-section">
          <!-- 搜索框 -->
          <div class="filter-item">
            <span class="filter-label">院校搜索:</span>
            <div class="search-container">
              <el-input
                v-model="universitySearch"
                placeholder="请输入院校名称搜索..."
                class="search-input"
                clearable
                @input="handleSearch"
              >
                <template #prefix>
                  <el-icon><Search /></el-icon>
                </template>
              </el-input>
              <el-button type="primary" class="search-button" @click="handleSearch">
                <el-icon><Search /></el-icon>
                搜索
              </el-button>
            </div>
          </div>
          <div class="filter-item">
            <span class="filter-label">院校所属:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedProvince === '全部' }"
                  href="#"
                  @click.prevent="filterByProvince('全部')"
              >
                全部
              </a>
              <a
                  v-for="province in provinces"
                  :key="province"
                  class="filter-option"
                  :class="{ active: selectedProvince === province }"
                  href="#"
                  @click.prevent="filterByProvince(province)"
              >
                {{ province }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">院校类型:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedType === '全部' }"
                  href="#"
                  @click.prevent="filterByType('全部')"
              >
                全部
              </a>
              <a
                  v-for="type in universityTypes"
                  :key="type"
                  class="filter-option"
                  :class="{ active: selectedType === type }"
                  href="#"
                  @click.prevent="filterByType(type)"
              >
                {{ type }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">办学类型:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedSchoolType === '全部' }"
                  href="#"
                  @click.prevent="filterBySchoolType('全部')"
              >
                全部
              </a>
              <a
                  v-for="schoolType in schoolTypes"
                  :key="schoolType"
                  class="filter-option"
                  :class="{ active: selectedSchoolType === schoolType }"
                  href="#"
                  @click.prevent="filterBySchoolType(schoolType)"
              >
                {{ schoolType }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">办学层次:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedLevel === '全部' }"
                  href="#"
                  @click.prevent="filterByLevel('全部')"
              >
                全部
              </a>
              <a
                  v-for="level in schoolLevels"
                  :key="level"
                  class="filter-option"
                  :class="{ active: selectedLevel === level }"
                  href="#"
                  @click.prevent="filterByLevel(level)"
              >
                {{ level }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">院校特色:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedFeature === '全部' }"
                  href="#"
                  @click.prevent="filterByFeature('全部')"
              >
                全部
              </a>
              <a
                  v-for="feature in universityFeatures"
                  :key="feature"
                  class="filter-option"
                  :class="{ active: selectedFeature === feature }"
                  href="#"
                  @click.prevent="filterByFeature(feature)"
              >
                {{ feature }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">所属部委:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedDepartment === '全部' }"
                  href="#"
                  @click.prevent="filterByDepartment('全部')"
              >
                全部
              </a>
              <a
                  v-for="department in departments"
                  :key="department"
                  class="filter-option"
                  :class="{ active: selectedDepartment === department }"
                  href="#"
                  @click.prevent="filterByDepartment(department)"
              >
                {{ department }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">其他标签:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedTag === '全部' }"
                  href="#"
                  @click.prevent="filterByTag('全部')"
              >
                全部
              </a>
              <a
                  v-for="tag in otherTags"
                  :key="tag"
                  class="filter-option"
                  :class="{ active: selectedTag === tag }"
                  href="#"
                  @click.prevent="filterByTag(tag)"
              >
                {{ tag }}
              </a>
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

      <!-- 学校卡片网格 -->
      <div class="schools-grid">
        <div
            v-for="university in filteredUniversities"
            :key="university.id"
            class="school-card"
        >
          <img
              class="school-logo"
              :src="university.logo"
              :alt="'Logo for ' + university.name"
          />
          <div class="school-info">
            <h2 class="school-name">{{ university.name }}</h2>
            <div class="school-basic">
              <span class="type">{{ university.type }}</span>
            </div>
            <div class="school-tags">
              <span
                  v-for="tag in university.tags"
                  :key="tag"
                  class="tag"
                  :class="getTagClass(tag)"
              >
                {{ tag }}
              </span>
            </div>
            <nav class="nav">
              <router-link :to="`/university_info?id=${university.id}`" class="view-link" @click="viewUniversity(university)">查看院校 ></router-link>
            </nav>
          </div>
        </div>
      </div>

      <!-- 分页 -->
      <nav class="pagination-nav" aria-label="Page navigation">
        <ul class="pagination-list">
          <!-- 首页 -->
          <li class="pagination-item">
            <button
                class="pagination-button"
                :class="{ disabled: currentPage === 1 }"
                @click="goToPage(1)"
                :disabled="currentPage === 1"
            >
              首页
            </button>
          </li>

          <!-- 上一页 -->
          <li class="pagination-item">
            <button
                class="pagination-button pagination-button-with-icon"
                :class="{ disabled: currentPage === 1 }"
                @click="goToPage(currentPage - 1)"
                :disabled="currentPage === 1"
            >
              上一页
            </button>
          </li>

          <!-- 页码 -->
          <li
              v-for="page in visiblePages"
              :key="page"
              class="pagination-item"
          >
            <button
                v-if="page === '...'"
                class="pagination-ellipsis"
                disabled
            >
              ...
            </button>
            <button
                v-else
                class="pagination-button pagination-page"
                :class="{ active: page === currentPage }"
                @click="goToPage(page)"
            >
              {{ page }}
            </button>
          </li>

          <!-- 下一页 -->
          <li class="pagination-item">
            <button
                class="pagination-button pagination-button-with-icon"
                :class="{ disabled: currentPage === totalPages }"
                @click="goToPage(currentPage + 1)"
                :disabled="currentPage === totalPages"
            >
              下一页
            </button>
          </li>

          <!-- 尾页 -->
          <li class="pagination-item">
            <button
                class="pagination-button"
                :class="{ disabled: currentPage === totalPages }"
                @click="goToPage(totalPages)"
                :disabled="currentPage === totalPages"
            >
              尾页
            </button>
          </li>
        </ul>
      </nav>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { Close, Search } from '@element-plus/icons-vue'
import { getAllUniversityInfo } from '@/api/public/university'

// 定义props
const props = defineProps({
  totalPages: {
    type: Number,
    default: 50
  },
  currentPage: {
    type: Number,
    default: 1
  },
  maxVisiblePages: {
    type: Number,
    default: 7
  }
})

// 定义emits
const emit = defineEmits(['page-change'])

// 响应式数据
const universitySearch = ref('')

// 筛选状态
const selectedProvince = ref('全部')
const selectedType = ref('全部')
const selectedSchoolType = ref('全部')
const selectedLevel = ref('全部')
const selectedFeature = ref('全部')
const selectedDepartment = ref('全部')
const selectedTag = ref('全部')

// 筛选数据
const provinces = ref([
  '北京', '天津', '河北', '山西', '内蒙古', '辽宁', '吉林', '黑龙江',
  '上海', '江苏', '浙江', '安徽', '福建', '江西', '山东', '河南',
  '湖北', '湖南', '广东', '广西', '海南', '重庆', '四川', '贵州',
  '云南', '西藏', '陕西', '甘肃', '青海', '宁夏', '新疆', '香港',
  '澳门', '台湾'
])

const universityTypes = ref([
  '综合', '理工', '农林', '医药', '师范', '语言', '财经', '政法',
  '体育', '艺术', '民族', '军事'
])

const schoolTypes = ref([
  '公办', '民办'
])

const schoolLevels = ref([
  '本科', '专科(高职)', '公办', '民办', '中外合作办学', '内地与港澳台地区合作办学'
])

const universityFeatures = ref([
  '985', '211', '双一流', '101计划', 'C9', 'E9', '国防七子',
  '五院四系', '两电一邮', '八大美院', '华东五虎'
])

const departments = ref([
  '教育部', '中央部委', '原中央部委'
])

const otherTags = ref([
  '保研资格', '国际本科', '军校', '警校'
])

// 大学数据
const fallbackUniversities = [
  {
    id: 1,
    name: '复旦大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/132.jpg',
    type: '综合类',
    province: '上海',
    schoolType: '公办',
    level: '本科',
    department: '教育部',
    tags: ['985', '211', '双一流', 'C9', '华东五虎', '保研资格']
  },
  {
    id: 2,
    name: '西安电子科技大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/57.jpg',
    type: '理工类',
    province: '陕西',
    schoolType: '公办',
    level: '本科',
    department: '教育部',
    tags: ['211', '双一流', '两电一邮', '保研资格']
  },
  {
    id: 3,
    name: '广东工业大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/286.jpg',
    type: '理工类',
    province: '广东',
    schoolType: '公办',
    level: '本科',
    department: '教育部',
    tags: ['省重点', '保研资格']
  },
  {
    id: 4,
    name: '广州城市理工学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/2059.jpg',
    type: '理工类',
    province: '广东',
    schoolType: '民办',
    level: '本科',
    department: '原中央部委',
    tags: ['应用型']
  },
  {
    id: 5,
    name: '广东东软学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/643.jpg',
    type: '理工类',
    province: '广东',
    schoolType: '民办',
    level: '本科',
    department: '原中央部委',
    tags: ['IT特色']
  },
  {
    id: 6,
    name: '广州工商学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/633.jpg',
    type: '财经类',
    province: '广东',
    schoolType: '民办',
    level: '本科',
    department: '原中央部委',
    tags: ['商科特色']
  },
  {
    id: 7,
    name: '广东培正学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/965.jpg',
    type: '财经类',
    province: '广东',
    schoolType: '民办',
    level: '本科',
    department: '原中央部委',
    tags: ['商科特色']
  },
  {
    id: 8,
    name: '哈尔滨工业大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/3255.jpg',
    type: '理工类',
    province: '黑龙江',
    schoolType: '公办',
    level: '本科',
    department: '教育部',
    tags: ['985', '211', '双一流', 'C9', '国防七子', '保研资格']
  },
  {
    id: 9,
    name: '珠海科技学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/1455.jpg',
    type: '综合类',
    province: '广东',
    schoolType: '民办',
    level: '本科',
    department: '原中央部委',
    tags: ['应用型']
  }
]

const universities = ref([])

const mapUniversity = (u) => {
  const tags = [
    ...(u.characteristics || []),
    ...(u.label || [])
  ].filter(Boolean)
  return {
    id: u.id,
    name: u.name,
    logo: u.logo || '/images/default-university-logo.png',
    type: u.professionalType ? (String(u.professionalType).endsWith('类') ? u.professionalType : u.professionalType + '类') : '',
    province: u.province || '',
    schoolType: u.universityType || '',
    level: u.eucationalLevel || '',
    department: u.department || '',
    tags: tags.length ? tags : []
  }
}

const loadUniversities = async () => {
  try {
    const response = await getAllUniversityInfo({ pageNum: 1, pageSize: 100 })
    const rows = response.rows || response.data || []
    if (rows.length) {
      universities.value = rows.map(mapUniversity)
      return
    }
  } catch (error) {
    console.error('加载高校列表失败:', error)
  }
  universities.value = fallbackUniversities
}

onMounted(() => {
  loadUniversities()
})

// 计算属性
const filteredUniversities = computed(() => {
  return universities.value.filter(university => {
    // 搜索筛选
    if (universitySearch.value && !university.name.toLowerCase().includes(universitySearch.value.toLowerCase())) {
      return false
    }

    // 省份筛选
    if (selectedProvince.value !== '全部' && university.province !== selectedProvince.value) {
      return false
    }

    // 类型筛选
    if (selectedType.value !== '全部' && !university.type.includes(selectedType.value)) {
      return false
    }

    // 办学类型筛选
    if (selectedSchoolType.value !== '全部' && university.schoolType !== selectedSchoolType.value) {
      return false
    }

    // 办学层次筛选
    if (selectedLevel.value !== '全部' && university.level !== selectedLevel.value) {
      return false
    }

    // 特色筛选
    if (selectedFeature.value !== '全部' && !university.tags.includes(selectedFeature.value)) {
      return false
    }

    // 部委筛选
    if (selectedDepartment.value !== '全部' && university.department !== selectedDepartment.value) {
      return false
    }

    // 标签筛选
    if (selectedTag.value !== '全部' && !university.tags.includes(selectedTag.value)) {
      return false
    }

    return true
  })
})

const visiblePages = computed(() => {
  const pages = []
  const total = props.totalPages
  const current = props.currentPage
  const maxVisible = props.maxVisiblePages
  if (total <= maxVisible) {
    for (let i = 1; i <= total; i++) {
      pages.push(i)
    }
  } else {
    const half = Math.floor(maxVisible / 2)
    let start = current - half
    let end = current + half

    if (start < 1) {
      start = 1
      end = maxVisible
    }

    if (end > total) {
      end = total
      start = total - maxVisible + 1
    }

    if (start > 1) {
      pages.push(1)
      if (start > 2) {
        pages.push('...')
      }
    }

    for (let i = start; i <= end; i++) {
      pages.push(i)
    }

    if (end < total) {
      if (end < total - 1) {
        pages.push('...')
      }
      pages.push(total)
    }
  }
  return pages
})

// 已激活的筛选条件
const activeFilters = computed(() => {
  const filters = []

  if (selectedProvince.value !== '全部') {
    filters.push({
      type: 'province',
      value: selectedProvince.value,
      text: `地区: ${selectedProvince.value}`
    })
  }

  if (selectedType.value !== '全部') {
    filters.push({
      type: 'type',
      value: selectedType.value,
      text: `类型: ${selectedType.value}`
    })
  }

  if (selectedSchoolType.value !== '全部') {
    filters.push({
      type: 'schoolType',
      value: selectedSchoolType.value,
      text: `办学: ${selectedSchoolType.value}`
    })
  }

  if (selectedLevel.value !== '全部') {
    filters.push({
      type: 'level',
      value: selectedLevel.value,
      text: `层次: ${selectedLevel.value}`
    })
  }

  if (selectedFeature.value !== '全部') {
    filters.push({
      type: 'feature',
      value: selectedFeature.value,
      text: `特色: ${selectedFeature.value}`
    })
  }

  if (selectedDepartment.value !== '全部') {
    filters.push({
      type: 'department',
      value: selectedDepartment.value,
      text: `部委: ${selectedDepartment.value}`
    })
  }

  if (selectedTag.value !== '全部') {
    filters.push({
      type: 'tag',
      value: selectedTag.value,
      text: `标签: ${selectedTag.value}`
    })
  }

  return filters
})

// 是否有激活的筛选条件
const hasActiveFilters = computed(() => {
  return activeFilters.value.length > 0
})

// 方法
const goToPage = (page) => {
  if (page < 1 || page > props.totalPages || page === props.currentPage || page === '...') {
    return
  }
  emit('page-change', page)
}

const filterByProvince = (province) => {
  selectedProvince.value = province
}

const filterByType = (type) => {
  selectedType.value = type
}

const filterBySchoolType = (schoolType) => {
  selectedSchoolType.value = schoolType
}

const filterByLevel = (level) => {
  selectedLevel.value = level
}

const filterByFeature = (feature) => {
  selectedFeature.value = feature
}

const filterByDepartment = (department) => {
  selectedDepartment.value = department
}

const filterByTag = (tag) => {
  selectedTag.value = tag
}

const removeFilter = (type, value) => {
  switch(type) {
    case 'province':
      selectedProvince.value = '全部'
      break
    case 'type':
      selectedType.value = '全部'
      break
    case 'schoolType':
      selectedSchoolType.value = '全部'
      break
    case 'level':
      selectedLevel.value = '全部'
      break
    case 'feature':
      selectedFeature.value = '全部'
      break
    case 'department':
      selectedDepartment.value = '全部'
      break
    case 'tag':
      selectedTag.value = '全部'
      break
  }
}

const clearAllFilters = () => {
  selectedProvince.value = '全部'
  selectedType.value = '全部'
  selectedSchoolType.value = '全部'
  selectedLevel.value = '全部'
  selectedFeature.value = '全部'
  selectedDepartment.value = '全部'
  selectedTag.value = '全部'
}

const getTagClass = (tag) => {
  if (['985', '211', '双一流', 'C9'].includes(tag)) {
    return 'highlight-tag'
  }
  return ''
}

const viewUniversity = (university) => {
  console.log('查看院校:', university.name)
}

const handleSearch = () => {
  // 搜索逻辑已在计算属性中处理
  currentPage.value = 1 // 重置到第一页
}

onMounted(() => {
  console.log('UniversitySearch 组件已挂载')
})
</script>

<style scoped>
/* 页面基础样式 */
.school-page {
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

.container {
  width: 100%;
  max-width: 1800px;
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
  align-items: center;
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

.search-container {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
  max-width: 500px;
}

.search-input {
  flex: 1;
}

.search-button {
  white-space: nowrap;
  flex-shrink: 0;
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

/* 学校网格布局 */
.schools-grid {
  display: grid;
  grid-template-columns: repeat(1, 1fr);
  gap: 24px;
  margin-bottom: 32px;
}

@media (min-width: 768px) {
  .schools-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (min-width: 1024px) {
  .schools-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

/* 学校卡片样式 */
.school-card {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  padding: 20px;
  background-color: #ffffff;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.school-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 15px rgba(0, 0, 0, 0.15);
}

/* 学校logo样式 */
.school-logo {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #e5e7eb;
  flex-shrink: 0;
}

/* 学校信息样式 */
.school-info {
  flex-grow: 1;
  min-width: 0;
}

.school-name {
  font-size: 18px;
  font-weight: 700;
  color: #1f2937;
  margin: 0 0 8px 0;
  line-height: 1.4;
}

.school-basic {
  font-size: 14px;
  color: #6b7280;
  margin-bottom: 12px;
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 8px;
}

/* 学校标签样式 */
.school-tags {
  margin: 12px 0;
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.tag {
  display: inline-block;
  padding: 4px 8px;
  background-color: #e5e7eb;
  color: #6b7280;
  font-size: 12px;
  border-radius: 4px;
  font-weight: 500;
}

.highlight-tag {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

/* 查看链接样式 */
.view-link {
  display: flex;
  align-items: center;
  font-size: 14px;
  color: #6b7280;
  text-decoration: none;
  transition: color 0.2s ease;
  margin-top: 8px;
}

.view-link:hover {
  color: #FF7800;
}

/* 分页导航 */
.pagination-nav {
  display: flex;
  justify-content: center;
  margin-top: 32px;
}

.pagination-list {
  display: inline-flex;
  align-items: center;
  list-style: none;
  margin: 0;
  padding: 0;
  gap: 8px;
}

/* 分页项 */
.pagination-item {
  margin: 0;
}

/* 分页按钮基础样式 */
.pagination-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 8px 12px;
  color: #3f3f46;
  background-color: #ffffff;
  border: none;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 400;
  text-decoration: none;
  cursor: pointer;
  transition: all 0.2s ease;
  min-height: 36px;
  min-width: 36px;
}

.pagination-button:hover:not(.disabled) {
  background-color: #e5e7eb;
}

.pagination-button.active {
  color: #ffffff;
  background-color: #ff6d00;
}

.pagination-button.disabled {
  color: #9ca3af;
  background-color: #f3f4f6;
  cursor: not-allowed;
  opacity: 0.6;
}

.pagination-ellipsis {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 8px 12px;
  color: #3f3f46;
  background: none;
  border: none;
  font-size: 14px;
  cursor: default;
  min-height: 36px;
  min-width: 36px;
}

/* Element Plus 组件样式优化 */
:deep(.el-input__wrapper) {
  border-radius: 6px;
  border: 1px solid #d9d9d9;
  transition: all 0.2s ease;
  background: #fafafa;
}

:deep(.el-input__wrapper:hover) {
  border-color: #FF7800;
  background: white;
}

:deep(.el-input__wrapper.is-focus) {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.2);
  background: white;
}

/* 搜索按钮橙色主题样式 */
:deep(.search-button) {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border: none;
  color: white;
  font-weight: 600;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
}

:deep(.search-button:hover) {
  background: linear-gradient(135deg, #E65C00, #FF7800);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.4);
}

:deep(.search-button:active) {
  transform: translateY(0);
  background: linear-gradient(135deg, #D95200, #E65C00);
}

:deep(.search-button:focus) {
  outline: none;
  box-shadow: 0 0 0 3px rgba(255, 120, 0, 0.3), 0 2px 8px rgba(255, 120, 0, 0.3);
}

/* 搜索框图标样式优化 */
:deep(.search-input .el-input__prefix) {
  color: #999;
}

:deep(.search-input.is-focus .el-input__prefix) {
  color: #FF7800;
}

:deep(.el-input__inner) {
  /* font-size: 25px; */
  color: #333;
}

:deep(.el-input__inner::placeholder) {
  color: #bfbfbf;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .container {
    padding: 0 8px;
  }

  .filter-item {
    flex-direction: column;
    gap: 8px;
  }

  .filter-label {
    width: 100%;
  }

  .schools-grid {
    grid-template-columns: 1fr;
  }

  .school-card {
    flex-direction: column;
    text-align: center;
    gap: 12px;
  }

  .school-basic {
    justify-content: center;
  }
}

@media (max-width: 480px) {
  .page-title {
    font-size: 24px;
  }

  .filter-item {
    flex-direction: column;
    gap: 8px;
  }

  .filter-label {
    width: 100%;
  }

  .pagination-list {
    flex-wrap: wrap;
    justify-content: center;
  }
}
</style>