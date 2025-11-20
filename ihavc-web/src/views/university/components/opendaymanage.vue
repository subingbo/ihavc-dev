<template>
  <div class="openday-manage">
    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
        <el-button
          type="primary"
          :icon="Plus"
          @click="showCreateDialog = true"
          v-hasPermi="['university:openday:create']"
        >
          创建开放日
        </el-button>
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索开放日活动"
          style="width: 250px"
          clearable
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
        </el-input>
        <el-select
          v-model="statusFilter"
          placeholder="状态筛选"
          style="width: 150px; margin-left: 10px"
          clearable
        >
          <el-option label="全部" value="" />
          <el-option label="进行中" value="active" />
          <el-option label="即将开始" value="upcoming" />
          <el-option label="已结束" value="ended" />
        </el-select>
      </div>
    </div>

    <!-- 开放日列表 -->
    <div class="openday-list">
      <el-card
        v-for="openDay in filteredOpenDays"
        :key="openDay.id"
        class="openday-card"
        shadow="hover"
      >
        <div class="openday-header">
          <div class="openday-info">
            <h3 class="openday-title">{{ openDay.title }}</h3>
            <div class="openday-meta">
              <el-tag :type="getStatusType(openDay.status)">
                {{ getStatusText(openDay.status) }}
              </el-tag>
              <span class="date-range">
                {{ formatDate(openDay.startDate) }} - {{ formatDate(openDay.endDate) }}
              </span>
            </div>
          </div>
          <div class="openday-actions">
            <el-dropdown @command="handleCommand">
              <el-button type="primary" :icon="More">
                操作 <el-icon class="el-icon--right"><arrow-down /></el-icon>
              </el-button>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item :command="{ action: 'edit', data: openDay }" v-hasPermi="['university:openday:edit']">
                    <el-icon><Edit /></el-icon>编辑活动
                  </el-dropdown-item>
                  <el-dropdown-item :command="{ action: 'manageCollege', data: openDay }" v-hasPermi="['university:openday:edit']">
                    <el-icon><OfficeBuilding /></el-icon>管理学院
                  </el-dropdown-item>
                  <el-dropdown-item :command="{ action: 'delete', data: openDay }" v-hasPermi="['university:openday:delete']">
                    <el-icon><Delete /></el-icon>删除活动
                  </el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </div>
        </div>

        <!-- 参与学院信息 -->
        <div class="colleges-section">
          <div class="section-title">
            <el-icon><OfficeBuilding /></el-icon>
            参与学院 ({{ openDay.colleges?.length || 0 }})
          </div>
          <div class="colleges-grid">
            <div
              v-for="college in openDay.colleges"
              :key="college.id"
              class="college-item"
            >
              <div class="college-avatar">
                <el-avatar :size="40">{{ college.name.charAt(0) }}</el-avatar>
              </div>
              <div class="college-info">
                <div class="college-name">{{ college.name }}</div>
                <div class="college-person" v-if="college.personInCharge">
                  负责人：{{ college.personInCharge }}
                </div>
              </div>
              <div class="college-actions">
                <el-button
                  size="small"
                  type="text"
                  @click="assignPerson(college)"
                  v-if="!college.personInCharge"
                  v-hasPermi="['university:openday:edit']"
                >
                  指派负责人
                </el-button>
                <el-button
                  size="small"
                  type="text"
                  @click="editPerson(college)"
                  v-if="college.personInCharge"
                  v-hasPermi="['university:openday:edit']"
                >
                  编辑负责人
                </el-button>
                <el-button
                  size="small"
                  type="danger"
                  @click="removeCollege(openDay, college)"
                  v-hasPermi="['university:openday:delete']"
                >
                  删除
                </el-button>
              </div>
            </div>
          </div>
          <el-button
            type="text"
            @click="openAddCollegeDialog(openDay)"
            :icon="Plus"
            class="add-college-btn"
            v-hasPermi="['university:openday:edit']"
          >
            添加学院
          </el-button>
        </div>

        <!-- 活动描述 -->
        <div class="openday-description" v-if="openDay.description">
          {{ openDay.description }}
        </div>
      </el-card>
    </div>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredOpenDays.length === 0"
      description="暂无开放日活动"
      :image-size="200"
    >
      <el-button type="primary" @click="showCreateDialog = true" v-hasPermi="['university:openday:create']">
          创建开放日
        </el-button>
    </el-empty>

    <!-- 创建/编辑开放日对话框 -->
    <el-dialog
      v-model="showCreateDialog"
      :title="editingOpenDay ? '编辑开放日' : '创建开放日'"
      width="600px"
      @closed="resetForm"
    >
      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-width="100px"
      >
        <el-form-item label="活动标题" prop="title">
          <el-input
            v-model="form.title"
            placeholder="请输入开放日标题"
            maxlength="50"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="活动描述" prop="description">
          <el-input
            v-model="form.description"
            type="textarea"
            :rows="3"
            placeholder="请输入开放日描述"
            maxlength="300"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="活动时间" prop="dateRange">
          <el-date-picker
            v-model="form.dateRange"
            type="daterange"
            range-separator="至"
            start-placeholder="开始日期"
            end-placeholder="结束日期"
            format="YYYY-MM-DD"
            value-format="YYYY-MM-DD"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="活动地点" prop="location">
          <el-input
            v-model="form.location"
            placeholder="请输入活动地点"
          />
        </el-form-item>

        <el-form-item label="预计人数" prop="expectedVisitors">
          <el-input-number
            v-model="form.expectedVisitors"
            :min="10"
            :max="10000"
            :step="10"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="活动状态" prop="status">
          <el-select v-model="form.status" placeholder="请选择活动状态" style="width: 100%">
            <el-option label="即将开始" value="upcoming" />
            <el-option label="进行中" value="active" />
            <el-option label="已结束" value="ended" />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showCreateDialog = false">取消</el-button>
          <el-button type="primary" @click="submitForm" :loading="submitting">
            {{ editingOpenDay ? '更新' : '创建' }}
          </el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 添加学院对话框 -->
    <el-dialog
      v-model="showAddCollegeDialog"
      title="添加参与学院"
      width="500px"
    >
      <el-form :model="collegeForm" label-width="80px">
        <el-form-item label="选择学院">
          <el-select
            v-model="collegeForm.selectedColleges"
            multiple
            placeholder="请选择参与的学院"
            style="width: 100%"
            filterable
          >
            <el-option
              v-for="college in availableColleges"
              :key="college.id"
              :label="college.name"
              :value="college.id"
            />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showAddCollegeDialog = false">取消</el-button>
          <el-button type="primary" @click="addColleges" :loading="addingColleges">
            添加
          </el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 指派负责人对话框 -->
    <el-dialog
      v-model="showAssignPersonDialog"
      title="指派学院负责人"
      width="600px"
    >
      <div class="person-selector">
        <!-- 搜索框 -->
        <div class="search-section">
          <el-input
            v-model="personSearchKeyword"
            placeholder="搜索负责人姓名"
            clearable
            @input="handlePersonSearch"
          >
            <template #prefix>
              <el-icon><Search /></el-icon>
            </template>
          </el-input>
        </div>

        <!-- 负责人列表 -->
        <div class="person-list" v-loading="loadingPersons">
          <div
            v-for="person in filteredPersons"
            :key="person.id"
            class="person-item"
            :class="{ 'selected': selectedPerson?.id === person.id }"
            @click="selectPerson(person)"
          >
            <div class="person-avatar">
              <el-avatar :size="40">{{ person.name.charAt(0) }}</el-avatar>
            </div>
            <div class="person-info">
              <div class="person-name">{{ person.name }}</div>
              <div class="person-details">
                <span class="person-college">{{ person.college }}</span>
                <span class="person-phone">{{ person.phone }}</span>
              </div>
            </div>
            <div class="person-select">
              <el-icon v-if="selectedPerson?.id === person.id" color="#409eff">
                <Check />
              </el-icon>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <el-empty
          v-if="filteredPersons.length === 0 && !loadingPersons"
          description="未找到匹配的负责人"
          :image-size="120"
        />

        <!-- 选中信息显示 -->
        <div class="selected-info" v-if="selectedPerson">
          <el-divider content-position="left">已选负责人信息</el-divider>
          <div class="selected-details">
            <el-descriptions :column="2" border>
              <el-descriptions-item label="姓名">{{ selectedPerson.name }}</el-descriptions-item>
              <el-descriptions-item label="工号">{{ selectedPerson.employeeId }}</el-descriptions-item>
              <el-descriptions-item label="所属学院">{{ selectedPerson.college }}</el-descriptions-item>
              <el-descriptions-item label="联系电话">{{ selectedPerson.phone }}</el-descriptions-item>
              <el-descriptions-item label="职称">{{ selectedPerson.title }}</el-descriptions-item>
              <el-descriptions-item label="邮箱">{{ selectedPerson.email }}</el-descriptions-item>
            </el-descriptions>
          </div>
        </div>
      </div>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showAssignPersonDialog = false">取消</el-button>
          <el-button
            type="primary"
            @click="confirmAssignPerson"
            :loading="assigningPerson"
            :disabled="!selectedPerson"
          >
            确定指派
          </el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Plus, Search, Edit, Delete, More, OfficeBuilding, ArrowDown, Check
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 组件名称
defineOptions({
  name: 'OpenDayManage'
})

