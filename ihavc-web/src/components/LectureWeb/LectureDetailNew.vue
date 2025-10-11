<template>
  <div class="lecture-detail">
    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <div class="loading-spinner"></div>
      <p>正在加载学校信息...</p>
    </div>

    <!-- 主要内容 -->
    <div v-else class="container">
      <!-- 学校信息卡片 -->
      <div class="school-card">
        <!-- 头部信息 -->
        <div class="school-header">
          <div class="header-content">
            <div class="school-info">
              <img
                class="school-logo"
                src="https://static-data.gaokao.cn/upload/logo/132.jpg"
                :alt="currentSchoolData.schoolData.name + ' Logo'"
              />
              <div class="school-details">
                <div class="title-section">
                  <h1 class="school-name">{{ currentSchoolData.schoolData.name }}</h1>
                  <div class="location-tag">
                    <el-icon><LocationInformation /></el-icon>
                    <span class="location-text">{{ currentSchoolData.schoolData.location }}</span>
                  </div>
                </div>
                <div class="basic-info">
                  <span>{{ currentSchoolData.schoolData.type }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentSchoolData.schoolData.level }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentSchoolData.schoolData.category }}</span>
                </div>
              </div>
            </div>
            <div class="action-buttons">
              <div class="action-item">
                <button
                  class="icon-button"
                  :class="{ active: isFavorite }"
                  @click="toggleFavorite"
                >
                  <el-icon><Star /></el-icon>
                </button>
                <span class="action-label">关注</span>
              </div>
              <div class="action-item">
                <button class="icon-button" @click="handleWebsite">
                  <el-icon><Link /></el-icon>
                </button>
                <span class="action-label">官网</span>
              </div>
            </div>
          </div>

          <!-- 标签区域 -->
          <div class="tags-section">
            <span
              v-for="tag in currentSchoolData.schoolTags"
              :key="tag"
              class="tag"
            >
              {{ tag }}
            </span>
          </div>
        </div>

        <!-- 主要内容区域 -->
        <div class="main-content">
          <!-- 左侧轮播图区域 -->
          <div class="carousel-section">
            <div class="carousel-container">
              <div class="carousel-inner" :style="carouselStyle">
                <div
                  v-for="(slide, index) in currentSchoolData.carouselSlides"
                  :key="index"
                  class="carousel-item"
                >
                  <img
                    class="carousel-image"
                    :src="slide.image"
                    :alt="slide.title"
                  />
                  <div class="slide-label">{{ slide.title }}</div>
                </div>
              </div>

              <!-- 轮播图控制按钮 -->
              <button class="carousel-button prev" @click="prevSlide">
                <el-icon><ArrowLeft /></el-icon>
              </button>
              <button class="carousel-button next" @click="nextSlide">
                <el-icon><ArrowRight /></el-icon>
              </button>

              <!-- 轮播图指示器 -->
              <div class="carousel-indicators">
                <span
                  v-for="(slide, index) in currentSchoolData.carouselSlides"
                  :key="index"
                  class="indicator"
                  :class="{ active: currentSlide === index }"
                  @click="goToSlide(index)"
                ></span>
              </div>
            </div>
          </div>

          <!-- 右侧信息区域 -->
          <div class="info-section">
            <!-- 宣讲统计 -->
            <div class="lecture-stats">
              <div class="stat-card">
                <div class="stat-icon">
                  <el-icon><Calendar /></el-icon>
                  <span class="stat-label">总宣讲场次</span>
                </div>
                <p class="stat-value">{{ totalLectures }}</p>
              </div>
              <div class="stat-card">
                <div class="stat-icon">
                  <el-icon><Clock /></el-icon>
                  <span class="stat-label">下一场宣讲</span>
                </div>
                <p class="stat-value">{{ nextLectureTime }}</p>
              </div>
            </div>

            <!-- 学校基本信息卡片 -->
            <div class="info-cards">
              <div class="info-card">
                <div class="card-icon">
                  <el-icon><Timer /></el-icon>
                  <span class="card-label">建校时间</span>
                </div>
                <p class="card-value">{{ currentSchoolData.schoolData.foundedYear }}</p>
              </div>
              <div class="info-card">
                <div class="card-icon">
                  <el-icon><UserFilled /></el-icon>
                  <span class="card-label">在校学生</span>
                </div>
                <p class="card-value">{{ currentSchoolData.schoolData.studentCount }}</p>
              </div>
              <div class="info-card full-width">
                <div class="card-icon">
                  <el-icon><OfficeBuilding /></el-icon>
                  <span class="card-label">学校地址</span>
                </div>
                <p class="card-value">{{ currentSchoolData.schoolData.address }}</p>
              </div>
            </div>
          </div>
        </div>

        <!-- 联系信息 -->
        <div class="contact-section">
          <div class="contact-item">
            <el-icon><Position /></el-icon>
            <span>学校地址：{{ currentSchoolData.schoolData.address }}</span>
          </div>
          <div class="contact-item">
            <el-icon><ChatDotSquare /></el-icon>
            <div class="website-links">
              <span>官方网址: </span>
              <a :href="currentSchoolData.schoolData.website" target="_blank">{{ currentSchoolData.schoolData.website }}</a>
            </div>
          </div>
          <div class="contact-item">
            <el-icon><Phone /></el-icon>
            <span>联系电话: {{ currentSchoolData.schoolData.phone }}</span>
          </div>
          <div class="contact-item">
            <el-icon><Tickets /></el-icon>
            <span>招生邮箱: {{ currentSchoolData.schoolData.email }}</span>
          </div>
        </div>
      </div>

      <!-- 宣讲安排卡片 -->
      <div class="lecture-card">
        <h2 class="card-title">宣讲安排</h2>

        <!-- 选项卡 -->
        <div class="tabs-section">
          <div class="tabs">
            <button
              class="tab-btn"
              :class="{ active: activeTab === 'upcoming' }"
              @click="setActiveTab('upcoming')"
            >
              即将进行
            </button>
            <button
              class="tab-btn"
              :class="{ active: activeTab === 'past' }"
              @click="setActiveTab('past')"
            >
              已结束
            </button>
          </div>
        </div>

        <!-- 宣讲列表 -->
        <div class="lecture-list">
          <div
            v-for="lecture in displayedLectures"
            :key="lecture.id"
            class="lecture-item"
            :class="{ 'past-lecture': activeTab === 'past' }"
          >
            <div class="lecture-date">
              <div class="date-day">{{ lecture.day }}</div>
              <div class="date-month">{{ lecture.month }}</div>
            </div>
            <div class="lecture-content">
              <div class="lecture-header">
                <h3 class="lecture-title">{{ lecture.title }}</h3>
                <span
                  class="lecture-status"
                  :class="lecture.statusClass"
                >
                  {{ lecture.status }}
                </span>
              </div>
              <div class="lecture-details">
                <div class="detail-item">
                  <el-icon><Clock /></el-icon>
                  <span>{{ lecture.time }}</span>
                </div>
                <div class="detail-item">
                  <el-icon><Position /></el-icon>
                  <span>{{ lecture.location }}</span>
                </div>
                <div class="detail-item">
                  <el-icon><User /></el-icon>
                  <span>主讲人：{{ lecture.speaker }}</span>
                </div>
              </div>
              <div class="lecture-description">
                {{ lecture.description }}
              </div>
              <div class="lecture-actions">
                <button
                  v-if="activeTab === 'upcoming'"
                  class="register-btn"
                  :class="{ registered: lecture.isRegistered }"
                  @click="handleRegister(lecture)"
                >
                  {{ lecture.isRegistered ? '已报名' : '立即报名' }}
                </button>
                <button
                  v-if="activeTab === 'past' && lecture.hasReplay"
                  class="replay-btn"
                  @click="watchReplay(lecture)"
                >
                  观看回放
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <div v-if="displayedLectures.length === 0" class="empty-state">
          <el-icon class="empty-icon"><Calendar /></el-icon>
          <p class="empty-text">
            {{ activeTab === 'upcoming' ? '暂无即将进行的宣讲' : '暂无已结束的宣讲' }}
          </p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'

