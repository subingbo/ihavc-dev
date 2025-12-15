<template>
  <div class="briefing-container">
    <!-- 顶部Tab栏 -->
    <!-- <div class="top-tabs">
      <div class="tabs-container">
        <div
          v-for="tab in topTabs"
          :key="tab.id"
          :class="['tab-item', { active: activeTopTab === tab.id }]"
          @click="setActiveTopTab(tab.id)"
        >
          {{ tab.name }}
        </div>
      </div>
    </div> -->

    <!-- 分类导航 -->
    <div class="category-nav">
      <div class="card">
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
          :is-briefing-page="true"
        />
      </div>
    </div>
        
<!--        <div class="nav-right">-->
<!--          &lt;!&ndash; 搜索框 &ndash;&gt;-->
<!--          <div class="search-box">-->
<!--            <input -->
<!--              type="text" -->
<!--              class="search-input" -->
<!--              placeholder="搜索直播内容..."-->
<!--              v-model="searchQuery"-->
<!--            />-->
<!--            <button class="search-btn">搜索</button>-->
<!--          </div>-->
<!--        </div>-->
      </div>


        <!-- 直播卡片网格 -->
        <div class="streams-grid">
            <!-- 加载状态 -->
            <div v-if="loading" class="loading-state">
                <el-icon class="loading-icon"><Loading /></el-icon>
                <span>正在加载直播数据...</span>
            </div>

            <!-- 空状态提示 -->
            <div v-else-if="allStreams.length === 0" class="empty-state">
                <div class="empty-icon">📺</div>
                <p class="empty-text">暂无相关直播内容</p>
                <p class="empty-desc">请尝试切换其他标签或调整筛选条件</p>
            </div>

            <!-- 直播卡片 -->
            <div
                v-for="stream in allStreams"
                :key="stream.id"
                class="stream-card"
                @click="goToLiveDetail(stream.id)"
            >
  
                <div class="school-header">
                    <div class="school-logo">
                        <img
                            :src="stream.logo"
                            :alt="stream.institution + '校徽'"
                            @error="handleLogoError"
                        >
                    </div>
                    <div class="school-info">
                        <h3 class="school-name">{{ stream.institution }}</h3>
                        <div class="school-attributes">
                            <span class="attribute-tag nature">{{ stream.nature }}</span>
                            <span class="attribute-tag category">{{ stream.category }}</span>
                            <span class="attribute-tag level">{{ stream.level }}</span>
                        </div>
                    </div>
                </div>
                <div class="stream-info">
                    <div class="stream-sessions">
                        <div class="sessions-count">
                            {{ stream.liveSessions.length }}场直播
                        </div>
                        <div class="sessions-status">
                            <div class="status-item">
                                <span class="status-dot status-live"></span>
                                <span class="status-text">{{ getSessionCountByStatus(stream.liveSessions, '直播中') }}场直播中</span>
                            </div>
                            <div class="status-item">
                                <span class="status-dot status-upcoming"></span>
                                <span class="status-text">{{ getSessionCountByStatus(stream.liveSessions, '即将开始') }}场即将开始</span>
                            </div>
                            <div class="status-item">
                                <span class="status-dot status-replay"></span>
                                <span class="status-text">{{ getSessionCountByStatus(stream.liveSessions, '回放') }}场回放</span>
                            </div>
                        </div>
                    </div>
                    <div class="stream-actions">
                        <div class="stream-detail-link" @click.stop="goToLiveDetail(stream.id)">
                            查看详情 >
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 分页组件 -->
        <div v-if="allStreamsData.length > 0" class="pagination-section">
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
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { Loading } from '@element-plus/icons-vue'
import router from '../../router'
import UniversityFilterSection from '../../components/Common/UniversityFilterSection.vue'
import useMockUserStore from '@/store/modules/user-mock'
import { getActiveLiveRooms } from '@/api/public/live'

// 顶部Tab数据
const topTabs = ref([
  { id: 'schools', name: '院校直播' },
  // { id: 'preview', name: '直播预告' },
  { id: 'replay', name: '直播回放' }
])

