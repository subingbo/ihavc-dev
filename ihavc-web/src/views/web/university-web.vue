<template>
  <div class="school-page">

    <!-- 主要内容 -->
    <div class="container">
      <!-- 高校库 -->
      <div class="card school-library">
<!--        <div class="card-header">-->
<!--          <button class="tab-btn active">院校</button>-->
<!--          <div class="search-container2">-->
<!--            <input-->
<!--                v-model="universitySearch"-->
<!--                class="search-input"-->
<!--                placeholder="请输入院校名称"-->
<!--                type="text"-->
<!--                @keyup.enter="handleUniversitySearch"-->
<!--            />-->
<!--            <button class="search-btn" @click="handleUniversitySearch">搜索</button>-->
<!--          </div>-->
<!--        </div>-->

        <!-- 筛选条件 -->
        <div class="filter-section">
          <div class="filter-item">
            <span class="filter-label">院校所属:</span>
            <div class="filter-options">
              <a class="filter-option active" href="#">全部</a>
              <a
                  v-for="province in provinces"
                  :key="province"
                  class="filter-option"
                  href="#"
                  @click="filterByProvince(province)"
              >
                {{ province }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">院校类型:</span>
            <div class="filter-options">
              <a class="filter-option active" href="#">全部</a>
              <a
                  v-for="type in universityTypes"
                  :key="type"
                  class="filter-option"
                  href="#"
                  @click="filterByType(type)"
              >
                {{ type }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">办学类型:</span>
            <div class="filter-options">
              <a class="filter-option active" href="#">全部</a>
              <a
                  v-for="schoolType in schoolTypes"
                  :key="schoolType"
                  class="filter-option"
                  href="#"
                  @click="filterBySchoolType(schoolType)"
              >
                {{ schoolType }}
              </a>
            </div>
          </div>

          <div class="filter-item">
                      <span class="filter-label">办学层次:</span>
                      <div class="filter-options">
                        <a class="filter-option active" href="#">全部</a>
                        <a
                            v-for="schoolType in schoolLevels"
                            :key="schoolType"
                            class="filter-option"
                            href="#"
                            @click="filterBySchoolType(schoolType)"
                        >
                          {{ schoolType }}
                        </a>
                      </div>
                    </div>

          <div class="filter-item">
            <span class="filter-label">院校特色:</span>
            <div class="filter-options">
              <a class="filter-option active" href="#">全部</a>
              <a
                  v-for="feature in universityFeatures"
                  :key="feature"
                  class="filter-option"
                  href="#"
                  @click="filterByFeature(feature)"
              >
                {{ feature }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">所属部委:</span>
            <div class="filter-options">
              <a class="filter-option active" href="#">全部</a>
              <a
                  v-for="department in departments"
                  :key="department"
                  class="filter-option"
                  href="#"
                  @click="filterByDepartment(department)"
              >
                {{ department }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">其他标签:</span>
            <div class="filter-options">
              <a class="filter-option active" href="#">全部</a>
              <a
                  v-for="tag in otherTags"
                  :key="tag"
                  class="filter-option"
                  href="#"
                  @click="filterByTag(tag)"
              >
                {{ tag }}
              </a>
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
              <span class="tag highlight-tag">{{ university.type }}</span>
            </div>
            <nav class="nav">
              <a class="view-link" href="university_info" @click="viewUniversity(university)">查看院校 ></a>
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
import { ref, computed, onMounted, reactive, toRefs } from 'vue'
// import { listUniversity } from "@/api/system/university";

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

// 搜索功能实现
// 新增：搜索功能实现
const filteredUniversities = computed(() => {
  if (!universitySearch.value) {
    return universities.value
  }
  const searchTerm = universitySearch.value.toLowerCase()
  return universities.value.filter(university =>
      university.name.toLowerCase().includes(searchTerm) ||
      university.type.toLowerCase().includes(searchTerm)
  )
})

// 响应式数据
const universitySearch = ref('')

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
const universities = ref([
  {
    id: 1,
    name: '复旦大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/132.jpg',
    type: '综合类'
  },
  {
    id: 2,
    name: '西安电子科技大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/57.jpg',
    type: '理工类'
  },
  {
    id: 3,
    name: '广东工业大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/286.jpg',
    type: '理工类'
  },
  {
    id: 4,
    name: '广州城市理工学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/2059.jpg',
    type: '理工类'
  },
  {
    id: 5,
    name: '广东东软学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/643.jpg',
    type: '理工类'
  },
  {
    id: 6,
    name: '广州工商学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/633.jpg',
    type: '财经类'
  },
  {
    id: 7,
    name: '广东培正学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/965.jpg',
    type: '财经类'
  },
  {
    id: 8,
    name: '哈尔滨工业大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/3255.jpg',
    type: '理工类'
  },
  {
    id: 9,
    name: '珠海科技学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/1455.jpg',
    type: '综合类'
  },
])

// 计算可见页码
const visiblePages = computed(() => {
  const pages = []
  const total = props.totalPages
  const current = props.currentPage
  const maxVisible = props.maxVisiblePages
  if (total <= maxVisible) {
    // 如果总页数小于等于最大可见页数，显示所有页码
    for (let i = 1; i <= total; i++) {
      pages.push(i)
    }
  } else {
    // 显示部分页码，包含省略号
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

    // 添加首页和省略号
    if (start > 1) {
      pages.push(1)
      if (start > 2) {
        pages.push('...')
      }
    }

    // 添加中间页码
    for (let i = start; i <= end; i++) {
      pages.push(i)
    }

    // 添加尾页和省略号
    if (end < total) {
      if (end < total - 1) {
        pages.push('...')
      }
      pages.push(total)
    }
  }
  return pages
})

// 方法：跳转到指定页码
const goToPage = (page) => {
  if (page < 1 || page > props.totalPages || page === props.currentPage || page === '...') {
    return
  }
  emit('page-change', page)
}

const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    universityName: null,
    universityCode: null,
    universityType: null,
    homepageUrl: null,
    locationProvince: null,
    locationCity: null,
    address: null,
    postalCode: null,
    phone: null,
    website: null,
    is985: null,
    is211: null,
    isDoubleFirstClass: null,
    isProvincialKey: null,
    description: null,
    columnName: null,
    columnName2: null
  },
})
const { queryParams } = toRefs(data)

// 计算属性 - 筛选后的学校
const filteredSchools = computed(() => {
  return schools.value.filter(school => {
    const matchesSearch = school.name.toLowerCase().includes(universitySearch.value.toLowerCase())
    // 这里可以添加更多筛选逻辑
    return matchesSearch
  })
})

// 方法
const handleUniversitySearch = () => {
  console.log('院校搜索:', universitySearch.value)
  // 执行院校搜索逻辑
}

const filterByProvince = (province) => {
  console.log('按省份筛选:', province)
}

const filterByType = (type) => {
  console.log('按类型筛选:', type)
}

const filterBySchoolType = (schoolType) => {
  console.log('按办学类型筛选:', schoolType)
}

const filterByFeature = (feature) => {
  console.log('按特色筛选:', feature)
}

const filterByDepartment = (department) => {
  console.log('按部委筛选:', department)
}

const filterByTag = (tag) => {
  console.log('按标签筛选:', tag)
}

const getTagClass = (tag) => {
  if (['211', '双一流', '101计划', '两电一邮'].includes(tag)) {
    return 'highlight-tag'
  }
  return ''
}

// 方法
const viewUniversity = (university) => {
  console.log('查看院校:', university.name)
  // 这里可以添加跳转到院校详情页的逻辑
}

// listUniversity(queryParams.value).then(response => {
//     console.log("**********************************")
//     console.log(response.rows);
//     universityList.value = response.rows
// })

const getRankClass = (index) => {
  if (index === 0) return 'rank-1'
  if (index === 1) return 'rank-2'
  if (index === 2) return 'rank-3'
  return 'rank-other'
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

/* 卡片头部 */
.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-bottom: 1px solid #E5E5E5;
  padding-bottom: 16px;
  margin-bottom: 16px;
}

.dark-mode .card-header {
  border-bottom-color: #333333;
}

.tab-btn {
  font-size: 18px;
  font-weight: bold;
  background: none;
  border: none;
  padding: 8px 0;
  cursor: pointer;
  color: #666666;
}

.dark-mode .tab-btn {
  color: #A0A0A0;
}

.tab-btn.active {
  color: #FF7800;
  border-bottom: 2px solid #FF7800;
}

.search-container2 {
  display: flex;
  align-items: center;
  gap: 8px;
}

.search-input {
  padding: 8px 12px;
  border: 1px solid #E5E5E5;
  border-radius: 4px;
  font-size: 14px;
  width: 200px;
}

.dark-mode .search-input {
  background-color: #2D2D2D;
  border-color: #444444;
  color: #E0E0E0;
}

.search-btn {
  padding: 8px 16px;
  background-color: #FF7800;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 14px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.search-btn:hover {
  background-color: #E65C00;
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

.filter-option {
  color: #333333;
  text-decoration: none;
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 0.3s;
}

.dark-mode .filter-option {
  color: #E0E0E0;
}

.filter-option:hover,
.filter-option.active {
  color: #FF7800;
  background-color: rgba(255, 120, 0, 0.1);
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

  .card-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .search-container2 {
    width: 100%;
  }

  .search-input {
    flex: 1;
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