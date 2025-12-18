<template>
  <div class="filter-section">
    <!-- 地区筛选 -->
    <div class="filter-item">
      <span class="filter-label">院校所属:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.location === 'all' }"
          href="#"
          @click.prevent="updateFilter('location', 'all')"
        >
          全部
        </a>
        <a
          v-for="location in locations"
          :key="location.id"
          class="filter-option"
          :class="{ active: modelValue.location === location.id }"
          href="#"
          @click.prevent="updateFilter('location', location.id)"
        >
          {{ location.name }}
        </a>
      </div>
    </div>

    <!-- 办学性质筛选 -->
    <div class="filter-item">
      <span class="filter-label">办学性质:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.nature === 'all' }"
          href="#"
          @click.prevent="updateFilter('nature', 'all')"
        >
          全部
        </a>
        <a
          v-for="nature in natures"
          :key="nature.id"
          class="filter-option"
          :class="{ active: modelValue.nature === nature.id }"
          href="#"
          @click.prevent="updateFilter('nature', nature.id)"
        >
          {{ nature.name }}
        </a>
      </div>
    </div>

    <!-- 学校类别筛选 -->
    <div class="filter-item">
      <span class="filter-label">学校类别:</span>
      <div class="filter-options">
        <a
          class="filter-option"
          :class="{ active: modelValue.category === 'all' }"
          href="#"
          @click.prevent="updateFilter('category', 'all')"
        >
          全部
        </a>
        <a
          v-for="category in categories"
          :key="category.id"
          class="filter-option"
          :class="{ active: modelValue.category === category.id }"
          href="#"
          @click.prevent="updateFilter('category', category.id)"
        >
          {{ category.name }}
        </a>
      </div>
    </div>

    <!-- 举办时间筛选（可选） -->
    <div v-if="showDateFilter" class="filter-item">
      <span class="filter-label">举办时间:</span>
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
import { Close } from '@element-plus/icons-vue'

// Props
const props = defineProps({
  modelValue: {
    type: Object,
    required: true,
    default: () => ({
      location: 'all',
      nature: 'all',
      category: 'all',
      startTime: '',
      endTime: ''
    })
  },
  locations: {
    type: Array,
    required: true,
    default: () => []
  },
  natures: {
    type: Array,
    required: true,
    default: () => []
  },
  categories: {
    type: Array,
    required: true,
    default: () => []
  },
  showDateFilter: {
    type: Boolean,
    default: true
  }
})

// Emits
const emit = defineEmits(['update:modelValue'])

// 计算属性
const activeFilters = computed(() => {
  const filters = []

  if (props.modelValue.location !== 'all') {
    const location = props.locations.find(loc => loc.id === props.modelValue.location)
    if (location) {
      filters.push({
        type: 'location',
        value: props.modelValue.location,
        text: `地区: ${location.name}`
      })
    }
  }

  if (props.modelValue.nature !== 'all') {
    const nature = props.natures.find(n => n.id === props.modelValue.nature)
    if (nature) {
      filters.push({
        type: 'nature',
        value: props.modelValue.nature,
        text: `性质: ${nature.name}`
      })
    }
  }

  if (props.modelValue.category !== 'all') {
    const category = props.categories.find(c => c.id === props.modelValue.category)
    if (category) {
      filters.push({
        type: 'category',
        value: props.modelValue.category,
        text: `类别: ${category.name}`
      })
    }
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
    [type]: type === 'startTime' || type === 'endTime' ? '' : 'all'
  }
  emit('update:modelValue', newFilters)
}

const clearAllFilters = () => {
  const newFilters = {
    location: 'all',
    nature: 'all',
    category: 'all',
    startTime: '',
    endTime: ''
  }
  emit('update:modelValue', newFilters)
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
  align-items: flex-start;
}

.filter-label {
  width: 80px;
  color: #666666;
  flex-shrink: 0;
  font-weight: 600;
  margin-top: 20%;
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