// 状态管理
const mockUserStore = useMockUserStore()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('')
const showCreateDialog = ref(false)
const showAddCollegeDialog = ref(false)
const showAssignPersonDialog = ref(false)
const editingOpenDay = ref(null)
const currentOpenDay = ref(null)
const currentCollege = ref(null)
const submitting = ref(false)
const addingColleges = ref(false)
const assigningPerson = ref(false)
const loadingPersons = ref(false)
const personSearchKeyword = ref('')
const selectedPerson = ref(null)
const formRef = ref()

// 开放日列表数据（模拟数据）
const openDays = ref([
  {
    id: 1,
    title: '2025年北京大学校园开放日',
    description: '欢迎高中学生和家长参观北大校园，了解学校专业设置和招生政策',
    startDate: '2025-04-15',
    endDate: '2025-04-17',
    status: 'active',
    location: '全校范围',
    expectedVisitors: 5000,
    colleges: [
      { id: 1, name: '信息科学技术学院', personInCharge: '张教授', phone: '010-82529666' },
      { id: 2, name: '光华管理学院', personInCharge: '李老师', phone: '010-82753266' },
      { id: 3, name: '元培学院', personInCharge: '王院长', phone: '010-62751201' },
      { id: 4, name: '中国语言文学系', personInCharge: null, phone: null }
    ]
  },
  {
    id: 2,
    title: '2025年北大研究生招生开放日',
    description: '针对有意向报考研究生的学生，展示北大科研实力和导师资源',
    startDate: '2025-05-20',
    endDate: '2025-05-21',
    status: 'upcoming',
    location: '英杰交流中心',
    expectedVisitors: 2000,
    colleges: [
      { id: 1, name: '信息科学技术学院', personInCharge: '陈教授', phone: '010-82529688' },
      { id: 5, name: '数学科学学院', personInCharge: '刘教授', phone: '010-62751800' }
    ]
  },
  {
    id: 3,
    title: '2025年春季校园开放日',
    description: '欢迎高中学生和家长参观校园，了解学校专业设置和招生政策',
    startDate: '2025-04-15',
    endDate: '2025-04-17',
    status: 'active',
    location: '全校范围',
    expectedVisitors: 2000,
    colleges: [
      { id: 1, name: '计算机科学与技术学院', personInCharge: '张教授', phone: '13800138001' },
      { id: 2, name: '外国语学院', personInCharge: '李老师', phone: '13800138002' },
      { id: 3, name: '经济管理学院', personInCharge: null, phone: null }
    ]
  },
  {
    id: 4,
    title: '2025年研究生招生开放日',
    description: '针对有意向报考研究生的学生，展示学校科研实力和导师资源',
    startDate: '2025-05-20',
    endDate: '2025-05-21',
    status: 'upcoming',
    location: '科研楼',
    expectedVisitors: 500,
    colleges: [
      { id: 1, name: '计算机科学与技术学院', personInCharge: '王教授', phone: '13800138003' }
    ]
  }
])