const activeTopTab = ref('schools')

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

const searchQuery = ref('')

// 分页数据
const currentPage = ref(1)
const pageSize = ref(20)
const totalCount = ref(0)
const loading = ref(false)

// 直播数据
const allStreamsData = ref([])

// 用户状态管理
const mockUserStore = useMockUserStore()

// 获取活跃直播间数据
const fetchActiveLiveRooms = async () => {
  try {
    loading.value = true
    const response = await getActiveLiveRooms({
      page: currentPage.value,
      size: pageSize.value
    })

    // 检查响应数据格式
    if (!response || !Array.isArray(response)) {
      console.error('返回数据格式错误:', response)
      throw new Error('返回数据格式错误')
    }

    // 将后端数据映射到前端期望的格式
    const mappedData = response.map(room => ({
      id: room.id,
      institution: room.universityName || '未知院校',
      title: room.title || '暂无标题',
      logo: room.coverUrl,
      location: '', // 后端暂无地区信息，需要后续补充
      nature: '未知', // 后端暂无办学性质信息，需要后续补充
      category: '综合', // 默认值
      level: '未知', // 后端暂无办学层次信息，需要后续补充
      tags: [], // 后端暂无标签信息
      department: '', // 后端暂无部委信息
      description: room.title || '暂无描述',
      liveSessions: [{
        sessionId: room.id,
        title: room.title || '暂无标题',
        time: room.startTime || '', // 使用开播时间
        status: room.status === 1 ? '直播中' : room.status === 0 ? '即将开始' : '回放',
        viewers: room.viewCount || 0,
        duration: '',
        url: room.hlsUrl || room.flvUrl || ''
      }]
    }))

    allStreamsData.value = mappedData
    totalCount.value = mappedData.length // 由于后端返回数组，这里暂时使用数组长度

  } catch (error) {
    console.error('获取活跃直播间失败:', error)
    allStreamsData.value = []
    totalCount.value = 0
  } finally {
    loading.value = false
  }
}

// 根据筛选条件和tab筛选直播数据
const filteredStreams = computed(() => {
    let filtered = allStreamsData.value

    // 根据省份筛选
    if (filters.value.province !== '全部') {
        filtered = filtered.filter(stream => stream.location === filters.value.province)
    }

    // 根据院校类型筛选
    if (filters.value.type !== '全部') {
        filtered = filtered.filter(stream => stream.category === filters.value.type)
    }

    // 根据办学类型筛选
    if (filters.value.schoolType !== '全部') {
        filtered = filtered.filter(stream => stream.nature === filters.value.schoolType)
    }

    // 根据办学层次筛选
    if (filters.value.level !== '全部') {
        filtered = filtered.filter(stream => stream.level === filters.value.level)
    }

    // 根据院校特色筛选
    if (filters.value.feature !== '全部') {
        filtered = filtered.filter(stream => stream.tags && stream.tags.includes(filters.value.feature))
    }

    // 根据所属部委筛选
    if (filters.value.department !== '全部') {
        filtered = filtered.filter(stream => stream.department === filters.value.department)
    }

    // 根据其他标签筛选
    if (filters.value.tag !== '全部') {
        filtered = filtered.filter(stream => stream.tags && stream.tags.includes(filters.value.tag))
    }

    // 时间范围筛选
    if (filters.value.startTime || filters.value.endTime) {
        filtered = filtered.filter(stream => {
            if (!stream.liveSessions || stream.liveSessions.length === 0) return false

            // 检查是否有直播场次在时间范围内
            return stream.liveSessions.some(session => {
                if (!session.time) return false

                // 解析时间字符串，格式为 "2025-06-25 20:15-21:15"
                const timeStr = session.time
                const datePart = timeStr.split(' ')[0] // "2025-06-25"
                const timeRange = timeStr.split(' ')[1] // "20:15-21:15"
                const startTimeStr = timeRange.split('-')[0] // "20:15"

                // 构建完整的开始时间
                const sessionStartDateTime = new Date(`${datePart} ${startTimeStr}:00`)

                if (filters.value.startTime && filters.value.endTime) {
                    const start = new Date(filters.value.startTime)
                    const end = new Date(filters.value.endTime)
                    return sessionStartDateTime >= start && sessionStartDateTime <= end
                } else if (filters.value.startTime) {
                    const start = new Date(filters.value.startTime)
                    return sessionStartDateTime >= start
                } else if (filters.value.endTime) {
                    const end = new Date(filters.value.endTime)
                    return sessionStartDateTime <= end
                }
                return true
            })
        })
    }

    // 根据搜索关键词筛选
    if (searchQuery.value.trim()) {
        const query = searchQuery.value.toLowerCase().trim()
        filtered = filtered.filter(stream =>
            stream.title.toLowerCase().includes(query) ||
            stream.institution.toLowerCase().includes(query) ||
            (stream.description && stream.description.toLowerCase().includes(query))
        )
    }

    return filtered
})

