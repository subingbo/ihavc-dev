<template>
    <div class="school-page">
        <!-- 页面标题 -->
        <div class="page-header">
            <h1 class="page-title">中学库</h1>
        </div>

        <!-- 主要内容 -->
        <div class="container">
            <!-- 中学库 -->
            <div class="card school-library">
                <div class="card-header">
                    <button class="tab-btn active">中学</button>
                    <div class="search-container2">
                        <input
                            v-model="schoolSearch"
                            class="search-input"
                            placeholder="请输入中学名称"
                            type="text"
                            @keyup.enter="handleSchoolSearch"
                        />
                        <button class="search-btn" @click="handleSchoolSearch">搜索</button>
                    </div>
                </div>

                <!-- 筛选条件 -->
                <div class="filter-section">
                    <div class="filter-item">
                        <span class="filter-label">所在地区:</span>
                        <div class="filter-options">
                            <a class="filter-option active" href="#">全部</a>
                            <a
                                v-for="city in guangdongCities"
                                :key="city"
                                class="filter-option"
                                href="#"
                                @click="filterByCity(city)"
                            >
                                {{ city }}
                            </a>
                        </div>
                    </div>

                    <div class="filter-item">
                        <span class="filter-label">学校类型:</span>
                        <div class="filter-options">
                            <a class="filter-option active" href="#">全部</a>
                            <a
                                v-for="type in schoolTypes"
                                :key="type"
                                class="filter-option"
                                href="#"
                                @click="filterByType(type)"
                            >
                                {{ type }}
                            </a>
                        </div>
                    </div>

                    <div class="filter-item">
                        <span class="filter-label">办学性质:</span>
                        <div class="filter-options">
                            <a class="filter-option active" href="#">全部</a>
                            <a
                                v-for="nature in schoolNatures"
                                :key="nature"
                                class="filter-option"
                                href="#"
                                @click="filterByNature(nature)"
                            >
                                {{ nature }}
                            </a>
                        </div>
                    </div>

                    <div class="filter-item">
                        <span class="filter-label">学校特色:</span>
                        <div class="filter-options">
                            <a class="filter-option active" href="#">全部</a>
                            <a
                                v-for="feature in schoolFeatures"
                                :key="feature"
                                class="filter-option"
                                href="#"
                                @click="filterByFeature(feature)"
                            >
                                {{ feature }}
                            </a>
                        </div>
                    </div>

                    <div class="filter-item">
                        <span class="filter-label">学校等级:</span>
                        <div class="filter-options">
                            <a class="filter-option active" href="#">全部</a>
                            <a
                                v-for="level in schoolLevels"
                                :key="level"
                                class="filter-option"
                                href="#"
                                @click="filterByLevel(level)"
                            >
                                {{ level }}
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- 学校卡片网格 -->
            <div class="schools-grid">
                <div
                    v-for="school in schools"
                    :key="school.id"
                    class="school-card"
                >
                    <img
                        class="school-logo"
                        :src="school.logo"
                        :alt="'Logo for ' + school.name"
                    />
                    <div class="school-info">
                        <h2 class="school-name">{{ school.name }}</h2>
                        <div class="school-basic">
                            <span class="location">{{ school.location }}</span>
                            <span class="separator">|</span>
                            <span class="type">{{ school.type }}</span>
                            <span class="separator">|</span>
                            <span class="nature">{{ school.nature }}</span>
                        </div>
                        <div class="school-tags">
                            <span 
                                v-for="tag in school.tags" 
                                :key="tag"
                                class="tag"
                                :class="getTagClass(tag)"
                            >
                                {{ tag }}
                            </span>
                        </div>
                      <nav class="nav">
                        <router-link to="/school_info" class="view-link" @click="viewSchool(school)">
                          查看详情 >
                        </router-link>
                      </nav>
                    </div>
                </div>
            </div>

            <!-- 分页 -->
            <nav class="pagination-nav" aria-label="Page navigation">
                <ul class="pagination-list">
                    <!-- 首页 -->
                    <li class="pagination-item">
                        <button
                            class="pagination-button"
                            :class="{ disabled: currentPage === 1 }"
                            @click="goToPage(1)"
                            :disabled="currentPage === 1"
                        >
                            首页
                        </button>
                    </li>

                    <!-- 上一页 -->
                    <li class="pagination-item">
                        <button
                            class="pagination-button pagination-button-with-icon"
                            :class="{ disabled: currentPage === 1 }"
                            @click="goToPage(currentPage - 1)"
                            :disabled="currentPage === 1"
                        >
                            上一页
                        </button>
                    </li>

                    <!-- 页码 -->
                    <li
                        v-for="page in visiblePages"
                        :key="page"
                        class="pagination-item"
                    >
                        <button
                            v-if="page === '...'"
                            class="pagination-ellipsis"
                            disabled
                        >
                            ...
                        </button>
                        <button
                            v-else
                            class="pagination-button pagination-page"
                            :class="{ active: page === currentPage }"
                            @click="goToPage(page)"
                        >
                            {{ page }}
                        </button>
                    </li>

                    <!-- 下一页 -->
                    <li class="pagination-item">
                        <button
                            class="pagination-button pagination-button-with-icon"
                            :class="{ disabled: currentPage === totalPages }"
                            @click="goToPage(currentPage + 1)"
                            :disabled="currentPage === totalPages"
                        >
                            下一页
                        </button>
                    </li>

                    <!-- 尾页 -->
                    <li class="pagination-item">
                        <button
                            class="pagination-button"
                            :class="{ disabled: currentPage === totalPages }"
                            @click="goToPage(totalPages)"
                            :disabled="currentPage === totalPages"
                        >
                            尾页
                        </button>
                    </li>
                </ul>
            </nav>
        </div>
    </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue'

