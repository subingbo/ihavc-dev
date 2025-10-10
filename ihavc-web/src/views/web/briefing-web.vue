<template>
    <div class="briefing-page">
        <!-- 页面标题 -->
        <div class="page-header">
            <h1 class="page-title">宣讲会信息</h1>
            <div class="search-box">
                <input
                    v-model="searchKeyword"
                    class="search-input"
                    placeholder="搜索宣讲会"
                    @keyup.enter="handleSearch"
                />
                <button class="search-btn" @click="handleSearch">
                    <el-icon><Search /></el-icon>
                </button>
            </div>
        </div>

        <!-- 主要内容区域 -->
        <div class="container">

                    <!-- 分类标签 -->
                    <div class="category-tabs">
                        <button
                            v-for="category in categories"
                            :key="category.id"
                            class="category-tab"
                            :class="{
                'category-tab-active': category.active,
                'category-tab-inactive': !category.active
              }"
                            @click="setActiveCategory(category.id)"
                        >
                            {{ category.name }}
                        </button>
                    </div>

                    <!-- 宣讲会内容 -->
                    <div class="seminars-content">
                        <!-- 高校宣讲会 -->
                        <section class="seminar-section" v-if="showUniversitySeminars">
                            <h2 class="section-title">高校直播</h2>
                            <div class="seminars-grid">
                                <div
                                    v-for="seminar in universitySeminars"
                                    :key="seminar.id"
                                    class="seminar-card"
                                    @click="viewSeminarDetail(seminar)"
                                >
                                    <div class="seminar-image-container">
                                        <div
                                            class="seminar-image"
                                            :style="{ backgroundImage: `url('${seminar.image}')` }"
                                        ></div>
                                        <div class="image-overlay"></div>
                                        <div class="image-content">
                                            <p class="institution-name">{{ seminar.institution }}</p>
                                            <h3 class="seminar-title">{{ seminar.title }}</h3>
                                        </div>
                                    </div>
                                    <div class="seminar-info">
                                        <p class="seminar-details">
                                            <span class="detail-label">时间：</span>{{ seminar.time }}<br/>
                                            <span class="detail-label">地点：</span>{{ seminar.location }}<br/>
                                            <span class="detail-label">参与学校：</span>{{ seminar.participants }}
                                        </p>
                                        <div class="seminar-actions">
                                            <button class="detail-button" @click.stop="viewSeminarDetail(seminar)">
                                                查看详情
                                            </button>
                                            <button class="book-button" @click.stop="bookSeminar(seminar)">
                                                立即观看
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>

                        <!-- 中学宣讲会 -->
                        <section class="seminar-section" v-if="showSchoolSeminars">
                            <h2 class="section-title">中学宣讲会</h2>
                            <div class="seminars-grid">
                                <div
                                    v-for="seminar in schoolSeminars"
                                    :key="seminar.id"
                                    class="seminar-card"
                                    @click="viewSeminarDetail(seminar)"
                                >
                                    <div class="seminar-image-container">
                                        <div
                                            class="seminar-image"
                                            :style="{ backgroundImage: `url('${seminar.image}')` }"
                                        ></div>
                                        <div class="image-overlay"></div>
                                        <div class="image-content">
                                            <p class="institution-name">{{ seminar.institution }}</p>
                                            <h3 class="seminar-title">{{ seminar.title }}</h3>
                                        </div>
                                    </div>
                                    <div class="seminar-info">
                                        <p class="seminar-details">
                                            <span class="detail-label">时间：</span>{{ seminar.time }}<br/>
                                            <span class="detail-label">地点：</span>{{ seminar.location }}<br/>
                                            <span class="detail-label">参与高校：</span>{{ seminar.participants }}
                                        </p>
                                        <div class="seminar-actions">
                                            <button class="detail-button" @click.stop="viewSeminarDetail(seminar)">
                                                查看详情
                                            </button>
                                            <button class="book-button" @click.stop="bookSeminar(seminar)">
                                                在线预约
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>
                    </div>
                </div>
    </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue'

