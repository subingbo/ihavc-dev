<template>
  <div class="contact-page">
    <!-- 主要内容 -->
    <div class="container">
      <!-- 筛选条件 -->
      <div class="card filter-section">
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

      <!-- 高校卡片网格 -->
      <div class="universities-grid">
        <div
            v-for="university in filteredUniversities"
            :key="university.id"
            class="university-card"
        >
          <div class="card-header">
            <img
                class="university-logo"
                :src="university.logo"
                :alt="'Logo for ' + university.name"
            />
            <div class="university-basic">
              <h2 class="university-name">{{ university.name }}</h2>
              <div class="university-type">{{ university.type }}</div>
            </div>
          </div>

          <div class="university-tags">
            <span
                v-for="tag in university.tags"
                :key="tag"
                class="tag"
                :class="getTagClass(tag)"
            >
              {{ tag }}
            </span>
          </div>

          <div class="contact-info">
            <div class="queue-info">
              <div class="queue-status">
                <span class="queue-label">当前排队:</span>
                <span class="queue-count">{{ university.queueCount }}人</span>
              </div>
              <div class="wait-time">
                <span class="wait-label">预计等待:</span>
                <span class="wait-value">{{ university.waitTime }}分钟</span>
              </div>
            </div>

            <button
                class="contact-btn"
                :class="{ 'queue-full': university.queueCount >= 10 }"
                @click="handleContact(university)"
                :disabled="university.queueCount >= 10"
            >
              {{ university.queueCount >= 10 ? '排队已满' : '立即沟通' }}
            </button>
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

    <!-- 沟通确认对话框 -->
    <el-dialog
        v-model="contactDialogVisible"
        :title="`与${selectedUniversity?.name}沟通`"
        width="500px"
        center
    >
      <div class="contact-dialog">
        <div class="dialog-info">
          <div class="info-item">
            <span class="info-label">当前排队人数:</span>
            <span class="info-value">{{ selectedUniversity?.queueCount }}人</span>
          </div>
          <div class="info-item">
            <span class="info-label">预计等待时间:</span>
            <span class="info-value">{{ selectedUniversity?.waitTime }}分钟</span>
          </div>
          <div class="info-item">
            <span class="info-label">沟通方式:</span>
            <span class="info-value">在线文字沟通</span>
          </div>
        </div>
        <div class="dialog-tips">
          <el-icon><InfoFilled /></el-icon>
          <span>请保持在线，轮到您时系统会提醒您开始沟通</span>
        </div>
      </div>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="contactDialogVisible = false">取消</el-button>
          <el-button type="primary" @click="confirmContact">
            确认加入排队
          </el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { InfoFilled, Close } from '@element-plus/icons-vue'
import { getAllUniversityInfo } from '@/api/public/university'

// 响应式数据
const currentPage = ref(1)
const totalPages = ref(10)
const contactDialogVisible = ref(false)
const selectedUniversity = ref(null)

// 筛选状态
const selectedProvince = ref('全部')
const selectedType = ref('全部')
const selectedFeature = ref('全部')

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

const universityFeatures = ref([
  '985', '211', '双一流', '101计划', 'C9', 'E9', '国防七子',
  '五院四系', '两电一邮', '八大美院', '华东五虎'
])