// 接收路由参数
const props = defineProps({
  id: {
    type: [String, Number],
    required: true
  }
})

const router = useRouter()

// 响应式数据
const isFavorite = ref(false)
const currentSlide = ref(0)
const activeTab = ref('upcoming')
const autoPlayInterval = ref(null)
const loading = ref(true)

// 模拟学校数据库
const schoolsDatabase = ref([
  {
    id: 1,
    name: '华南师范大学附属中学',
    location: '广东广州',
    type: '公办',
    level: '省重点',
    category: '完全中学',
    foundedYear: '1952年',
    studentCount: '3000+',
    address: '广州市天河区中山大道西1号',
    website: 'http://www.hsfz.net.cn',
    phone: '020-38630548',
    email: 'hsfz@scnu.edu.cn',
    tags: ['广东省重点中学', '国家级示范性高中', '华南师范大学附属中学', '省一级学校', '现代教育技术实验学校'],
    carouselSlides: [
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '校园风光'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '教学楼'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '体育场'
      }
    ],
    upcomingLectures: [
      {
        id: 1,
        title: '2024年招生政策解读',
        time: '2024年3月15日 14:00-16:00',
        location: '学校报告厅',
        speaker: '张校长',
        description: '详细介绍我校2024年招生计划、录取分数线、专业设置等重要信息，欢迎家长和学生参加。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '15',
        month: '3月',
        isRegistered: false
      },
      {
        id: 2,
        title: '学科优势介绍会',
        time: '2024年3月20日 19:00-20:30',
        location: '多媒体教室A',
        speaker: '李主任',
        description: '重点介绍我校数学、物理、化学等优势学科的教学特色和竞赛成果。',
        status: '报名中',
        statusClass: 'registering',
        day: '20',
        month: '3月',
        isRegistered: true
      }
    ],
    pastLectures: [
      {
        id: 3,
        title: '高中学习方法分享',
        time: '2024年2月28日 14:00-15:30',
        location: '学校报告厅',
        speaker: '陈老师',
        description: '优秀毕业生分享高中三年的学习方法和心得体会，帮助新生快速适应高中学习。',
        status: '已结束',
        statusClass: 'finished',
        day: '28',
        month: '2月',
        hasReplay: true
      }
    ]
  },
  {
    id: 2,
    name: '石门中学',
    location: '广东佛山',
    type: '公办',
    level: '省重点',
    category: '完全中学',
    foundedYear: '1932年',
    studentCount: '4000+',
    address: '佛山市南海区狮山镇人民西路',
    website: 'http://www.shimenzx.net',
    phone: '0757-85938187',
    email: 'smzx@nanhai.gov.cn',
    tags: ['广东省重点中学', '国家级示范性高中', '佛山市重点中学', '省一级学校'],
    carouselSlides: [
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '石门中学校门'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '实验楼'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '运动场'
      }
    ],
    upcomingLectures: [
      {
        id: 4,
        title: '艺术与人文学科展示',
        time: '2024年3月16日 15:30-17:00',
        location: '艺术中心',
        speaker: '王老师',
        description: '展示我校艺术教育成果，包括音乐、美术、戏剧等社团活动介绍。',
        status: '报名中',
        statusClass: 'registering',
        day: '16',
        month: '3月',
        isRegistered: false
      },
      {
        id: 5,
        title: '国际教育交流项目',
        time: '2024年3月22日 14:00-16:00',
        location: '国际交流中心',
        speaker: '李主任',
        description: '介绍我校与海外学校的交流项目，为学生提供国际化学习机会。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '22',
        month: '3月',
        isRegistered: false
      }
    ],
    pastLectures: [
      {
        id: 6,
        title: '科技创新成果展',
        time: '2024年2月25日 09:00-12:00',
        location: '科技馆',
        speaker: '张老师',
        description: '展示学生在科技创新竞赛中的获奖作品和研究成果。',
        status: '已结束',
        statusClass: 'finished',
        day: '25',
        month: '2月',
        hasReplay: true
      }
    ]
  },
  {
    id: 3,
    name: '佛山市南海中学',
    location: '广东佛山',
    type: '公办',
    level: '省重点',
    category: '完全中学',
    foundedYear: '1913年',
    studentCount: '3500+',
    address: '佛山市南海区桂城街道天佑四路',
    website: 'http://www.nhzx.net',
    phone: '0757-86228522',
    email: 'nhzx@nanhai.gov.cn',
    tags: ['广东省重点中学', '佛山市重点中学', '百年名校', '省一级学校'],
    carouselSlides: [
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '南海中学正门'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '图书馆'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '体育馆'
      }
    ],
    upcomingLectures: [
      {
        id: 7,
        title: '商业与创业洞察',
        time: '2024年3月17日 16:00-17:30',
        location: '学术报告厅',
        speaker: '陈教授',
        description: '邀请知名企业家分享创业经验，为学生提供商业思维培养指导。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '17',
        month: '3月',
        isRegistered: false
      }
    ],
    pastLectures: []
  },
  {
    id: 4,
    name: '顺德一中',
    location: '广东佛山',
    type: '公办',
    level: '省重点',
    category: '完全中学',
    foundedYear: '1911年',
    studentCount: '4500+',
    address: '佛山市顺德区大良街道南国东路',
    website: 'http://www.sdyz.net',
    phone: '0757-22911538',
    email: 'sdyz@shunde.gov.cn',
    tags: ['广东省重点中学', '佛山市重点中学', '百年名校', '国家级示范性高中'],
    carouselSlides: [
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '顺德一中校园'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '教学楼'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '实验室'
      }
    ],
    upcomingLectures: [
      {
        id: 8,
        title: '医学与健康科学概览',
        time: '2024年3月18日 14:30-16:00',
        location: '生物实验室',
        speaker: '刘医生',
        description: '邀请医学专家介绍健康科学知识，为有志于医学事业的学生提供指导。',
        status: '报名中',
        statusClass: 'registering',
        day: '18',
        month: '3月',
        isRegistered: false
      }
    ],
    pastLectures: [
      {
        id: 9,
        title: '科技创新大赛宣讲',
        time: '2024年2月20日 14:00-16:00',
        location: '科技楼',
        speaker: '张教授',
        description: '介绍各类科技创新竞赛，鼓励学生参与科研活动。',
        status: '已结束',
        statusClass: 'finished',
        day: '20',
        month: '2月',
        hasReplay: true
      }
    ]
  },
  {
    id: 5,
    name: '深圳中学',
    location: '广东深圳',
    type: '公办',
    level: '省重点',
    category: '完全中学',
    foundedYear: '1947年',
    studentCount: '5000+',
    address: '深圳市福田区人民北路深中街18号',
    website: 'http://www.shenzhong.net',
    phone: '0755-82222527',
    email: 'szzx@sz.edu.cn',
    tags: ['广东省重点中学', '深圳市重点中学', '国家级示范性高中', '创新实验学校'],
    carouselSlides: [
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '深圳中学大门'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '创新实验室'
      },
      {
        image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
        title: '图书馆'
      }
    ],
    upcomingLectures: [
      {
        id: 10,
        title: '工程与技术未来',
        time: '2024年3月19日 15:00-17:00',
        location: '工程技术中心',
        speaker: '王工程师',
        description: '介绍工程技术领域的发展趋势和职业前景，为理工科学生提供指导。',
        status: '报名中',
        statusClass: 'registering',
        day: '19',
        month: '3月',
        isRegistered: false
      },
      {
        id: 11,
        title: '人工智能与编程思维',
        time: '2024年3月26日 14:00-16:00',
        location: '计算机实验室',
        speaker: '李教授',
        description: '介绍人工智能基础知识和编程思维培养，激发学生对科技的兴趣。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '26',
        month: '3月',
        isRegistered: true
      }
    ],
    pastLectures: [
      {
        id: 12,
        title: '国际升学规划讲座',
        time: '2024年2月15日 19:00-21:00',
        location: '国际部',
        speaker: '陈顾问',
        description: '为有留学意向的学生提供升学规划和申请指导。',
        status: '已结束',
        statusClass: 'finished',
        day: '15',
        month: '2月',
        hasReplay: true
      }
    ]
  }
])