export default {
    name: 'SeminarInfo',
    setup() {
        // 响应式数据
        const searchKeyword = ref('')

        // 分类数据
        const categories = ref([
            { id: 1, name: '全部', active: true },
            { id: 2, name: '高校直播', active: false },
            { id: 3, name: '中学宣讲会', active: false },
            { id: 4, name: '其他', active: false }
        ])

        // 高校宣讲会数据
        const universitySeminars = ref([
            {
                id: 1,
                institution: '北京大学',
                title: '北京大学招生宣讲会',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCymv6CxAzshIP6OUzPU03xgx7g7I7HLxBStKqLXBE2pttO6IT0P2Gc4ava0qNsCIRZlFqitfgxyCuOeUEzcOeItHTypEfzs1aqmz8HKL47GuaZ5jn6jJGJBzJJKT0v_UTJWEzR28uiFv0_LC569edu5rovdU84drHGPwRwi91Db6GN8t1Ydh32KgM_CcdN4XXoafL6AGNUihomCb6aDc-kCnXKrHpHOBO2Ix-j6j0FSk-C1tWUeicDTdhZeYNI8kGBXqOz6up6I_zu',
                time: '2024-07-15 14:00-16:00',
                location: '北京大学礼堂',
                participants: '北京市第一中学、北京市第二中学',
                type: 'university'
            },
            {
                id: 2,
                institution: '清华大学',
                title: '清华大学招生宣讲会',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuANWlnlHhGv5e794cD73Nqa6c-4XzFM4SiBAj8LlsIec9hXo99uwYq8a3v-XBdLotxA40j6DkkjMIKo6jxzp71uJEG1pG7HVOpsFkr17avBYAPZMdKws5w0Z_LWAA9EKDPZIrLLAww5I1ksP3GWzxrwM6Dc_m4M8Af15iXbv6jLgSds6XueKl1OygwP1sDLvRwIxbnmNhWsdLEzqoQAr1I8FZrMe4eXFNqKI1QMSttYR7BX3xWQyKumcFYe8G3laQ2rw8Tbz5N6ZtRp',
                time: '2024-07-16 10:00-12:00',
                location: '清华大学新清华学堂',
                participants: '北京市第四中学、北京市八十中学',
                type: 'university'
            }
        ])

        // 中学宣讲会数据
        const schoolSeminars = ref([
            {
                id: 3,
                institution: '北京市第一中学',
                title: '升学辅导宣讲会',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFdUi5hdi5aZgyCzFz3iVf82vhKwHvk21toHMdCNKD4GmbaYqXO8tMfejyCVUbB9vFobydi0lIh4nFSzr2WN4kmv-ttRfSA9I7SQvZ0ixV0eNYQqRAbcSBhDCqgP3oCBG8J5mQgPnvjsoODG8uGWZUmg51E9ZCjSMA9_fI2TrbXtIH_QX-PqFW_pPgiFI38qexVcjujsl-5OSpgPtlaGtMC42-Cwww0nCBeys5s6mKjx1K6UvuEXLZS8JBCwuA9RxykiALl21x3zjy',
                time: '2024-07-17 15:00-17:00',
                location: '北京市第一中学报告厅',
                participants: '北京大学、清华大学',
                type: 'school'
            },
            {
                id: 4,
                institution: '上海市实验中学',
                title: '升学辅导宣讲会',
                image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ9i5epKpGQVpmKfPjRgMiJaVZ7AtRdzt1iT7FTu0hBHMwdbwcbaKFNlJMU4KoleaEvtobjlCI1tOClGR_KdH16DkePTP3VVOzAsNdRMkk3HDZLvjnppylZfAHRiwzOtQmo38l4smblJ6jVQQZg05KLUd83y1y8N_ydn8gyniJQqUUPDEGzNJmQka4HwDnMqKj90fAG9QSanM7NcG-trbqR4o2ezu_t9rhprUvEi-HOxq5TBAeo_1EWAWCK7NWefsrkmX469gqMRiT',
                time: '2024-07-18 14:30-16:30',
                location: '上海市实验中学太谷堂',
                participants: '复旦大学、上海交通大学',
                type: 'school'
            }
        ])

        // 用户头像
        const userAvatar = ref('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80')

        // 计算属性
        const activeCategory = computed(() => {
            return categories.value.find(category => category.active)
        })

        const showUniversitySeminars = computed(() => {
            return activeCategory.value.name === '全部' || activeCategory.value.name === '高校直播'
        })

        const showSchoolSeminars = computed(() => {
            return activeCategory.value.name === '全部' || activeCategory.value.name === '中学宣讲会'
        })

        // 方法
        const setActiveCategory = (categoryId) => {
            categories.value.forEach(category => {
                category.active = category.id === categoryId
            })
        }

        const handleSearch = () => {
            console.log('搜索关键词:', searchKeyword.value)
            // 执行搜索逻辑
        }

        const viewSeminarDetail = (seminar) => {
            console.log('查看宣讲会详情:', seminar.title)
            // 跳转到详情页面
        }

        const bookSeminar = (seminar) => {
            console.log('预约宣讲会:', seminar.title)
            // 执行预约逻辑
        }

        onMounted(() => {
            console.log('SeminarInfo 组件已挂载')
        })

        return {
            searchKeyword,
            categories,
            universitySeminars,
            schoolSeminars,
            userAvatar,
            activeCategory,
            showUniversitySeminars,
            showSchoolSeminars,
            setActiveCategory,
            handleSearch,
            viewSeminarDetail,
            bookSeminar
        }
    }
}
</script>