// 根据当前激活的tab筛选数据
const allStreams = computed(() => {
    const filtered = filteredStreams.value

    if (activeTopTab.value === 'schools') {
        // 直播院校：显示有正在直播场次的高校
        return filtered.filter(stream =>
            stream.liveSessions &&
            stream.liveSessions.some(session => session.status === '直播中')
        )
    } else if (activeTopTab.value === 'preview') {
        // 直播预告：显示有即将开始场次的高校
        return filtered.filter(stream =>
            stream.liveSessions &&
            stream.liveSessions.some(session => session.status === '即将开始')
        )
    } else if (activeTopTab.value === 'replay') {
        // 直播回放：显示有回放场次的高校
        return filtered.filter(stream =>
            stream.liveSessions &&
            stream.liveSessions.some(session => session.status === '回放')
        )
    }

    return filtered
})


// 方法
const setActiveTopTab = (tabId) => {
    activeTopTab.value = tabId
}

const getStatusClass = (status) => {
    if (status === '直播中') return 'status-live'
    if (status === '即将开始' || status === '预约中') return 'status-upcoming'
    if (status === '回放') return 'status-replay'
    return 'status-live'
}

// 获取主要场次状态
const getPrimarySessionStatus = (liveSessions) => {
    if (!liveSessions || liveSessions.length === 0) return '暂无场次'

    // 优先显示正在直播的场次
    const liveSession = liveSessions.find(session => session.status === '直播中')
    if (liveSession) return liveSession.status

    // 其次显示即将开始的场次
    const upcomingSession = liveSessions.find(session => session.status === '即将开始')
    if (upcomingSession) return upcomingSession.status

    // 最后显示回放
    const replaySession = liveSessions.find(session => session.status === '回放')
    if (replaySession) return replaySession.status

    return liveSessions[0].status
}

// 获取主要场次状态样式
const getPrimarySessionStatusClass = (liveSessions) => {
    const status = getPrimarySessionStatus(liveSessions)
    return getStatusClass(status)
}

// 获取主要场次观看人数
const getPrimarySessionViewers = (liveSessions) => {
    if (!liveSessions || liveSessions.length === 0) return 0

    // 优先显示正在直播的场次观看人数
    const liveSession = liveSessions.find(session => session.status === '直播中')
    if (liveSession) return liveSession.viewers

    // 其次显示回放的观看人数
    const replaySession = liveSessions.find(session => session.status === '回放')
    if (replaySession) return replaySession.viewers

    // 如果没有观看人数，返回0
    return 0
}

// 根据状态统计场次数量
const getSessionCountByStatus = (liveSessions, status) => {
    if (!liveSessions || liveSessions.length === 0) return 0
    return liveSessions.filter(session => session.status === status).length
}

// 检查直播是否属于当前用户
const isMyLivestream = (stream) => {
    if (!mockUserStore.isLoggedIn || !mockUserStore.isUniversityRelated) {
        return false
    }

    // 如果用户有高校信息，检查是否匹配
    if (mockUserStore.universityInfo) {
        return stream.institution === mockUserStore.universityInfo.universityName
    }

    // 如果用户有学院信息，检查是否匹配
    if (mockUserStore.collegeInfo) {
        return stream.institution === mockUserStore.collegeInfo.collegeName
    }

    return false
}


