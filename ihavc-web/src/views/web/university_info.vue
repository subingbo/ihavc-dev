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
                  :src="universityLogo"
                  :alt="universityName + ' Logo'"
              />
              <div class="university-details">
                <div class="title-section">
                  <h1 class="university-name">{{ universityName }}</h1>
                  <div class="location-tag">
                    <el-icon><LocationInformation /></el-icon>
                    <span class="location-text">{{ universityAddress }}</span>
                  </div>
                </div>
                <div class="basic-info">
                  <span>{{ universityLevel }}</span>
                  <span class="separator">|</span>
                  <span>{{ universitySchoolType }}</span>
                  <span class="separator">|</span>
                  <span>{{ universityType }}</span>
                  <span class="separator">|</span>
                  <span>{{ universityDepartment }}</span>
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

          <!-- 招生信息Tab -->
          <div v-if="activeTab === 'admission'" class="tab-pane">
            <div class="admission-content">
              <div class="admission-overview">
                <h3 class="section-title">招生概况</h3>
                <div class="overview-grid">
                  <div class="overview-item">
                    <div class="overview-icon">🎓</div>
                    <div class="overview-info">
                      <h4>2024年招生规模</h4>
                      <p class="overview-value">本科生 3,500人</p>
                      <p class="overview-desc">其中上海本地招生约30%</p>
                    </div>
                  </div>
                  <div class="overview-item">
                    <div class="overview-icon">📚</div>
                    <div class="overview-info">
                      <h4>招生专业</h4>
                      <p class="overview-value">73个本科专业</p>
                      <p class="overview-desc">涵盖11个学科门类</p>
                    </div>
                  </div>
                  <div class="overview-item">
                    <div class="overview-icon">🌍</div>
                    <div class="overview-info">
                      <h4>国际学生</h4>
                      <p class="overview-value">3,000余人</p>
                      <p class="overview-desc">来自120+国家和地区</p>
                    </div>
                  </div>
                </div>
              </div>

              <div class="admission-process">
                <h3 class="section-title">招生流程</h3>
                <div class="process-timeline">
                  <div class="process-item">
                    <div class="process-number">1</div>
                    <div class="process-content">
                      <h4>高考报名</h4>
                      <p>参加全国普通高等学校招生统一考试</p>
                      <span class="process-time">6月7日-9日</span>
                    </div>
                  </div>
                  <div class="process-item">
                    <div class="process-number">2</div>
                    <div class="process-content">
                      <h4>成绩公布</h4>
                      <p>高考成绩及各批次录取控制分数线公布</p>
                      <span class="process-time">6月下旬</span>
                    </div>
                  </div>
                  <div class="process-item">
                    <div class="process-number">3</div>
                    <div class="process-content">
                      <h4>志愿填报</h4>
                      <p>根据成绩和兴趣填报复旦大学志愿</p>
                      <span class="process-time">6月底-7月初</span>
                    </div>
                  </div>
                  <div class="process-item">
                    <div class="process-number">4</div>
                    <div class="process-content">
                      <h4>录取工作</h4>
                      <p>各批次录取工作陆续进行</p>
                      <span class="process-time">7月-8月</span>
                    </div>
                  </div>
                </div>
              </div>

              <div class="admission-majors">
                <h3 class="section-title">热门专业</h3>
                <div class="majors-grid">
                  <div class="major-card">
                    <div class="major-icon">💻</div>
                    <h4>计算机科学与技术</h4>
                    <p class="major-desc">人工智能、软件开发等方向</p>
                    <div class="major-stats">
                      <span class="stat-item">录取率: 8%</span>
                      <span class="stat-item">平均分: 680+</span>
                    </div>
                  </div>
                  <div class="major-card">
                    <div class="major-icon">🏥</div>
                    <h4>临床医学</h4>
                    <p class="major-desc">八年制本博连读</p>
                    <div class="major-stats">
                      <span class="stat-item">录取率: 6%</span>
                      <span class="stat-item">平均分: 685+</span>
                    </div>
                  </div>
                  <div class="major-card">
                    <div class="major-icon">💰</div>
                    <h4>金融学</h4>
                    <p class="major-desc">国际金融、投资学等方向</p>
                    <div class="major-stats">
                      <span class="stat-item">录取率: 10%</span>
                      <span class="stat-item">平均分: 675+</span>
                    </div>
                  </div>
                  <div class="major-card">
                    <div class="major-icon">🧪</div>
                    <h4>生命科学</h4>
                    <p class="major-desc">生物技术、基因工程等</p>
                    <div class="major-stats">
                      <span class="stat-item">录取率: 12%</span>
                      <span class="stat-item">平均分: 670+</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 招生政策Tab -->
          <div v-if="activeTab === 'policy'" class="tab-pane">
            <div class="policy-content">
              <div class="policy-section">
                <h3 class="section-title">基本政策</h3>
                <div class="policy-cards">
                  <div class="policy-card">
                    <div class="policy-header">
                      <div class="policy-icon">📋</div>
                      <h4>招生原则</h4>
                    </div>
                    <div class="policy-body">
                      <ul>
                        <li>公平竞争、公正选拔、公开程序</li>
                        <li>德智体美劳全面考核、综合评价</li>
                        <li>择优录取</li>
                      </ul>
                    </div>
                  </div>
                  <div class="policy-card">
                    <div class="policy-header">
                      <div class="policy-icon">🎯</div>
                      <h4>录取规则</h4>
                    </div>
                    <div class="policy-body">
                      <ul>
                        <li>按考生投档成绩从高到低排序录取</li>
                        <li>专业志愿间不设级差</li>
                        <li>认可省级招办的政策性加分</li>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>

              <div class="policy-section">
                <h3 class="section-title">特殊政策</h3>
                <div class="special-policies">
                  <div class="special-policy">
                    <div class="policy-badge">强基计划</div>
                    <h4>基础学科拔尖学生培养计划</h4>
                    <p>选拔培养有志于服务国家重大战略需求且综合素质优秀或基础学科拔尖的学生。招生专业包括数学、物理、化学、生物等基础学科。</p>
                    <div class="policy-features">
                      <span class="feature-tag">本博衔接</span>
                      <span class="feature-tag">小班化教学</span>
                      <span class="feature-tag">导师制</span>
                    </div>
                  </div>
                  <div class="special-policy">
                    <div class="policy-badge">综合评价</div>
                    <h4>上海市综合评价录取改革试点</h4>
                    <p>面向上海市考生，基于统一高考成绩、学业水平考试成绩、学校测试成绩进行综合评价录取。</p>
                    <div class="policy-features">
                      <span class="feature-tag">高考成绩85%</span>
                      <span class="feature-tag">校测成绩15%</span>
                      <span class="feature-tag">多元评价</span>
                    </div>
                  </div>
                  <div class="special-policy">
                    <div class="policy-badge">专项计划</div>
                    <h4>高校专项计划</h4>
                    <p>面向农村和贫困地区学生的专项招生计划，促进教育公平，让更多农村学生有机会进入重点大学。</p>
                    <div class="policy-features">
                      <span class="feature-tag">降分录取</span>
                      <span class="feature-tag">定向招生</span>
                      <span class="feature-tag">单独划线</span>
                    </div>
                  </div>
                </div>
              </div>

              <div class="policy-section">
                <h3 class="section-title">奖助政策</h3>
                <div class="scholarship-grid">
                  <div class="scholarship-card">
                    <div class="scholarship-header">
                      <div class="scholarship-icon">🏆</div>
                      <div class="scholarship-info">
                        <h4>国家奖学金</h4>
                        <p class="scholarship-amount">8,000元/年</p>
                      </div>
                    </div>
                    <p class="scholarship-desc">奖励特别优秀的学生，比例约为2%</p>
                  </div>
                  <div class="scholarship-card">
                    <div class="scholarship-header">
                      <div class="scholarship-icon">🎖️</div>
                      <div class="scholarship-info">
                        <h4>国家励志奖学金</h4>
                        <p class="scholarship-amount">5,000元/年</p>
                      </div>
                    </div>
                    <p class="scholarship-desc">资助品学兼优的家庭经济困难学生</p>
                  </div>
                  <div class="scholarship-card">
                    <div class="scholarship-header">
                      <div class="scholarship-icon">📚</div>
                      <div class="scholarship-info">
                        <h4>国家助学金</h4>
                        <p class="scholarship-amount">2,000-4,000元/年</p>
                      </div>
                    </div>
                    <p class="scholarship-desc">资助家庭经济困难学生完成学业</p>
                  </div>
                  <div class="scholarship-card">
                    <div class="scholarship-header">
                      <div class="scholarship-icon">💼</div>
                      <div class="scholarship-info">
                        <h4>勤工助学</h4>
                        <p class="scholarship-amount">800-1,500元/月</p>
                      </div>
                    </div>
                    <p class="scholarship-desc">校内岗位，助力学生自立自强</p>
                  </div>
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
import { useRoute } from 'vue-router'
import router from '../../router'
import RecommendedStreamCard from '../../components/BriefingWeb/RecommendedStreamCard.vue'
import streamsData from '../../data/streams.json'
import { getUniversityPublic } from '@/api/public/university'
import { listCollegePublic } from '@/api/public/college'

