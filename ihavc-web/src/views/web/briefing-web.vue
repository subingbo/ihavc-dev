<template>
    <div class="briefing-container">
        <!-- 页面头部 -->
        <div class="page-header">
            <h1 class="page-title">直播平台</h1>
            <div class="search-box">
                <input type="text" class="search-input" placeholder="搜索直播内容..." v-model="searchQuery">
                <button class="search-btn">搜索</button>
            </div>
        </div>

        <!-- 分类标签 -->
        <div class="category-tabs">
            <div 
                v-for="category in categories" 
                :key="category"
                class="category-tab"
                :class="{ active: selectedCategory === category }"
                @click="selectedCategory = category"
            >
                {{ category }}
            </div>
        </div>

        <!-- 主要内容区域 -->
        <div class="main-content">
            <!-- 主直播展示区域 -->
            <div class="main-stream">
                <div class="stream-video">
                    <img :src="currentStream.thumbnail" :alt="currentStream.title">
                    <div class="live-indicator">🔴 直播中</div>
                    <div class="viewer-count">👥 {{ currentStream.viewers }}人观看</div>
                </div>
                
                <div class="stream-info">
                    <h2 class="stream-title">{{ currentStream.title }}</h2>
                    <p class="stream-institution">{{ currentStream.institution }}</p>
                    <p class="stream-description">{{ currentStream.description }}</p>
                    <div class="stream-tags">
                        <span v-for="tag in currentStream.tags" :key="tag" class="tag">{{ tag }}</span>
                    </div>
                    <div class="stream-actions">
                        <button class="action-btn join-btn" @click="joinStream">立即观看</button>
                        <button class="action-btn bookmark-btn" @click="bookmarkStream">收藏</button>
                    </div>
                </div>
            </div>

            <!-- 右侧直播列表 -->
            <div class="sidebar">
                <h3 class="sidebar-title">人气直播</h3>
                
                <div class="stream-list">
                    <div 
                        v-for="stream in sidebarStreams" 
                        :key="stream.id"
                        class="stream-item"
                        @click="switchStream(stream)"
                    >
                        <div class="stream-thumbnail">
                            <img :src="stream.thumbnail" :alt="stream.title">
                            <div class="thumbnail-overlay">{{ stream.duration }}</div>
                        </div>
                        <div class="stream-details">
                            <h4 class="stream-item-title">{{ stream.title }}</h4>
                            <p class="stream-item-institution">{{ stream.institution }}</p>
                            <div class="stream-item-stats">
                                <span class="viewers-info">{{ stream.viewers }}</span>
                                <span class="time">{{ stream.time }}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 底部推荐直播区域 -->
        <div class="recommended-section">
            <h3 class="section-title">推荐直播</h3>
            <div class="recommended-grid">
                <div 
                    v-for="stream in recommendedStreams" 
                    :key="stream.id"
                    class="recommended-item"
                    @click="switchStream(stream)"
                >
                    <div class="recommended-thumbnail">
                        <img :src="stream.thumbnail" :alt="stream.title">
                        <div class="status-badge" :class="`status-${stream.status}`">
                            {{ stream.statusText }}
                        </div>
                    </div>
                    <div class="recommended-info">
                        <h4 class="recommended-title">{{ stream.title }}</h4>
                        <p class="recommended-institution">{{ stream.institution }}</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue'