export default {
    name: 'SchoolSearch',
    props: {
        totalPages: {
            type: Number,
            default: 10
        },
        currentPage: {
            type: Number,
            default: 1
        },
        maxVisiblePages: {
            type: Number,
            default: 7
        }
    },
    emits: ['page-change'],
    setup(props, { emit }) {
        // 响应式数据
        const schoolSearch = ref('')

        // 广东省城市数据
        const guangdongCities = ref([
            '广州', '深圳', '珠海', '汕头', '佛山', '韶关', '湛江', '肇庆',
            '江门', '茂名', '惠州', '梅州', '汕尾', '河源', '阳江', '清远',
            '东莞', '中山', '潮州', '揭阳', '云浮'
        ])

        // 学校类型
        const schoolTypes = ref([
            '普通高中', '完全中学', '初级中学', '九年一贯制', '十二年一贯制'
        ])

        // 办学性质
        const schoolNatures = ref([
            '公办', '民办', '中外合作'
        ])

        // 学校特色
        const schoolFeatures = ref([
            '示范性高中', '重点中学', '实验学校', '国际学校', '体育特色', '艺术特色'
        ])

        // 学校等级
        const schoolLevels = ref([
            '国家级示范性', '省一级', '市一级', '区一级'
        ])

        // 中学数据
        const schools = ref([
            {
                id: 1,
                name: '华南师范大学附属中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '广州市天河区',
                type: '普通高中',
                nature: '公办',
                tags: ['国家级示范性', '省重点', '示范性高中']
            },
            {
                id: 2,
                name: '广东省实验中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '广州市荔湾区',
                type: '完全中学',
                nature: '公办',
                tags: ['国家级示范性', '省重点']
            },
            {
                id: 3,
                name: '深圳中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '深圳市罗湖区',
                type: '普通高中',
                nature: '公办',
                tags: ['国家级示范性', '省重点', '实验学校']
            },
            {
                id: 4,
                name: '广州市执信中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '广州市越秀区',
                type: '完全中学',
                nature: '公办',
                tags: ['国家级示范性', '省重点']
            },
            {
                id: 5,
                name: '广州市第二中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '广州市黄埔区',
                type: '完全中学',
                nature: '公办',
                tags: ['国家级示范性', '省重点']
            },
            {
                id: 6,
                name: '深圳外国语学校',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '深圳市福田区',
                type: '完全中学',
                nature: '公办',
                tags: ['国家级示范性', '省重点', '外语特色']
            },
            {
                id: 7,
                name: '珠海市第一中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '珠海市香洲区',
                type: '普通高中',
                nature: '公办',
                tags: ['国家级示范性', '省重点']
            },
            {
                id: 8,
                name: '佛山市第一中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '佛山市禅城区',
                type: '普通高中',
                nature: '公办',
                tags: ['国家级示范性', '省重点']
            },
            {
                id: 9,
                name: '东莞中学',
                logo: 'https://static-data.gaokao.cn/upload/logo/1001.jpg',
                location: '东莞市莞城区',
                type: '完全中学',
                nature: '公办',
                tags: ['国家级示范性', '省重点']
            }
        ])

        // 计算可见页码
        const visiblePages = computed(() => {
            const pages = []
            const total = props.totalPages
            const current = props.currentPage
            const maxVisible = props.maxVisiblePages
            
            if (total <= maxVisible) {
                for (let i = 1; i <= total; i++) {
                    pages.push(i)
                }
            } else {
                const half = Math.floor(maxVisible / 2)
                let start = current - half
                let end = current + half

                if (start < 1) {
                    start = 1
                    end = maxVisible
                }

                if (end > total) {
                    end = total
                    start = total - maxVisible + 1
                }

                if (start > 1) {
                    pages.push(1)
                    if (start > 2) {
                        pages.push('...')
                    }
                }

                for (let i = start; i <= end; i++) {
                    pages.push(i)
                }

                if (end < total) {
                    if (end < total - 1) {
                        pages.push('...')
                    }
                    pages.push(total)
                }
            }
            return pages
        })

        // 方法
        const goToPage = (page) => {
            if (page < 1 || page > props.totalPages || page === props.currentPage || page === '...') {
                return
            }
            emit('page-change', page)
        }

        const handleSchoolSearch = () => {
            console.log('中学搜索:', schoolSearch.value)
            // 执行搜索逻辑
        }

        const filterByCity = (city) => {
            console.log('按城市筛选:', city)
        }

        const filterByType = (type) => {
            console.log('按类型筛选:', type)
        }

        const filterByNature = (nature) => {
            console.log('按性质筛选:', nature)
        }

        const filterByFeature = (feature) => {
            console.log('按特色筛选:', feature)
        }

        const filterByLevel = (level) => {
            console.log('按等级筛选:', level)
        }

        const getTagClass = (tag) => {
            if (['国家级示范性', '省重点', '示范性高中'].includes(tag)) {
                return 'highlight-tag'
            }
            return ''
        }

        const viewSchool = (school) => {
            console.log('查看中学:', school.name)
            // 这里可以添加跳转到中学详情页的逻辑
        }

        onMounted(() => {
            console.log('SchoolSearch 组件已挂载')
        })

        return {
            schoolSearch,
            guangdongCities,
            schoolTypes,
            schoolNatures,
            schoolFeatures,
            schoolLevels,
            schools,
            visiblePages,
            goToPage,
            handleSchoolSearch,
            filterByCity,
            filterByType,
            filterByNature,
            filterByFeature,
            filterByLevel,
            getTagClass,
            viewSchool
        }
    }
}
</script>