const fallbackUniversities = [
  {
    id: 1,
    name: '复旦大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/132.jpg',
    type: '综合类',
    province: '上海',
    tags: ['985', '211', '双一流', 'C9', '华东五虎'],
    queueCount: 3,
    waitTime: 15
  },
  {
    id: 2,
    name: '西安电子科技大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/57.jpg',
    type: '理工类',
    province: '陕西',
    tags: ['211', '双一流', '两电一邮'],
    queueCount: 5,
    waitTime: 25
  },
  {
    id: 3,
    name: '广东工业大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/286.jpg',
    type: '理工类',
    province: '广东',
    tags: ['省重点'],
    queueCount: 2,
    waitTime: 10
  },
  {
    id: 4,
    name: '广州城市理工学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/2059.jpg',
    type: '理工类',
    province: '广东',
    tags: ['应用型'],
    queueCount: 0,
    waitTime: 0
  },
  {
    id: 5,
    name: '广东东软学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/643.jpg',
    type: '理工类',
    province: '广东',
    tags: ['IT特色'],
    queueCount: 1,
    waitTime: 5
  },
  {
    id: 6,
    name: '广州工商学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/633.jpg',
    type: '财经类',
    province: '广东',
    tags: ['商科特色'],
    queueCount: 8,
    waitTime: 40
  },
  {
    id: 7,
    name: '广东培正学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/965.jpg',
    type: '财经类',
    province: '广东',
    tags: ['商科特色'],
    queueCount: 12,
    waitTime: 60
  },
  {
    id: 8,
    name: '哈尔滨工业大学',
    logo: 'https://static-data.gaokao.cn/upload/logo/3255.jpg',
    type: '理工类',
    province: '黑龙江',
    tags: ['985', '211', '双一流', 'C9', '国防七子'],
    queueCount: 7,
    waitTime: 35
  },
  {
    id: 9,
    name: '珠海科技学院',
    logo: 'https://static-data.gaokao.cn/upload/logo/1455.jpg',
    type: '综合类',
    province: '广东',
    tags: ['应用型'],
    queueCount: 4,
    waitTime: 20
  }
]

const universities = ref([])

const mapContactUniversity = (u) => {
  const tags = [...(u.characteristics || []), ...(u.label || [])].filter(Boolean)
  const fallback = fallbackUniversities.find(item => item.id === u.id) || {}
  return {
    id: u.id,
    name: u.name,
    logo: u.logo || '/images/default-university-logo.png',
    type: u.professionalType ? (String(u.professionalType).endsWith('类') ? u.professionalType : u.professionalType + '类') : '',
    province: u.province || '',
    tags: tags.length ? tags : (fallback.tags || []),
    queueCount: fallback.queueCount || 0,
    waitTime: fallback.waitTime || 0
  }
}

const loadUniversities = async () => {
  try {
    const response = await getAllUniversityInfo({ pageNum: 1, pageSize: 100 })
    const rows = response.rows || response.data || []
    if (rows.length) {
      universities.value = rows.map(mapContactUniversity)
      return
    }
  } catch (error) {
    console.error('加载连线高校失败:', error)
  }
  universities.value = fallbackUniversities
}

// 计算属性
const filteredUniversities = computed(() => {
  return universities.value.filter(university => {
    // 省份筛选
    if (selectedProvince.value !== '全部' && university.province !== selectedProvince.value) {
      return false
    }

    // 类型筛选
    if (selectedType.value !== '全部' && !university.type.includes(selectedType.value)) {
      return false
    }

    // 特色筛选
    if (selectedFeature.value !== '全部' && !university.tags.includes(selectedFeature.value)) {
      return false
    }

    return true
  })
})