const route = useRoute()
const universityName = ref('高校详情')
const universityLogo = ref('/images/default-university-logo.png')
const universityAddress = ref('')
const universityLevel = ref('本科')
const universitySchoolType = ref('公办')
const universityType = ref('综合类')
const universityDepartment = ref('')

const isFavorite = ref(false)
const currentSlide = ref(0)
const autoPlayInterval = ref(null)
const activeTab = ref('introduction')

// Tab数据
const tabs = ref([
  { id: 'introduction', name: '学校介绍' },
  { id: 'colleges', name: '二级学院' },
  { id: 'admission', name: '招生信息' },
  { id: 'policy', name: '招生政策' },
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

// 相关直播数据（从JSON数据中筛选与当前学校相关的直播）
const relatedStreams = computed(() => {
  return streamsData.streams
    .filter(stream => stream.institution === '复旦大学')
    .slice(0, 4)
    .map(stream => ({
      id: stream.id,
      title: stream.title,
      institution: stream.institution,
      image: stream.image,
      status: stream.status,
      statusText: stream.status
    }))
})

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
  loadUniversityDetail()
})

const loadUniversityDetail = async () => {
  const id = route.query.id
  if (!id) return
  try {
    const res = await getUniversityPublic(id)
    const data = res.data || res
    if (!data || !data.id) return
    universityName.value = data.name || universityName.value
    universityLogo.value = data.logo || universityLogo.value
    universityAddress.value = data.address || data.province || ''
    universityLevel.value = data.eucationalLevel || universityLevel.value
    universitySchoolType.value = data.universityType || universitySchoolType.value
    universityType.value = data.professionalType ? (String(data.professionalType).endsWith('类') ? data.professionalType : data.professionalType + '类') : universityType.value
    universityDepartment.value = data.department || universityDepartment.value
    const tags = [...(data.characteristics || []), ...(data.label || [])].filter(Boolean)
    if (tags.length) {
      universityTags.value = tags
    }
    try {
      const collegeRes = await listCollegePublic({ universityId: data.id, pageNum: 1, pageSize: 50 })
      const collegeRows = collegeRes.rows || []
      if (collegeRows.length) {
        colleges.value = collegeRows.map(c => ({
          id: c.collegeId,
          name: c.collegeName,
          description: c.collegeIntroduction || '暂无简介',
          tags: c.advancedSubject ? String(c.advancedSubject).split(/[,，]/) : []
        }))
      }
    } catch (e) {
      console.error('加载学院列表失败:', e)
    }
  } catch (error) {
    console.error('加载高校详情失败:', error)
  }
}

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
  color: #ff6600;
}