<style scoped>
/* 页面基础样式 */
.school-page {
    background-color: #F8F8F8;
    color: #333333;
}

/* 页面标题 */
.page-header {
    background-color: white;
    padding: 24px 0;
    margin-bottom: 24px;
    border-bottom: 1px solid #E5E5E5;
}

.page-title {
    font-size: 28px;
    font-weight: bold;
    color: #333333;
    margin: 0;
}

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

.dark-mode .card {
    background-color: #1E1E1E;
}

/* 卡片头部 */
.card-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 1px solid #E5E5E5;
    padding-bottom: 16px;
    margin-bottom: 16px;
}

.dark-mode .card-header {
    border-bottom-color: #333333;
}

.tab-btn {
    font-size: 18px;
    font-weight: bold;
    background: none;
    border: none;
    padding: 8px 0;
    cursor: pointer;
    color: #666666;
}

.dark-mode .tab-btn {
    color: #A0A0A0;
}

.tab-btn.active {
    color: #FF7800;
    border-bottom: 2px solid #FF7800;
}

.search-container2 {
    display: flex;
    align-items: center;
    gap: 8px;
}

.search-input {
    padding: 8px 12px;
    border: 1px solid #E5E5E5;
    border-radius: 4px;
    font-size: 14px;
    width: 200px;
}

.dark-mode .search-input {
    background-color: #2D2D2D;
    border-color: #444444;
    color: #E0E0E0;
}

.search-btn {
    padding: 8px 16px;
    background-color: #FF7800;
    color: white;
    border: none;
    border-radius: 4px;
    font-size: 14px;
    cursor: pointer;
    transition: background-color 0.3s;
}