// 跳转到直播管理页面
const goToLivestreamManage = () => {
    router.push({
        name: 'UniversityProfile',
        query: { activeMenu: 'livestream' }
    }).catch(err => {
        console.error('跳转失败:', err)
    })
}

const handleSearch = () => {
    console.log('搜索关键词:', searchQuery.value)
    // 执行搜索逻辑
}


// 点击直播卡片跳转
const goToLiveDetail = (liveID) => {
    // 找到该高校的第一个直播场次
    console.log("跳转院校直播详情"+liveID)
    const institution = allStreamsData.value.find(stream => stream.id === liveID)
    if (institution && institution.liveSessions && institution.liveSessions.length > 0) {
        // 跳转到第一个场次的详情页，使用 institutionId_sessionId 格式
        const firstSession = institution.liveSessions[0]
        router.push({
            name:'LiveStreamDetail',
            params:{
                id: `${liveID}_${firstSession.sessionId}`
            }
        })
    } else {
        // 如果没有场次，跳转到高校详情页
        router.push({
            name:'LiveStreamDetail',
            params:{
                id:liveID
            }
        })
    }
}

// 处理校徽加载错误
const handleLogoError = (event) => {
    // 防止无限循环：如果已经是默认图片，就不再设置
    if (event.target.src.includes('default.jpg')) {
        // 如果默认图片也加载失败，设置一个更简单的处理
        event.target.style.display = 'none'
        // 可以选择显示一个默认的图标或文字
        return
    }
    // 设置一个能正常访问的默认图片，或者使用本地图片
    event.target.src = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNDAiIGhlaWdodD0iNDAiIHZpZXdCb3g9IjAgMCA0MCA0MCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMjAiIGN5PSIyMCIgcj0iMjAiIGZpbGw9IiNmMGYwZjAiLz4KPHN2ZyB4PSIxMCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgdmlld0JveD0iMCAwIDI0IDI0IiBmaWxsPSIjOTk5Ij4KPHBhdGggZD0iTTEyIDJDNi40OCAyIDIgNi40OCAyIDEyczQuNDggMTAgMTAgMTAgMTAtNC40OCAxMC0xMFMxNy41MiAyIDEyIDJ6bTAgM2MxLjY2IDAgMyAxLjM0IDMgM3MtMS4zNCAzLTMgMy0zLTEuMzQtMy0zIDEuMzQtMyAzLTMwbTAgMTRjLTIuNzYgMC01IDIuMjQtNSA1aDEwYzAtMi43Ni0yLjI0LTUtNS01eiIvPgo8L3N2Zz4KPC9zdmc+'
}

// 分页处理函数
const handleSizeChange = (val) => {
    pageSize.value = val
    currentPage.value = 1
    fetchActiveLiveRooms()
}

const handleCurrentChange = (val) => {
    currentPage.value = val
    fetchActiveLiveRooms()
}

// 生命周期
onMounted(() => {
    console.log('BriefingWeb 组件已挂载')
    fetchActiveLiveRooms()
})
</script>

<style scoped>
filter
.briefing-container {
    background-color: #F8F8F8;
    color: #333333;
    min-height: 100vh;
}

/* 顶部tab栏样式 */
.top-tabs {
    background: white;
    border-bottom: 1px solid #e0e0e0;
    padding: 0;
}

.tabs-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 16px;
    display: flex;
    align-items: center;
    height: 60px;
}

.tab-item {
    padding: 18px 24px;
    color: #666;
    cursor: pointer;
    transition: all 0.2s ease;
    font-size: 16px;
    font-weight: 500;
    border-bottom: 3px solid transparent;
    height: 100%;
    display: flex;
    align-items: center;
    position: relative;
}

.tab-item:hover {
    color: #FF7800;
}

.tab-item.active {
    color: #FF7800;
    border-bottom-color: #FF7800;
    background: rgba(255, 120, 0, 0.05);
}