<style scoped>
/* 页面基础样式 */
.briefing-page {
    font-family: 'Public Sans', sans-serif;
    background-color: #f6f7f8;
    color: #101922;
}

/* 页面标题 */
.page-header {
    background-color: white;
    padding: 24px 12px;
    margin-bottom: 24px;
    border-bottom: 1px solid #E5E5E5;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 24px;
}

.page-title {
    font-size: 28px;
    font-weight: bold;
    color: #101922;
    margin: 0;
    flex-shrink: 0;
}

/* 搜索框样式 */
.search-box {
    position: relative;
    width: 300px;
    flex-shrink: 0;
}

.search-input {
    width: 100%;
    padding: 10px 40px 10px 16px;
    border: 1px solid #E5E5E5;
    border-radius: 6px;
    background-color: #F8F9FA;
    font-size: 14px;
    transition: all 0.3s ease;
}

.search-input:focus {
    outline: none;
    border-color: #ff6d00;
    background-color: white;
}

.search-input::placeholder {
    color: #999999;
}

.search-btn {
    position: absolute;
    right: 8px;
    top: 50%;
    transform: translateY(-50%);
    background: none;
    border: none;
    color: #666666;
    cursor: pointer;
    padding: 4px;
    border-radius: 4px;
    transition: all 0.3s ease;
}

.search-btn:hover {
    color: #ff6d00;
    background-color: rgba(255, 109, 0, 0.1);
}

.container {
    width: 100%;
    max-width: 64rem;
    margin: 0 auto;
    padding: 0 12px;
}

/* 分类标签 */
.category-tabs {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 32px;
    padding-bottom: 16px;
    border-bottom: 1px solid rgba(19, 127, 236, 0.2);
}

.dark-mode .category-tabs {
    border-bottom-color: rgba(19, 127, 236, 0.3);
}

.category-tab {
    padding: 8px 16px;
    border: none;
    border-radius: 6px;
    font-size: 14px;
    cursor: pointer;
    transition: all 0.3s;
}

.category-tab-active {
    background-color: #ff6d00;
    color: white;
    font-weight: 600;
}

