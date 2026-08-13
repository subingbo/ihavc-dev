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
        <!-- 使用高校筛选组件 -->
        <UniversityFilterSection
          v-model="filters"
          :provinces="provinces"
          :university-types="universityTypes"
          :school-types="schoolTypes"
          :school-levels="schoolLevels"
          :university-features="universityFeatures"
          :departments="departments"
          :other-tags="otherTags"
          :show-date-filter="true"
          :show-search="true"
          :is-briefing-page="false"
        />
      </div>

      <!-- 开放日列表 -->
        <div class="open-day-content">
          <!-- 加载状态 -->
          <div v-if="loading" class="loading-container">
            <el-skeleton :rows="6" animated />
          </div>
          
          <!-- 空状态 -->
          <div v-else-if="filteredOpenDayList.length === 0" class="empty-container">
            <el-empty description="暂无开放日活动" :image-size="200" />
          </div>
          
          <!-- 开放日列表 -->
          <div v-else class="open-day-list">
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
              <!-- <div class="detail-item">
                <span class="label">举办地点:</span>
                <span class="value">{{ openDay.location }}</span>
              </div> -->
              <!-- <div class="detail-item">
                <span class="label">面向对象:</span>
                <span class="value">{{ openDay.targetAudience }}</span>
              </div> -->
              <div class="detail-item">
                <span class="label">报名截止:</span>
                <span class="value">{{ openDay.deadline }}</span>
              </div>
              <!-- <div class="detail-item">
                <span class="label">活动容量:</span>
                <span class="value">{{ openDay.registeredCount }}/{{ openDay.capacity }}</span>
              </div> -->
            </div>

            <!-- <div class="open-day-highlights">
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
            </div> -->

            <!-- 管理按钮区域 -->
            <div v-if="isMyOpenDay(openDay)" class="open-day-actions">
              <div class="open-day-detail-link" @click.stop="goToOpenDayDetail(openDay)">
                查看详情 >
              </div>
              <button
                class="manage-open-day-btn"
                @click.stop="goToOpenDayManage"
              >
                开放日管理
              </button>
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
import UniversityFilterSection from '@/components/Common/UniversityFilterSection.vue'
import { listOpenDayPublic } from '@/api/public/openDay'
import useUserStore from '@/store/modules/user'

const router = useRouter()

// 用户状态管理
const userStore = useUserStore()

// 响应式数据
const searchKeyword = ref('')
const currentPage = ref(1)
const pageSize = ref(12)
const totalCount = ref(0)
const loading = ref(false)

// 高校筛选数据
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

// 筛选状态 - 使用高校筛选对象
const filters = ref({
  searchKeyword: '',
  province: '全部',
  type: '全部',
  schoolType: '全部',
  level: '全部',
  feature: '全部',
  department: '全部',
  tag: '全部',
  startTime: '',
  endTime: ''
})

// 开放日数据
const openDayList = ref([])

// 获取开放日数据
const loadOpenDayList = async () => {
  loading.value = true
  try {
    const response = await listOpenDayPublic({ pageNum: 1, pageSize: 100 })
    const data = response.rows || response.data || []
    
    // 转换后端数据格式为前端需要的格式
    openDayList.value = data.map(openDay => ({
      id: openDay.id,
      title: openDay.title,
      description: openDay.description,
      universityName: openDay.universityName,
      universityId: openDay.universityId,
      // 使用默认logo，实际项目中可以从高校信息中获取
      universityLogo: '/images/default-university-logo.png',
      universityLocation: openDay.universityLocation || '未知',
      date: formatDate(openDay.startTime),
      time: formatTime(openDay.startTime, openDay.endTime),
      deadline: formatDate(openDay.registrationDeadline),
      status: getStatusText(openDay.status),
      location: openDay.location || '校内',
      // 后端数据字段映射
      startTime: openDay.startTime,
      endTime: openDay.endTime,
      registrationDeadline: openDay.registrationDeadline,
      statusCode: openDay.status
    }))
    
    totalCount.value = openDayList.value.length
  } catch (error) {
    console.error('加载开放日列表失败:', error)
    ElMessage.error('加载开放日列表失败')
    openDayList.value = []
  } finally {
    loading.value = false
  }
}

// 格式化日期
const formatDate = (dateString) => {
  if (!dateString) return ''
  const date = new Date(dateString)
  return date.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

// 格式化时间
const formatTime = (startTime, endTime) => {
  if (!startTime || !endTime) return ''
  const start = new Date(startTime)
  const end = new Date(endTime)
  
  const startStr = start.toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit'
  })
  
  const endStr = end.toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit'
  })
  
  return `${startStr} - ${endStr}`
}

