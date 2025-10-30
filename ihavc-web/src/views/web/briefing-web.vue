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
      <div class="nav-content">
        <div class="nav-left">
          <!-- 院校所属 -->
          <div class="filter-group">
            <span class="filter-label">院校所属</span>
            <div class="filter-tags">
              <div 
                v-for="location in locations" 
                :key="location.id"
                :class="['filter-tag', { active: selectedLocation === location.id }]"
                @click="selectedLocation = location.id"
              >
                {{ location.name }}
              </div>
            </div>
          </div>
          
          <!-- 办学性质 -->
          <div class="filter-group">
            <span class="filter-label">办学性质</span>
            <div class="filter-tags">
              <div 
                v-for="nature in schoolNatures" 
                :key="nature.id"
                :class="['filter-tag', { active: selectedNature === nature.id }]"
                @click="selectedNature = nature.id"
              >
                {{ nature.name }}
              </div>
            </div>
          </div>

          <!-- 学校类别 -->
          <div class="filter-group">
            <span class="filter-label">学校类别</span>
            <div class="filter-tags">
              <div
                v-for="category in schoolCategories"
                :key="category.id"
                :class="['filter-tag', { active: selectedCategory === category.id }]"
                @click="selectedCategory = category.id"
              >
                {{ category.name }}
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
                <div class="stream-thumbnail">
                    <img :src="stream.image" :alt="stream.title">
                    <div class="status-badge" :class="getStatusClass(stream.status)">
                        {{ stream.status }}
                    </div>
                    <div class="viewer-count" v-if="stream.viewers">
                        {{ stream.viewers }}人观看
                    </div>
<!--                    <div class="stream-time" v-if="stream.time">-->
<!--                        {{ stream.time }}-->
<!--                    </div>-->
                </div>
                <div class="stream-info">
                    <h3 class="stream-title">{{ stream.title }}</h3>
                    <p class="stream-institution">{{ stream.institution }}</p>
                    <div class="stream-meta" v-if="stream.description">
                        <p class="stream-description">{{ stream.description }}</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import router from '../../router'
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
        // 直播院校：显示正在直播的内容
        return filtered.filter(stream => stream.status === '直播中')
    } else if (activeTopTab.value === 'preview') {
        // 直播预告：显示即将开始和预约中的内容
        return filtered.filter(stream => stream.status === '即将开始' || stream.status === '预约中')
    } else if (activeTopTab.value === 'replay') {
        // 直播回放：显示回放内容
        return filtered.filter(stream => stream.status === '回放')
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

const handleSearch = () => {
    console.log('搜索关键词:', searchQuery.value)
    // 执行搜索逻辑
}

// 点击直播卡片跳转
const goToLiveDetail = (liveID) => {
    router.push({
        name:'LiveStreamDetail',
        params:{
            id:liveID
        }
    })
}

onMounted(() => {
    console.log('BriefingWeb 组件已挂载')
})
</script>

<style scoped>
.briefing-container {
    min-height: 100vh;
    background: #f5f5f5;
    padding: 0;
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
    padding: 0 20px;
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
    color: #ff6600;
}

.tab-item.active {
    color: #ff6600;
    border-bottom-color: #ff6600;
    background: rgba(255, 102, 0, 0.05);
}

/* 分类导航样式 */
.category-nav {
    background: white;
    border-bottom: 1px solid #e0e0e0;
    padding: 20px 0;
    margin-bottom: 20px;
}

.nav-content {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 40px;
}

.nav-left {
    display: flex;
    flex-direction: column;
    gap: 16px;
    flex: 1;
    min-width: 0;
}

.filter-group {
    display: flex;
    align-items: flex-start;
    gap: 15px;
    width: 100%;
}

.filter-label {
    font-size: 14px;
    color: #666;
    white-space: nowrap;
    font-weight: 500;
    min-width: 70px;
    padding-top: 8px;
}

.filter-tags {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
    flex: 1;
    min-width: 0;
}

.filter-tag {
    padding: 8px 16px;
    background: #f8f8f8;
    border: 1px solid #e0e0e0;
    border-radius: 6px;
    color: #666;
    cursor: pointer;
    transition: all 0.2s ease;
    font-size: 14px;
    white-space: nowrap;
    flex-shrink: 0;
}

.filter-tag:hover {
    background: #fff3e6;
    border-color: #ff6600;
    color: #ff6600;
}

.filter-tag.active {
    background: #ff6600;
    border-color: #ff6600;
    color: white;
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
    padding: 0 20px;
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

.stream-thumbnail {
    width: 100%;
    height: 160px;
    position: relative;
    overflow: hidden;
}

.stream-thumbnail img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.3s ease;
}

.stream-card:hover .stream-thumbnail img {
    transform: scale(1.05);
}

.status-badge {
    position: absolute;
    top: 8px;
    left: 8px;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
    font-weight: 500;
    color: white;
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

.viewer-count {
    position: absolute;
    top: 8px;
    right: 8px;
    background: rgba(0, 0, 0, 0.7);
    color: white;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
}

.stream-time {
    position: absolute;
    bottom: 8px;
    right: 8px;
    background: rgba(0, 0, 0, 0.7);
    color: white;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
}

.stream-info {
    padding: 16px;
}

.stream-title {
    font-size: 16px;
    font-weight: 600;
    color: #262626;
    margin-bottom: 8px;
    line-height: 1.4;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
    text-overflow: ellipsis;
}

.stream-institution {
    font-size: 14px;
    color: #ff6600;
    margin-bottom: 8px;
    font-weight: 500;
}

.stream-description {
    font-size: 13px;
    color: #8c8c8c;
    line-height: 1.4;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
    text-overflow: ellipsis;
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
    .tab-container {
        padding: 0 15px;
    }
    
    .top-tab {
        padding: 14px 20px;
        font-size: 15px;
    }
    
    .nav-content {
        flex-direction: column;
        gap: 20px;
        align-items: stretch;
    }
    
    .nav-left {
        flex-direction: column;
        gap: 20px;
        align-items: stretch;
    }
    
    .filter-group {
        flex-direction: column;
        gap: 10px;
        align-items: flex-start;
    }
    
    .filter-tags {
        flex-wrap: wrap;
    }
    
    .streams-grid {
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 16px;
    }
}

@media (max-width: 768px) {
    .category-nav {
        padding: 15px 0;
    }
    
    .nav-content {
        padding: 0 15px;
    }
    
    .search-input {
        width: 150px;
    }
    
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
    
    .stream-title {
        font-size: 15px;
    }
}

@media (max-width: 480px) {
    .top-tab {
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
    
    .filter-tags {
        gap: 6px;
    }
    
    .filter-tag {
        padding: 6px 12px;
        font-size: 13px;
    }
}
</style>