const visiblePages = computed(() => {
  const pages = []
  const total = totalPages.value
  const current = currentPage.value
  const maxVisible = 7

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

  if (selectedFeature.value !== '全部') {
    filters.push({
      type: 'feature',
      value: selectedFeature.value,
      text: `特色: ${selectedFeature.value}`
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
  if (page < 1 || page > totalPages.value || page === currentPage.value || page === '...') {
    return
  }
  currentPage.value = page
}

const filterByProvince = (province) => {
  selectedProvince.value = province
}

const filterByType = (type) => {
  selectedType.value = type
}

const filterByFeature = (feature) => {
  selectedFeature.value = feature
}

const removeFilter = (type, value) => {
  switch(type) {
    case 'province':
      selectedProvince.value = '全部'
      break
    case 'type':
      selectedType.value = '全部'
      break
    case 'feature':
      selectedFeature.value = '全部'
      break
  }
}

const clearAllFilters = () => {
  selectedProvince.value = '全部'
  selectedType.value = '全部'
  selectedFeature.value = '全部'
}

const getTagClass = (tag) => {
  if (['985', '211', '双一流', 'C9'].includes(tag)) {
    return 'highlight-tag'
  }
  return ''
}

const handleContact = (university) => {
  if (university.queueCount >= 10) {
    ElMessage.warning('当前排队人数已满，请稍后再试')
    return
  }

  selectedUniversity.value = university
  contactDialogVisible.value = true
}

const confirmContact = () => {
  contactDialogVisible.value = false

  // 模拟加入排队
  const universityIndex = universities.value.findIndex(u => u.id === selectedUniversity.value.id)
  if (universityIndex !== -1) {
    universities.value[universityIndex].queueCount += 1
    universities.value[universityIndex].waitTime += 5
  }

  ElMessage.success(`已加入${selectedUniversity.value.name}的沟通队列，请保持在线等待`)

  // 模拟排队通知
  setTimeout(() => {
    ElMessage.info(`您与${selectedUniversity.value.name}的沟通即将开始，请准备`)
  }, 3000)
}

onMounted(() => {
  loadUniversities()
})
</script>

<style scoped>
/* 页面基础样式 */
.contact-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 80vh;
}

/* 页面标题 */
.page-header {
  background-color: white;
  padding: 24px 0;
  margin-bottom: 24px;
  border-bottom: 1px solid #E5E5E5;
  text-align: center;
}

.page-title {
  font-size: 32px;
  font-weight: bold;
  color: #333333;
  margin: 0 0 8px 0;
}

.page-subtitle {
  font-size: 16px;
  color: #666666;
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

/* 高校网格布局 */
.universities-grid {
  display: grid;
  grid-template-columns: repeat(1, 1fr);
  gap: 24px;
  margin-bottom: 32px;
}

@media (min-width: 768px) {
  .universities-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (min-width: 1024px) {
  .universities-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

/* 高校卡片样式 */
.university-card {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  padding: 20px;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.university-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 15px rgba(0, 0, 0, 0.15);
}

.card-header {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  margin-bottom: 16px;
}

.university-logo {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #e5e7eb;
  flex-shrink: 0;
}

.university-basic {
  flex-grow: 1;
}

.university-name {
  font-size: 18px;
  font-weight: 700;
  color: #1f2937;
  margin: 0 0 8px 0;
  line-height: 1.4;
}

.university-type {
  font-size: 14px;
  color: #6b7280;
}

/* 高校标签样式 */
.university-tags {
  margin: 16px 0;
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

/* 联系信息样式 */
.contact-info {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #e5e7eb;
}

.queue-info {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.queue-status,
.wait-time {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
}

.queue-label,
.wait-label {
  color: #6b7280;
}

.queue-count,
.wait-value {
  color: #333333;
  font-weight: 600;
}

.wait-value {
  color: #FF7800;
}

.contact-btn {
  padding: 8px 16px;
  background-color: #FF7800;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.contact-btn:hover:not(:disabled) {
  background-color: #FF6600;
  transform: translateY(-1px);
}

.contact-btn:disabled,
.contact-btn.queue-full {
  background-color: #9ca3af;
  cursor: not-allowed;
  transform: none;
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

.pagination-item {
  margin: 0;
}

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

/* 对话框样式 */
.contact-dialog {
  padding: 0 20px;
}

.dialog-info {
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-bottom: 20px;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 8px 0;
  border-bottom: 1px solid #e5e7eb;
}

.info-label {
  color: #6b7280;
}

.info-value {
  font-weight: 600;
  color: #333333;
}

.dialog-tips {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px;
  background-color: #f0f9ff;
  border-radius: 4px;
  color: #0369a1;
  font-size: 14px;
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

  .universities-grid {
    grid-template-columns: 1fr;
  }

  .card-header {
    flex-direction: column;
    text-align: center;
    gap: 12px;
  }

  .contact-info {
    flex-direction: column;
    gap: 12px;
    align-items: stretch;
  }

  .queue-info {
    flex-direction: row;
    justify-content: space-between;
  }

  .pagination-list {
    flex-wrap: wrap;
    justify-content: center;
  }
}

@media (max-width: 480px) {
  .page-title {
    font-size: 24px;
  }

  .page-subtitle {
    font-size: 14px;
  }
}
</style>