export default {
    name: 'BriefingWeb',
    setup() {
        // 响应式数据
        const searchQuery = ref('')
        const selectedCategory = ref('全部')

        // 分类数据
        const categories = ref(['全部', '技术分享', '学术讲座', '企业培训', '在线课程', '研讨会'])

        // 当前主直播数据
        const currentStream = ref({
            id: 1,
            title: '北京大学2024年招生宣讲会',
            institution: '北京大学',
            description: '北京大学招生办公室为广大考生和家长详细介绍2024年招生政策、专业设置、培养方案等重要信息。',
            image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
            viewers: '2.3万',
            tags: ['招生政策', '专业介绍', '答疑解惑'],
            status: 'live'
        })

        // 侧边栏直播列表数据
        const sidebarStreams = ref([
            {
                id: 1,
                title: '北京大学2024年招生宣讲会',
                institution: '北京大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
                viewers: '2.3万',
                duration: '1:23:45',
                startTime: '14:00',
                status: 'live'
            },
            {
                id: 2,
                title: '清华大学招生宣讲会',
                institution: '清华大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
                viewers: '1.8万',
                duration: '0:45:12',
                startTime: '10:00',
                status: 'live'
            },
            {
                id: 3,
                title: '复旦大学专业介绍',
                institution: '复旦大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
                viewers: '1.2万',
                duration: '2:10:30',
                startTime: '15:30',
                status: 'live'
            },
            {
                id: 4,
                title: '上海交通大学招生咨询',
                institution: '上海交通大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
                viewers: '9500',
                duration: '0:32:18',
                startTime: '16:00',
                status: 'live'
            },
            {
                id: 5,
                title: '中山大学线上开放日',
                institution: '中山大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
                viewers: '7800',
                duration: '1:05:42',
                startTime: '09:30',
                status: 'live'
            }
        ])

        // 推荐直播数据
        const recommendedStreams = ref([
            {
                id: 6,
                title: '华中科技大学工程专业介绍',
                institution: '华中科技大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
                status: '即将开始'
            },
            {
                id: 7,
                title: '西安交通大学医学院宣讲',
                institution: '西安交通大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
                status: '回放'
            },
            {
                id: 8,
                title: '南京大学文科专业解读',
                institution: '南京大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
                status: '直播中'
            },
            {
                id: 9,
                title: '浙江大学计算机学院',
                institution: '浙江大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
                status: '预约中'
            },
            {
                id: 10,
                title: '同济大学建筑学院',
                institution: '同济大学',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
                status: '即将开始'
            }
        ])

        // 计算属性
        const activeCategory = computed(() => {
            return categories.value.find(category => category.active)
        })

        // 方法
        const setActiveCategory = (categoryId) => {
            categories.value.forEach(category => {
                category.active = category.id === categoryId
            })
        }

        const switchStream = (stream) => {
            currentStream.value = stream;
        }

        const joinStream = (stream) => {
            console.log('加入直播:', stream)
            // 这里可以添加加入直播的逻辑
        }

        const bookmarkStream = (stream) => {
            console.log('收藏直播:', stream)
            // 这里可以添加收藏直播的逻辑
        }

        const handleSearch = () => {
            console.log('搜索关键词:', searchKeyword.value)
            // 执行搜索逻辑
        }

        onMounted(() => {
            console.log('BriefingWeb 组件已挂载')
        })

        return {
            searchQuery,
            selectedCategory,
            categories,
            currentStream,
            sidebarStreams,
            recommendedStreams,
            switchStream,
            joinStream,
            bookmarkStream
        }
    }
}
</script>

<style scoped>

.briefing-container {
    min-height: 100vh;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    padding: 0;
}

.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    padding: 20px;
    background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(10px);
    border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.page-title {
    font-size: 28px;
    font-weight: bold;
    color: #212529;
    margin: 0;
}

.search-box {
    display: flex;
    align-items: center;
    background: rgba(255, 255, 255, 0.8);
    border-radius: 6px;
    /* padding: 0px 20px; */
    backdrop-filter: blur(10px);
    border: 1px solid rgba(0, 0, 0, 0.1);
    /* box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1); */
}

.search-input {
    margin-left: 12px;
    background: none;
    border: none;
    outline: none;
    color: #212529;
    font-size: 14px;
    width: 250px;
    margin-right: 10px;
}

/* .search-box:focus {
    border: 1px solid rgb(255, 89, 0);
} */

.search-input::placeholder {
    color: rgba(33, 37, 41, 0.6);
}

.search-btn {
    background: #ff6d00;
    border: none;
    color: white;
    padding: 8px 12px;
    border-radius: 0 6px 6px 0;
    cursor: pointer;
    font-size: 14px;
    transition: all 0.3s ease;
}

.search-btn:hover {
    background: #e65100;
    transform: translateY(-1px);
}

.category-tabs {
    display: flex;
    gap: 15px;
    margin-bottom: 30px;
    padding: 0 20px;
}