// 获取状态文本
const getStatusText = (status) => {
  const statusMap = {
    'active': '正在进行',
    'upcoming': '即将开始',
    'ended': '已结束'
  }
  return statusMap[status] || '未知状态'
}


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

  // 根据省份筛选
  if (filters.value.province !== '全部') {
    result = result.filter(item => item.universityLocation === filters.value.province)
  }

  // 根据院校类型筛选
  if (filters.value.type !== '全部') {
    // 由于后端数据可能没有category字段，暂时跳过此筛选
    // result = result.filter(item => item.category === filters.value.type)
  }

  // 根据办学类型筛选
  if (filters.value.schoolType !== '全部') {
    // 由于后端数据可能没有nature字段，暂时跳过此筛选
    // result = result.filter(item => item.nature === filters.value.schoolType)
  }

  // 根据办学层次筛选
  if (filters.value.level !== '全部') {
    // 由于后端数据可能没有level字段，暂时跳过此筛选
    // result = result.filter(item => item.level === filters.value.level)
  }

  // 根据院校特色筛选
  if (filters.value.feature !== '全部') {
    // 由于后端数据可能没有tags字段，暂时跳过此筛选
    // result = result.filter(item => item.tags && item.tags.includes(filters.value.feature))
  }

  // 根据所属部委筛选
  if (filters.value.department !== '全部') {
    // 由于后端数据可能没有department字段，暂时跳过此筛选
    // result = result.filter(item => item.department === filters.value.department)
  }

  // 根据其他标签筛选
  if (filters.value.tag !== '全部') {
    // 由于后端数据可能没有tags字段，暂时跳过此筛选
    // result = result.filter(item => item.tags && item.tags.includes(filters.value.tag))
  }

  // 时间范围筛选
  if (filters.value.startTime || filters.value.endTime) {
    result = result.filter(item => {
      if (!item.startTime) return false
      
      const openDayDateTime = new Date(item.startTime)

      if (filters.value.startTime && filters.value.endTime) {
        const start = new Date(filters.value.startTime)
        const end = new Date(filters.value.endTime)
        return openDayDateTime >= start && openDayDateTime <= end
      } else if (filters.value.startTime) {
        const start = new Date(filters.value.startTime)
        return openDayDateTime >= start
      } else if (filters.value.endTime) {
        const end = new Date(filters.value.endTime)
        return openDayDateTime <= end
      }
      return true
    })
  }

  return result
})


// 状态样式方法
const getStatusClass = (status) => {
  switch (status) {
    case '正在进行':
      return 'status-active'
    case '即将开始':
      return 'status-upcoming'
    case '已结束':
      return 'status-ended'
    default:
      return 'status-default'
  }
}

// 检查开放日是否属于当前用户
const isMyOpenDay = (openDay) => {
    // 检查用户是否已登录（通过 token 判断）
    if (!userStore.token) {
        return false
    }

    // 检查用户是否是高校或学院用户
    const isUniversityRelated = userStore.identity === 'university' || userStore.identity === 'college'
    if (!isUniversityRelated) {
        return false
    }

    // 如果是高校用户，检查高校名称是否匹配
    if (userStore.identity === 'university' && userStore.username) {
        return openDay.universityName === userStore.username
    }

    // 如果是学院用户，也检查高校名称是否匹配
    // (学院用户也需要关联到高校)
    if (userStore.identity === 'college' && userStore.username) {
        return openDay.universityName === userStore.username
    }

    return false
}


// 跳转到开放日管理页面
const goToOpenDayManage = () => {
    router.push({
        name: 'UniversityProfile',
        query: { activeMenu: 'openday' }
    }).then(() => {
        ElMessage.success('正在跳转到开放日管理...')
    }).catch(err => {
        console.error('跳转失败:', err)
        ElMessage.error('跳转失败，请重试')
    })
}