// 当前学校数据
const currentSchoolData = ref({
  schoolData: {},
  schoolTags: [],
  carouselSlides: [],
  upcomingLectures: [],
  pastLectures: []
})

// 计算属性
const carouselStyle = computed(() => {
  return {
    transform: `translateX(-${currentSlide.value * 100}%)`
  }
})

const displayedLectures = computed(() => {
  return activeTab.value === 'upcoming' ? currentSchoolData.value.upcomingLectures : currentSchoolData.value.pastLectures
})

const totalLectures = computed(() => {
  return currentSchoolData.value.upcomingLectures?.length + currentSchoolData.value.pastLectures?.length || 0
})

const nextLectureTime = computed(() => {
  if (currentSchoolData.value.upcomingLectures?.length > 0) {
    const next = currentSchoolData.value.upcomingLectures[0]
    return next.time.split(' ')[1]
  }
  return '暂无'
})

// 方法
const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  ElMessage.success(isFavorite.value ? '已关注' : '已取消关注')
}

const handleWebsite = () => {
  window.open(currentSchoolData.value.schoolData.website, '_blank')
}

const setActiveTab = (tab) => {
  activeTab.value = tab
}

const handleRegister = (lecture) => {
  if (lecture.isRegistered) {
    ElMessage.info('您已报名此宣讲')
  } else {
    lecture.isRegistered = true
    ElMessage.success('报名成功！')
  }
}