.category-tab {
    padding: 12px 24px;
    background: rgba(255, 255, 255, 0.8);
    border: 1px solid rgba(0, 0, 0, 0.1);
    border-radius: 25px;
    color: rgba(33, 37, 41, 0.8);
    cursor: pointer;
    transition: all 0.3s ease;
    font-size: 14px;
    backdrop-filter: blur(10px);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.category-tab:hover {
    background: rgba(255, 109, 0, 0.1);
    border-color: #ff6d00;
    color: #212529;
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.category-tab.active {
    background: #ff6d00;
    border-color: #ff6d00;
    color: #ffffff;
    box-shadow: 0 4px 15px rgba(255, 109, 0, 0.4);
}

.main-content {
    display: flex;
    gap: 20px;
    margin-bottom: 40px;
    padding: 0 20px;
}

.main-stream {
    flex: 2;
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    overflow: hidden;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(0, 0, 0, 0.1);
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.stream-video {
    width: 100%;
    height: 400px;
    background: #000;
    position: relative;
    overflow: hidden;
}

.stream-video img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.live-indicator {
    position: absolute;
    top: 15px;
    left: 15px;
    background: linear-gradient(45deg, #ff4444, #ff6666);
    color: white;
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: bold;
    animation: pulse 2s infinite;
    box-shadow: 0 2px 10px rgba(255, 68, 68, 0.4);
}

@keyframes pulse {
    0% { opacity: 1; transform: scale(1); }
    50% { opacity: 0.8; transform: scale(1.05); }
    100% { opacity: 1; transform: scale(1); }
}

.viewer-count {
    position: absolute;
    top: 15px;
    right: 15px;
    background: rgba(0, 0, 0, 0.8);
    color: white;
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 12px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.1);
}

.stream-info {
    padding: 25px;
}

.stream-title {
    font-size: 22px;
    font-weight: bold;
    color: #212529;
    margin-bottom: 10px;
    line-height: 1.3;
}

.stream-institution {
    color: #ff6d00;
    font-size: 16px;
    margin-bottom: 15px;
    font-weight: 500;
}

.stream-description {
    color: rgba(33, 37, 41, 0.8);
    font-size: 14px;
    line-height: 1.6;
    margin-bottom: 20px;
}

.stream-tags {
    display: flex;
    gap: 10px;
    margin-bottom: 25px;
    flex-wrap: wrap;
}

.tag {
    background: rgba(255, 109, 0, 0.1);
    color: #ff6d00;
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 12px;
    border: 1px solid rgba(255, 109, 0, 0.3);
    transition: all 0.3s ease;
}

.tag:hover {
    background: rgba(255, 109, 0, 0.2);
    transform: translateY(-1px);
}

.stream-actions {
    display: flex;
    gap: 15px;
}

.action-btn {
    padding: 12px 24px;
    border-radius: 25px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.3s ease;
}

.join-btn {
    background: linear-gradient(45deg, #ff6d00, #ff8f00);
    color: white;
    box-shadow: 0 4px 15px rgba(255, 109, 0, 0.4);
}

.join-btn:hover {
    background: linear-gradient(45deg, #e65100, #f57c00);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 109, 0, 0.6);
}

.bookmark-btn {
    background: rgba(255, 255, 255, 0.8);
    color: rgba(33, 37, 41, 0.8);
    border: 1px solid rgba(0, 0, 0, 0.1);
}

.bookmark-btn:hover {
    background: rgba(255, 255, 255, 1);
    color: #212529;
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.sidebar {
    flex: 1;
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    padding: 20px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(0, 0, 0, 0.1);
    max-height: 600px;
    overflow-y: auto;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

.sidebar-title {
    font-size: 18px;
    font-weight: bold;
    color: #212529;
    margin-bottom: 20px;
    padding-bottom: 12px;
    border-bottom: 2px solid rgba(255, 109, 0, 0.3);
    position: relative;
}

.sidebar-title::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    width: 30px;
    height: 2px;
    background: #ff6d00;
}

.stream-list {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.stream-item {
    display: flex;
    gap: 12px;
    padding: 15px;
    background: rgba(255, 255, 255, 0.8);
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.3s ease;
    border: 1px solid rgba(0, 0, 0, 0.05);
    position: relative;
    overflow: hidden;
}

.stream-item::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 3px;
    height: 100%;
    background: transparent;
    transition: all 0.3s ease;
}

.stream-item:hover {
    background: rgba(255, 109, 0, 0.1);
    border-color: rgba(255, 109, 0, 0.3);
    transform: translateX(5px);
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
}

.stream-item:hover::before {
    background: #ff6d00;
}

.stream-thumbnail {
    width: 90px;
    height: 68px;
    border-radius: 10px;
    overflow: hidden;
    position: relative;
    flex-shrink: 0;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.stream-thumbnail img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.3s ease;
}

.stream-item:hover .stream-thumbnail img {
    transform: scale(1.05);
}

.thumbnail-overlay {
    position: absolute;
    bottom: 4px;
    right: 4px;
    background: rgba(0, 0, 0, 0.9);
    color: white;
    padding: 3px 8px;
    border-radius: 6px;
    font-size: 10px;
    font-weight: 500;
}

.stream-details {
    flex: 1;
    min-width: 0;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.stream-item-title {
    font-size: 14px;
    font-weight: 600;
    color: #212529;
    margin-bottom: 6px;
    line-height: 1.3;
    overflow: hidden;
    text-overflow: ellipsis;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
}

.stream-item-institution {
    font-size: 12px;
    color: #ff6d00;
    margin-bottom: 8px;
    font-weight: 500;
}

.stream-item-stats {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: 11px;
    color: rgba(33, 37, 41, 0.6);
}

.viewers-info {
    display: flex;
    align-items: center;
    gap: 4px;
}

.viewers-info::before {
    content: '👥';
    font-size: 10px;
}

.recommended-section {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    padding: 30px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(0, 0, 0, 0.1);
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
    margin: 0 20px;
}

.section-title {
    font-size: 22px;
    font-weight: bold;
    color: #212529;
    margin-bottom: 25px;
    padding-bottom: 15px;
    border-bottom: 2px solid rgba(255, 109, 0, 0.3);
    position: relative;
}

.section-title::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    width: 50px;
    height: 2px;
    background: #ff6d00;
}

.recommended-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap: 20px;
}

.recommended-item {
    background: rgba(255, 255, 255, 0.8);
    border-radius: 15px;
    overflow: hidden;
    cursor: pointer;
    transition: all 0.3s ease;
    border: 1px solid rgba(0, 0, 0, 0.05);
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

.recommended-item:hover {
    background: rgba(255, 109, 0, 0.1);
    border-color: rgba(255, 109, 0, 0.3);
    transform: translateY(-8px);
    box-shadow: 0 12px 35px rgba(0, 0, 0, 0.15);
}

.recommended-thumbnail {
    width: 100%;
    height: 130px;
    position: relative;
    overflow: hidden;
}

.recommended-thumbnail img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.3s ease;
}

.recommended-item:hover .recommended-thumbnail img {
    transform: scale(1.1);
}

.status-badge {
    position: absolute;
    top: 10px;
    left: 10px;
    padding: 5px 10px;
    border-radius: 15px;
    font-size: 11px;
    font-weight: bold;
    color: white;
    backdrop-filter: blur(10px);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
}

.status-live {
    background: linear-gradient(45deg, #ff4444, #ff6666);
}

.status-upcoming {
    background: linear-gradient(45deg, #ff6d00, #ff8f00);
}

.status-replay {
    background: linear-gradient(45deg, #666, #888);
}

.status-booking {
    background: linear-gradient(45deg, #4CAF50, #66BB6A);
}

.recommended-info {
    padding: 18px;
}

.recommended-title {
    font-size: 15px;
    font-weight: 600;
    color: #212529;
    margin-bottom: 8px;
    line-height: 1.3;
    overflow: hidden;
    text-overflow: ellipsis;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
}

.recommended-institution {
    font-size: 13px;
    color: #ff6d00;
    font-weight: 500;
}

/* 响应式设计 */
@media (max-width: 1200px) {
    .main-container {
        flex-direction: column;
    }
    
    .sidebar {
        max-height: none;
    }
    
    .recommended-grid {
        grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
    }
}

@media (max-width: 768px) {
    .briefing-container {
        padding: 0;
    }
    
    .page-header {
        flex-direction: column;
        gap: 15px;
        align-items: stretch;
        padding: 15px;
    }
    
    .search-input {
        width: 200px;
    }
    
    .category-tabs {
        flex-wrap: wrap;
        gap: 10px;
        padding: 0 15px;
    }
    
    .main-content {
        padding: 0 15px;
    }
    
    .stream-video {
        height: 250px;
    }
    
    .recommended-grid {
        grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
        gap: 15px;
    }
    
    .stream-item {
        padding: 12px;
    }
    
    .stream-thumbnail {
        width: 70px;
        height: 52px;
    }
    
    .recommended-section {
        margin: 0 15px;
    }
}

/* 滚动条样式 */
.sidebar::-webkit-scrollbar {
    width: 8px;
}

.sidebar::-webkit-scrollbar-track {
    background: rgba(0, 0, 0, 0.05);
    border-radius: 4px;
}

.sidebar::-webkit-scrollbar-thumb {
    background: linear-gradient(45deg, rgba(255, 109, 0, 0.5), rgba(255, 109, 0, 0.7));
    border-radius: 4px;
    transition: all 0.3s ease;
}

.sidebar::-webkit-scrollbar-thumb:hover {
    background: linear-gradient(45deg, rgba(255, 109, 0, 0.7), rgba(255, 109, 0, 0.9));
}

/* 加载动画 */
@keyframes shimmer {
    0% { background-position: -200px 0; }
    100% { background-position: calc(200px + 100%) 0; }
}

.loading-shimmer {
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
    background-size: 200px 100%;
    animation: shimmer 1.5s infinite;
}
</style>