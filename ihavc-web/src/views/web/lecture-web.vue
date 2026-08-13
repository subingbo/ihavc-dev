<template>
  <div class="lecture-page">
    <!-- 页面标题 -->
    <!--    <div class="page-header">-->
    <!--      <div class="container">-->
    <!--        <h1 class="page-title">中学在线宣讲会</h1>-->
    <!--      </div>-->
    <!--    </div>-->

    <!-- 主要内容 -->
    <div class="container">
      <!-- 宣讲会筛选 -->
      <div class="card school-library">
        <!-- 筛选条件 -->
        <div class="filter-section">
          <!-- 搜索框 -->
          <div class="filter-item">
            <span class="filter-label">咨询会搜索:</span>
            <div class="search-container">
              <el-input
                v-model="lectureSearch"
                placeholder="请输入宣讲会名称或学校名称搜索..."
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

          <!-- 举办时间筛选 - 保留原有的时间筛选功能 -->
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

      <!-- 宣讲会列表 -->
      <div class="lecture-content">
        <div class="lecture-list">
          <div
              v-for="lecture in filteredLectureList"
              :key="lecture.id"
              class="lecture-card"
              @click="handleLectureClick(lecture)"
          >
            <div class="lecture-header">
              <img class="school-logo" :src="lecture.schoolLogo" :alt="lecture.schoolName" />
              <div class="school-info">
                <h3 class="school-name">{{ lecture.schoolName }}</h3>
                <h4 class="lecture-title">{{ lecture.lectureTheme }}</h4>
              </div>
              <div class="lecture-status">
                <span class="status-tag" :class="getStatusClass(getLectureStatus(lecture))">
                  {{ getLectureButtonText(lecture) }}
                </span>
              </div>
            </div>

            <div class="lecture-details">
              <!--              <div class="detail-item">-->
              <!--                <span class="label">举办形式:</span>-->
              <!--                <span class="value">{{ lecture.format }}</span>-->
              <!--              </div>-->
              <div class="detail-item">
                <span class="label">举办时间:</span>
                <span class="value">{{ lecture.lectureTime }}</span>
              </div>
              <!--              <div class="detail-item">-->
              <!--                <span class="label">参加宣讲高校:</span>-->
              <!--                <span class="value">3所</span>-->
              <!--              </div>-->
              <div class="detail-item">
                <span class="label">结束时间:</span>
                <span class="value">{{ lecture.deadline }}</span>
              </div>
            </div>

            <!-- 高校用户专用：报名咨询会按钮 -->
            <div v-if="isUniversityUser()" class="lecture-actions">
              <button
                  class="registration-btn"
                  :class="{ 'disabled': isRegistrationClosed(lecture) }"
                  :disabled="isRegistrationClosed(lecture)"
                  @click="handleRegistrationClick(lecture, $event)"
              >
                {{ getRegistrationButtonText(lecture) }}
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
import { ElMessage, ElMessageBox } from 'element-plus'
import { Close, Search } from '@element-plus/icons-vue'
import { listLecture } from '@/api/public/lecture'
import { getPermissionById } from '@/api/system/user'
import useUserStore from '@/store/modules/user'

const router = useRouter()

// 用户状态管理
const userStore = useUserStore()

// 响应式数据
const searchKeyword = ref('')
const currentPage = ref(1)
const pageSize = ref(10)
const totalCount = ref(0)

// 筛选条件
const selectedCity = ref('全部')
const selectedType = ref('全部')
const selectedNature = ref('全部')
const selectedFeature = ref('全部')
const selectedLevel = ref('全部')
const selectedTarget = ref('')
const startTime = ref('')
const endTime = ref('')
const lectureSearch = ref('')

// 筛选选项数据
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

const targets = ref(['高中生', '大学生', '研究生', '社会人士'])

// 宣讲数据
const lectureList = ref([])
const loading = ref(false)

// 用户认证状态 0-未认证 1-已认证 2-审核中
const userPermission = ref('0')