// 可选学院列表（模拟数据）
const availableColleges = ref([
  { id: 6, name: '物理学院' },
  { id: 7, name: '化学与分子工程学院' },
  { id: 8, name: '生命科学学院' },
  { id: 9, name: '城市与环境学院' },
  { id: 10, name: '法学院' },
  { id: 11, name: '马克思主义学院' },
  { id: 12, name: '政府管理学院' },
  { id: 13, name: '外国语学院' },
  { id: 14, name: '艺术学院' }
])

// 负责人列表（模拟数据）
const allPersons = ref([
  { id: 1, name: '张教授', employeeId: 'P001', college: '信息科学技术学院', phone: '010-82529666', title: '教授', email: 'zhang@university.edu.cn' },
  { id: 2, name: '李老师', employeeId: 'P002', college: '光华管理学院', phone: '010-82753266', title: '副教授', email: 'li@university.edu.cn' },
  { id: 3, name: '王院长', employeeId: 'P003', college: '元培学院', phone: '010-62751201', title: '院长', email: 'wang@university.edu.cn' },
  { id: 4, name: '陈教授', employeeId: 'P004', college: '信息科学技术学院', phone: '010-82529688', title: '教授', email: 'chen@university.edu.cn' },
  { id: 5, name: '刘教授', employeeId: 'P005', college: '数学科学学院', phone: '010-62751800', title: '教授', email: 'liu@university.edu.cn' },
  { id: 6, name: '赵老师', employeeId: 'P006', college: '物理学院', phone: '010-62751123', title: '讲师', email: 'zhao@university.edu.cn' },
  { id: 7, name: '孙教授', employeeId: 'P007', college: '化学与分子工程学院', phone: '010-62751500', title: '教授', email: 'sun@university.edu.cn' },
  { id: 8, name: '周老师', employeeId: 'P008', college: '生命科学学院', phone: '010-62759800', title: '副教授', email: 'zhou@university.edu.cn' },
  { id: 9, name: '吴教授', employeeId: 'P009', college: '城市与环境学院', phone: '010-62751101', title: '教授', email: 'wu@university.edu.cn' },
  { id: 10, name: '郑老师', employeeId: 'P010', college: '法学院', phone: '010-62751234', title: '讲师', email: 'zheng@university.edu.cn' },
  { id: 11, name: '钱教授', employeeId: 'P011', college: '马克思主义学院', phone: '010-62751001', title: '教授', email: 'qian@university.edu.cn' },
  { id: 12, name: '冯老师', employeeId: 'P012', college: '政府管理学院', phone: '010-62751688', title: '副教授', email: 'feng@university.edu.cn' },
  { id: 13, name: '卫教授', employeeId: 'P013', college: '外国语学院', phone: '010-62751155', title: '教授', email: 'wei@university.edu.cn' },
  { id: 14, name: '蒋老师', employeeId: 'P014', college: '艺术学院', phone: '010-62751999', title: '讲师', email: 'jiang@university.edu.cn' },
  { id: 15, name: '沈教授', employeeId: 'P015', college: '中国语言文学系', phone: '010-62751023', title: '教授', email: 'shen@university.edu.cn' }
])

