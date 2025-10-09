<template>
    <div class="app" :class="{ 'dark-mode': isDarkMode }">
        <div class="container">
            <!-- 头部 -->
            <header class="header">
                <div class="header-left">
                    <div class="logo">
                        <img class="logo-img" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBmbpyxtjllUfRN48Ylc60GF4ZJQ_PZzaGMGOwhj4a9naZB3iPABoAJ26mO_EGIaPk8FCmc-7DzOv_oyXCkC7Ha1PM7pXisRfccmUWj9AmiAXbM9CsvG8iI0iL1FxzMPi4s_RvT7SsR-D7ysF9OWMMuRt9rkvwmH6AWlhP2BQseWzIkTpFppCSPqgbznu9rmMDNeLACSuKCTEFJHYF0_FgJ35YtahQxCKO9pcpGg04E1-XF4KOC-CInCGL-o4yG6m2B2qEf33gVSafV" alt="Logo" />
                    </div>
<!--                    <nav class="nav">-->
<!--                        <a class="nav-link" :class="{ active: currentNav === 'home' }" href="#" @click="setCurrentNav('home')">首页</a>-->
<!--                        <a class="nav-link" :class="{ active: currentNav === 'universities' }" href="#" @click="setCurrentNav('universities')">高校库</a>-->
<!--                        <a class="nav-link" :class="{ active: currentNav === 'schools' }" href="#" @click="setCurrentNav('schools')">中学库</a>-->
<!--                        <router-link to="/briefing">-->
<!--                            <a class="nav-link" :class="{ active: currentNav === 'seminars' }" @click="setCurrentNav('seminars')">宣讲会</a>-->
<!--                        </router-link>-->
<!--                        <a class="nav-link" :class="{ active: currentNav === 'news' }" href="#" @click="setCurrentNav('news')">资讯中心</a>-->
<!--                    </nav>-->
                    <div class="search-container">
                        <input
                            v-model="searchKeyword"
                            class="search-input"
                            placeholder="查大学、查专业、问报考"
                            type="text"
                            @keyup.enter="handleSearch"
                        />
                        <button class="search-btn" @click="handleSearch">搜索</button>
                    </div>
                </div>
                <div class="header-right">
                    <span class="location">广东 [切换]</span>
                    <el-icon><BellFilled /></el-icon>
                    <button class="login-btn" @click="handleLogin">登录/注册</button>
                </div>
            </header>

            <!-- 导航 -->
            <nav class="nav">
                <a class="nav-link" :class="{ active: currentNav === 'home' }" href="#" @click="setCurrentNav('home')">首页</a>
                <a class="nav-link" :class="{ active: currentNav === 'universities' }" href="#" @click="setCurrentNav('universities')">高校</a>
                <a class="nav-link" :class="{ active: currentNav === 'majors' }" href="#" @click="setCurrentNav('majors')">中学</a>
                <a class="nav-link" :class="{ active: currentNav === 'smart' }" href="briefing" @click="setCurrentNav('smart')">宣讲会</a>
            </nav>

            <!-- 主要内容 -->
            <main class="main-content">
                <div class="content-left">
                    <!-- 院校库 -->
                    <div class="card university-library">
                        <div class="card-header">
                            <button class="tab-btn active">院校</button>
                            <div class="search-container2">
                                <input
                                    v-model="universitySearch"
                                    class="search-input"
                                    placeholder="请输入院校名称"
                                    type="text"
                                    @keyup.enter="handleUniversitySearch"
                                />
                                <button class="search-btn" @click="handleUniversitySearch">搜索</button>
                            </div>
                        </div>

                        <!-- 筛选条件 -->
                        <div class="filter-section">
                            <div class="filter-item">
                                <span class="filter-label">院校所属:</span>
                                <div class="filter-options">
                                    <a class="filter-option active" href="#">全部</a>
                                    <a
                                        v-for="province in provinces"
                                        :key="province"
                                        class="filter-option"
                                        href="#"
                                        @click="filterByProvince(province)"
                                    >
                                        {{ province }}
                                    </a>
                                </div>
                            </div>

                            <div class="filter-item">
                                <span class="filter-label">院校类型:</span>
                                <div class="filter-options">
                                    <a class="filter-option active" href="#">全部</a>
                                    <a
                                        v-for="type in universityTypes"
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
                                <span class="filter-label">办学类型:</span>
                                <div class="filter-options">
                                    <a class="filter-option active" href="#">全部</a>
                                    <a
                                        v-for="schoolType in schoolTypes"
                                        :key="schoolType"
                                        class="filter-option"
                                        href="#"
                                        @click="filterBySchoolType(schoolType)"
                                    >
                                        {{ schoolType }}
                                    </a>
                                </div>
                            </div>

                            <div class="filter-item">
                                <span class="filter-label">院校特色:</span>
                                <div class="filter-options">
                                    <a class="filter-option active" href="#">全部</a>
                                    <a
                                        v-for="feature in universityFeatures"
                                        :key="feature"
                                        class="filter-option"
                                        href="#"
                                        @click="filterByFeature(feature)"
                                    >
                                        {{ feature }}
                                    </a>
                                    <button class="expand-btn">
                                        展开
                                    </button>
                                </div>
                            </div>

                            <div class="filter-item">
                                <span class="filter-label">所属部委:</span>
                                <div class="filter-options">
                                    <a class="filter-option active" href="#">全部</a>
                                    <a
                                        v-for="department in departments"
                                        :key="department"
                                        class="filter-option"
                                        href="#"
                                        @click="filterByDepartment(department)"
                                    >
                                        {{ department }}
                                    </a>
                                </div>
                            </div>

                            <div class="filter-item">
                                <span class="filter-label">其他标签:</span>
                                <div class="filter-options">
                                    <a class="filter-option active" href="#">全部</a>
                                    <a
                                        v-for="tag in otherTags"
                                        :key="tag"
                                        class="filter-option"
                                        href="#"
                                        @click="filterByTag(tag)"
                                    >
                                        {{ tag }}
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- 学校卡片网格 -->
                    <div class="universities-grid">
                        <div
                            v-for="university in universities"
                            :key="university.id"
                            class="university-card"
                        >
                            <img
                                class="university-logo"
                                :src="university.logo"
                                :alt="'Logo for ' + university.name"
                            />
                            <div class="university-info">
                                <h2 class="university-name">{{ university.name }}</h2>
                                <div class="university-tags">
                                    <span class="tag">{{ university.type }}</span>
                                    <span class="tag2">{{ university.type }}</span>
                                    <span class="tag2">{{ university.type }}</span>
                                      {{ tag }}
                                </div>
                                <nav class="nav">
                                    <a class="view-link" href="university_info" @click="viewUniversity(university)">查看院校 ></a>
                                </nav>
                            </div>
                        </div>
                    </div>
                </div>
            </main>