/* 页面容器 */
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

/* 分类导航样式 */
.category-nav {
    margin-bottom: 20px;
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

/* 日期选择器样式 */
.date-range-picker {
    display: flex;
    align-items: center;
    gap: 12px;
    flex: 1;
}

.date-picker {
    flex: 1;
    max-width: 200px;
}

.date-separator {
    color: #666666;
    font-weight: 500;
    white-space: nowrap;
    font-size: 14px;
}

.nav-right {
    flex-shrink: 0;
    margin-top: 8px;
}

.search-box {
    position: relative;
    width: 300px;
}

.search-input {
    width: 100%;
    padding: 10px 40px 10px 16px;
    border: 1px solid #d9d9d9;
    border-radius: 6px;
    font-size: 14px;
    outline: none;
    transition: all 0.2s ease;
    background: #fafafa;
}

.search-input:focus {
    border-color: #ff6600;
    box-shadow: 0 0 0 2px rgba(255, 102, 0, 0.2);
    background: white;
}

.search-input::placeholder {
    color: #bfbfbf;
}

.search-btn {
    position: absolute;
    right: 8px;
    top: 50%;
    transform: translateY(-50%);
    background: none;
    border: none;
    color: #999;
    cursor: pointer;
    padding: 4px;
    border-radius: 4px;
    transition: all 0.2s ease;
}

.search-btn:hover {
    color: #ff6600;
    background: rgba(255, 102, 0, 0.1);
}

/* 直播卡片网格样式 */
.streams-grid {
    max-width: 1200px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 16px;
}

.stream-card {
    background: white;
    border-radius: 8px;
    overflow: hidden;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    border: 1px solid #f0f0f0;
}

.stream-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
    border-color: #ff6600;
}


/* 学校头部区域 */
.school-header {
    display: flex;
    align-items: center;
    padding: 16px;
    border-bottom: 1px solid #f0f0f0;
}

.school-logo {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    overflow: hidden;
    margin-right: 14px;
    flex-shrink: 0;
    border: 2px solid #f0f0f0;
}

.school-logo img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.school-info {
    flex: 1;
    min-width: 0;
}

.school-name {
    font-size: 16px;
    font-weight: 600;
    color: #262626;
    margin: 0 0 6px 0;
    line-height: 1.2;
}

.school-attributes {
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
}

.attribute-tag {
    display: inline-block;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
    font-weight: 500;
    line-height: 1.2;
}

.attribute-tag.nature {
    background-color: #e6f7ff;
    color: #1890ff;
    border: 1px solid #91d5ff;
}

.attribute-tag.category {
    background-color: #f6ffed;
    color: #52c41a;
    border: 1px solid #b7eb8f;
}

.attribute-tag.level {
    background-color: #fff2e8;
    color: #fa8c16;
    border: 1px solid #ffd591;
}

.status-live {
    background: #ff4d4f;
}

.status-upcoming {
    background: #fa8c16;
}

.status-replay {
    background: #52c41a;
}


.stream-info {
    padding: 12px 16px;
}

.stream-institution {
    font-size: 16px;
    font-weight: 600;
    color: #262626;
    margin-bottom: 12px;
    line-height: 1.4;
}

.stream-sessions {
    margin-bottom: 8px;
}

.sessions-count {
    font-size: 16px;
    color: #ff6600;
    font-weight: 600;
    margin-bottom: 8px;
}

.sessions-status {
    display: flex;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
}

.status-item {
    display: flex;
    align-items: center;
    gap: 8px;
}

.status-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    flex-shrink: 0;
}

.status-dot.status-live {
    background: #ff4d4f;
    box-shadow: 0 0 4px rgba(255, 77, 79, 0.3);
}

.status-dot.status-upcoming {
    background: #fa8c16;
    box-shadow: 0 0 4px rgba(250, 140, 22, 0.3);
}

.status-dot.status-replay {
    background: #52c41a;
    box-shadow: 0 0 4px rgba(82, 196, 26, 0.3);
}

