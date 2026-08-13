[file name]: school-info.vue
[file content begin]
<template>
  <div class="school-detail">
    <div class="container">
      <!-- 学校信息卡片 -->
      <div class="school-card">
        <!-- 头部信息 -->
        <div class="school-header">
          <div class="header-content">
            <div class="school-info">
              <img
                  class="school-logo"
                  :src="schoolLogo"
                  :alt="schoolName + ' Logo'"
              />
              <div class="school-details">
                <div class="title-section">
                  <h1 class="school-name">{{ schoolName }}</h1>
                  <div class="location-tag">
                    <el-icon><LocationInformation /></el-icon>
                    <span class="location-text">{{ schoolAddress }}</span>
                  </div>
                </div>
                <div class="basic-info">
                  <span>{{ schoolType }}</span>
                  <span class="separator">|</span>
                  <span>{{ schoolNature }}</span>
                  <span class="separator">|</span>
                  <span>{{ schoolLevel }}</span>
                  <span class="separator">|</span>
                  <span>{{ schoolCity }}</span>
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
                <button class="icon-button" @click="handleContact">
                  <el-icon><School /></el-icon>
                </button>
                <span class="action-label">联系学校</span>
              </div>
            </div>
          </div>

          <!-- 标签区域 -->
          <div class="tags-section">
            <span
                v-for="tag in schoolTags"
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
                    v-for="(slide, index) in carouselSlides"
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
                    v-for="(slide, index) in carouselSlides"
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
            <!-- 录取概率区域 -->
            <div class="admission-section">
              <button class="login-button" @click="handleLogin">
                登录查看
              </button>
              <button class="probability-button" @click="showProbability">
                升学概率
              </button>
            </div>

            <!-- 基本信息卡片 -->
            <div class="info-cards">
              <div class="info-card">
                <div class="card-icon">
                  <el-icon><Timer /></el-icon>
                  <span class="card-label">建校时间</span>
                </div>
                <p class="card-value">1952年</p>
              </div>
              <div class="info-card">
                <div class="card-icon">
                  <el-icon><OfficeBuilding /></el-icon>
                  <span class="card-label">占地面积</span>
                </div>
                <p class="card-value">150亩</p>
              </div>
              <div class="info-card full-width">
                <div class="card-icon">
                  <el-icon><UserFilled /></el-icon>
                  <span class="card-label">主管部门</span>
                </div>
                <p class="card-value">广东省教育厅</p>
              </div>
            </div>
          </div>
        </div>

        <!-- 联系信息 -->
        <div class="contact-section">
          <div class="contact-item">
            <el-icon><Position /></el-icon>
            <span>学校地址：广州市天河区中山大道西1号</span>
          </div>
          <div class="contact-item">
            <el-icon><ChatDotSquare /></el-icon>
            <div class="website-links">
              <span>官方网址: </span>
              <a href="http://www.hsfz.net.cn" target="_blank">http://www.hsfz.net.cn</a>
            </div>
          </div>
          <div class="contact-item">
            <el-icon><Phone /></el-icon>
            <span>招生电话: 020-85211139</span>
          </div>
          <div class="contact-item">
            <el-icon><Tickets /></el-icon>
            <span>电子邮箱: hsfz@hsfz.net.cn</span>
          </div>
        </div>
      </div>

      <!-- 基本信息卡片 -->
      <div class="basic-info-card">
        <h2 class="card-title">学校介绍</h2>
        <div class="info-grid">
          <div class="info-item">
            <span class="info-label">学校地址:</span>
            <span class="info-value">广州市天河区中山大道西1号</span>
          </div>
          <div class="info-item">
            <span class="info-label">联系电话:</span>
            <span class="info-value">020-85211139</span>
          </div>
          <div class="info-item">
            <span class="info-label">官方网址:</span>
            <a class="info-link" href="http://www.hsfz.net.cn" target="_blank">http://www.hsfz.net.cn</a>
          </div>
          <div class="info-item">
            <span class="info-label">学校类型:</span>
            <span class="info-value">普通高中</span>
          </div>
          <div class="info-item full-width">
            <span class="info-label">办学理念:</span>
            <span class="info-value">以完整的现代教育塑造高素质的现代人</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRoute } from 'vue-router'