.category-tab-inactive {
    background-color: transparent;
    color: #101922;
    font-weight: 500;
}

.dark-mode .category-tab-inactive {
    color: #f6f7f8;
}

.category-tab-inactive:hover {
    background-color: rgba(19, 127, 236, 0.1);
}

.dark-mode .category-tab-inactive:hover {
    background-color: rgba(19, 127, 236, 0.2);
}

/* 宣讲会内容 */
.seminars-content {
    display: flex;
    flex-direction: column;
    gap: 48px;
}

.seminar-section {
    width: 100%;
}

.section-title {
    margin-bottom: 24px;
    padding-left: 16px;
    border-left: 4px solid #ff6d00;
    font-size: 24px;
    font-weight: bold;
    color: #101922;
}

.dark-mode .section-title {
    color: #f6f7f8;
}

.seminars-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 32px;
}

@media (min-width: 768px) {
    .seminars-grid {
        grid-template-columns: repeat(2, 1fr);
    }
}

/* 宣讲会卡片 */
.seminar-card {
    overflow: hidden;
    border-radius: 8px;
    background-color: #f6f7f8;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    cursor: pointer;
    transition: box-shadow 0.3s;
}

.dark-mode .seminar-card {
    background-color: #101922;
    box-shadow: 0 4px 6px rgba(19, 127, 236, 0.1);
}

.seminar-card:hover {
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
}

.dark-mode .seminar-card:hover {
    box-shadow: 0 10px 25px rgba(19, 127, 236, 0.2);
}

.seminar-image-container {
    position: relative;
    height: 192px;
    width: 100%;
    overflow: hidden;
}

.seminar-image {
    width: 100%;
    height: 100%;
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    transition: transform 0.3s;
}

.seminar-card:hover .seminar-image {
    transform: scale(1.05);
}

.image-overlay {
    position: absolute;
    inset: 0;
    background: linear-gradient(to top, rgba(0, 0, 0, 0.5), transparent);
}

.image-content {
    position: absolute;
    bottom: 0;
    left: 0;
    padding: 16px;
    color: white;
}

.institution-name {
    font-weight: 600;
    margin-bottom: 4px;
}

.seminar-title {
    font-size: 18px;
    font-weight: bold;
}

.seminar-info {
    padding: 16px;
}

.seminar-details {
    margin-bottom: 12px;
    font-size: 14px;
    color: rgba(16, 25, 34, 0.7);
    line-height: 1.5;
}

.dark-mode .seminar-details {
    color: rgba(246, 247, 248, 0.7);
}

.detail-label {
    font-weight: 600;
}

.seminar-actions {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: 8px;
}

.detail-button {
    padding: 8px 16px;
    border: none;
    border-radius: 6px;
    background-color: transparent;
    color: #ff6d00;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: background-color 0.3s;
}

.detail-button:hover {
    background-color: rgba(236, 84, 19, 0.1);
}

.dark-mode .detail-button:hover {
    background-color: rgba(19, 127, 236, 0.2);
}

.book-button {
    padding: 8px 16px;
    border: none;
    border-radius: 6px;
    background-color: #ff6d00;
    color: white;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: opacity 0.3s;
}

.book-button:hover {
    opacity: 0.9;
}

/* 响应式设计 */
@media (max-width: 768px) {
    .container {
        padding: 0 8px;
    }

    .page-header {
        flex-direction: column;
        align-items: flex-start;
        gap: 16px;
    }

    .page-title {
        font-size: 24px;
    }

    .search-box {
        width: 100%;
        max-width: 300px;
    }

    .category-tabs {
        flex-wrap: wrap;
    }
}

@media (max-width: 480px) {
    .page-header {
        padding: 16px 0;
    }

    .page-title {
        font-size: 20px;
    }

    .search-input {
        padding: 8px 32px 8px 12px;
        font-size: 13px;
    }
}
</style>