.dark-mode .tab-item:hover {
  color: #ff9933;
}

.tab-item.active {
  color: #ff6600;
  border-bottom-color: #ff6600;
}

.dark-mode .tab-item.active {
  color: #ff9933;
  border-bottom-color: #ff9933;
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
  border-color: #ff6600;
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
}

.college-icon {
  width: 60px;
  height: 60px;
  background: linear-gradient(45deg, #ff6600, #ff9933);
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
  background-color: #fff3e6;
  color: #ff6600;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
}

.dark-mode .college-tag {
  background-color: #2D3748;
  color: #ff9933;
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

/* 招生信息样式 */
.admission-content {
  display: flex;
  flex-direction: column;
  gap: 32px;
}

.section-title {
  font-size: 20px;
  font-weight: bold;
  color: #1A202C;
  margin-bottom: 20px;
  padding-bottom: 8px;
  border-bottom: 2px solid #ff6600;
}

.dark-mode .section-title {
  color: #EDF2F7;
  border-bottom-color: #ff9933;
}

.overview-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 24px;
}

.overview-item {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  padding: 24px;
  background-color: #F7FAFC;
  border-radius: 12px;
  border-left: 4px solid #ff6600;
}

.dark-mode .overview-item {
  background-color: #4A5568;
}

.overview-icon {
  font-size: 40px;
  line-height: 1;
}

.overview-info h4 {
  font-size: 16px;
  font-weight: 600;
  color: #1A202C;
  margin: 0 0 8px 0;
}

.dark-mode .overview-info h4 {
  color: #EDF2F7;
}

.overview-value {
  font-size: 18px;
  font-weight: bold;
  color: #ff6600;
  margin: 0 0 4px 0;
}

.dark-mode .overview-value {
  color: #ff9933;
}

.overview-desc {
  font-size: 14px;
  color: #718096;
  margin: 0;
}

.dark-mode .overview-desc {
  color: #A0AEC0;
}

/* 流程时间线 */
.process-timeline {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.process-item {
  display: flex;
  align-items: flex-start;
  gap: 20px;
  padding: 24px;
  background-color: #F7FAFC;
  border-radius: 12px;
  position: relative;
}

.dark-mode .process-item {
  background-color: #4A5568;
}

.process-number {
  width: 40px;
  height: 40px;
  background: linear-gradient(45deg, #ff6600, #ff9933);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-weight: bold;
  font-size: 18px;
  flex-shrink: 0;
}

.process-content h4 {
  font-size: 18px;
  font-weight: 600;
  color: #1A202C;
  margin: 0 0 8px 0;
}

.dark-mode .process-content h4 {
  color: #EDF2F7;
}

.process-content p {
  font-size: 14px;
  color: #718096;
  margin: 0 0 8px 0;
  line-height: 1.5;
}

.dark-mode .process-content p {
  color: #A0AEC0;
}

.process-time {
  font-size: 12px;
  color: #ff6600;
  font-weight: 600;
  background-color: #fff3e6;
  padding: 4px 8px;
  border-radius: 4px;
}

.dark-mode .process-time {
  color: #ff9933;
  background-color: #2D3748;
}

/* 热门专业 */
.majors-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 24px;
}

.major-card {
  padding: 24px;
  background-color: #F7FAFC;
  border-radius: 12px;
  text-align: center;
  transition: all 0.3s ease;
  border: 2px solid transparent;
}

.dark-mode .major-card {
  background-color: #4A5568;
}

.major-card:hover {
  border-color: #ff6600;
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
}

.major-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

.major-card h4 {
  font-size: 18px;
  font-weight: bold;
  color: #1A202C;
  margin: 0 0 8px 0;
}

.dark-mode .major-card h4 {
  color: #EDF2F7;
}

.major-desc {
  font-size: 14px;
  color: #718096;
  margin: 0 0 16px 0;
  line-height: 1.5;
}

.dark-mode .major-desc {
  color: #A0AEC0;
}

.major-stats {
  display: flex;
  justify-content: center;
  gap: 16px;
}

.stat-item {
  font-size: 12px;
  color: #ff6600;
  background-color: #fff3e6;
  padding: 4px 8px;
  border-radius: 12px;
  font-weight: 600;
}

.dark-mode .stat-item {
  color: #ff9933;
  background-color: #2D3748;
}

/* 招生政策样式 */
.policy-content {
  display: flex;
  flex-direction: column;
  gap: 32px;
}

.policy-section {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.policy-cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 24px;
}

.policy-card {
  background-color: #F7FAFC;
  border-radius: 12px;
  overflow: hidden;
}

.dark-mode .policy-card {
  background-color: #4A5568;
}

.policy-header {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px;
  background: linear-gradient(45deg, #ff6600, #ff9933);
  color: white;
}

.policy-icon {
  font-size: 24px;
}

.policy-header h4 {
  font-size: 18px;
  font-weight: bold;
  margin: 0;
}

.policy-body {
  padding: 20px;
}

.policy-body ul {
  list-style: none;
  padding: 0;
  margin: 0;
}

.policy-body li {
  position: relative;
  padding-left: 20px;
  margin-bottom: 12px;
  color: #4A5568;
  line-height: 1.5;
}

.dark-mode .policy-body li {
  color: #A0AEC0;
}

.policy-body li:before {
  content: "•";
  position: absolute;
  left: 0;
  color: #ff6600;
  font-weight: bold;
}

.dark-mode .policy-body li:before {
  color: #ff9933;
}

/* 特殊政策 */
.special-policies {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.special-policy {
  padding: 24px;
  background-color: #F7FAFC;
  border-radius: 12px;
  border-left: 4px solid #ff6600;
}

.dark-mode .special-policy {
  background-color: #4A5568;
}

.policy-badge {
  display: inline-block;
  background: linear-gradient(45deg, #ff6600, #ff9933);
  color: white;
  padding: 6px 12px;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
  margin-bottom: 12px;
}

.special-policy h4 {
  font-size: 18px;
  font-weight: bold;
  color: #1A202C;
  margin: 0 0 12px 0;
}

.dark-mode .special-policy h4 {
  color: #EDF2F7;
}

.special-policy p {
  font-size: 14px;
  color: #718096;
  line-height: 1.6;
  margin: 0 0 16px 0;
}

.dark-mode .special-policy p {
  color: #A0AEC0;
}

.policy-features {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.feature-tag {
  font-size: 12px;
  color: #ff6600;
  background-color: #fff3e6;
  padding: 4px 8px;
  border-radius: 12px;
  font-weight: 600;
}

.dark-mode .feature-tag {
  color: #ff9933;
  background-color: #2D3748;
}

/* 奖助学金 */
.scholarship-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 20px;
}

.scholarship-card {
  padding: 20px;
  background-color: #F7FAFC;
  border-radius: 12px;
  transition: all 0.3s ease;
  border: 2px solid transparent;
}

.dark-mode .scholarship-card {
  background-color: #4A5568;
}

.scholarship-card:hover {
  border-color: #ff6600;
  transform: translateY(-2px);
}

.scholarship-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 12px;
}

.scholarship-icon {
  font-size: 32px;
}

.scholarship-info h4 {
  font-size: 16px;
  font-weight: bold;
  color: #1A202C;
  margin: 0 0 4px 0;
}

.dark-mode .scholarship-info h4 {
  color: #EDF2F7;
}

.scholarship-amount {
  font-size: 14px;
  color: #ff6600;
  font-weight: 600;
  margin: 0;
}

.dark-mode .scholarship-amount {
  color: #ff9933;
}

.scholarship-desc {
  font-size: 13px;
  color: #718096;
  line-height: 1.5;
  margin: 0;
}

.dark-mode .scholarship-desc {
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

  /* 招生信息响应式 */
  .overview-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .overview-item {
    padding: 16px;
    flex-direction: column;
    text-align: center;
    gap: 12px;
  }

  .overview-icon {
    font-size: 32px;
  }

  .process-item {
    flex-direction: column;
    text-align: center;
    gap: 16px;
    padding: 20px;
  }

  .process-number {
    align-self: center;
  }

  .majors-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .major-card {
    padding: 20px;
  }

  .major-icon {
    font-size: 40px;
  }

  .major-stats {
    flex-direction: column;
    gap: 8px;
  }

  /* 招生政策响应式 */
  .policy-cards {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .special-policy {
    padding: 20px;
  }

  .policy-features {
    justify-content: center;
  }

  .scholarship-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .scholarship-header {
    flex-direction: column;
    text-align: center;
    gap: 8px;
  }

  .scholarship-icon {
    font-size: 28px;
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

  /* 招生信息小屏优化 */
  .section-title {
    font-size: 18px;
  }

  .overview-item {
    padding: 12px;
  }

  .overview-icon {
    font-size: 28px;
  }

  .process-item {
    padding: 16px;
  }

  .process-number {
    width: 36px;
    height: 36px;
    font-size: 16px;
  }

  .major-card {
    padding: 16px;
  }

  .major-icon {
    font-size: 36px;
  }

  .major-card h4 {
    font-size: 16px;
  }

  /* 招生政策小屏优化 */
  .special-policy {
    padding: 16px;
  }

  .special-policy h4 {
    font-size: 16px;
  }

  .scholarship-card {
    padding: 16px;
  }

  .scholarship-icon {
    font-size: 24px;
  }

  .scholarship-info h4 {
    font-size: 14px;
  }
}
</style>