import { getSchoolPublic } from '@/api/public/school'

const route = useRoute()
const schoolName = ref('中学详情')
const schoolLogo = ref('/images/default-university-logo.png')
const schoolAddress = ref('')
const schoolType = ref('普通高中')
const schoolNature = ref('公办')
const schoolLevel = ref('')
const schoolCity = ref('')

const isFavorite = ref(false)
const currentSlide = ref(0)
const autoPlayInterval = ref(null)

// 学校标签数据
const schoolTags = ref([
  '国家级示范性', '省重点', '示范性高中', '科技创新', '理科强校'
])

// 轮播图数据
const carouselSlides = ref([
  {
    image: 'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1000&q=80',
    title: '校园风光'
  },
  {
    image: 'https://images.unsplash.com/photo-1562774053-701939374585?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1000&q=80',
    title: '教学楼'
  },
  {
    image: 'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1000&q=80',
    title: '实验室'
  },
  {
    image: 'https://images.unsplash.com/photo-1588072432836-e10032774350?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1000&q=80',
    title: '图书馆'
  }
])

// 计算属性
const carouselStyle = computed(() => {
  return {
    transform: `translateX(-${currentSlide.value * 100}%)`
  }
})

// 方法
const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  console.log('关注状态:', isFavorite.value ? '已关注' : '未关注')
}

const handleContact = () => {
  console.log('联系学校')
}

const handleLogin = () => {
  console.log('跳转到登录页面')
}

const showProbability = () => {
  console.log('显示升学概率')
}

// 轮播图方法
const nextSlide = () => {
  currentSlide.value = (currentSlide.value + 1) % carouselSlides.value.length
}

const prevSlide = () => {
  currentSlide.value = currentSlide.value === 0 ? carouselSlides.value.length - 1 : currentSlide.value - 1
}

const goToSlide = (index) => {
  currentSlide.value = index
}

const startAutoPlay = () => {
  autoPlayInterval.value = setInterval(() => {
    nextSlide()
  }, 5000) // 5秒自动切换
}

const stopAutoPlay = () => {
  if (autoPlayInterval.value) {
    clearInterval(autoPlayInterval.value)
    autoPlayInterval.value = null
  }
}

onMounted(() => {
  startAutoPlay()
  loadSchoolDetail()
})

const loadSchoolDetail = async () => {
  const id = route.query.id
  if (!id) return
  try {
    const res = await getSchoolPublic(id)
    const data = res.data || res
    if (!data || !data.id) return
    schoolName.value = data.name || schoolName.value
    schoolLogo.value = data.logo || schoolLogo.value
    schoolAddress.value = data.address || data.city || ''
    schoolType.value = data.schoolType || schoolType.value
    schoolNature.value = data.nature || schoolNature.value
    schoolLevel.value = data.level || schoolLevel.value
    schoolCity.value = data.city || schoolCity.value
    const tags = [data.level, ...(data.labels || [])].filter(Boolean)
    if (tags.length) {
      schoolTags.value = tags
    }
  } catch (error) {
    console.error('加载中学详情失败:', error)
  }
}

onUnmounted(() => {
  stopAutoPlay()
})
</script>

<style scoped>
/* 基础样式 */
.school-detail {
  font-family: 'Noto Sans SC', sans-serif;
  background-color: #F7FAFC;
  min-height: 100vh;
}