// 表单数据
const form = reactive({
  title: '',
  description: '',
  dateRange: [],
  location: '',
  expectedVisitors: 100,
  status: 'upcoming'
})

const collegeForm = reactive({
  selectedColleges: []
})

const personForm = reactive({
  personName: '',
  phoneNumber: ''
})

// 表单验证规则
const rules = {
  title: [
    { required: true, message: '请输入开放日标题', trigger: 'blur' },
    { min: 5, max: 50, message: '标题长度在 5 到 50 个字符', trigger: 'blur' }
  ],
  description: [
    { required: true, message: '请输入开放日描述', trigger: 'blur' }
  ],
  dateRange: [
    { required: true, message: '请选择活动日期范围', trigger: 'change' }
  ],
  location: [
    { required: true, message: '请输入活动地点', trigger: 'blur' }
  ],
  expectedVisitors: [
    { required: true, message: '请输入预计参观人数', trigger: 'blur' }
  ]
}

// 计算属性
const filteredOpenDays = computed(() => {
  let filtered = openDays.value

  // 关键词搜索
  if (searchKeyword.value) {
    filtered = filtered.filter(openDay =>
      openDay.title.includes(searchKeyword.value) ||
      openDay.description.includes(searchKeyword.value)
    )
  }

  // 状态筛选
  if (statusFilter.value) {
    filtered = filtered.filter(openDay => openDay.status === statusFilter.value)
  }

  return filtered
})

// 过滤后的负责人列表
const filteredPersons = computed(() => {
  if (!personSearchKeyword.value) {
    return allPersons.value
  }

  return allPersons.value.filter(person =>
    person.name.includes(personSearchKeyword.value) ||
    person.college.includes(personSearchKeyword.value) ||
    person.phone.includes(personSearchKeyword.value)
  )
})

// 方法
const getStatusType = (status) => {
  const typeMap = {
    'active': 'success',
    'upcoming': 'warning',
    'ended': 'info'
  }
  return typeMap[status] || 'info'
}

const getStatusText = (status) => {
  const statusMap = {
    'active': '进行中',
    'upcoming': '即将开始',
    'ended': '已结束'
  }
  return statusMap[status] || '未知'
}

const formatDate = (date) => {
  if (!date) return ''
  return new Date(date).toLocaleDateString('zh-CN')
}

