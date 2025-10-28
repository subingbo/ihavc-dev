<template>
  <div class="lecture-detail">
    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <div class="loading-spinner"></div>
      <p>正在加载学校信息...</p>
    </div>

    <!-- 主要内容 -->
    <div v-else-if="currentSchoolData.name" class="container">
      <!-- 学校信息卡片 -->
      <div class="school-card">
        <!-- 头部信息 -->
        <div class="school-header">
          <div class="header-content">
            <div class="school-info">
              <img
                class="school-logo"
                src="https://static-data.gaokao.cn/upload/logo/132.jpg"
                :alt="currentSchoolData.name + ' Logo'"
              />
              <div class="school-details">
                <div class="title-section">
                  <h1 class="school-name">{{ currentSchoolData.name }}</h1>
                  <div class="location-tag">
                    <el-icon><LocationInformation /></el-icon>
                    <span class="location-text">{{ currentSchoolData.location }}</span>
                  </div>
                </div>
                <div class="basic-info">
                  <span>{{ currentSchoolData.type }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentSchoolData.level }}</span>
                  <span class="separator">|</span>
                  <span>{{ currentSchoolData.category }}</span>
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
              v-for="tag in schoolTags"
              :key="tag"
              class="tag"
            >
              {{ tag }}
            </span>
          </div>
        </div>

        </div>

      <!-- 宣讲安排卡片 -->
      <div class="lecture-card">
<!--        <h2 class="card-title">宣讲安排</h2>-->

<!--        &lt;!&ndash; 搜索框 &ndash;&gt;-->
<!--        <div class="search-section">-->
<!--          <el-input-->
<!--            v-model="searchKeyword"-->
<!--            placeholder="搜索高校名称或宣讲主题"-->
<!--            prefix-icon="Search"-->
<!--            class="search-input"-->
<!--            @keyup.enter="handleSearch"-->
<!--          />-->
<!--        </div>-->

        <!-- 选项卡 -->
        <div class="tabs-section">
          <div class="tabs">
            <button
              class="tab-btn"
              :class="{ active: activeTab === 'video' }"
              @click="setActiveTab('video')"
            >
              在线视频宣讲
            </button>
            <button
              class="tab-btn"
              :class="{ active: activeTab === 'chat' }"
              @click="setActiveTab('chat')"
            >
              在线聊天宣讲
            </button>
          </div>
        </div>

        <!-- 宣讲列表 -->
        <div class="lecture-list">
          <div
            v-for="lecture in displayedLectures"
            :key="lecture.id"
            class="lecture-item"
          >
            <div class="lecture-date">
              <div class="date-day">{{ lecture.day }}</div>
              <div class="date-month">{{ lecture.month }}</div>
            </div>
            <div class="lecture-content">
              <div class="lecture-header">
                <div class="university-info">
                  <img
                    class="university-logo"
                    :src="lecture.universityLogo"
                    :alt="lecture.universityName"
                  />
                  <div class="university-details">
                    <h3 class="university-name">{{ lecture.universityName }}</h3>
                    <h4 class="lecture-title">{{ lecture.title }}</h4>
                  </div>
                </div>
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
                  <span>{{ activeTab === 'video' ? '在线视频宣讲' : '在线聊天宣讲' }}</span>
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
                  v-if="activeTab === 'video'"
                  class="live-btn"
                  @click="goToLive(lecture)"
                >
                  <el-icon><VideoPlay /></el-icon>
                  <span>进入直播</span>
                </button>
                <button
                  v-if="activeTab === 'chat'"
                  class="chat-btn"
                  @click="goToChat(lecture)"
                >
                  <el-icon><ChatDotRound /></el-icon>
                  <span>进入聊天</span>
                </button>
<!--                <button-->
<!--                  class="register-btn"-->
<!--                  :class="{ registered: lecture.isRegistered }"-->
<!--                  @click="handleRegister(lecture)"-->
<!--                >-->
<!--                  {{ lecture.isRegistered ? '已报名' : '进入' }}-->
<!--                </button>-->
              </div>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <div v-if="displayedLectures.length === 0" class="empty-state">
          <el-icon class="empty-icon"><Calendar /></el-icon>
          <p class="empty-text">
            {{ searchKeyword ? `未找到包含"${searchKeyword}"的宣讲` : `暂无${activeTab === 'video' ? '在线视频宣讲' : '在线聊天宣讲'}` }}
          </p>
        </div>
      </div>
    </div>

    <!-- 错误状态 -->
    <div v-else class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到学校信息</h2>
      <p>抱歉，我们无法找到ID为 {{ props.id }} 的学校信息。</p>
      <el-button type="primary" @click="router.push('/lecture')">
        返回宣讲会列表
      </el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Warning, VideoPlay, ChatDotRound } from '@element-plus/icons-vue'