// 方法
const goToOpenDayDetail = (openDay) => {
  console.log('跳转到开放日详情页:', openDay.title)

  router.push({
    name: 'OpenDayDetail',
    params: {
      id: openDay.id
    },
    query: {
      universityId: openDay.universityId,
      university: openDay.universityName,
      location: openDay.universityLocation,
      title: openDay.title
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
  loadOpenDayList()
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
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 16px;
  margin-bottom: 24px;
}

/* 开放日卡片 */
.open-day-card {
  background: white;
  border-radius: 8px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border: 1px solid #f0f0f0;
  display: flex;
  flex-direction: column;
  height: 100%;
}

.open-day-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
  border-color: #ff6600;
}

/* 开放日卡片头部 */
.open-day-header {
  display: flex;
  align-items: center;
  padding: 20px;
  border-bottom: 1px solid #f0f0f0;
}

.university-logo {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #f0f0f0;
  flex-shrink: 0;
  margin-right: 12px;
}

.university-info {
  flex: 1;
  min-width: 0;
}

.university-name {
  font-size: 14px;
  font-weight: 700;
  color: #333333;
  margin: 0 0 4px 0;
  line-height: 1.3;
}

.university-name:hover {
  color: #FF7800;
}

.open-day-title {
  font-size: 12px;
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
  padding: 16px;
}

.detail-item {
  display: flex;
  align-items: center;
  font-size: 11px;
  margin-bottom: 6px;
}

.detail-item:last-child {
  margin-bottom: 0;
}

.detail-item .label {
  color: #666;
  margin-right: 6px;
  flex-shrink: 0;
  font-weight: 500;
  min-width: 55px;
}

.detail-item .value {
  color: #333333;
  font-weight: 400;
  flex: 1;
}

/* 活动亮点 */
.open-day-highlights {
  margin-top: auto;
  padding: 12px 16px;
  border-top: 1px solid #f0f0f0;
}

.highlights-title {
  font-size: 13px;
  font-weight: 600;
  color: #ff6600;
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
  background-color: #fff2e8;
  color: #fa8c16;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
  border: 1px solid #ffd591;
}


/* 开放日管理按钮区域 */
.open-day-actions {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 12px 16px;
    border-top: 1px solid #f0f0f0;
    margin-top: auto;
    gap: 12px;
}

/* 开放日管理按钮样式 */
.manage-open-day-btn {
    background: linear-gradient(135deg, #FF7800, #FF9D4D);
    color: white;
    border: none;
    padding: 6px 12px;
    border-radius: 16px;
    font-size: 11px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
    white-space: nowrap;
    flex-shrink: 0;
}

.manage-open-day-btn:hover {
    background: linear-gradient(135deg, #E65C00, #FF7800);
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(255, 120, 0, 0.4);
}

.manage-open-day-btn:active {
    transform: translateY(0);
}

.open-day-detail-link {
    display: inline-flex;
    align-items: center;
    justify-content: flex-end;
    color: #ff6600;
    font-size: 12px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.2s ease;
    flex: 1;
}

.open-day-detail-link:hover {
    color: #e55a00;
    transform: translateX(2px);
}

/* 加载状态 */
.loading-container {
  padding: 40px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

/* 空状态 */
.empty-container {
  padding: 60px 0;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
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
/* 大屏幕优化 - 1400px以上固定4列，保持合适内边距 */
@media (min-width: 1400px) {
  .container {
    max-width: 1400px !important;
    padding: 0 32px;
  }


  .open-day-list {
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
  }

  /* 1400px屏幕下的卡片内容微调 */
  .university-logo {
    width: 55px;
    height: 55px;
    margin-right: 14px;
  }

  .university-name {
    font-size: 15px;
  }

  .open-day-title {
    font-size: 13px;
  }
}

/* 超大屏幕优化 - 1600px以上，保持适度内边距 */
@media (min-width: 1600px) {
  .container {
    max-width: 1500px !important;
    padding: 0 40px;
  }

  .open-day-list {
    grid-template-columns: repeat(4, 1fr);
    gap: 28px;
  }

  /* 1600px屏幕下的卡片内容优化 */
  .university-logo {
    width: 58px;
    height: 58px;
    margin-right: 15px;
  }

  .university-name {
    font-size: 15px;
  }

  .open-day-title {
    font-size: 13px;
  }

  .open-day-details {
    padding: 16px 20px;
  }

  .detail-item {
    font-size: 12px;
    margin-bottom: 7px;
  }
}

/* 超宽屏优化 - 1920px以上，保持合适留白 */
@media (min-width: 1920px) {
  .container {
    max-width: 1600px !important;
    padding: 0 48px;
  }

  .open-day-list {
    grid-template-columns: repeat(4, 1fr);
    gap: 24px;
  }

  /* 大屏幕下的卡片内容优化 */
  .open-day-header {
    padding: 20px;
  }

  .university-logo {
    width: 60px;
    height: 60px;
    margin-right: 16px;
  }

  .university-name {
    font-size: 16px;
  }

  .open-day-title {
    font-size: 14px;
  }

  .open-day-details {
    padding: 18px 20px;
  }

  .detail-item {
    font-size: 12px;
    margin-bottom: 8px;
  }

  .status-tag {
    padding: 5px 10px;
    font-size: 11px;
  }
}

/* 超超宽屏优化 - 2560px以上，保持充足边距 */
@media (min-width: 2560px) {
  .container {
    max-width: 1800px !important;
    padding: 0 80px;
  }

  .open-day-list {
    grid-template-columns: repeat(4, 1fr);
    gap: 28px;
  }

  .university-logo {
    width: 65px;
    height: 65px;
    margin-right: 18px;
  }

  .university-name {
    font-size: 17px;
  }

  .open-day-title {
    font-size: 15px;
  }

  .open-day-details {
    padding: 20px 22px;
  }

  .detail-item {
    font-size: 13px;
    margin-bottom: 9px;
  }
}

/* 中等屏幕优化 - 1200px到1400px之间固定3列 */
@media (min-width: 1200px) and (max-width: 1399px) {
  .container {
    max-width: 1200px;
  }

  .open-day-list {
    grid-template-columns: repeat(3, 1fr);
    gap: 16px;
  }
}

@media (max-width: 1200px) {
  .open-day-list {
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 16px;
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
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap: 12px;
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
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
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

  .page-subtitle {
    font-size: 13px;
  }

  .filter-header {
    padding: 16px;
  }

  .open-day-header {
    padding: 16px;
  }

  .open-day-details {
    padding: 12px 16px;
  }

  .open-day-highlights {
    padding: 8px 16px;
  }

  .open-day-actions {
    padding: 8px 16px;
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