.search-btn:hover {
    background-color: #E65C00;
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

.dark-mode .filter-label {
    color: #A0A0A0;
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
}

.dark-mode .filter-option {
    color: #E0E0E0;
}

.filter-option:hover,
.filter-option.active {
    color: #FF7800;
    background-color: rgba(255, 120, 0, 0.1);
}

/* 学校网格布局 */
.schools-grid {
    display: grid;
    grid-template-columns: repeat(1, 1fr);
    gap: 24px;
    margin-bottom: 32px;
}

@media (min-width: 768px) {
    .schools-grid {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (min-width: 1024px) {
    .schools-grid {
        grid-template-columns: repeat(3, 1fr);
    }
}

/* 学校卡片样式 */
.school-card {
    display: flex;
    align-items: flex-start;
    gap: 16px;
    padding: 20px;
    background-color: #ffffff;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.dark-mode .school-card {
    background-color: #1f2937;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
}

.school-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 15px rgba(0, 0, 0, 0.15);
}

.dark-mode .school-card:hover {
    box-shadow: 0 8px 15px rgba(0, 0, 0, 0.4);
}

/* 学校logo样式 */
.school-logo {
    width: 80px;
    height: 80px;
    border-radius: 50%;
    flex-shrink: 0;
    object-fit: cover;
    border: 2px solid #e5e7eb;
}

.dark-mode .school-logo {
    border-color: #374151;
}

/* 学校信息样式 */
.school-info {
    flex-grow: 1;
    min-width: 0;
}

.school-name {
    font-size: 18px;
    font-weight: 700;
    color: #1f2937;
    margin: 0 0 8px 0;
    line-height: 1.4;
}

.dark-mode .school-name {
    color: #f9fafb;
}

.school-basic {
    font-size: 14px;
    color: #6b7280;
    margin-bottom: 12px;
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 8px;
}

.dark-mode .school-basic {
    color: #9ca3af;
}

.separator {
    color: #d1d5db;
}

/* 学校标签样式 */
.school-tags {
    margin: 12px 0;
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
}

.tag {
    display: inline-block;
    padding: 4px 8px;
    background-color: #e5e7eb;
    color: #6b7280;
    font-size: 12px;
    border-radius: 4px;
    font-weight: 500;
}

.dark-mode .tag {
    background-color: #374151;
    color: #9ca3af;
}

.highlight-tag {
    background-color: rgba(255, 120, 0, 0.1);
    color: #FF7800;
}

.dark-mode .highlight-tag {
    background-color: rgba(255, 120, 0, 0.2);
    color: #FF9D4D;
}

/* 查看链接样式 */
.view-link {
    display: flex;
    align-items: center;
    font-size: 14px;
    color: #6b7280;
    text-decoration: none;
    transition: color 0.2s ease;
    margin-top: 8px;
}

.dark-mode .view-link {
    color: #9ca3af;
}

.view-link:hover {
    color: #FF7800;
}

/* 分页导航 */
.pagination-nav {
    display: flex;
    justify-content: center;
    margin-top: 32px;
}

.pagination-list {
    display: inline-flex;
    align-items: center;
    list-style: none;
    margin: 0;
    padding: 0;
    gap: 8px;
}

/* 分页项 */
.pagination-item {
    margin: 0;
}

/* 分页按钮基础样式 */
.pagination-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 8px 12px;
    color: #3f3f46;
    background-color: #ffffff;
    border: none;
    border-radius: 4px;
    font-size: 14px;
    font-weight: 400;
    text-decoration: none;
    cursor: pointer;
    transition: all 0.2s ease;
    min-height: 36px;
    min-width: 36px;
}

.dark-mode .pagination-button {
    color: #e4e4e7;
    background-color: #27272a;
}

.pagination-button:hover:not(.disabled) {
    background-color: #e5e7eb;
}

.dark-mode .pagination-button:hover:not(.disabled) {
    background-color: #374151;
}

/* 带图标的按钮 */
.pagination-button-with-icon {
    gap: 4px;
}

/* 页码按钮 */
.pagination-page {
    padding: 8px 16px;
    min-width: 40px;
}

/* 激活状态 */
.pagination-button.active {
    color: #ffffff;
    background-color: #ff6d00;
}

.pagination-button.active:hover {
    background-color: #e65c00;
}

/* 禁用状态 */
.pagination-button.disabled {
    color: #9ca3af;
    background-color: #f3f4f6;
    cursor: not-allowed;
    opacity: 0.6;
}

.dark-mode .pagination-button.disabled {
    color: #6b7280;
    background-color: #374151;
}

/* 省略号 */
.pagination-ellipsis {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 8px 12px;
    color: #3f3f46;
    background: none;
    border: none;
    font-size: 14px;
    cursor: default;
    min-height: 36px;
    min-width: 36px;
}

.dark-mode .pagination-ellipsis {
    color: #e4e4e7;
}

/* 响应式设计 */
@media (max-width: 768px) {
    .container {
        padding: 0 8px;
    }

    .card-header {
        flex-direction: column;
        align-items: flex-start;
        gap: 16px;
    }

    .search-container2 {
        width: 100%;
    }

    .search-input {
        flex: 1;
    }

    .schools-grid {
        grid-template-columns: 1fr;
    }

    .school-card {
        flex-direction: column;
        text-align: center;
        gap: 12px;
    }

    .school-basic {
        justify-content: center;
    }
}

@media (max-width: 480px) {
    .page-title {
        font-size: 24px;
    }

    .filter-item {
        flex-direction: column;
        gap: 8px;
    }

    .filter-label {
        width: 100%;
    }

    .pagination-list {
        flex-wrap: wrap;
        justify-content: center;
    }
}
</style>