const handleCommand = (command) => {
  const { action, data } = command

  switch (action) {
    case 'edit':
      editOpenDay(data)
      break
    case 'colleges':
      manageColleges(data)
      break
    case 'delete':
      deleteOpenDay(data)
      break
  }
}

const editOpenDay = (openDay) => {
  editingOpenDay.value = openDay
  Object.assign(form, {
    title: openDay.title,
    description: openDay.description,
    dateRange: [openDay.startDate, openDay.endDate],
    location: openDay.location,
    expectedVisitors: openDay.expectedVisitors,
    status: openDay.status
  })
  showCreateDialog.value = true
}

const manageColleges = (openDay) => {
  currentOpenDay.value = openDay
  showAddCollegeDialog.value = true
}

const deleteOpenDay = (openDay) => {
  ElMessageBox.confirm(
    `确定要删除开放日活动"${openDay.title}"吗？此操作不可恢复。`,
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    const index = openDays.value.findIndex(item => item.id === openDay.id)
    if (index > -1) {
      openDays.value.splice(index, 1)
      ElMessage.success('开放日活动已删除')
    }
  }).catch(() => {
    // 用户取消删除
  })
}

const assignPerson = (college) => {
  currentCollege.value = college
  selectedPerson.value = null
  personSearchKeyword.value = ''
  showAssignPersonDialog.value = true
}

const editPerson = (college) => {
  currentCollege.value = college
  // 如果已有负责人，尝试在列表中找到并预选
  if (college.personInCharge) {
    selectedPerson.value = allPersons.value.find(p => p.name === college.personInCharge && p.phone === college.phone) || null
  } else {
    selectedPerson.value = null
  }
  personSearchKeyword.value = ''
  showAssignPersonDialog.value = true
}

const removeCollege = (openDay, college) => {
  ElMessageBox.confirm(
    `确定要将学院"${college.name}"从开放日活动中移除吗？此操作不可恢复。`,
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    const index = openDay.colleges.findIndex(c => c.id === college.id)
    if (index > -1) {
      openDay.colleges.splice(index, 1)
      ElMessage.success('学院已从开放日活动中移除')
    }
  }).catch(() => {
    // 用户取消删除
  })
}

const openAddCollegeDialog = (openDay) => {
  currentOpenDay.value = openDay
  collegeForm.selectedColleges = []
  showAddCollegeDialog.value = true
}

const addColleges = () => {
  if (collegeForm.selectedColleges.length === 0) {
    ElMessage.warning('请选择至少一个学院')
    return
  }

  addingColleges.value = true

  setTimeout(() => {
    collegeForm.selectedColleges.forEach(collegeId => {
      const college = availableColleges.value.find(c => c.id === collegeId)
      if (college && !currentOpenDay.value.colleges.some(c => c.id === collegeId)) {
        currentOpenDay.value.colleges.push({
          id: college.id,
          name: college.name,
          personInCharge: null,
          phone: null
        })
      }
    })

    ElMessage.success('学院添加成功')
    showAddCollegeDialog.value = false
    addingColleges.value = false
  }, 500)
}

// 负责人选择相关方法
const handlePersonSearch = () => {
  // 搜索功能已通过计算属性实现
}

const selectPerson = (person) => {
  selectedPerson.value = person
}

const confirmAssignPerson = () => {
  if (!selectedPerson.value) {
    ElMessage.warning('请选择一个负责人')
    return
  }

  assigningPerson.value = true

  setTimeout(() => {
    currentCollege.value.personInCharge = selectedPerson.value.name
    currentCollege.value.phone = selectedPerson.value.phone

    ElMessage.success('负责人指派成功')
    showAssignPersonDialog.value = false
    assigningPerson.value = false
    selectedPerson.value = null
  }, 500)
}

const submitForm = async () => {
  if (!formRef.value) return

  try {
    await formRef.value.validate()
    submitting.value = true

    // 模拟API调用
    await new Promise(resolve => setTimeout(resolve, 1000))

    if (editingOpenDay.value) {
      // 更新开放日
      const index = openDays.value.findIndex(item => item.id === editingOpenDay.value.id)
      if (index > -1) {
        openDays.value[index] = {
          ...openDays.value[index],
          title: form.title,
          description: form.description,
          startDate: form.dateRange[0],
          endDate: form.dateRange[1],
          location: form.location,
          expectedVisitors: form.expectedVisitors,
          status: form.status
        }
      }
      ElMessage.success('开放日活动更新成功')
    } else {
      // 创建新开放日
      const newOpenDay = {
        id: Date.now(),
        title: form.title,
        description: form.description,
        startDate: form.dateRange[0],
        endDate: form.dateRange[1],
        location: form.location,
        expectedVisitors: form.expectedVisitors,
        status: form.status,
        universityId: mockUserStore.universityInfo?.universityId,
        colleges: []
      }
      openDays.value.unshift(newOpenDay)
      ElMessage.success('开放日活动创建成功')
    }

    showCreateDialog.value = false
  } catch (error) {
    console.error('表单验证失败:', error)
  } finally {
    submitting.value = false
  }
}

