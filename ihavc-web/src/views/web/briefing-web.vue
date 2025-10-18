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

          <!-- 学校履历 -->
          <div class="filter-group">
            <span class="filter-label">学校履历</span>
            <div class="filter-tags">
              <div 
                v-for="level in schoolLevels" 
                :key="level.id"
                :class="['filter-tag', { active: selectedLevel === level.id }]"
                @click="selectedLevel = level.id"
              >
                {{ level.name }}
              </div>
            </div>
          </div>
        </div>
        
        <div class="nav-right">
          <!-- 搜索框 -->
          <div class="search-box">
            <input 
              type="text" 
              class="search-input" 
              placeholder="搜索直播内容..."
              v-model="searchQuery"
            />
            <button class="search-btn">搜索</button>
          </div>
        </div>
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
                    <div class="stream-time" v-if="stream.time">
                        {{ stream.time }}
                    </div>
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

// 顶部Tab数据
const topTabs = ref([
  { id: 'schools', name: '直播院校' },
  { id: 'preview', name: '直播预告' },
  { id: 'replay', name: '直播回放' }
])

const activeTopTab = ref('schools')

// 筛选数据
const locations = ref([
  { id: 'all', name: '全部' },
  { id: 'beijing', name: '北京' },
  { id: 'tianjin', name: '天津' },
  { id: 'hebei', name: '河北' },
  { id: 'shanxi', name: '山西' },
  { id: 'neimenggu', name: '内蒙古' },
  { id: 'liaoning', name: '辽宁' },
  { id: 'jilin', name: '吉林' },
  { id: 'heilongjiang', name: '黑龙江' },
  { id: 'shanghai', name: '上海' },
  { id: 'jiangsu', name: '江苏' },
  { id: 'zhejiang', name: '浙江' },
  { id: 'anhui', name: '安徽' },
  { id: 'fujian', name: '福建' },
  { id: 'jiangxi', name: '江西' },
  { id: 'shandong', name: '山东' },
  { id: 'henan', name: '河南' },
  { id: 'hubei', name: '湖北' },
  { id: 'hunan', name: '湖南' },
  { id: 'guangdong', name: '广东' },
  { id: 'guangxi', name: '广西' },
  { id: 'hainan', name: '海南' },
  { id: 'chongqing', name: '重庆' },
  { id: 'sichuan', name: '四川' },
  { id: 'guizhou', name: '贵州' },
  { id: 'yunnan', name: '云南' },
  { id: 'xizang', name: '西藏' },
  { id: 'shaanxi', name: '陕西' },
  { id: 'gansu', name: '甘肃' },
  { id: 'qinghai', name: '青海' },
  { id: 'ningxia', name: '宁夏' },
  { id: 'xinjiang', name: '新疆' },
  { id: 'xianggang', name: '香港' },
  { id: 'aomen', name: '澳门' }
])

const schoolNatures = ref([
  { id: 'all', name: '全部' },
  { id: 'public', name: '公办' },
  { id: 'private', name: '民办' }
])

const schoolLevels = ref([
  { id: 'all', name: '全部' },
  { id: 'undergraduate', name: '本科' },
  { id: 'specialist', name: '专科' },
  { id: 'higher', name: '(高职)' }
])

// 选中状态
const selectedLocation = ref('all')
const selectedNature = ref('all')
const selectedLevel = ref('all')
const searchQuery = ref('')

// 合并所有直播数据并根据tab筛选
const allStreams = computed(() => {
    const allData = [
        ...sidebarStreams.value,
        ...recommendedStreams.value
    ]
    
    // 根据当前激活的tab筛选数据
    if (activeTopTab.value === 'schools') {
        // 直播院校：显示正在直播的内容
        return allData.filter(stream => stream.status === '直播中')
    } else if (activeTopTab.value === 'preview') {
        // 直播预告：显示即将开始和预约中的内容
        return allData.filter(stream => stream.status === '即将开始' || stream.status === '预约中')
    } else if (activeTopTab.value === 'replay') {
        // 直播回放：显示回放内容
        return allData.filter(stream => stream.status === '回放')
    }
    
    return allData
})

// 侧边栏直播列表数据
const sidebarStreams = ref([
    {
        id: 1,
        title: '华南理工大学2025年夏季高考招生直播咨询会',
        institution: '华南理工大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
        viewers: '12.5万',
        time: '2025-06-25 20:15-21:15',
        status: '直播中'
    },
    {
        id: 2,
        title: '中山大学2025年夏季高考招生直播咨询会',
        institution: '中山大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
        viewers: '8.3万',
        time: '2025-06-25 20:15-21:15',
        status: '预约中'
    },
    {
        id: 3,
        title: '暨南大学2025年夏季高考招生直播咨询会',
        institution: '暨南大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
        viewers: '6.7万',
        time: '2025-06-25 20:15-21:15',
        status: '即将开始'
    },
    {
        id: 4,
        title: '华南师范大学2025年夏季高考招生直播咨询会',
        institution: '华南师范大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
        viewers: '4.2万',
        time: '2025-06-25 20:15-21:15',
        status: '直播中'
    },
    {
        id: 5,
        title: '深圳大学2025年夏季高考招生直播咨询会',
        institution: '深圳大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
        viewers: '3.8万',
        time: '2025-06-25 20:15-21:15',
        status: '回放'
    },
    {
        id: 6,
        title: '广东工业大学2025年夏季高考招生直播咨询会',
        institution: '广东工业大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
        viewers: '7200',
        time: '2025-06-25 20:15-21:15',
        status: '预约中'
    },
    {
        id: 7,
        title: '广东财贸职业学院2025年夏季高考招生直播咨询会-数字...',
        institution: '广东财贸职业学院',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
        viewers: '5400',
        time: '2025-06-25 20:15-21:15',
        status: '回放'
    },
    {
        id: 8,
        title: '广东财贸职业学院2025年夏季高考招生直播咨询会-国际...',
        institution: '广东财贸职业学院',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
        viewers: '4800',
        time: '2025-06-25 20:15-21:15',
        status: '回放'
    }
])

// 推荐直播数据
const recommendedStreams = ref([
    {
        id: 9,
        title: '华中科技大学工程专业介绍',
        institution: '华中科技大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
        status: '即将开始'
    },
    {
        id: 10,
        title: '西安交通大学医学院宣讲',
        institution: '西安交通大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
        status: '回放'
    },
    {
        id: 11,
        title: '南京大学文科专业解读',
        institution: '南京大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
        status: '直播中'
    },
    {
        id: 12,
        title: '浙江大学计算机学院',
        institution: '浙江大学',
        image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
        status: '预约中'
    }
])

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

