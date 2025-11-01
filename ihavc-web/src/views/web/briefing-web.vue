<template>
  <div class="briefing-container">
    <!-- 顶部Tab栏 -->
    <div class="top-tabs">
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
    </div>

    <!-- 分类导航 -->
    <div class="category-nav">
      <div class="card">
        <!-- 筛选条件 -->
        <div class="filter-section">
          <div class="filter-item">
            <span class="filter-label">院校所属:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedLocation === 'all' }"
                  href="#"
                  @click.prevent="selectedLocation = 'all'"
              >
                全部
              </a>
              <a
                  v-for="location in locations"
                  :key="location.id"
                  class="filter-option"
                  :class="{ active: selectedLocation === location.id }"
                  href="#"
                  @click.prevent="selectedLocation = location.id"
              >
                {{ location.name }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">办学性质:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedNature === 'all' }"
                  href="#"
                  @click.prevent="selectedNature = 'all'"
              >
                全部
              </a>
              <a
                  v-for="nature in schoolNatures"
                  :key="nature.id"
                  class="filter-option"
                  :class="{ active: selectedNature === nature.id }"
                  href="#"
                  @click.prevent="selectedNature = nature.id"
              >
                {{ nature.name }}
              </a>
            </div>
          </div>

          <div class="filter-item">
            <span class="filter-label">学校类别:</span>
            <div class="filter-options">
              <a
                  class="filter-option"
                  :class="{ active: selectedCategory === 'all' }"
                  href="#"
                  @click.prevent="selectedCategory = 'all'"
              >
                全部
              </a>
              <a
                  v-for="category in schoolCategories"
                  :key="category.id"
                  class="filter-option"
                  :class="{ active: selectedCategory === category.id }"
                  href="#"
                  @click.prevent="selectedCategory = category.id"
              >
                {{ category.name }}
              </a>
            </div>
          </div>

          <!-- 举办时间 -->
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
                  size="default"
                />
                <span class="date-separator">至</span>
                <el-date-picker
                  v-model="endTime"
                  type="datetime"
                  placeholder="结束时间"
                  format="YYYY-MM-DD HH:mm"
                  value-format="YYYY-MM-DD HH:mm:ss"
                  class="date-picker"
                  size="default"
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
            <!-- 空状态提示 -->
            <div v-if="allStreams.length === 0" class="empty-state">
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
                        <img :src="stream.logo" :alt="stream.institution">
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
                    <div class="stream-detail-link">
                        查看详情 >
                    </div>
                </div>
            </div>
        </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import router from '../../router'
import { Close } from '@element-plus/icons-vue'
import streamsData from '../../data/streams.json'

// 顶部Tab数据
const topTabs = ref([
  { id: 'schools', name: '院校直播' },
  // { id: 'preview', name: '直播预告' },
  { id: 'replay', name: '直播回放' }
])

const activeTopTab = ref('schools')

// 从JSON文件加载筛选数据
const locations = ref(streamsData.locations)
const schoolNatures = ref(streamsData.schoolNatures)
const schoolCategories = ref(streamsData.schoolCategories)

// 选中状态
const selectedLocation = ref('all')
const selectedNature = ref('all')
const selectedCategory = ref('all')
const searchQuery = ref('')

// 时间筛选
const startTime = ref('')
const endTime = ref('')

// 从JSON文件加载直播数据
const allStreamsData = ref(streamsData.streams)

// 根据筛选条件和tab筛选直播数据
const filteredStreams = computed(() => {
    let filtered = allStreamsData.value

    // 根据地区筛选
    if (selectedLocation.value !== 'all') {
        filtered = filtered.filter(stream => stream.location === selectedLocation.value)
    }

    // 根据办学性质筛选
    if (selectedNature.value !== 'all') {
        filtered = filtered.filter(stream => stream.nature === selectedNature.value)
    }

    // 根据学校类别筛选
    if (selectedCategory.value !== 'all') {
        filtered = filtered.filter(stream => stream.category === selectedCategory.value)
    }

    // 时间范围筛选
    if (startTime.value || endTime.value) {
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

                if (startTime.value && endTime.value) {
                    const start = new Date(startTime.value)
                    const end = new Date(endTime.value)
                    return sessionStartDateTime >= start && sessionStartDateTime <= end
                } else if (startTime.value) {
                    const start = new Date(startTime.value)
                    return sessionStartDateTime >= start
                } else if (endTime.value) {
                    const end = new Date(endTime.value)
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

// 已激活的筛选条件
const activeFilters = computed(() => {
  const filters = []

  if (selectedLocation.value !== 'all') {
    const location = locations.value.find(loc => loc.id === selectedLocation.value)
    filters.push({
      type: 'location',
      value: selectedLocation.value,
      text: `地区: ${location ? location.name : selectedLocation.value}`
    })
  }

  if (selectedNature.value !== 'all') {
    const nature = schoolNatures.value.find(n => n.id === selectedNature.value)
    filters.push({
      type: 'nature',
      value: selectedNature.value,
      text: `性质: ${nature ? nature.name : selectedNature.value}`
    })
  }

  if (selectedCategory.value !== 'all') {
    const category = schoolCategories.value.find(c => c.id === selectedCategory.value)
    filters.push({
      type: 'category',
      value: selectedCategory.value,
      text: `类别: ${category ? category.name : selectedCategory.value}`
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

const handleSearch = () => {
    console.log('搜索关键词:', searchQuery.value)
    // 执行搜索逻辑
}

const removeFilter = (type, value) => {
  switch(type) {
    case 'location':
      selectedLocation.value = 'all'
      break
    case 'nature':
      selectedNature.value = 'all'
      break
    case 'category':
      selectedCategory.value = 'all'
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
  selectedLocation.value = 'all'
  selectedNature.value = 'all'
  selectedCategory.value = 'all'
  startTime.value = ''
  endTime.value = ''
}

// 点击直播卡片跳转
const goToLiveDetail = (liveID) => {
    // 找到该高校的第一个直播场次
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

onMounted(() => {
    console.log('BriefingWeb 组件已挂载')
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
    padding: 0 16px;
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 20px;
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
    padding: 20px;
    border-bottom: 1px solid #f0f0f0;
}

.school-logo {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    overflow: hidden;
    margin-right: 16px;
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
    font-size: 18px;
    font-weight: 600;
    color: #262626;
    margin: 0 0 8px 0;
    line-height: 1.3;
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
    padding: 16px;
}

.stream-institution {
    font-size: 16px;
    font-weight: 600;
    color: #262626;
    margin-bottom: 12px;
    line-height: 1.4;
}

.stream-sessions {
    margin-bottom: 12px;
}

.sessions-count {
    font-size: 16px;
    color: #ff6600;
    font-weight: 600;
    margin-bottom: 12px;
}

.sessions-status {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.status-item {
    display: flex;
    align-items: center;
    gap: 8px;
}

.status-dot {
    width: 8px;
    height: 8px;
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
    font-size: 13px;
    line-height: 1.3;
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
    margin-top: auto;
}

.stream-detail-link:hover {
    color: #e55a00;
    transform: translateX(2px);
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
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 16px;
    }
}

@media (max-width: 768px) {
    .streams-grid {
        padding: 0 15px;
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
        padding: 0 8px;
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
</style>