.status-text {
    color: #666;
    font-size: 12px;
    line-height: 1.2;
    white-space: nowrap;
}

.stream-detail-link {
    display: inline-flex;
    align-items: center;
    justify-content: flex-end;
    color: #ff6600;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.2s ease;
    flex: 1;
}

.stream-detail-link:hover {
    color: #e55a00;
    transform: translateX(2px);
}


/* 直播卡片操作区域 */
.stream-actions {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: auto;
    gap: 12px;
}

/* 管理直播按钮样式 */
.manage-livestream-btn {
    background: linear-gradient(135deg, #FF7800, #FF9D4D);
    color: white;
    border: none;
    padding: 8px 16px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
    white-space: nowrap;
    flex-shrink: 0;
}

.manage-livestream-btn:hover {
    background: linear-gradient(135deg, #E65C00, #FF7800);
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(255, 120, 0, 0.4);
}

.manage-livestream-btn:active {
    transform: translateY(0);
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

.empty-desc {
    font-size: 14px;
    color: #666;
    margin: 0;
}

/* 响应式设计 */
/* 大屏幕优化 - 1400px以上固定4列，保持合适内边距 */
@media (min-width: 1400px) {
  .streams-grid {
    max-width: 1400px !important;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
  }
}

@media (min-width: 1600px) {
  .streams-grid {
    max-width: 1500px !important;
    gap: 24px;
  }
}

@media (min-width: 1920px) {
  .streams-grid {
    max-width: 1600px !important;
    gap: 24px;
  }
}

@media (min-width: 2560px) {
  .streams-grid {
    max-width: 1800px !important;
    gap: 28px;
  }
}

@media (max-width: 1200px) {
  .streams-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 1024px) {
    .tabs-container {
        padding: 0 15px;
    }

    .tab-item {
        padding: 14px 20px;
        font-size: 15px;
    }

    .filter-item {
        flex-direction: column;
        gap: 10px;
        align-items: flex-start;
    }

    .filter-label {
        width: 100%;
    }

    .streams-grid {
        grid-template-columns: repeat(2, 1fr);
        gap: 16px;
    }
}

@media (max-width: 768px) {
    .streams-grid {
        grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
        gap: 12px;
    }

    .stream-thumbnail {
        height: 140px;
    }

    .stream-info {
        padding: 12px;
    }

    .stream-institution {
        font-size: 15px;
    }

    .sessions-count {
        font-size: 15px;
    }

    .status-text {
        font-size: 12px;
    }

    .stream-detail-link {
        font-size: 13px;
    }
}

@media (max-width: 480px) {
    .tabs-container {
        padding: 0 8px;
    }

    .tab-item {
        padding: 12px 16px;
        font-size: 14px;
    }

    .streams-grid {
        grid-template-columns: 1fr;
        gap: 12px;
    }

    .stream-thumbnail {
        height: 180px;
    }

    .filter-options {
        gap: 8px;
    }

    .filter-option {
        padding: 3px 6px;
        font-size: 13px;
    }

    .date-range-picker {
        flex-direction: column;
        align-items: stretch;
        gap: 8px;
    }

    .date-picker {
        max-width: none;
    }

    .date-separator {
        display: none;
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

:deep(.el-input__inner) {
    font-size: 14px;
    color: #333;
}

:deep(.el-input__inner::placeholder) {
    color: #bfbfbf;
}

:deep(.el-date-editor) {
    width: 100%;
}

/* 分页组件样式 */
.pagination-section {
    display: flex;
    justify-content: center;
    padding: 24px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    margin-top: 20px;
}

/* 加载状态样式 */
.streams-grid {
    position: relative;
}

.loading-state {
    grid-column: 1 / -1;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 60px 20px;
    text-align: center;
    color: #666;
}

.loading-icon {
    font-size: 32px;
    margin-bottom: 16px;
    animation: rotating 2s linear infinite;
    color: #FF7800;
}

@keyframes rotating {
    0% {
        transform: rotate(0deg);
    }
    100% {
        transform: rotate(360deg);
    }
}

/* Element Plus 分页组件样式 */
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