const watchReplay = (lecture) => {
  ElMessage.info(`正在打开${lecture.title}的回放...`)
}

// 轮播图方法
const nextSlide = () => {
  currentSlide.value = (currentSlide.value + 1) % currentSchoolData.value.carouselSlides.length
}

const prevSlide = () => {
  currentSlide.value = currentSlide.value === 0 ? currentSchoolData.value.carouselSlides.length - 1 : currentSlide.value - 1
}

const goToSlide = (index) => {
  currentSlide.value = index
}

const startAutoPlay = () => {
  autoPlayInterval.value = setInterval(() => {
    nextSlide()
  }, 5000)
}

const stopAutoPlay = () => {
  if (autoPlayInterval.value) {
    clearInterval(autoPlayInterval.value)
    autoPlayInterval.value = null
  }
}

// 加载学校数据
const loadSchoolData = (schoolId) => {
  loading.value = true

  // 模拟API请求延迟
  setTimeout(() => {
    const school = schoolsDatabase.value.find(s => s.id === parseInt(schoolId))

    if (school) {
      currentSchoolData.value = {
        schoolData: { ...school },
        schoolTags: [...school.tags],
        carouselSlides: [...school.carouselSlides],
        upcomingLectures: [...school.upcomingLectures],
        pastLectures: [...school.pastLectures]
      }
      loading.value = false
      console.log('已加载学校数据:', school.name)
    } else {
      ElMessage.error('未找到该学校信息')
      router.push('/lecture')
      loading.value = false
    }
  }, 500)
}

