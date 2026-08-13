<template>
  <div class="school-page">
    <!-- 主要内容 -->
    <div class="container">
      <!-- 中学库 -->
      <div class="card school-library">
        <!-- 筛选条件 -->
        <div class="filter-section">
          <!-- 搜索框 -->
          <div class="filter-item">
            <span class="filter-label">学校搜索:</span>
            <div class="search-container">
              <el-input
                v-model="schoolSearch"
                placeholder="请输入学校名称搜索..."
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
            <span class="filter-label">所在地区:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedCity === '全部' }"
                  href="#"
                  @click.prevent="filterByCity('全部')"
              >
                全部
              </a>
              <a
                  v-for="city in guangdongCities"
                  :key="city"
                  class="filter-option"
                  :class="{ active: selectedCity === city }"
                  href="#"
                  @click.prevent="filterByCity(city)"
              >
                {{ city }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">学校类型:</span>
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
                  v-for="type in schoolTypes"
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
            <span class="filter-label">办学性质:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedNature === '全部' }"
                  href="#"
                  @click.prevent="filterByNature('全部')"
              >
                全部
              </a>
              <a
                  v-for="nature in schoolNatures"
                  :key="nature"
                  class="filter-option"
                  :class="{ active: selectedNature === nature }"
                  href="#"
                  @click.prevent="filterByNature(nature)"
              >
                {{ nature }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">学校特色:</span>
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
                  v-for="feature in schoolFeatures"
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
            <span class="filter-label">学校等级:</span>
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
            v-for="school in filteredSchools"
            :key="school.id"
            class="school-card"
        >
          <img
              class="school-logo"
              :src="school.logo"
              :alt="'Logo for ' + school.name"
          />
          <div class="school-info">
            <h2 class="school-name">{{ school.name }}</h2>
            <div class="school-basic">
              <span class="location">{{ school.location }}</span>
              <span class="separator">|</span>
              <span class="type">{{ school.type }}</span>
              <span class="separator">|</span>
              <span class="nature">{{ school.nature }}</span>
            </div>
            <div class="school-tags">
                            <span
                                v-for="tag in school.tags"
                                :key="tag"
                                class="tag"
                                :class="getTagClass(tag)"
                            >
                                {{ tag }}
                            </span>
            </div>
            <nav class="nav">
              <router-link :to="`/school_info?id=${school.id}`" class="view-link" @click="viewSchool(school)">
                查看详情 >
              </router-link>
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
import { listSchoolPublic } from '@/api/public/school'

// 定义props
const props = defineProps({
  totalPages: {
    type: Number,
    default: 10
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

// 筛选状态
const selectedCity = ref('全部')
const selectedType = ref('全部')
const selectedNature = ref('全部')
const selectedFeature = ref('全部')
const selectedLevel = ref('全部')

// 搜索功能实现
const filteredSchools = computed(() => {
  return schools.value.filter(school => {
    // 搜索筛选
    if (schoolSearch.value && !school.name.toLowerCase().includes(schoolSearch.value.toLowerCase())) {
      return false
    }

    // 城市筛选
    if (selectedCity.value !== '全部' && !school.location.includes(selectedCity.value)) {
      return false
    }

    // 类型筛选
    if (selectedType.value !== '全部' && school.type !== selectedType.value) {
      return false
    }

    // 性质筛选
    if (selectedNature.value !== '全部' && school.nature !== selectedNature.value) {
      return false
    }

    // 特色筛选
    if (selectedFeature.value !== '全部' && !school.tags.includes(selectedFeature.value)) {
      return false
    }

    // 等级筛选
    if (selectedLevel.value !== '全部' && !school.tags.includes(selectedLevel.value)) {
      return false
    }

    return true
  })
})

// 响应式数据
const schoolSearch = ref('')

// 广东省城市数据
const guangdongCities = ref([
  '广州', '深圳', '珠海', '汕头', '佛山', '韶关', '湛江', '肇庆',
  '江门', '茂名', '惠州', '梅州', '汕尾', '河源', '阳江', '清远',
  '东莞', '中山', '潮州', '揭阳', '云浮'
])

// 学校类型
const schoolTypes = ref([
  '普通高中', '完全中学', '初级中学', '九年一贯制', '十二年一贯制'
])

// 办学性质
const schoolNatures = ref([
  '公办', '民办', '中外合作'
])

// 学校特色
const schoolFeatures = ref([
  '示范性高中', '重点中学', '实验学校', '国际学校', '体育特色', '艺术特色'
])

// 学校等级
const schoolLevels = ref([
  '国家级示范性', '省一级', '市一级', '区一级'
])

// 中学数据
const fallbackSchools = [
  {
    id: 1,
    name: '华南师范大学附属中学',
    logo: '../../assets/middle_school_logo/img.png',
    location: '广州市天河区',
    type: '普通高中',
    nature: '公办',
    tags: ['国家级示范性', '省重点', '示范性高中']
  },
  {
    id: 2,
    name: '广东省实验中学',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '广州市荔湾区',
    type: '完全中学',
    nature: '公办',
    tags: ['国家级示范性', '省重点']
  },
  {
    id: 3,
    name: '深圳中学',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '深圳市罗湖区',
    type: '普通高中',
    nature: '公办',
    tags: ['国家级示范性', '省重点', '实验学校']
  },
  {
    id: 4,
    name: '广州市执信中学',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '广州市越秀区',
    type: '完全中学',
    nature: '公办',
    tags: ['国家级示范性', '省重点']
  },
  {
    id: 5,
    name: '广州市第二中学',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '广州市黄埔区',
    type: '完全中学',
    nature: '公办',
    tags: ['国家级示范性', '省重点']
  },
  {
    id: 6,
    name: '深圳外国语学校',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '深圳市福田区',
    type: '完全中学',
    nature: '公办',
    tags: ['国家级示范性', '省重点', '外语特色']
  },
  {
    id: 7,
    name: '珠海市第一中学',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '珠海市香洲区',
    type: '普通高中',
    nature: '公办',
    tags: ['国家级示范性', '省重点']
  },
  {
    id: 8,
    name: '佛山市第一中学',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '佛山市禅城区',
    type: '普通高中',
    nature: '公办',
    tags: ['国家级示范性', '省重点']
  },
  {
    id: 9,
    name: '东莞中学',
    logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
    location: '东莞市莞城区',
    type: '完全中学',
    nature: '公办',
    tags: ['国家级示范性', '省重点']
  }
]

const schools = ref([])

const mapSchool = (s) => {
  const tags = [
    s.level,
    ...(s.labels || [])
  ].filter(Boolean)
  return {
    id: s.id,
    name: s.name,
    logo: s.logo || '/images/default-university-logo.png',
    location: s.address || s.city || '',
    type: s.schoolType || '普通高中',
    nature: s.nature || '公办',
    tags: tags.length ? tags : ['公办']
  }
}

const loadSchools = async () => {
  try {
    const response = await listSchoolPublic({ pageNum: 1, pageSize: 100 })
    const rows = response.rows || response.data || []
    if (rows.length) {
      schools.value = rows.map(mapSchool)
      return
    }
  } catch (error) {
    console.error('加载中学列表失败:', error)
  }
  schools.value = fallbackSchools
}

onMounted(() => {
  loadSchools()
})

// 计算可见页码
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

  if (selectedCity.value !== '全部') {
    filters.push({
      type: 'city',
      value: selectedCity.value,
      text: `地区: ${selectedCity.value}`
    })
  }

  if (selectedType.value !== '全部') {
    filters.push({
      type: 'type',
      value: selectedType.value,
      text: `类型: ${selectedType.value}`
    })
  }

  if (selectedNature.value !== '全部') {
    filters.push({
      type: 'nature',
      value: selectedNature.value,
      text: `性质: ${selectedNature.value}`
    })
  }

  if (selectedFeature.value !== '全部') {
    filters.push({
      type: 'feature',
      value: selectedFeature.value,
      text: `特色: ${selectedFeature.value}`
    })
  }

  if (selectedLevel.value !== '全部') {
    filters.push({
      type: 'level',
      value: selectedLevel.value,
      text: `等级: ${selectedLevel.value}`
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

const filterByCity = (city) => {
  selectedCity.value = city
}

const filterByType = (type) => {
  selectedType.value = type
}

const filterByNature = (nature) => {
  selectedNature.value = nature
}

const filterByFeature = (feature) => {
  selectedFeature.value = feature
}

const filterByLevel = (level) => {
  selectedLevel.value = level
}

const removeFilter = (type, value) => {
  switch(type) {
    case 'city':
      selectedCity.value = '全部'
      break
    case 'type':
      selectedType.value = '全部'
      break
    case 'nature':
      selectedNature.value = '全部'
      break
    case 'feature':
      selectedFeature.value = '全部'
      break
    case 'level':
      selectedLevel.value = '全部'
      break
  }
}

const clearAllFilters = () => {
  selectedCity.value = '全部'
  selectedType.value = '全部'
  selectedNature.value = '全部'
  selectedFeature.value = '全部'
  selectedLevel.value = '全部'
}

const getTagClass = (tag) => {
  if (['国家级示范性', '省重点', '示范性高中'].includes(tag)) {
    return 'highlight-tag'
  }
  return ''
}

const viewSchool = (school) => {
  console.log('查看中学:', school.name)
  // 这里可以添加跳转到中学详情页的逻辑
}

const handleSearch = () => {
  // 搜索逻辑已在计算属性中处理
  currentPage.value = 1 // 重置到第一页
}

onMounted(() => {
  console.log('SchoolSearch 组件已挂载')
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

.dark-mode .card {
  background-color: #1E1E1E;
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

.dark-mode .filter-label {
  color: #A0A0A0;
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

.dark-mode .filter-option {
  color: #E0E0E0;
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

.dark-mode .school-card {
  background-color: #1f2937;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
}

.school-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 15px rgba(0, 0, 0, 0.15);
}

.dark-mode .school-card:hover {
  box-shadow: 0 8px 15px rgba(0, 0, 0, 0.4);
}

/* 学校logo样式 */
.school-logo {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  flex-shrink: 0;
  object-fit: cover;
  border: 2px solid #e5e7eb;
}

.dark-mode .school-logo {
  border-color: #374151;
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

.dark-mode .school-name {
  color: #f9fafb;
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

.dark-mode .school-basic {
  color: #9ca3af;
}

.separator {
  color: #d1d5db;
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

.dark-mode .tag {
  background-color: #374151;
  color: #9ca3af;
}

.highlight-tag {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.dark-mode .highlight-tag {
  background-color: rgba(255, 120, 0, 0.2);
  color: #FF9D4D;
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

.dark-mode .view-link {
  color: #9ca3af;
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

.dark-mode .pagination-button {
  color: #e4e4e7;
  background-color: #27272a;
}

.pagination-button:hover:not(.disabled) {
  background-color: #e5e7eb;
}

.dark-mode .pagination-button:hover:not(.disabled) {
  background-color: #374151;
}

/* 带图标的按钮 */
.pagination-button-with-icon {
  gap: 4px;
}

/* 页码按钮 */
.pagination-page {
  padding: 8px 16px;
  min-width: 40px;
}

/* 激活状态 */
.pagination-button.active {
  color: #ffffff;
  background-color: #ff6d00;
}

.pagination-button.active:hover {
  background-color: #e65c00;
}

/* 禁用状态 */
.pagination-button.disabled {
  color: #9ca3af;
  background-color: #f3f4f6;
  cursor: not-allowed;
  opacity: 0.6;
}

.dark-mode .pagination-button.disabled {
  color: #6b7280;
  background-color: #374151;
}

/* 省略号 */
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

.dark-mode .pagination-ellipsis {
  color: #e4e4e7;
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
  font-size: 14px;
  color: #333;
}

:deep(.el-input__inner::placeholder) {
  color: #bfbfbf;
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