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
                <span class="status-tag" :class="getStatusClass(lecture.status)">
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
                <span class="label">报名截止:</span>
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
import { Close } from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

const router = useRouter()

// 用户状态管理
const mockUserStore = useMockUserStore()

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
const lectureList = ref([
  {
    id: 1,
    schoolName: '华南师范大学附属中学',
    schoolLogo: 'data:image/jpeg;base64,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',
    lectureTheme: '探索STEM职业生涯，开启科学探索之旅',
    format: '线上宣讲',
    lectureTime: '2024年3月15日 14:00',
    target: '高中生',
    deadline: '2024年3月14日 18:00',
    status: '进入',
    city: '广州',
    schoolType: '普通高中',
    nature: '公办',
    tags: ['国家级示范性', '省重点', '示范性高中'],
    level: '国家级示范性'
  },
  {
    id: 2,
    schoolName: '石门中学',
    schoolLogo: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmYn1GDlOJiH4NNLfyqcZVP4h9mqGRnn713w&s',
    lectureTheme: '艺术与人文学科展示，培养创造性思维',
    format: '线下宣讲',
    lectureTime: '2024年3月16日 15:30',
    target: '高中生',
    deadline: '2024年3月15日 20:00',
    status: '报名中',
    city: '佛山',
    schoolType: '完全中学',
    nature: '公办',
    tags: ['国家级示范性', '省重点'],
    level: '国家级示范性'
  },
  {
    id: 3,
    schoolName: '广州市第二中学',
    schoolLogo: 'https://zxxkstatic.zxxk.com/mingxiao/skins/img/more-mx-bg.png',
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
    schoolName: '广州市执信中学',
    schoolLogo: 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657137290964.jpg',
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
    schoolLogo: 'data:image/png;base64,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',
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
    schoolLogo: 'data:image/jpeg;base64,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',
    lectureTheme: '国际教育理念与升学路径规划',
    format: '线上宣讲',
    lectureTime: '2024年3月20日 19:00',
    target: '高中生',
    deadline: '2024年3月19日 23:00',
    status: '报名中',
    city: '广州'
  },
    {
    id: 6,
    schoolName: '深圳外国语学校',
    schoolLogo: 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657141210386.jpg',
    lectureTheme: '国际教育理念与升学路径规划',
    format: '线上宣讲',
    lectureTime: '2024年3月20日 19:00',
    target: '高中生',
    deadline: '2024年3月19日 23:00',
    status: '报名中',
    city: '广州'
  },
{
    id: 6,
    schoolName: '深圳外国语学校',
    schoolLogo: 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657141210386.jpg',
    lectureTheme: '国际教育理念与升学路径规划',
    format: '线上宣讲',
    lectureTime: '2024年3月20日 19:00',
    target: '高中生',
    deadline: '2024年3月19日 23:00',
    status: '报名中',
    city: '广州'
  },
{
    id: 6,
    schoolName: '深圳外国语学校',
    schoolLogo: 'http://img.zxxk.com/2017-2/ZXXKCOM201702171657141210386.jpg',
    lectureTheme: '国际教育理念与升学路径规划',
    format: '线上宣讲',
    lectureTime: '2024年3月20日 19:00',
    target: '高中生',
    deadline: '2024年3月19日 23:00',
    status: '报名中',
    city: '广州'
  },

])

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
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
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

// 检查用户是否为高校用户
const isUniversityUser = () => {
  return mockUserStore.isLoggedIn && mockUserStore.isUniversityRelated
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
  // 如果活动已结束，不能报名
  if (lecture.status === '已结束') {
    return true
  }

  // 如果活动已经开始，不能报名
  if (lecture.status === '进入') {
    return true
  }

  // 只有状态为"报名中"时才能报名
  return lecture.status !== '报名中'
}

// 获取报名按钮文本
const getRegistrationButtonText = (lecture) => {
  switch (lecture.status) {
    case '报名中':
      return '报名咨询会'
    case '进入':
      return '活动进行中'
    case '已结束':
      return '报名已截止'
    default:
      return '报名咨询会'
  }
}

// 获取宣讲会按钮文本
const getLectureButtonText = (lecture) => {
  if (!isUniversityUser()) {
    // 非高校用户显示状态文本
    switch (lecture.status) {
      case '报名中':
        return '即将开始'
      case '进入':
        return '正在进行'
      case '已结束':
        return '已结束'
      default:
        return lecture.status
    }
  } else {
    // 高校用户显示操作文本
    switch (lecture.status) {
      case '报名中':
        return '立即报名'
      case '进入':
        return '进入'
      case '已结束':
        return '已结束'
      default:
        return lecture.status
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

  // 跳转到高校管理页面的中学宣讲模块
  router.push({
    name: 'UniversityProfile',
    query: { tab: 'lecture', action: 'register', lectureId: lecture.id }
  }).catch(err => {
    console.error('跳转失败:', err)
    ElMessage.error('跳转失败，请稍后重试')
  })
}

// 跳转到宣讲管理页面
const goToLectureManage = () => {
  router.push({
    name: 'UniversityManage',
    query: { tab: 'lecture' }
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