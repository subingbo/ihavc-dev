<template>
  <div class="university-detail">
    <div class="container">
      <!-- 学校信息卡片 -->
      <div class="university-card">
        <!-- 头部信息 -->
        <div class="university-header">
          <div class="header-content">
            <div class="university-info">
              <img
                  class="university-logo"
                  src="https://static-data.gaokao.cn/upload/logo/132.jpg"
                  alt="复旦大学 Logo"
              />
              <div class="university-details">
                <div class="title-section">
                  <h1 class="university-name">复旦大学</h1>
                  <div class="location-tag">
                    <el-icon><LocationInformation /></el-icon>
                    <span class="location-text">上海杨浦区</span>
                  </div>
                </div>
                <div class="basic-info">
                  <span>本科</span>
                  <span class="separator">|</span>
                  <span>公办</span>
                  <span class="separator">|</span>
                  <span>综合类</span>
                  <span class="separator">|</span>
                  <span>教育部</span>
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
                <button class="icon-button" @click="handleGraduateExam">
                  <el-icon><School /></el-icon>
                </button>
                <span class="action-label">学校考研</span>
              </div>
            </div>
          </div>

          <!-- 标签区域 -->
          <div class="tags-section">
            <span
                v-for="tag in universityTags"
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
                录取概率
              </button>
            </div>

            <!-- 基本信息卡片 -->
            <div class="info-cards">
              <div class="info-card">
                <div class="card-icon">
                  <el-icon><Timer /></el-icon>
                  <span class="card-label">建校时间</span>
                </div>
                <p class="card-value">1905年</p>
              </div>
              <div class="info-card">
                <div class="card-icon">
                  <el-icon><OfficeBuilding /></el-icon>
                  <span class="card-label">占地面积</span>
                </div>
                <p class="card-value">3616亩</p>
              </div>
              <div class="info-card full-width">
                <div class="card-icon">
                  <el-icon><UserFilled /></el-icon>
                  <span class="card-label">主管部门</span>
                </div>
                <p class="card-value">教育部</p>
              </div>
            </div>
          </div>
        </div>

        <!-- 联系信息 -->
        <div class="contact-section">
          <div class="contact-item">
            <el-icon><Position /></el-icon>
            <span>学校地址：上海市杨浦区邯郸路220号</span>
          </div>
          <div class="contact-item">
            <el-icon><ChatDotSquare /></el-icon>
            <div class="website-links">
              <span>官方网址: </span>
              <a href="https://ao.fudan.edu.cn/" target="_blank">https://ao.fudan.edu.cn/</a>
              <a href="https://www.fudan.edu.cn" target="_blank">https://www.fudan.edu.cn</a>
            </div>
          </div>
          <div class="contact-item">
            <el-icon><Phone /></el-icon>
            <span>招生电话: 021-55566668</span>
          </div>
          <div class="contact-item">
            <el-icon><Tickets /></el-icon>
            <span>电子邮箱: admission@fudan.edu.cn</span>
          </div>
        </div>
      </div>

      <!-- 基本信息卡片 -->
      <div class="basic-info-card">
        <!-- Tab栏 -->
        <div class="tab-container">
          <div
            v-for="tab in tabs"
            :key="tab.id"
            :class="['tab-item', { active: activeTab === tab.id }]"
            @click="setActiveTab(tab.id)"
          >
            {{ tab.name }}
          </div>
        </div>

        <!-- Tab内容区域 -->
        <div class="tab-content">
          <!-- 学校介绍Tab -->
          <div v-if="activeTab === 'introduction'" class="tab-pane">
            <div class="info-grid">
              <div class="info-item">
                <span class="info-label">学校地址:</span>
                <span class="info-value">上海市杨浦区邯郸路220号</span>
              </div>
              <div class="info-item">
                <span class="info-label">联系电话:</span>
                <span class="info-value">021-65642222</span>
              </div>
              <div class="info-item">
                <span class="info-label">官方网址:</span>
                <a class="info-link" href="https://www.fudan.edu.cn" target="_blank">https://www.fudan.edu.cn</a>
              </div>
              <div class="info-item">
                <span class="info-label">招生网址:</span>
                <a class="info-link" href="http://www.ao.fudan.edu.cn" target="_blank">http://www.ao.fudan.edu.cn</a>
              </div>
              <div class="info-item full-width">
                <span class="info-label">办学理念:</span>
                <span class="info-value">博学而笃志，切问而近思</span>
              </div>
            </div>
          </div>

          <!-- 二级学院Tab -->
          <div v-if="activeTab === 'colleges'" class="tab-pane">
            <div class="colleges-grid">
              <div
                v-for="college in colleges"
                :key="college.id"
                class="college-card"
                @click="handleCollegeClick(college)"
              >
                <div class="college-icon">
                  <el-icon><OfficeBuilding /></el-icon>
                </div>
                <h3 class="college-name">{{ college.name }}</h3>
                <p class="college-description">{{ college.description }}</p>
                <div class="college-tags">
                  <span
                    v-for="tag in college.tags"
                    :key="tag"
                    class="college-tag"
                  >
                    {{ tag }}
                  </span>
                </div>
              </div>
            </div>
          </div>

          <!-- 相关直播Tab -->
          <div v-if="activeTab === 'streams'" class="tab-pane">
            <div class="streams-grid">
              <RecommendedStreamCard
                v-for="stream in relatedStreams"
                :key="stream.id"
                :stream="stream"
                @click="handleStreamClick"
              />
            </div>
            <div v-if="relatedStreams.length === 0" class="empty-state">
              <div class="empty-icon">📺</div>
              <p class="empty-text">暂无相关直播内容</p>
              <p class="empty-desc">请稍后查看更多精彩直播</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue'