// 接收路由参数和JSON数据
const props = defineProps({
  id: {
    type: [String, Number],
    required: true
  },
  schoolData: {
    type: Object,
    default: null
  }
})

const router = useRouter()

// 响应式数据
const isFavorite = ref(false)
const currentSlide = ref(0)
const activeTab = ref('video')
const autoPlayInterval = ref(null)
const loading = ref(true)
const searchKeyword = ref('')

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
    videoLectures: [
      {
        id: 1,
        universityName: '清华大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
        title: '清华大学招生政策与专业介绍',
        time: '2024年3月15日 14:00-16:00',
        speaker: '清华大学招生办主任',
        description: '详细介绍清华大学2024年招生计划、录取分数线、专业设置等重要信息，欢迎家长和学生参加。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '15',
        month: '3月',
        isRegistered: false
      },
      {
        id: 2,
        universityName: '北京大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1002.jpg',
        title: '北京大学优势学科与校园生活',
        time: '2024年3月18日 19:00-20:30',
        speaker: '北京大学招生组',
        description: '重点介绍北京大学数学、物理、化学等优势学科的教学特色和竞赛成果，展示丰富多彩的校园生活。',
        status: '报名中',
        statusClass: 'registering',
        day: '18',
        month: '3月',
        isRegistered: true
      },
      {
        id: 3,
        universityName: '复旦大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1003.jpg',
        title: '复旦大学医学院专业介绍',
        time: '2024年3月22日 14:00-15:30',
        speaker: '复旦大学医学院教授',
        description: '介绍复旦大学医学专业设置、培养模式、就业前景等，为有志于医学事业的学生提供指导。',
        status: '报名中',
        statusClass: 'registering',
        day: '22',
        month: '3月',
        isRegistered: false
      }
    ],
    chatLectures: [
      {
        id: 4,
        universityName: '浙江大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1004.jpg',
        title: '浙江大学工科专业发展前景',
        time: '2024年3月16日 15:00-16:00',
        speaker: '浙江大学工程学院副院长',
        description: '在线答疑，介绍浙江大学工科专业的学科优势、就业方向、国际交流机会等。',
        status: '报名中',
        statusClass: 'registering',
        day: '16',
        month: '3月',
        isRegistered: false
      },
      {
        id: 5,
        universityName: '上海交通大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1005.jpg',
        title: '上海交通大学国际项目介绍',
        time: '2024年3月19日 19:00-20:00',
        speaker: '上海交通大学国际合作处',
        description: '介绍上海交大与海外名校的合作项目、交换生计划、双学位项目等国际交流机会。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '19',
        month: '3月',
        isRegistered: false
      },
      {
        id: 6,
        universityName: '南京大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1006.jpg',
        title: '南京大学人文社科专业咨询',
        time: '2024年3月23日 14:00-15:00',
        speaker: '南京大学文学院院长',
        description: '在线咨询南京大学文学、历史、哲学等专业设置、课程安排、考研就业等信息。',
        status: '报名中',
        statusClass: 'registering',
        day: '23',
        month: '3月',
        isRegistered: true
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
    videoLectures: [
      {
        id: 7,
        universityName: '中山大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1007.jpg',
        title: '中山大学医学专业优势介绍',
        time: '2024年3月17日 15:30-17:00',
        speaker: '中山大学医学院副院长',
        description: '介绍中山大学临床医学、口腔医学等专业特色、教学资源、就业前景等。',
        status: '报名中',
        statusClass: 'registering',
        day: '17',
        month: '3月',
        isRegistered: false
      },
      {
        id: 8,
        universityName: '华南理工大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1008.jpg',
        title: '华南理工大学工科创新实验班',
        time: '2024年3月20日 16:00-17:30',
        speaker: '华南理工大学教务处',
        description: '介绍华南理工大学的工科实验班培养模式、创新项目、学科竞赛成绩等。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '20',
        month: '3月',
        isRegistered: false
      }
    ],
    chatLectures: [
      {
        id: 9,
        universityName: '西安交通大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1009.jpg',
        title: '西安交通大学能源动力专业答疑',
        time: '2024年3月24日 19:00-20:00',
        speaker: '西安交通大学能源学院教授',
        description: '在线解答能源与动力工程专业的课程设置、研究方向、就业去向等问题。',
        status: '报名中',
        statusClass: 'registering',
        day: '24',
        month: '3月',
        isRegistered: false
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
    videoLectures: [
      {
        id: 10,
        universityName: '同济大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1010.jpg',
        title: '同济大学建筑城市规划专业',
        time: '2024年3月25日 16:00-17:30',
        speaker: '同济大学建筑学院教授',
        description: '介绍同济大学建筑学、城乡规划等专业的教学特色和实践项目。',
        status: '报名中',
        statusClass: 'registering',
        day: '25',
        month: '3月',
        isRegistered: false
      }
    ],
    chatLectures: []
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
    videoLectures: [
      {
        id: 11,
        universityName: '武汉大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1011.jpg',
        title: '武汉大学法学专业介绍',
        time: '2024年3月18日 14:30-16:00',
        speaker: '武汉大学法学院教授',
        description: '介绍武汉大学法学院的师资力量、课程设置、就业前景等。',
        status: '报名中',
        statusClass: 'registering',
        day: '18',
        month: '3月',
        isRegistered: false
      }
    ],
    chatLectures: [
      {
        id: 12,
        universityName: '华中科技大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1012.jpg',
        title: '华中科技大学机械工程专业咨询',
        time: '2024年3月26日 15:00-16:00',
        speaker: '华中科技大学机械学院',
        description: '在线咨询机械工程专业课程、实验室、就业方向等信息。',
        status: '报名中',
        statusClass: 'registering',
        day: '26',
        month: '3月',
        isRegistered: false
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
    videoLectures: [
      {
        id: 13,
        universityName: '北京航空航天大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1013.jpg',
        title: '北航航空航天工程专业介绍',
        time: '2024年3月19日 15:00-17:00',
        speaker: '北航工程学院院长',
        description: '介绍航空航天工程专业的课程设置、实验设施、就业前景等。',
        status: '报名中',
        statusClass: 'registering',
        day: '19',
        month: '3月',
        isRegistered: false
      },
      {
        id: 14,
        universityName: '北京理工大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1014.jpg',
        title: '北理工人工智能与计算机科学',
        time: '2024年3月27日 14:00-16:00',
        speaker: '北理工计算机学院教授',
        description: '介绍人工智能、计算机科学等专业的学科优势和研究方向。',
        status: '即将开始',
        statusClass: 'upcoming',
        day: '27',
        month: '3月',
        isRegistered: true
      }
    ],
    chatLectures: [
      {
        id: 15,
        universityName: '东南大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/1015.jpg',
        title: '东南大学建筑学专业答疑',
        time: '2024年3月28日 16:00-17:00',
        speaker: '东南大学建筑学院',
        description: '在线解答建筑学专业课程设置、培养方案、就业方向等问题。',
        status: '报名中',
        statusClass: 'registering',
        day: '28',
        month: '3月',
        isRegistered: false
      }
    ]
  }
])

// 数据适配：兼容JSON数据格式和旧格式
const currentSchoolData = computed(() => {
  // 如果传入了schoolData，优先使用传入的数据
  if (props.schoolData) {
    const data = props.schoolData
    // 检查是否是新格式（有lectures对象）
    if (data.lectures) {
      return {
        name: data.name || '',
        location: data.location || '',
        type: data.type || '',
        level: data.level || '',
        category: data.category || '',
        tags: data.tags || [],
        carouselSlides: data.carouselSlides || [],
        videoLectures: data.lectures.videoLectures || [],
        chatLectures: data.lectures.chatLectures || [],
        website: data.website || ''
      }
    }
    // 旧格式直接返回，但确保有默认值
    return {
      name: data.name || '',
      location: data.location || '',
      type: data.type || '',
      level: data.level || '',
      category: data.category || '',
      tags: data.tags || [],
      carouselSlides: data.carouselSlides || [],
      videoLectures: data.videoLectures || [],
      chatLectures: data.chatLectures || [],
      website: data.website || ''
    }
  }
  // 否则从数据库中查找
  const school = schoolsDatabase.value.find(school => school.id === parseInt(props.id))
  if (school) {
    return school
  }
  // 返回安全的默认对象
  return {
    name: '',
    location: '',
    type: '',
    level: '',
    category: '',
    tags: [],
    carouselSlides: [],
    videoLectures: [],
    chatLectures: [],
    website: ''
  }
})

// 获取学校标签
const schoolTags = computed(() => currentSchoolData.value.tags || [])

// 计算属性
const carouselStyle = computed(() => {
  return {
    transform: `translateX(-${currentSlide.value * 100}%)`
  }
})

const displayedLectures = computed(() => {
  const lectures = activeTab.value === 'video' ? currentSchoolData.value.videoLectures : currentSchoolData.value.chatLectures

  // 搜索筛选
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    return lectures.filter(lecture =>
      lecture.universityName.toLowerCase().includes(keyword) ||
      lecture.title.toLowerCase().includes(keyword)
    )
  }

  return lectures
})

const totalLectures = computed(() => {
  return (currentSchoolData.value.videoLectures?.length || 0) + (currentSchoolData.value.chatLectures?.length || 0)
})

const nextLectureTime = computed(() => {
  const allLectures = [...(currentSchoolData.value.videoLectures || []), ...(currentSchoolData.value.chatLectures || [])]
  if (allLectures.length > 0) {
    const next = allLectures[0]
    return next.time.split(' ')[1]
  }
  return '暂无'
})

// 方法
const toggleFavorite = () => {
  isFavorite.value = !isFavorite.value
  ElMessage.success(isFavorite.value ? '已关注' : '已取消关注')
}

const handleSearch = () => {
  // 搜索逻辑在计算属性中处理
}

const handleWebsite = () => {
  window.open(currentSchoolData.value.website, '_blank')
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
  const slides = currentSchoolData.value.carouselSlides
  if (slides && slides.length > 0) {
    currentSlide.value = (currentSlide.value + 1) % slides.length
  }
}

const prevSlide = () => {
  const slides = currentSchoolData.value.carouselSlides
  if (slides && slides.length > 0) {
    currentSlide.value = currentSlide.value === 0 ? slides.length - 1 : currentSlide.value - 1
  }
}

const goToSlide = (index) => {
  currentSlide.value = index
}

// 跳转到直播间
const goToLive = (lecture) => {
  router.push({
    name: 'VideoLive',
    params: {
      lectureId: lecture.id
    },
    query: {
      school: currentSchoolData.value.name,
      university: lecture.universityName
    }
  })
}

// 跳转到聊天宣讲详情页
const goToChat = (lecture) => {
  router.push({
    name: 'ChatLectureDetail',
    params: {
      lectureId: lecture.id
    },
    query: {
      school: currentSchoolData.value.name,
      university: lecture.universityName
    }
  })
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
      // 数据现在通过 computed 属性加载，这里只需要检查数据是否存在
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
  border: 4px solid #FFE4CC;
  border-top: 4px solid #FF7800;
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

/* 搜索框样式 */
.search-section {
  margin-bottom: 20px;
}

.search-input {
  max-width: 100%;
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
  color: #FF7800;
  border-bottom-color: #FF7800;
}

/* 宣讲列表 */
.lecture-list {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
}

.lecture-item {
  display: flex;
  flex-direction: column;
  gap: 16px;
  padding: 20px;
  background-color: #F7FAFC;
  border-radius: 8px;
  border-top: 4px solid transparent;
  transition: all 0.2s ease;
  height: 100%;
}

.lecture-item:hover {
  background-color: #EDF2F7;
  transform: translateY(-4px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
}

.lecture-item {
  border-top-color: #FF7800;
}

/* 日期显示 */
.lecture-date {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 8px 12px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border-radius: 6px;
  text-align: center;
  font-size: 14px;
  font-weight: 600;
  width: fit-content;
  min-width: 50px;
}

.date-day {
  font-size: 16px;
  font-weight: 700;
  line-height: 1;
}

.date-month {
  font-size: 12px;
  font-weight: 500;
  line-height: 1;
  margin-top: 2px;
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
  flex-direction: column;
  gap: 12px;
}

.university-info {
  display: flex;
  align-items: center;
  gap: 10px;
}

.university-logo {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
  border: 1px solid #F0F0F0;
  flex-shrink: 0;
}

.university-details {
  flex: 1;
  min-width: 0;
}

.university-name {
  font-size: 14px;
  font-weight: 600;
  color: #1A202C;
  margin: 0 0 2px 0;
  line-height: 1.3;
  display: -webkit-box;
  -webkit-line-clamp: 1;
  -webkit-box-orient: vertical;
  overflow: hidden;
  text-overflow: ellipsis;
}

.lecture-title {
  font-size: 12px;
  font-weight: 500;
  color: #4A5568;
  margin: 0;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.lecture-status {
  padding: 4px 12px;
  border-radius: 9999px;
  font-size: 12px;
  font-weight: 600;
  white-space: nowrap;
}

.lecture-status.upcoming {
  background-color: #FFF4E6;
  color: #E65C00;
}

.lecture-status.registering {
  background-color: #E6F7E6;
  color: #52C41A;
}

.lecture-status.finished {
  background-color: #F5F5F5;
  color: #999999;
}

.lecture-details {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.detail-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  color: #4A5568;
}

.lecture-description {
  font-size: 12px;
  color: #4A5568;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
  flex: 1;
}

.lecture-actions {
  display: flex;
  gap: 8px;
  margin-top: auto;
}

.live-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  padding: 8px 16px;
  background: linear-gradient(135deg, #52C41A, #73D13D);
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.live-btn::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s;
}

.live-btn:hover::before {
  left: 100%;
}

.live-btn:hover {
  background: linear-gradient(135deg, #389E0D, #52C41A);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(82, 196, 26, 0.4);
}

.live-btn:active {
  transform: translateY(0);
}

.chat-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  padding: 8px 16px;
  background: linear-gradient(135deg, #1890FF, #40A9FF);
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.chat-btn::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s;
}

.chat-btn:hover::before {
  left: 100%;
}

.chat-btn:hover {
  background: linear-gradient(135deg, #096DD9, #1890FF);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(24, 144, 255, 0.4);
}

.chat-btn:active {
  transform: translateY(0);
}

.register-btn {
  flex: 1;
  padding: 8px 12px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 500;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 4px rgba(255, 120, 0, 0.3);
}

.register-btn:hover:not(.registered) {
  background: linear-gradient(135deg, #FF6600, #FF8800);
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(255, 120, 0, 0.4);
}

.register-btn.registered {
  background: linear-gradient(135deg, #52C41A, #73D13D);
  cursor: not-allowed;
  box-shadow: 0 2px 4px rgba(82, 196, 26, 0.3);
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
@media (max-width: 1200px) {
  .lecture-list {
    grid-template-columns: repeat(2, 1fr);
    gap: 18px;
  }
}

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

  .lecture-list {
    grid-template-columns: 1fr;
    gap: 16px;
  }

  .lecture-item {
    padding: 16px;
  }

  .university-info {
    flex-direction: column;
    align-items: center;
    text-align: center;
    gap: 8px;
  }

  .lecture-header {
    flex-direction: column;
    gap: 8px;
  }

  .lecture-details {
    align-items: center;
  }
}

@media (max-width: 480px) {
  .lecture-item {
    padding: 12px;
    gap: 12px;
  }

  .university-logo {
    width: 35px;
    height: 35px;
  }

  .university-name {
    font-size: 13px;
  }

  .lecture-title {
    font-size: 11px;
  }

  .lecture-date {
    padding: 6px 10px;
    min-width: 45px;
  }

  .date-day {
    font-size: 14px;
  }

  .date-month {
    font-size: 10px;
  }

  .detail-item {
    font-size: 11px;
    gap: 4px;
  }

  .lecture-description {
    font-size: 11px;
  }

  .register-btn {
    font-size: 11px;
    padding: 6px 10px;
  }
}

/* 错误状态 */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
  min-height: 400px;
}

.error-icon {
  font-size: 64px;
  color: #FF7800;
  margin-bottom: 20px;
}

.error-container h2 {
  color: #333333;
  margin: 0 0 12px 0;
  font-size: 24px;
  font-weight: 600;
}

.error-container p {
  color: #666666;
  margin: 0 0 24px 0;
  font-size: 16px;
  line-height: 1.5;
}
</style>