// 获取用户认证状态
const getPermission = () => {
  if (userStore.id) {
    getPermissionById(userStore.id).then(res => {
      console.log('获取用户认证状态:', res.permission)
      userPermission.value = res.permission
    }).catch(error => {
      console.error('获取认证状态失败:', error)
      // 使用 userStore 中的值作为备用
      userPermission.value = userStore.permission || '0'
    })
  } else {
    // 如果没有用户ID，使用 userStore 中的值
    userPermission.value = userStore.permission || '0'
  }
}

const getLectureList = async () => {
  try {
    const response = await listLecture({
      pageNum: 1,
      pageSize: 100
    })

    // 将后端数据映射到前端变量
    lectureList.value = (response.rows || []).map(item => ({
      id: item.id,
      schoolName: item.schoolName,
      schoolLogo: item.schoolLogo,
      lectureTheme: item.lectureTheme,
      format: '线上宣讲', // 这个字段后端没有，使用默认值
      lectureTime: item.startTime, // 使用startTime作为lectureTime
      startTime: item.startTime, // 保留原始的startTime
      endTime: item.endTime, // 保留原始的endTime
      registrationDeadline: item.registrationDeadline || item.startTime, // 报名截止时间，默认为开始时间
      target: '高中生', // 后端没有，使用默认值
      deadline: item.endTime, // 使用endTime作为deadline
      status: item.status,
      city: item.city,
      schoolType: item.schoolType,
      nature: item.nature,
      level: item.level,
      tags: [item.level] // 根据level生成tags数组
    }))

  } catch (error) {
    console.error('获取宣讲会列表失败:', error)
    lectureList.value = []
  }
}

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
const filteredLectureList = computed(() => {
  let result = lectureList.value

  // 关键词搜索
  if (lectureSearch.value) {
    const keyword = lectureSearch.value.toLowerCase()
    result = result.filter(item =>
        item.schoolName.toLowerCase().includes(keyword) ||
        item.lectureTheme.toLowerCase().includes(keyword)
    )
  }

  // 地区筛选
  if (selectedCity.value && selectedCity.value !== '全部') {
    result = result.filter(item => item.city === selectedCity.value)
  }

  // 学校类型筛选
  if (selectedType.value && selectedType.value !== '全部') {
    result = result.filter(item => item.schoolType === selectedType.value)
  }

  // 办学性质筛选
  if (selectedNature.value && selectedNature.value !== '全部') {
    result = result.filter(item => item.nature === selectedNature.value)
  }

  // 学校特色筛选
  if (selectedFeature.value && selectedFeature.value !== '全部') {
    result = result.filter(item => item.tags && item.tags.includes(selectedFeature.value))
  }

  // 学校等级筛选
  if (selectedLevel.value && selectedLevel.value !== '全部') {
    result = result.filter(item => item.tags && item.tags.includes(selectedLevel.value))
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
const filterByCity = (city) => {
  selectedCity.value = city
  currentPage.value = 1
}

const filterByType = (type) => {
  selectedType.value = type
  currentPage.value = 1
}

const filterByNature = (nature) => {
  selectedNature.value = nature
  currentPage.value = 1
}

const filterByFeature = (feature) => {
  selectedFeature.value = feature
  currentPage.value = 1
}

const filterByLevel = (level) => {
  selectedLevel.value = level
  currentPage.value = 1
}

const selectTarget = (target) => {
  selectedTarget.value = target
  currentPage.value = 1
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
    case 'startTime':
      startTime.value = ''
      break
    case 'endTime':
      endTime.value = ''
      break
  }
}

const clearAllFilters = () => {
  selectedCity.value = '全部'
  selectedType.value = '全部'
  selectedNature.value = '全部'
  selectedFeature.value = '全部'
  selectedLevel.value = '全部'
  selectedTarget.value = ''
  startTime.value = ''
  endTime.value = ''
}

// 获取咨询会状态（基于时间计算）
const getLectureStatus = (lecture) => {
  const now = new Date()

  // 解析时间
  const parseTime = (timeStr) => {
    if (!timeStr) return null
    // 处理中文日期格式 "2024年3月14日 18:00"
    let dateStr = timeStr
      .replace(/年/g, '-')
      .replace(/月/g, '-')
      .replace(/日/, '')
      .trim()
    return new Date(dateStr)
  }

  const registrationDeadline = parseTime(lecture.registrationDeadline)
  const startTime = parseTime(lecture.startTime)
  const endTime = parseTime(lecture.endTime)

  // 判断状态
  if (endTime && now >= endTime) {
    return '活动已结束'
  } else if (startTime && now >= startTime) {
    return '活动进行中'
  } else if (registrationDeadline && now >= registrationDeadline) {
    return '报名已结束'
  } else {
    return '报名咨询会'
  }
}

// 状态样式方法
const getStatusClass = (status) => {
  switch (status) {
    case '活动进行中':
      return 'status-active'
    case '活动已结束':
      return 'status-ended'
    case '报名已结束':
      return 'status-warning'
    default:
      return 'status-default'
  }
}

// 检查用户是否为高校用户
const isUniversityUser = () => {
  return userStore.name && ['university', 'college'].includes(userStore.identity)
}

// 检查宣讲会是否已结束（基于截止时间）
const isLectureEnded = (lecture) => {
  if (lecture.status === '已结束') {
    return true
  }

  // 检查截止时间是否已过
  if (lecture.deadline) {
    try {
      // 更准确的日期解析：处理中文日期格式 "2024年3月14日 18:00"
      let dateStr = lecture.deadline
          .replace(/年/g, '-')
          .replace(/月/g, '-')
          .replace(/日/, '')
          .trim()

      const deadline = new Date(dateStr)
      const now = new Date()

      // 检查是否是有效日期
      if (isNaN(deadline.getTime())) {
        console.warn('无效的截止日期格式:', lecture.deadline)
        return false
      }

      return deadline < now
    } catch (error) {
      console.error('日期解析错误:', error)
      return false
    }
  }

  return false
}

// 检查报名是否已截止
const isRegistrationClosed = (lecture) => {
  const status = getLectureStatus(lecture)
  // 只有状态为"报名咨询会"时才能报名
  return status !== '报名咨询会'
}

// 获取报名按钮文本
const getRegistrationButtonText = (lecture) => {
  const status = getLectureStatus(lecture)

  switch (status) {
    case '报名咨询会':
      return '报名咨询会'
    case '报名已结束':
      return '报名已结束'
    case '活动进行中':
      return '活动进行中'
    case '活动已结束':
      return '活动已结束'
    default:
      return '报名咨询会'
  }
}

// 获取宣讲会按钮文本
const getLectureButtonText = (lecture) => {
  // 使用计算后的状态
  const status = getLectureStatus(lecture)

  if (!isUniversityUser()) {
    // 非高校用户显示状态文本
    switch (status) {
      case '报名咨询会':
        return '报名中'
      case '报名已结束':
        return '报名已结束'
      case '活动进行中':
        return '活动进行中'
      case '活动已结束':
        return '活动已结束'
      default:
        return status
    }
  } else {
    // 高校用户显示操作文本
    switch (status) {
      case '报名咨询会':
        return '立即报名'
      case '报名已结束':
        return '报名已结束'
      case '活动进行中':
        return '进入活动'
      case '活动已结束':
        return '活动已结束'
      default:
        return status
    }
  }
}

// 处理宣讲会卡片点击（普通用户和高校用户的参加按钮）
const handleLectureClick = (lecture) => {
  // 直接跳转到详情页
  goToLectureDetail(lecture)
}

// 处理高校用户报名按钮点击
const handleRegistrationClick = (lecture, event) => {
  event.stopPropagation() // 阻止事件冒泡，避免触发卡片点击

  if (isRegistrationClosed(lecture)) {
    ElMessage.warning('该宣讲活动已结束，无法报名')
    return
  }

  // 调试：输出用户认证状态信息
  console.log('用户认证状态检查:', {
    userPermission: userPermission.value,
    userPermissionType: typeof userPermission.value,
    userStorePermission: userStore.permission,
    userStorePermissionType: typeof userStore.permission,
    isAuthenticated: userPermission.value === '1',
    name: userStore.name,
    identity: userStore.identity
  })

  // 检查用户认证状态
  // '0'-未认证 '1'-已认证 '2'-审核中
  const isNotAuthenticated = userPermission.value !== '1'

  if (isNotAuthenticated) {
    console.log('用户未认证或审核中，显示认证提醒')
    ElMessageBox.confirm(
      '您还未完成学校认证，认证后才能报名咨询会。是否立即前往管理页面进行认证？',
      '认证提醒',
      {
        confirmButtonText: '前往认证',
        cancelButtonText: '稍后再说',
        type: 'warning'
      }
    ).then(() => {
      // 跳转到高校管理页面
      router.push({
        name: 'UniversityProfile',
        query: { activeMenu: 'profile', scrollToCertification: true }
      }).catch(err => {
        console.error('跳转失败:', err)
        ElMessage.error('跳转失败，请稍后重试')
      })
    }).catch(() => {
      // 用户取消
    })
    return
  }

  console.log('用户已认证，跳转到报名页面')
  // 跳转到高校管理页面的中学在线咨询管理模块，并传递lecture信息
  router.push({
    name: 'UniversityProfile',
    query: { activeMenu: 'lecture', action: 'register', lectureId: lecture.id },
    state: {
      lectureData: {
        id: lecture.id,
        lectureTheme: lecture.lectureTheme,
        lectureTime: lecture.lectureTime,
        startTime: lecture.startTime,
        endTime: lecture.endTime,
        schoolName: lecture.schoolName,
        schoolLogo: lecture.schoolLogo
      }
    }
  }).catch(err => {
    console.error('跳转失败:', err)
    ElMessage.error('跳转失败，请稍后重试')
  })
}

// 跳转到宣讲管理页面
const goToLectureManage = () => {
  router.push({
    name: 'UniversityProfile',
    query: { activeMenu: 'lecture' }
  }).catch(err => {
    console.error('跳转失败:', err)
  })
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
  getPermission() // 获取用户认证状态
  getLectureList()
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

.status-warning {
  background-color: #FFFBE6;
  color: #FAAD14;
  border: 1px solid #FFE58F;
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

/* 高校用户专用：宣讲会操作区域 */
.lecture-actions {
  margin-top: 12px;
  padding-top: 12px;
  border-top: 1px solid #F0F0F0;
  display: flex;
  justify-content: center;
}

.registration-btn {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: #FFFFFF;
  border: none;
  border-radius: 6px;
  padding: 8px 16px;
  font-size: 13px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  min-width: 100px;
  text-align: center;
  box-shadow: 0 2px 4px rgba(255, 120, 0, 0.3);
}

.registration-btn:hover:not(.disabled) {
  background: linear-gradient(135deg, #FF9D4D, #FFB87D);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(255, 120, 0, 0.4);
}

.registration-btn.disabled {
  background: #F5F5F5;
  color: #999999;
  cursor: not-allowed;
  box-shadow: none;
  border: 1px solid #D9D9D9;
}

.registration-btn.disabled:hover {
  transform: none;
  box-shadow: none;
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

  .lecture-list {
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
  }
}

@media (min-width: 1600px) {
  .container {
    max-width: 1500px !important;
    padding: 0 40px;
  }

  .lecture-list {
    gap: 24px;
  }
}

@media (min-width: 1920px) {
  .container {
    max-width: 1600px !important;
    padding: 0 48px;
  }

  .lecture-list {
    gap: 24px;
  }
}

@media (min-width: 2560px) {
  .container {
    max-width: 1800px !important;
    padding: 0 80px;
  }

  .lecture-list {
    gap: 28px;
  }
}

@media (max-width: 1200px) {
  .lecture-list {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 1024px) {
  .lecture-list {
    grid-template-columns: repeat(2, 1fr);
    gap: 14px;
  }
}

@media (max-width: 768px) {
  .container {
    padding: 0 12px;
  }

  .filter-item {
    flex-direction: column;
    gap: 8px;
  }

  .filter-label {
    width: 100%;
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
    padding: 3px 6px;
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

  .filter-options {
    gap: 8px;
  }

  .filter-option {
    padding: 3px 6px;
    font-size: 13px;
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