import router from '../../router'
import RecommendedStreamCard from '../../components/BriefingWeb/RecommendedStreamCard.vue'

const isFavorite = ref(false)
const currentSlide = ref(0)
const autoPlayInterval = ref(null)
const activeTab = ref('introduction')

// Tab数据
const tabs = ref([
  { id: 'introduction', name: '学校介绍' },
  { id: 'colleges', name: '二级学院' },
  { id: 'streams', name: '相关直播' }
])

// 学校标签数据
const universityTags = ref([
  '985', '211', '双一流', '强基计划', 'C9', '101计划', '医药双雄', '华东五虎'
])

// 轮播图数据
const carouselSlides = ref([
  {
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
    title: '校园风光'
  },
  {
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614363_3265_thumb.jpg',
    title: '校园风光'
  },
  {
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614343_6931_thumb.jpg',
    title: '校园生活'
  },
  {
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614363_4626_thumb.jpg',
    title: '校园风光'
  }
])

// 二级学院数据
const colleges = ref([
  {
    id: 1,
    name: '计算机科学学院',
    description: '培养计算机科学与技术领域的高级专门人才，涵盖人工智能、软件工程等专业方向。',
    tags: ['人工智能', '软件工程', '数据科学', '计算机科学']
  },
  {
    id: 2,
    name: '医学院',
    description: '致力于培养医学领域的精英人才，拥有完善的临床医学和基础医学教育体系。',
    tags: ['临床医学', '基础医学', '药学', '护理学']
  },
  {
    id: 3,
    name: '经济学院',
    description: '培养经济学理论和实践相结合的高素质人才，涵盖金融、贸易、经济管理等领域。',
    tags: ['经济学', '金融学', '国际贸易', '经济管理']
  },
  {
    id: 4,
    name: '文学院',
    description: '传承中华优秀传统文化，培养人文社科领域的复合型人才。',
    tags: ['中国语言文学', '历史学', '哲学', '新闻传播']
  },
  {
    id: 5,
    name: '法学院',
    description: '培养具备扎实法律基础和实务能力的法律专业人才。',
    tags: ['法学', '政治学', '社会学', '行政管理']
  },
  {
    id: 6,
    name: '管理学院',
    description: '培养具有国际视野和创新精神的管理精英，涵盖工商管理等专业。',
    tags: ['工商管理', '市场营销', '人力资源管理', '会计学']
  }
])

// 相关直播数据
const relatedStreams = ref([
  {
    id: 1,
    title: '复旦大学2025年招生宣讲会',
    institution: '复旦大学',
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg',
    status: '直播中',
    statusText: '直播中'
  },
  {
    id: 2,
    title: '计算机科学学院专业介绍',
    institution: '复旦大学',
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614363_3265_thumb.jpg',
    status: '即将开始',
    statusText: '即将开始'
  },
  {
    id: 3,
    title: '医学院研究生招生说明会',
    institution: '复旦大学',
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614343_6931_thumb.jpg',
    status: '预约中',
    statusText: '预约中'
  },
  {
    id: 4,
    title: '经济学院就业前景分析',
    institution: '复旦大学',
    image: 'https://static-data.gaokao.cn/upload/school/20241126/1732614363_4626_thumb.jpg',
    status: '回放',
    statusText: '回放'
  }
])

// 计算属性
const carouselStyle = computed(() => {
  return {
    transform: `translateX(-${currentSlide.value * 100}%)`
  }
})

// 方法
const setActiveTab = (tabId) => {
  activeTab.value = tabId
  console.log('切换到Tab:', tabId)
}

const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  console.log('关注状态:', isFavorite.value ? '已关注' : '未关注')
}

const handleGraduateExam = () => {
  console.log('查看学校考研信息')
}

const handleLogin = () => {
  console.log('跳转到登录页面')
}

