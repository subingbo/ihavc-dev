<template>
  <div class="filter-section">
    <!-- 搜索框 -->
    <div v-if="showSearch" class="filter-item">
      <span class="filter-label f-search">{{ isBriefingPage ? '直播搜索:' : '开放日搜索:' }}</span>
      <div class="search-container">
        <el-input
          :model-value="modelValue.searchKeyword"
          @update:model-value="(val) => updateFilter('searchKeyword', val)"
          placeholder="请输入关键词搜索..."
          class="search-input"
          clearable
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
        </el-input>
        <el-button type="primary" class="search-button" @click="handleSearch">
          <el-icon><Search /></el-icon>
          {{ isBriefingPage ? '搜索直播' : '搜索开放日' }}
        </el-button>
      </div>
    </div>

    <!-- 院校所属 -->
    <div class="filter-item">
      <span class="filter-label">院校所属:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.province === '全部' }"
          href="#"
          @click.prevent="updateFilter('province', '全部')"
        >
          全部
        </a>
        <a
          v-for="province in provinces"
          :key="province"
          class="filter-option"
          :class="{ active: modelValue.province === province }"
          href="#"
          @click.prevent="updateFilter('province', province)"
        >
          {{ province }}
        </a>
      </div>
    </div>

    <!-- 院校类型 -->
    <div class="filter-item">
      <span class="filter-label">院校类型:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.type === '全部' }"
          href="#"
          @click.prevent="updateFilter('type', '全部')"
        >
          全部
        </a>
        <a
          v-for="type in universityTypes"
          :key="type"
          class="filter-option"
          :class="{ active: modelValue.type === type }"
          href="#"
          @click.prevent="updateFilter('type', type)"
        >
          {{ type }}
        </a>
      </div>
    </div>

    <!-- 办学类型 -->
    <div class="filter-item">
      <span class="filter-label">办学类型:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.schoolType === '全部' }"
          href="#"
          @click.prevent="updateFilter('schoolType', '全部')"
        >
          全部
        </a>
        <a
          v-for="schoolType in schoolTypes"
          :key="schoolType"
          class="filter-option"
          :class="{ active: modelValue.schoolType === schoolType }"
          href="#"
          @click.prevent="updateFilter('schoolType', schoolType)"
        >
          {{ schoolType }}
        </a>
      </div>
    </div>

    <!-- 办学层次 -->
    <div class="filter-item">
      <span class="filter-label">办学层次:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.level === '全部' }"
          href="#"
          @click.prevent="updateFilter('level', '全部')"
        >
          全部
        </a>
        <a
          v-for="level in schoolLevels"
          :key="level"
          class="filter-option"
          :class="{ active: modelValue.level === level }"
          href="#"
          @click.prevent="updateFilter('level', level)"
        >
          {{ level }}
        </a>
      </div>
    </div>

    <!-- 院校特色 -->
    <div class="filter-item">
      <span class="filter-label">院校特色:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.feature === '全部' }"
          href="#"
          @click.prevent="updateFilter('feature', '全部')"
        >
          全部
        </a>
        <a
          v-for="feature in universityFeatures"
          :key="feature"
          class="filter-option"
          :class="{ active: modelValue.feature === feature }"
          href="#"
          @click.prevent="updateFilter('feature', feature)"
        >
          {{ feature }}
        </a>
      </div>
    </div>

    <!-- 所属部委 -->
    <div class="filter-item">
      <span class="filter-label">所属部委:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.department === '全部' }"
          href="#"
          @click.prevent="updateFilter('department', '全部')"
        >
          全部
        </a>
        <a
          v-for="department in departments"
          :key="department"
          class="filter-option"
          :class="{ active: modelValue.department === department }"
          href="#"
          @click.prevent="updateFilter('department', department)"
        >
          {{ department }}
        </a>
      </div>
    </div>

    <!-- 其他标签 -->
    <div class="filter-item">
      <span class="filter-label">其他标签:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.tag === '全部' }"
          href="#"
          @click.prevent="updateFilter('tag', '全部')"
        >
          全部
        </a>
        <a
          v-for="tag in otherTags"
          :key="tag"
          class="filter-option"
          :class="{ active: modelValue.tag === tag }"
          href="#"
          @click.prevent="updateFilter('tag', tag)"
        >
          {{ tag }}
        </a>
      </div>
    </div>

    <!-- 举办时间筛选（可选） -->
    <div v-if="showDateFilter" class="filter-item">
      <span class="filter-label">{{ isBriefingPage ? '直播时间:' : '举办时间:' }}</span>
      <div class="filter-options">
        <div class="date-range-picker">
          <el-date-picker
            :model-value="modelValue.startTime"
            @update:model-value="(val) => updateFilter('startTime', val)"
            type="datetime"
            placeholder="开始时间"
            format="YYYY-MM-DD HH:mm"
            value-format="YYYY-MM-DD HH:mm:ss"
            class="date-picker"
            size="default"
          />
          <span class="date-separator">至</span>
          <el-date-picker
            :model-value="modelValue.endTime"
            @update:model-value="(val) => updateFilter('endTime', val)"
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
          <el-icon @click="removeFilter(filter.type)"><Close /></el-icon>
        </span>
        <a href="#" @click.prevent="clearAllFilters" class="clear-all">清空所有</a>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { Close, Search } from '@element-plus/icons-vue'