<!--            分页-->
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
import { listUniversity } from "@/api/system/university";

export default {
    name: 'UniversitySearch',
    // 分页
    props: {
        totalPages: {
            type: Number,
            default: 50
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
        const isDarkMode = ref(false)

        // 计算可见页码
        const visiblePages = computed(() => {
            const pages = []
            const total = props.totalPages
            const current = props.currentPage
            const maxVisible = props.maxVisiblePages
            if (total <= maxVisible) {
                // 如果总页数小于等于最大可见页数，显示所有页码
                for (let i = 1; i <= total; i++) {
                    pages.push(i)
                }
            } else {
                // 显示部分页码，包含省略号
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

                // 添加首页和省略号
                if (start > 1) {
                    pages.push(1)
                    if (start > 2) {
                        pages.push('...')
                    }
                }

                // 添加中间页码
                for (let i = start; i <= end; i++) {
                    pages.push(i)
                }

                // 添加尾页和省略号
                if (end < total) {
                    if (end < total - 1) {
                        pages.push('...')
                    }
                    pages.push(total)
                }
            }
            return pages
        })

        // 方法：跳转到指定页码
        const goToPage = (page) => {
            if (page < 1 || page > props.totalPages || page === props.currentPage || page === '...') {
                return
            }
            emit('page-change', page)
        }
        // 响应式数据
        // const isDarkMode = ref(false)
        const currentNav = ref('universities')
        const searchKeyword = ref('')
        const universitySearch = ref('')

        const data = reactive({
            queryParams: {
                pageNum: 1,
                pageSize: 10,
                universityName: null,
                universityCode: null,
                universityType: null,
                homepageUrl: null,
                locationProvince: null,
                locationCity: null,
                address: null,
                postalCode: null,
                phone: null,
                website: null,
                is985: null,
                is211: null,
                isDoubleFirstClass: null,
                isProvincialKey: null,
                description: null,
                columnName: null,
                columnName2: null
            },
        })
        const { queryParams } = toRefs(data)

        // 筛选数据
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

        // 大学数据
        const universities = ref([
            {
                id: 1,
                name: '复旦大学',
                logo: 'https://static-data.gaokao.cn/upload/logo/132.jpg',
                type: '综合类'
            },
            {
                id: 2,
                name: '西安电子科技大学',
                logo: 'https://static-data.gaokao.cn/upload/logo/57.jpg',
                type: '理工类'
            },
            {
                id: 3,
                name: '广东工业大学',
                logo: 'https://static-data.gaokao.cn/upload/logo/286.jpg',
                type: '理工类'
            },
            {
                id: 4,
                name: '广州城市理工学院',
                logo: 'https://static-data.gaokao.cn/upload/logo/2059.jpg',
                type: '理工类'
            },
            {
                id: 5,
                name: '广东东软学院',
                logo: '	https://static-data.gaokao.cn/upload/logo/643.jpg',
                type: '理工类'
            },
            {
                id: 6,
                name: '广州工商学院',
                logo: 'https://static-data.gaokao.cn/upload/logo/633.jpg',
                type: '财经类'
            },
            {
                id: 7,
                name: '广东培正学院',
                logo: '	https://static-data.gaokao.cn/upload/logo/965.jpg',
                type: '财经类'
            },
            {
                id: 8,
                name: '哈尔滨工业大学',
                logo: 'https://static-data.gaokao.cn/upload/logo/3255.jpg',
                type: '理工类'
            },
            {
                id: 9,
                name: '珠海科技学院',
                logo: 'https://static-data.gaokao.cn/upload/logo/1455.jpg',
                type: '综合类'
            },

        ])

        // 计算属性 - 筛选后的学校
        const filteredSchools = computed(() => {
            return schools.value.filter(school => {
                const matchesSearch = school.name.toLowerCase().includes(universitySearch.value.toLowerCase())
                // 这里可以添加更多筛选逻辑
                return matchesSearch
            })
        })

        // 方法
        const setCurrentNav = (nav) => {
            currentNav.value = nav
        }

        const handleSearch = () => {
            console.log('搜索关键词:', searchKeyword.value)
            // 执行搜索逻辑
        }

        const handleUniversitySearch = () => {
            console.log('院校搜索:', universitySearch.value)
            // 执行院校搜索逻辑
        }

        const handleLogin = () => {
            console.log('登录/注册')
        }

        const filterByProvince = (province) => {
            console.log('按省份筛选:', province)
        }

        const filterByType = (type) => {
            console.log('按类型筛选:', type)
        }

        const filterBySchoolType = (schoolType) => {
            console.log('按办学类型筛选:', schoolType)
        }

        const filterByFeature = (feature) => {
            console.log('按特色筛选:', feature)
        }

        const filterByDepartment = (department) => {
            console.log('按部委筛选:', department)
        }

        const filterByTag = (tag) => {
            console.log('按标签筛选:', tag)
        }

        const getTagClass = (tag) => {
            if (['211', '双一流', '101计划', '两电一邮'].includes(tag)) {
                return 'blue-tag'
            }
            return ''
        }

        // 方法
        const viewUniversity = (university) => {
            console.log('查看院校:', university.name)
            // 这里可以添加跳转到院校详情页的逻辑
        }

        // listUniversity(queryParams.value).then(response => {
        //     console.log("**********************************")
        //     console.log(response.rows);
        //     universityList.value = response.rows
        // })

        const getRankClass = (index) => {
            if (index === 0) return 'rank-1'
            if (index === 1) return 'rank-2'
            if (index === 2) return 'rank-3'
            return 'rank-other'
        }

        onMounted(() => {
            console.log('UniversitySearch 组件已挂载')
        })

        return {
            universities,
            viewUniversity,
            isDarkMode,
            visiblePages,
            goToPage,
            currentNav,
            searchKeyword,
            universitySearch,
            provinces,
            universityTypes,
            schoolTypes,
            universityFeatures,
            departments,
            otherTags,
            // schools,
            filteredSchools,
            setCurrentNav,
            handleSearch,
            handleUniversitySearch,
            handleLogin,
            filterByProvince,
            filterByType,
            filterBySchoolType,
            filterByFeature,
            filterByDepartment,
            filterByTag,
            getTagClass,
            getRankClass
        }
    }
}
</script>

<style scoped>
/* 基础样式 */
.app {
    font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
    background-color: #F8F8F8;
    color: #333333;
    min-height: 100vh;
}

.dark-mode {
    background-color: #18181b;
}

/* 分页导航 */
.pagination-nav {
    display: inline-block;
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
@media (max-width: 640px) {
    .pagination-list {
        gap: 4px;
    }

    .pagination-button {
        padding: 6px 8px;
        font-size: 13px;
        min-height: 32px;
        min-width: 32px;
    }

    .pagination-page {
        padding: 6px 12px;
        min-width: 36px;
    }

    .pagination-button-with-icon span:first-child {
        display: none;
    }

    .pagination-button-with-icon {
        padding: 6px 8px;
    }
}

@media (max-width: 480px) {
    .pagination-list {
        flex-wrap: wrap;
        justify-content: center;
    }

    .pagination-button span:first-child {
        display: none;
    }

    .pagination-button.pagination-button-with-icon {
        min-width: auto;
        padding: 6px;
    }
}

.dark-mode {
    background-color: #121212;
    color: #E0E0E0;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 16px;
}

/* 头部样式 */
.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 16px 0;
    border-bottom: 1px solid #E5E5E5;
}

.dark-mode .header {
    border-bottom-color: #333333;
}

.header-left {
    display: flex;
    align-items: center;
    gap: 32px;
}

.logo-img {
    height: 32px;
}

.search-container {
    position: relative;
    width: 640px;
}
.search-container2 {
    position: relative;
    width: 340px;
}

.search-input {
    width: 100%;
    padding: 8px 40px 8px 40px;
    border: 1px solid #E5E5E5;
    border-radius: 4px;
    background-color: white;
    font-size: 14px;
}

.dark-mode .search-input {
    border-color: #333333;
    background-color: #1E1E1E;
    color: #E0E0E0;
}

.search-icon {
    position: absolute;
    left: 12px;
    top: 50%;
    transform: translateY(-50%);
    color: #666666;
    font-size: 18px;
}

.search-btn {
    position: absolute;
    right: 0;
    top: 0;
    height: 100%;
    padding: 0 24px;
    background-color: #FF7800;
    color: white;
    border: none;
    border-radius: 0 4px 4px 0;
    cursor: pointer;
}

.header-right {
    display: flex;
    align-items: center;
    gap: 16px;
}

.location {
    font-size: 14px;
    color: #666666;
}

.dark-mode .location {
    color: #A0A0A0;
}

.login-btn {
    padding: 8px 16px;
    color: #FF7800;
    border: 1px solid #FF7800;
    border-radius: 4px;
    background: transparent;
    cursor: pointer;
}

.download-btn {
    padding: 8px 16px;
    background-color: #FF7800;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
}

/* 导航样式 */
.nav {
    display: flex;
    align-items: center;
    gap: 32px;
    padding: 16px 0;
    font-size: 18px;
    font-weight: 600;
}

.nav-link {
    color: #333333;
    text-decoration: none;
    display: flex;
    align-items: center;
    gap: 4px;
}

.dark-mode .nav-link {
    color: #E0E0E0;
}

.nav-link:hover,
.nav-link.active {
    color: #FF7800;
}

.fire-icon {
    color: #FF0000;
    font-size: 16px;
}

/* 主要内容布局 */
.main-content {
    display: flex;
    /*display: grid;*/
    grid-template-columns: 9fr 3fr;
    gap: 32px;
    margin-top: 16px;
}

/* 卡片通用样式 */
.card {
    background-color: white;
    border-radius: 4px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
    padding: 24px;
}

.dark-mode .card {
    background-color: #1E1E1E;
}

/* 院校库样式 */
.card-header {
    display: flex;
    align-items: center;
    border-bottom: 1px solid #E5E5E5;
    padding-bottom: 8px;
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
    padding: 8px 24px 8px 0;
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
}

.dark-mode .filter-label {
    color: #A0A0A0;
}

.filter-options {
    display: flex;
    flex-wrap: wrap;
    gap: 16px;
    align-items: center;
}

.filter-option {
    color: #333333;
    text-decoration: none;
}

.dark-mode .filter-option {
    color: #E0E0E0;
}

.filter-option:hover,
.filter-option.active {
    color: #FF7800;
}

.expand-btn {
    display: flex;
    align-items: center;
    gap: 4px;
    background: none;
    border: none;
    color: #666666;
    cursor: pointer;
    font-size: 14px;
}

.dark-mode .expand-btn {
    color: #A0A0A0;
}

.expand-icon {
    font-size: 16px;
}

/* 学校列表样式 */
.schools-list {
    margin-top: 24px;
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.school-card {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 24px;
    background-color: white;
    border-radius: 4px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.dark-mode .school-card {
    background-color: #1E1E1E;
}

.school-info {
    display: flex;
    align-items: center;
    gap: 16px;
}

.school-logo {
    width: 64px;
    height: 64px;
    padding: 8px;
    border: 1px solid #E5E5E5;
    border-radius: 50%;
}

.dark-mode .school-logo {
    border-color: #333333;
}

.school-logo img {
    width: 100%;
    height: 100%;
    object-fit: contain;
}

.school-details {
    flex: 1;
}

.school-header {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 8px;
}

.school-name {
    font-size: 20px;
    font-weight: bold;
    margin: 0;
}

.school-location {
    font-size: 14px;
    color: #666666;
}

.dark-mode .school-location {
    color: #A0A0A0;
}

.school-basic {
    font-size: 14px;
    color: #666666;
    margin-bottom: 8px;
}

.dark-mode .school-basic {
    color: #A0A0A0;
}

.school-tags {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
}

.tag {
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
}

.blue-tag {
    background-color: rgba(59, 130, 246, 0.1);
    color: #3B82F6;
}

.dark-mode .blue-tag {
    background-color: rgba(59, 130, 246, 0.2);
    color: #93C5FD;
}

.graduate-tag {
    background-color: rgba(249, 115, 22, 0.1);
    color: #F97316;
    display: flex;
    align-items: center;
    gap: 2px;
}

.dark-mode .graduate-tag {
    background-color: rgba(249, 115, 22, 0.2);
    color: #FDBA74;
}

.star-icon {
    color: #F59E0B;
    font-size: 12px;
}

.school-actions {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 8px;
}

.probability-btn {
    padding: 8px 16px;
    background-color: rgba(239, 68, 68, 0.1);
    color: #EF4444;
    border: none;
    border-radius: 4px;
    font-size: 14px;
    cursor: pointer;
}

.dark-mode .probability-btn {
    background-color: rgba(239, 68, 68, 0.3);
    color: #FCA5A5;
}

.bookmark-btn {
    background: none;
    border: none;
    color: #666666;
    cursor: pointer;
    display: flex;
    align-items: center;
}

.dark-mode .bookmark-btn {
    color: #A0A0A0;
}

.bookmark-icon {
    font-size: 18px;
}

/* 侧边栏样式 */
.sidebar {
    display: flex;
    flex-direction: column;
    gap: 24px;
}

/* 广告横幅样式 */
.ad-banner {
    position: relative;
    border-radius: 4px;
    overflow: hidden;
}

.ad-banner img {
    width: 100%;
    height: auto;
    display: block;
}

.ad-content {
    position: absolute;
    inset: 0;
    background: linear-gradient(to right, #1E3A8A, rgba(37, 99, 235, 0.5));
    padding: 24px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    color: white;
}

.ad-subtitle {
    font-size: 12px;
    margin: 0;
}

.ad-title {
    font-size: 24px;
    font-weight: bold;
    margin: 8px 0;
}

.ad-btn {
    margin-top: 16px;
    padding: 8px 16px;
    background-color: rgba(255, 255, 255, 0.3);
    color: white;
    border: none;
    border-radius: 9999px;
    font-size: 14px;
    cursor: pointer;
    backdrop-filter: blur(4px);
    align-self: flex-start;
}

.ad-image img {
    width: 100%;
    height: auto;
    border-radius: 4px;
}

/* 推荐高校样式 */
.section-title {
    font-size: 18px;
    font-weight: bold;
    border-bottom: 1px solid #E5E5E5;
    padding-bottom: 12px;
    margin-bottom: 16px;
}

.dark-mode .section-title {
    border-bottom-color: #333333;
}

.schools-rank {
    list-style: none;
    padding: 0;
    margin: 0;
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.rank-item {
    display: flex;
    align-items: center;
    gap: 12px;
}

.rank-number {
    width: 24px;
    height: 24px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    font-size: 12px;
    font-weight: bold;
    color: white;
    flex-shrink: 0;
}

.rank-1 {
    background-color: #EF4444;
}

.rank-2 {
    background-color: #F97316;
}

.rank-3 {
    background-color: #F59E0B;
}

.rank-other {
    background-color: #E5E5E5;
    color: #666666;
}

.dark-mode .rank-other {
    background-color: #374151;
    color: #A0A0A0;
}

.school-icon {
    width: 32px;
    height: 32px;
    border-radius: 50%;
    flex-shrink: 0;
}

.rank-info {
    flex: 1;
}

.rank-name {
    font-size: 14px;
}

.rank-desc {
    font-size: 12px;
    color: #666666;
    margin: 2px 0 0 0;
}

.dark-mode .rank-desc {
    color: #A0A0A0;
}

/* 大学网格布局 */
.universities-grid {
    display: grid;
    grid-template-columns: repeat(1, 1fr);
    gap: 24px;
    max-width: 1200px;
    margin: 30px auto;
}

@media (min-width: 640px) {
    .universities-grid {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (min-width: 1024px) {
    .universities-grid {
        grid-template-columns: repeat(3, 1fr);
    }
}

/* 大学卡片样式 */
.university-card {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 24px;
    background-color: #ffffff;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.dark-mode .university-card {
    background-color: #1f2937;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.3);
}

.university-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 15px rgba(0, 0, 0, 0.15);
}

.dark-mode .university-card:hover {
    box-shadow: 0 8px 15px rgba(0, 0, 0, 0.4);
}

/* 大学logo样式 */
.university-logo {
    width: 80px;
    height: 80px;
    border-radius: 50%;
    flex-shrink: 0;
    object-fit: cover;
    border: 2px solid #e5e7eb;
}

.dark-mode .university-logo {
    border-color: #374151;
}

/* 大学信息样式 */
.university-info {
    flex-grow: 1;
    min-width: 0; /* 防止内容溢出 */
}

.university-name {
    font-size: 18px;
    font-weight: 700;
    color: #1f2937;
    margin: 0 0 8px 0;
    line-height: 1.4;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
}

.dark-mode .university-name {
    color: #f9fafb;
}

/* 标签样式 */
.university-tags {
    margin: 10px 0;
}

.tag {
    display: inline-block;
    padding: 4px 8px;
    background-color: #e5e7eb;
    color: #6b7280;
    font-size: 14px;
    border-radius: 4px;
    font-weight: 500;
}

.tag2 {
    display: inline-block;
    padding: 4px 8px;
    background-color: #e5e7eb;
    color: #6b7280;
    font-size: 14px;
    border-radius: 4px;
    font-weight: 500;
    margin-left: 3px;
}

.dark-mode .tag {
    background-color: #374151;
    color: #9ca3af;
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
    color: #1d4ed8;
}

.dark-mode .view-link:hover {
    color: #1d4ed8;
}

.link-icon {
    font-size: 16px;
    margin-left: 4px;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* 响应式设计 */
@media (max-width: 480px) {
    .app {
        padding: 16px;
    }

    .university-card {
        flex-direction: column;
        text-align: center;
        gap: 12px;
        padding: 20px;
    }

    .university-logo {
        width: 60px;
        height: 60px;
    }

    .university-name {
        font-size: 16px;
    }

    .universities-grid {
        gap: 16px;
    }
}

@media (max-width: 320px) {
    .app {
        padding: 12px;
    }

    .university-card {
        padding: 16px;
    }

    .university-logo {
        width: 50px;
        height: 50px;
    }

    .university-name {
        font-size: 15px;
    }

    .tag {
        font-size: 12px;
        padding: 3px 9px;
    }

    .view-link {
        font-size: 13px;
    }
}

/* 响应式设计 */
@media (max-width: 768px) {
    .container {
        padding: 0 8px;
    }

    .header {
        flex-direction: column;
        gap: 16px;
    }

    .header-left {
        flex-direction: column;
        gap: 16px;
        width: 100%;
    }

    .search-container {
        width: 100%;
    }

    .nav {
        flex-wrap: wrap;
        gap: 16px;
        font-size: 16px;
    }

    .main-content {
        grid-template-columns: 1fr;
    }
}
</style>