.dark-mode {
  background-color: #1A202C;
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

.dark-mode .school-card {
  background-color: #2D3748;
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
}

.school-name {
  font-size: 24px;
  font-weight: bold;
  color: #1A202C;
  margin: 0;
}

.dark-mode .school-name {
  color: #EDF2F7;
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

.dark-mode .location-tag {
  background-color: #4A5568;
  color: #A0AEC0;
}

.basic-info {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 8px;
  font-size: 14px;
  color: #718096;
}

.dark-mode .basic-info {
  color: #A0AEC0;
}

.separator {
  color: #CBD5E0;
}

.dark-mode .separator {
  color: #4A5568;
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

.dark-mode .icon-button {
  border-color: #4A5568;
  color: #A0AEC0;
}

.icon-button:hover {
  color: #E53E3E;
}

.dark-mode .icon-button:hover {
  color: #FC8181;
}

.icon-button.active {
  color: #E53E3E;
}

.action-label {
  font-size: 12px;
  color: #718096;
}

.dark-mode .action-label {
  color: #A0AEC0;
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

.dark-mode .tag {
  background-color: #4A5568;
  color: #A0AEC0;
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

.indicator:hover {
  opacity: 0.8;
}

/* 信息区域 */
.info-section {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.admission-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px;
  background-color: #F7FAFC;
  border-radius: 8px;
}

.dark-mode .admission-section {
  background-color: #4A5568;
}

.login-button {
  padding: 8px 16px;
  background-color: #E53E3E;
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 600;
  cursor: pointer;
  transition: background-color 0.2s ease;
}

.login-button:hover {
  background-color: #C53030;
}

.probability-button {
  color: #E53E3E;
  background: none;
  border: none;
  font-weight: 600;
  cursor: pointer;
}

.dark-mode .probability-button {
  color: #FC8181;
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

.dark-mode .info-card {
  background-color: #4A5568;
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

.dark-mode .card-icon {
  color: #A0AEC0;
}

.card-label {
  font-size: 12px;
}

.card-value {
  font-size: 18px;
  font-weight: bold;
  color: #1A202C;
  margin: 8px 0 0;
}

.dark-mode .card-value {
  color: #EDF2F7;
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

.dark-mode .contact-section {
  color: #A0AEC0;
}

.contact-item {
  display: flex;
  align-items: center;
  gap: 8px;
}

.website-links {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.website-links a {
  color: #4299E1;
  text-decoration: none;
}

.website-links a:hover {
  text-decoration: underline;
}

.help-icon {
  cursor: pointer;
  opacity: 0.7;
}

.help-icon:hover {
  opacity: 1;
}

/* 基本信息卡片 */
.basic-info-card {
  background-color: #FFFFFF;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  padding: 24px;
}

.dark-mode .basic-info-card {
  background-color: #2D3748;
}

.card-title {
  font-size: 20px;
  font-weight: bold;
  color: #1A202C;
  margin: 0 0 16px 0;
}

.dark-mode .card-title {
  color: #EDF2F7;
}

.info-grid {
  display: grid;
  grid-template-columns: 1fr;
  gap: 16px;
}

@media (min-width: 768px) {
  .info-grid {
    grid-template-columns: 1fr 1fr;
    gap-x: 32px;
    gap-y: 16px;
  }
}

.info-item {
  display: flex;
  gap: 8px;
}

.info-item.full-width {
  grid-column: 1 / -1;
}

.info-label {
  font-weight: 600;
  color: #718096;
  min-width: 80px;
  flex-shrink: 0;
}

.dark-mode .info-label {
  color: #A0AEC0;
}

.info-value {
  color: #1A202C;
}

.dark-mode .info-value {
  color: #EDF2F7;
}

.info-link {
  color: #4299E1;
  text-decoration: none;
}

.info-link:hover {
  text-decoration: underline;
}

/* Material Icons 样式 */
.material-symbols-outlined {
  font-variation-settings:
      'FILL' 0,
      'wght' 400,
      'GRAD' 0,
      'opsz' 24;
  font-size: 18px;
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

  .carousel-button {
    width: 32px;
    height: 32px;
  }

  .carousel-button .material-symbols-outlined {
    font-size: 16px;
  }
}
</style>
[file content end]