// Props
const props = defineProps({
  modelValue: {
    type: Object,
    required: true,
    default: () => ({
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
  },
  provinces: {
    type: Array,
    required: true,
    default: () => []
  },
  universityTypes: {
    type: Array,
    required: true,
    default: () => []
  },
  schoolTypes: {
    type: Array,
    required: true,
    default: () => []
  },
  schoolLevels: {
    type: Array,
    required: true,
    default: () => []
  },
  universityFeatures: {
    type: Array,
    required: true,
    default: () => []
  },
  departments: {
    type: Array,
    required: true,
    default: () => []
  },
  otherTags: {
    type: Array,
    required: true,
    default: () => []
  },
  showDateFilter: {
    type: Boolean,
    default: false
  },
  showSearch: {
    type: Boolean,
    default: false
  },
  isBriefingPage: {
    type: Boolean,
    default: false
  }
})

// Emits
const emit = defineEmits(['update:modelValue', 'search'])

// 计算属性
const activeFilters = computed(() => {
  const filters = []

  if (props.modelValue.searchKeyword) {
    filters.push({
      type: 'searchKeyword',
      value: props.modelValue.searchKeyword,
      text: `关键词: ${props.modelValue.searchKeyword}`
    })
  }

  if (props.modelValue.province !== '全部') {
    filters.push({
      type: 'province',
      value: props.modelValue.province,
      text: `地区: ${props.modelValue.province}`
    })
  }

  if (props.modelValue.type !== '全部') {
    filters.push({
      type: 'type',
      value: props.modelValue.type,
      text: `类型: ${props.modelValue.type}`
    })
  }

  if (props.modelValue.schoolType !== '全部') {
    filters.push({
      type: 'schoolType',
      value: props.modelValue.schoolType,
      text: `办学类型: ${props.modelValue.schoolType}`
    })
  }

  if (props.modelValue.level !== '全部') {
    filters.push({
      type: 'level',
      value: props.modelValue.level,
      text: `办学层次: ${props.modelValue.level}`
    })
  }

  if (props.modelValue.feature !== '全部') {
    filters.push({
      type: 'feature',
      value: props.modelValue.feature,
      text: `特色: ${props.modelValue.feature}`
    })
  }

  if (props.modelValue.department !== '全部') {
    filters.push({
      type: 'department',
      value: props.modelValue.department,
      text: `部委: ${props.modelValue.department}`
    })
  }

  if (props.modelValue.tag !== '全部') {
    filters.push({
      type: 'tag',
      value: props.modelValue.tag,
      text: `标签: ${props.modelValue.tag}`
    })
  }

  if (props.modelValue.startTime) {
    filters.push({
      type: 'startTime',
      value: props.modelValue.startTime,
      text: `开始时间: ${props.modelValue.startTime}`
    })
  }

  if (props.modelValue.endTime) {
    filters.push({
      type: 'endTime',
      value: props.modelValue.endTime,
      text: `结束时间: ${props.modelValue.endTime}`
    })
  }

  return filters
})

const hasActiveFilters = computed(() => {
  return activeFilters.value.length > 0
})

// 方法
const updateFilter = (type, value) => {
  const newFilters = {
    ...props.modelValue,
    [type]: value
  }
  emit('update:modelValue', newFilters)
}

const removeFilter = (type) => {
  const newFilters = {
    ...props.modelValue,
    [type]: type === 'startTime' || type === 'endTime' || type === 'searchKeyword' ? '' : '全部'
  }
  emit('update:modelValue', newFilters)
}

const clearAllFilters = () => {
  const newFilters = {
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
  }
  emit('update:modelValue', newFilters)
}

const handleSearch = () => {
  emit('search', props.modelValue.searchKeyword)
}
</script>

<style scoped>
/* 筛选区域样式 */
.filter-section {
  display: flex;
  flex-direction: column;
  gap: 16px;
  font-size: 14px;
}

.filter-item {
  display: flex;
  align-items: center;
}

.filter-label {
  width: 80px;
  color: #666666;
  flex-shrink: 0;
  font-weight: 600;
}

/* .filter-label.f-search {
  text-align: center;
} */

.filter-options {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  align-items: center;
  flex: 1;
}

.search-container {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
  max-width: 500px;
}

.search-input {
  flex: 1;
}

.search-button {
  white-space: nowrap;
  flex-shrink: 0;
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

/* 搜索按钮橙色主题样式 */
:deep(.search-button) {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border: none;
  color: white;
  font-weight: 600;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
}

:deep(.search-button:hover) {
  background: linear-gradient(135deg, #E65C00, #FF7800);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.4);
}

:deep(.search-button:active) {
  transform: translateY(0);
  background: linear-gradient(135deg, #D95200, #E65C00);
}

:deep(.search-button:focus) {
  outline: none;
  box-shadow: 0 0 0 3px rgba(255, 120, 0, 0.3), 0 2px 8px rgba(255, 120, 0, 0.3);
}

/* 搜索框图标样式优化 */
:deep(.search-input .el-input__prefix) {
  color: #999;
}

:deep(.search-input.is-focus .el-input__prefix) {
  color: #FF7800;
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

/* 响应式设计 */
@media (max-width: 1024px) {
  .filter-item {
    flex-direction: column;
    gap: 10px;
    align-items: flex-start;
  }

  .filter-label {
    width: 100%;
  }
}

@media (max-width: 480px) {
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
</style>