const showProbability = () => {
  console.log('显示录取概率')
}

const showPopularityHelp = () => {
  console.log('显示人气值说明')
}

const handleCollegeClick = (college) => {
  console.log('点击学院:', college.name)
}

const handleStreamClick = (stream) => {
  console.log('点击直播:', stream.title)
  // 跳转到直播详情页
  router.push({
    name: 'LiveStreamDetail',
    params: {
      id: stream.id
    }
  })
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
  console.log('UniversityDetail 组件已挂载')
})

onUnmounted(() => {
  stopAutoPlay()
})
</script>

<style scoped>
/* 基础样式 */
.university-detail {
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
.university-card {
  background-color: #FFFFFF;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  margin-bottom: 32px;
}

.dark-mode .university-card {
  background-color: #2D3748;
}

/* 头部信息 */
.university-header {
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

.university-info {
  display: flex;
  align-items: flex-start;
  gap: 16px;
}

.university-logo {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  object-fit: cover;
  flex-shrink: 0;
}

.university-details {
  flex: 1;
}

.title-section {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 8px;
}

.university-name {
  font-size: 24px;
  font-weight: bold;
  color: #1A202C;
  margin: 0;
}

.dark-mode .university-name {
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
}

.dark-mode .basic-info-card {
  background-color: #2D3748;
}

/* Tab栏样式 */
.tab-container {
  display: flex;
  border-bottom: 2px solid #F7FAFC;
  margin-bottom: 24px;
}

.dark-mode .tab-container {
  border-bottom-color: #4A5568;
}

.tab-item {
  padding: 16px 24px;
  font-size: 16px;
  font-weight: 600;
  color: #718096;
  cursor: pointer;
  transition: all 0.2s ease;
  border-bottom: 3px solid transparent;
  position: relative;
  background: transparent;
}

.dark-mode .tab-item {
  color: #A0AEC0;
}

.tab-item:hover {
  color: #4299E1;
}

.dark-mode .tab-item:hover {
  color: #63B3ED;
}

.tab-item.active {
  color: #4299E1;
  border-bottom-color: #4299E1;
}

.dark-mode .tab-item.active {
  color: #63B3ED;
  border-bottom-color: #63B3ED;
}

/* Tab内容区域 */
.tab-content {
  padding: 0 24px 24px;
}

.tab-pane {
  animation: fadeIn 0.3s ease-in-out;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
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

/* 二级学院样式 */
.colleges-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 24px;
}

.college-card {
  background-color: #F7FAFC;
  border-radius: 12px;
  padding: 24px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 2px solid transparent;
}

.dark-mode .college-card {
  background-color: #4A5568;
}

.college-card:hover {
  border-color: #4299E1;
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
}

.college-icon {
  width: 60px;
  height: 60px;
  background: linear-gradient(45deg, #4299E1, #667EEA);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 16px;
  color: white;
  font-size: 24px;
}

.college-name {
  font-size: 18px;
  font-weight: bold;
  color: #1A202C;
  margin: 0 0 12px 0;
}

.dark-mode .college-name {
  color: #EDF2F7;
}

.college-description {
  font-size: 14px;
  color: #718096;
  line-height: 1.6;
  margin-bottom: 16px;
}

.dark-mode .college-description {
  color: #A0AEC0;
}

.college-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.college-tag {
  padding: 4px 12px;
  background-color: #E6FFFA;
  color: #319795;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
}

.dark-mode .college-tag {
  background-color: #2D3748;
  color: #4FD1C5;
}

/* 相关直播样式 */
.streams-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
}

.stream-item {
  cursor: pointer;
}

/* 空状态样式 */
.empty-state {
  grid-column: 1 / -1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
}

.empty-icon {
  font-size: 48px;
  margin-bottom: 16px;
  opacity: 0.6;
}

.empty-text {
  font-size: 18px;
  font-weight: 500;
  color: #333;
  margin: 0 0 8px 0;
}

.dark-mode .empty-text {
  color: #EDF2F7;
}

.empty-desc {
  font-size: 14px;
  color: #666;
  margin: 0;
}

.dark-mode .empty-desc {
  color: #A0AEC0;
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

  .university-info {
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

  .tab-container {
    overflow-x: auto;
  }

  .tab-item {
    padding: 12px 16px;
    font-size: 14px;
    white-space: nowrap;
  }

  .colleges-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .college-card {
    padding: 20px;
  }

  .streams-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }
}

@media (max-width: 480px) {
  .tab-item {
    padding: 10px 14px;
    font-size: 13px;
  }

  .college-card {
    padding: 16px;
  }

  .college-icon {
    width: 50px;
    height: 50px;
    font-size: 20px;
  }

  .college-name {
    font-size: 16px;
  }

  .college-description {
    font-size: 13px;
  }
}
</style>