const resetForm = () => {
  editingOpenDay.value = null
  Object.assign(form, {
    title: '',
    description: '',
    dateRange: [],
    location: '',
    expectedVisitors: 100,
    status: 'upcoming'
  })
  if (formRef.value) {
    formRef.value.resetFields()
  }
}
</script>

<style scoped>
.openday-manage {
  min-height: 500px;
}

.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding: 15px;
  background: #fff;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.toolbar-right {
  display: flex;
  align-items: center;
}

.openday-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.openday-card {
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.openday-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.openday-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 20px;
}

.openday-info {
  flex: 1;
}

.openday-title {
  margin: 0 0 8px 0;
  font-size: 18px;
  font-weight: 600;
  color: #2c3e50;
  line-height: 1.4;
}

.openday-meta {
  display: flex;
  align-items: center;
  gap: 12px;
}

.date-range {
  font-size: 14px;
  color: #666;
}

.openday-actions {
  flex-shrink: 0;
}

.colleges-section {
  margin-bottom: 16px;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  font-weight: 500;
  color: #333;
  margin-bottom: 12px;
}

.colleges-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
  gap: 12px;
  margin-bottom: 12px;
}

.college-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px;
  background: #f8f9fa;
  border-radius: 8px;
  border: 1px solid #e9ecef;
}

.college-avatar {
  flex-shrink: 0;
}

.college-info {
  flex: 1;
}

.college-name {
  font-size: 14px;
  font-weight: 500;
  color: #333;
  margin-bottom: 4px;
}

.college-person {
  font-size: 12px;
  color: #666;
}

.college-actions {
  flex-shrink: 0;
  display: flex;
  flex-direction: column;
  gap: 4px;
  align-items: flex-end;
}

.college-actions .el-button {
  margin-left: 0;
  padding: 4px 8px;
}

.add-college-btn {
  padding: 8px 0;
  font-size: 14px;
}

.openday-description {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
  padding: 12px;
  background: #f8f9fa;
  border-radius: 6px;
  border-left: 4px solid #409eff;
}

/* 负责人选择弹窗样式 */
.person-selector {
  min-height: 400px;
}

.search-section {
  margin-bottom: 16px;
}

.person-list {
  max-height: 300px;
  overflow-y: auto;
  border: 1px solid #e4e7ed;
  border-radius: 6px;
  padding: 8px;
  margin-bottom: 16px;
}

.person-item {
  display: flex;
  align-items: center;
  padding: 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.2s ease;
  border: 1px solid transparent;
}

.person-item:hover {
  background-color: #f5f7fa;
  border-color: #e4e7ed;
}

.person-item.selected {
  background-color: #ecf5ff;
  border-color: #409eff;
}

.person-avatar {
  flex-shrink: 0;
  margin-right: 12px;
}

.person-info {
  flex: 1;
}

.person-name {
  font-size: 14px;
  font-weight: 500;
  color: #303133;
  margin-bottom: 4px;
}

.person-details {
  display: flex;
  gap: 12px;
  font-size: 12px;
  color: #909399;
}

.person-college,
.person-phone {
  display: flex;
  align-items: center;
  gap: 4px;
}

.person-select {
  flex-shrink: 0;
  margin-left: 12px;
}

.selected-info {
  margin-top: 16px;
}

.selected-details {
  margin-top: 8px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .toolbar {
    flex-direction: column;
    gap: 15px;
  }

  .toolbar-left,
  .toolbar-right {
    width: 100%;
  }

  .toolbar-right {
    flex-direction: column;
    gap: 10px;
  }

  .openday-header {
    flex-direction: column;
    gap: 12px;
  }

  .openday-actions {
    align-self: flex-end;
  }

  .colleges-grid {
    grid-template-columns: 1fr;
  }

  .person-selector {
    min-height: 350px;
  }

  .person-list {
    max-height: 200px;
  }

  .person-details {
    flex-direction: column;
    gap: 4px;
  }
}
</style>