// 监听路由参数变化
watch(() => props.id, (newId) => {
  if (newId) {
    loadSchoolData(newId)
  }
}, { immediate: true })

onMounted(() => {
  startAutoPlay()
})

onUnmounted(() => {
  stopAutoPlay()
})
</script>

<style scoped>
/* 基础样式 */
.lecture-detail {
  font-family: 'Noto Sans SC', sans-serif;
  background-color: #F7FAFC;
  min-height: 100vh;
}

/* 加载状态 */
.loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 50vh;
  color: #718096;
}

.loading-spinner {
  width: 40px;
  height: 40px;
  border: 4px solid #E2E8F0;
  border-top: 4px solid #4299E1;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-bottom: 16px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 16px;
}

@media (min-width: 640px) {
  .container {
    padding: 24px;
  }
}

@media (min-width: 1024px) {
  .container {
    padding: 32px;
  }
}

/* 学校卡片 */
.school-card {
  background-color: #FFFFFF;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  margin-bottom: 32px;
}

/* 头部信息 */
.school-header {
  padding: 24px;
}

.header-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
  margin-bottom: 16px;
}

@media (min-width: 640px) {
  .header-content {
    flex-direction: row;
    align-items: flex-start;
    justify-content: space-between;
  }
}

.school-info {
  display: flex;
  align-items: flex-start;
  gap: 16px;
}

