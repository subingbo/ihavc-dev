<template>
  <div>
    <h2>LectureDetail 组件使用示例</h2>

    <!-- 方式1：通过路由参数使用 -->
    <div class="example-section">
      <h3>方式1：通过路由参数使用</h3>
      <LectureDetail :id="1" />
    </div>

    <!-- 方式2：直接传入JSON数据 -->
    <div class="example-section">
      <h3>方式2：直接传入JSON数据</h3>
      <LectureDetail :id="2" :school-data="exampleSchoolData" />
    </div>

    <!-- 方式3：从外部JSON文件加载 -->
    <div class="example-section">
      <h3>方式3：从外部JSON文件加载</h3>
      <div v-if="loadedSchoolData">
        <LectureDetail :id="3" :school-data="loadedSchoolData" />
      </div>
      <div v-else>
        <p>正在加载数据...</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import LectureDetail from './LectureDetailNew.vue'
import lectureData from '@/data/lectureData.json'

// 示例数据：直接传入的JSON格式数据
const exampleSchoolData = ref({
  id: 2,
  name: "石门中学",
  location: "广东佛山",
  type: "公办",
  level: "省重点",
  category: "完全中学",
  foundedYear: "1932年",
  studentCount: "4000+",
  address: "佛山市南海区狮山镇人民西路",
  website: "http://www.shimenzx.net",
  phone: "0757-85938187",
  email: "smzx@nanhai.gov.cn",
  tags: ["广东省重点中学", "国家级示范性高中", "佛山市重点中学", "省一级学校"],
  carouselSlides: [
    {
      image: "https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg",
      title: "石门中学校门"
    },
    {
      image: "https://static-data.gaokao.cn/upload/school/20241126/1732614324_7696_thumb.jpg",
      title: "实验楼"
    }
  ],
  lectures: {
    videoLectures: [
      {
        id: 7,
        universityName: "中山大学",
        universityLogo: "https://static-data.gaokao.cn/upload/logo/1007.jpg",
        title: "中山大学医学专业优势介绍",
        time: "2024年3月17日 15:30-17:00",
        speaker: "中山大学医学院副院长",
        description: "介绍中山大学临床医学、口腔医学等专业特色、教学资源、就业前景等。",
        status: "报名中",
        statusClass: "registering",
        day: "17",
        month: "3月",
        isRegistered: false
      }
    ],
    chatLectures: [
      {
        id: 9,
        universityName: "西安交通大学",
        universityLogo: "https://static-data.gaokao.cn/upload/logo/1009.jpg",
        title: "西安交通大学能源动力专业答疑",
        time: "2024年3月24日 19:00-20:00",
        speaker: "西安交通大学能源学院教授",
        description: "在线解答能源与动力工程专业的课程设置、研究方向、就业去向等问题。",
        status: "报名中",
        statusClass: "registering",
        day: "24",
        month: "3月",
        isRegistered: false
      }
    ]
  }
})

// 从JSON文件加载的数据
const loadedSchoolData = ref(null)

// 加载外部JSON数据
const loadSchoolData = async () => {
  try {
    // 从JSON数据中找到指定的学校
    const school = lectureData.schools.find(s => s.id === 3)
    if (school) {
      loadedSchoolData.value = school
    }
  } catch (error) {
    console.error('加载学校数据失败:', error)
  }
}

onMounted(() => {
  loadSchoolData()
})
</script>

<style scoped>
.example-section {
  margin: 40px 0;
  padding: 20px;
  border: 1px solid #e5e5e5;
  border-radius: 8px;
}

.example-section h3 {
  color: #FF7800;
  margin-bottom: 20px;
}

.example-section h2 {
  color: #333;
  text-align: center;
  margin-bottom: 40px;
}
</style>