.school-logo {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  object-fit: cover;
  flex-shrink: 0;
}

.school-details {
  flex: 1;
}

.title-section {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 8px;
  flex-wrap: wrap;
}

.school-name {
  font-size: 24px;
  font-weight: bold;
  color: #1A202C;
  margin: 0;
}

.location-tag {
  display: flex;
  align-items: center;
  padding: 4px 8px;
  background-color: #F7FAFC;
  border-radius: 4px;
  font-size: 14px;
  color: #718096;
}

.basic-info {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 8px;
  font-size: 14px;
  color: #718096;
}

.separator {
  color: #CBD5E0;
}

/* 操作按钮 */
.action-buttons {
  display: flex;
  gap: 24px;
}

.action-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.icon-button {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  border: 1px solid #E2E8F0;
  border-radius: 50%;
  background: transparent;
  color: #718096;
  cursor: pointer;
  transition: all 0.2s ease;
}

.icon-button:hover {
  color: #E53E3E;
}

.icon-button.active {
  color: #E53E3E;
}

.action-label {
  font-size: 12px;
  color: #718096;
}

/* 标签区域 */
.tags-section {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  padding: 4px 10px;
  background-color: #F7FAFC;
  color: #718096;
  font-size: 12px;
  font-weight: 600;
  border-radius: 9999px;
}

/* 主要内容区域 */
.main-content {
  padding: 0 24px 24px;
  display: grid;
  grid-template-columns: 1fr;
  gap: 24px;
}

@media (min-width: 768px) {
  .main-content {
    grid-template-columns: 2fr 1fr;
  }
}

/* 轮播图区域 */
.carousel-section {
  position: relative;
  border-radius: 8px;
  overflow: hidden;
}

.carousel-container {
  position: relative;
  border-radius: 8px;
  overflow: hidden;
  height: 256px;
}

.carousel-inner {
  display: flex;
  height: 100%;
  transition: transform 0.5s ease-in-out;
}

.carousel-item {
  flex: 0 0 100%;
  position: relative;
}

.carousel-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

.slide-label {
  position: absolute;
  bottom: 16px;
  left: 16px;
  padding: 6px 12px;
  background-color: rgba(0, 0, 0, 0.5);
  color: white;
  font-size: 14px;
  border-radius: 9999px;
}

.carousel-button {
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  background-color: rgba(0, 0, 0, 0.5);
  color: white;
  border: none;
  border-radius: 50%;
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.carousel-button:hover {
  background-color: rgba(0, 0, 0, 0.75);
}

.carousel-button.prev {
  left: 8px;
}

.carousel-button.next {
  right: 8px;
}

.carousel-indicators {
  position: absolute;
  bottom: 16px;
  right: 16px;
  display: flex;
  gap: 8px;
}

.indicator {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background-color: white;
  opacity: 0.5;
  cursor: pointer;
  transition: opacity 0.3s ease;
}

.indicator.active {
  opacity: 1;
}

/* 信息区域 */
.info-section {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.lecture-stats {
  display: grid;
  grid-template-columns: 1fr;
  gap: 12px;
}

.stat-card {
  padding: 16px;
  background-color: #F7FAFC;
  border-radius: 8px;
  text-align: center;
}

.stat-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 4px;
  font-size: 14px;
  color: #718096;
  margin-bottom: 8px;
}

.stat-label {
  font-size: 12px;
}

.stat-value {
  font-size: 18px;
  font-weight: bold;
  color: #1A202C;
  margin: 0;
}

/* 信息卡片 */
.info-cards {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 12px;
}

.info-card {
  padding: 12px;
  background-color: #F7FAFC;
  border-radius: 8px;
  text-align: center;
}

.info-card.full-width {
  grid-column: 1 / -1;
}

.card-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 4px;
  font-size: 14px;
  color: #718096;
}

.card-label {
  font-size: 12px;
}

.card-value {
  font-size: 16px;
  font-weight: bold;
  color: #1A202C;
  margin: 8px 0 0;
}

/* 联系信息 */
.contact-section {
  padding: 0 24px 24px;
  display: flex;
  flex-direction: column;
  gap: 12px;
  font-size: 14px;
  color: #718096;
}

.contact-item {
  display: flex;
  align-items: center;
  gap: 8px;
}

.website-links a {
  color: #4299E1;
  text-decoration: none;
}

.website-links a:hover {
  text-decoration: underline;
}

/* 宣讲卡片 */
.lecture-card {
  background-color: #FFFFFF;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  padding: 24px;
}

.card-title {
  font-size: 20px;
  font-weight: bold;
  color: #1A202C;
  margin: 0 0 24px 0;
}

/* 选项卡 */
.tabs-section {
  margin-bottom: 24px;
}

.tabs {
  display: flex;
  gap: 4px;
  border-bottom: 1px solid #E2E8F0;
}

.tab-btn {
  padding: 12px 24px;
  background: none;
  border: none;
  border-bottom: 2px solid transparent;
  color: #718096;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
}

.tab-btn:hover {
  color: #4A5568;
}

.tab-btn.active {
  color: #4299E1;
  border-bottom-color: #4299E1;
}

/* 宣讲列表 */
.lecture-list {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.lecture-item {
  display: flex;
  gap: 16px;
  padding: 20px;
  background-color: #F7FAFC;
  border-radius: 8px;
  border-left: 4px solid transparent;
  transition: all 0.2s ease;
}

.lecture-item:hover {
  background-color: #EDF2F7;
  transform: translateX(4px);
}

.lecture-item.past-lecture {
  opacity: 0.8;
  border-left-color: #CBD5E0;
}

.lecture-item:not(.past-lecture) {
  border-left-color: #4299E1;
}

/* 日期显示 */
.lecture-date {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-width: 60px;
  padding: 8px;
  background: linear-gradient(135deg, #4299E1, #3182CE);
  color: white;
  border-radius: 8px;
  text-align: center;
}

.date-day {
  font-size: 20px;
  font-weight: bold;
  line-height: 1;
}

.date-month {
  font-size: 12px;
  margin-top: 2px;
}

.past-lecture .lecture-date {
  background: linear-gradient(135deg, #718096, #4A5568);
}

/* 宣讲内容 */
.lecture-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.lecture-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
}

.lecture-title {
  font-size: 18px;
  font-weight: 600;
  color: #1A202C;
  margin: 0;
  flex: 1;
}

.lecture-status {
  padding: 4px 12px;
  border-radius: 9999px;
  font-size: 12px;
  font-weight: 600;
  white-space: nowrap;
}

.lecture-status.upcoming {
  background-color: #EBF8FF;
  color: #2B6CB0;
}

.lecture-status.registering {
  background-color: #F0FDF4;
  color: #22543D;
}

.lecture-status.finished {
  background-color: #F7FAFC;
  color: #718096;
}

.lecture-details {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #4A5568;
}

.lecture-description {
  font-size: 14px;
  color: #4A5568;
  line-height: 1.5;
}

.lecture-actions {
  display: flex;
  gap: 12px;
  margin-top: 8px;
}

.register-btn {
  padding: 8px 20px;
  background-color: #4299E1;
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: background-color 0.2s ease;
}

.register-btn:hover:not(.registered) {
  background-color: #3182CE;
}

.register-btn.registered {
  background-color: #48BB78;
  cursor: not-allowed;
}

.replay-btn {
  padding: 8px 20px;
  background-color: #805AD5;
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: background-color 0.2s ease;
}

.replay-btn:hover {
  background-color: #6B46C1;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #718096;
}

.empty-icon {
  font-size: 48px;
  margin-bottom: 16px;
  opacity: 0.5;
}

.empty-text {
  font-size: 16px;
  margin: 0;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
  }

  .action-buttons {
    align-self: flex-end;
  }

  .school-info {
    flex-direction: column;
    text-align: center;
  }

  .title-section {
    flex-direction: column;
    gap: 8px;
  }

  .info-cards {
    grid-template-columns: 1fr;
  }

  .carousel-container {
    height: 200px;
  }

  .lecture-item {
    flex-direction: column;
    text-align: center;
  }

  .lecture-header {
    flex-direction: column;
    gap: 8px;
  }

  .lecture-details {
    align-items: center;
  }
}
</style>