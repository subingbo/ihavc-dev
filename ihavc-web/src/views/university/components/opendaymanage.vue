<template>
  <div class="openday-manage">
    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
        <el-button
          type="primary"
          :icon="Plus"
          @click="openCreateDialog"
        >
          创建开放日
        </el-button>
        <div class="filter-hint">默认只显示进行中和即将开始的开放日</div>
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索开放日"
          style="width: 300px"
          clearable
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
        </el-input>
        <el-select
          v-model="statusFilter"
          placeholder="状态筛选"
          style="width: 180px; margin-left: 10px"
          clearable
        >
          <el-option label="进行中和即将开始" value="active_and_upcoming" />
          <el-option label="全部" value="all" />
          <el-option label="进行中" value="active" />
          <el-option label="即将开始" value="upcoming" />
          <el-option label="已结束" value="ended" />
        </el-select>
      </div>
    </div>

    <!-- 开放日列表 -->
    <el-card class="list-container">
      <el-table
        :data="filteredOpenDays"
        style="width: 100%"
        empty-text="暂无开放日数据"
        v-loading="loading"
        :default-sort="{ prop: 'createTime', order: 'descending' }"
      >
        <el-table-column label="开放日主题" min-width="300">
          <template #default="{ row }">
            <div class="openday-info">
              <div class="openday-title-row">
                <h4 class="openday-title">{{ row.title }}</h4>
                <el-tag 
                  :type="getStatusTagType(row.status)" 
                  size="small"
                  class="status-tag"
                >
                  {{ getStatusText(row.status) }}
                </el-tag>
              </div>
              <p class="openday-description">{{ row.description }}</p>
              <div class="openday-meta">
                <div class="meta-item">
                  <el-icon><Calendar /></el-icon>
                  <span>{{ formatDate(row.startTime) }} - {{ formatDate(row.endTime) }}</span>
                </div>
                <div class="meta-item" v-if="row.location">
                  <el-icon><Location /></el-icon>
                  <span>{{ row.location }}</span>
                </div>
              </div>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="开始时间" width="160" align="center">
          <template #default="{ row }">
            <div class="time-cell">
              <el-icon><Calendar /></el-icon>
              <span>{{ formatDateTime(row.startTime) }}</span>
            </div>
          </template>
        </el-table-column>

        <el-table-column label="状态" width="100" align="center">
          <template #default="{ row }">
            <div class="status-indicator" :class="row.status">
              <div class="status-dot"></div>
              <span>{{ getStatusText(row.status) }}</span>
            </div>
          </template>
        </el-table-column>
        
        <el-table-column label="参与学院" width="120" align="center">
          <template #default="{ row }">
            <div class="college-count">
              <span class="count-number">{{ row.colleges?.length || 0 }}</span>
              <span class="count-label">个</span>
            </div>
          </template>
        </el-table-column>
        
        <el-table-column label="操作" width="200" align="center" fixed="right">
          <template #default="{ row }">
            <div class="openday-actions">
              <div class="button-wrapper">
                <el-button
                  type="success"
                  :icon="Edit"
                  @click="editOpenDay(row)"
                  size="small"
                >
                  编辑
                </el-button>
              </div>
              <div class="button-wrapper">
                <el-button
                  type="primary"
                  :icon="OfficeBuilding"
                  @click="assignColleges(row)"
                  size="small"
                >
                  指派学院
                </el-button>
              </div>
              <div class="button-wrapper">
                <el-button
                  type="danger"
                  :icon="Delete"
                  @click="deleteOpenDay(row)"
                  size="small"
                >
                  删除
                </el-button>
              </div>
            </div>
          </template>
        </el-table-column>

<!--        <div class="colleges-section" v-if="openDay.status !== 'upcoming'">-->
<!--          <div class="section-title">-->
<!--            <el-icon><OfficeBuilding /></el-icon>-->
<!--            参与学院 ({{ openDay.colleges?.length || 0 }})-->
<!--          </div>-->
<!--          <div class="colleges-grid">-->
<!--            <div-->
<!--              v-for="college in openDay.colleges"-->
<!--              :key="college.id"-->
<!--              class="college-item"-->
<!--            >-->
<!--              <div class="college-avatar">-->
<!--                <el-avatar :size="40">{{ college.name.charAt(0) }}</el-avatar>-->
<!--              </div>-->
<!--              <div class="college-info">-->
<!--                <div class="college-name">{{ college.name }}</div>-->
<!--                <div class="college-person" v-if="college.personInCharge">-->
<!--                  负责人：{{ college.personInCharge }}-->
<!--                </div>-->
<!--              </div>-->
<!--              <div class="college-actions">-->
<!--                <el-button-->
<!--                  size="small"-->
<!--                  type="text"-->
<!--                  @click="assignPerson(college)"-->
<!--                  v-if="!college.personInCharge"-->
<!--                >-->
<!--                  指派负责人-->
<!--                </el-button>-->
<!--                <el-button-->
<!--                  size="small"-->
<!--                  type="text"-->
<!--                  @click="editPerson(college)"-->
<!--                  v-if="college.personInCharge"-->
<!--                >-->
<!--                  编辑负责人-->
<!--                </el-button>-->
<!--                <el-button-->
<!--                  size="small"-->
<!--                  type="danger"-->
<!--                  @click="removeCollege(openDay, college)"-->
<!--                >-->
<!--                  删除-->
<!--                </el-button>-->
<!--              </div>-->
<!--            </div>-->
<!--          </div>-->
<!--          <el-button-->
<!--            type="text"-->
<!--            @click="openAddCollegeDialog(openDay)"-->
<!--            :icon="Plus"-->
<!--            class="add-college-btn"-->
<!--          >-->
<!--            添加学院-->
<!--          </el-button>-->
<!--        </div>-->

<!--         报名信息-->
<!--        <div class="registration-info" v-if="openDay.capacity || openDay.registeredCount">-->
<!--          <div class="registration-item">-->
<!--            <span class="label">活动容量：</span>-->
<!--            <span class="value">{{ openDay.capacity || 0 }}人</span>-->
<!--          </div>-->
<!--          <div class="registration-item">-->
<!--            <span class="label">已报名：</span>-->
<!--            <span class="value">{{ openDay.registeredCount || 0 }}人</span>-->
<!--          </div>-->
<!--          <div class="registration-item">-->
<!--            <span class="label">剩余名额：</span>-->
<!--            <span class="value">{{ (openDay.capacity || 0) - (openDay.registeredCount || 0) }}人</span>-->
<!--          </div>-->
<!--        </div>-->

<!--         活动亮点-->
<!--        <div class="openday-highlights" v-if="openDay.highlights && openDay.highlights.length > 0">-->
<!--          <div class="highlights-title">活动亮点</div>-->
<!--          <div class="highlights-list">-->
<!--            <span-->
<!--              v-for="highlight in openDay.highlights"-->
<!--              :key="highlight"-->
<!--              class="highlight-tag"-->
<!--            >-->
<!--              {{ highlight }}-->
<!--            </span>-->
<!--          </div>-->
<!--        </div>-->

<!--        &lt;!&ndash; 活动描述 &ndash;&gt;-->
<!--        <div class="openday-description" v-if="openDay.description">-->
<!--          {{ openDay.description }}-->
<!--        </div>-->
      </el-table>
    </el-card>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredOpenDays.length === 0 && !loading"
      description="暂无开放日数据"
      :image-size="200"
    >
      <el-button type="primary" @click="showCreateDialog = true">
        创建第一个开放日
      </el-button>
    </el-empty>

    <!-- 创建/编辑开放日对话框 -->
    <el-dialog
      v-model="showCreateDialog"
      :title="editingOpenDay ? '编辑开放日' : '创建开放日'"
      width="600px"
      draggable
      overflow
      @closed="resetForm"
    >
      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-width="120px"
      >
        <el-form-item label="开放日主题" prop="title">
          <el-input
            v-model="form.title"
            placeholder="请输入开放日主题"
            maxlength="50"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="开放日描述" prop="description">
          <el-input
            v-model="form.description"
            type="textarea"
            :rows="2"
            placeholder="请输入开放日描述"
            maxlength="300"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="活动开始时间" prop="startTime">
          <el-date-picker
            v-model="form.startTime"
            type="datetime"
            placeholder="请选择活动开始时间"
            format="YYYY-MM-DD HH:mm:ss"
            value-format="YYYY-MM-DD HH:mm:ss"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="活动结束时间" prop="endTime">
          <el-date-picker
            v-model="form.endTime"
            type="datetime"
            placeholder="请选择活动结束时间"
            format="YYYY-MM-DD HH:mm:ss"
            value-format="YYYY-MM-DD HH:mm:ss"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="报名截止时间" prop="registrationDeadline">
          <el-date-picker
            v-model="form.registrationDeadline"
            type="datetime"
            placeholder="请选择报名截止时间"
            format="YYYY-MM-DD HH:mm:ss"
            value-format="YYYY-MM-DD HH:mm:ss"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="负责人" prop="leader">
          <el-select v-model="form.leader" placeholder="请选择负责人" style="width: 100%">
            <el-option label="张老师" value="张老师" />
            <el-option label="李老师" value="李老师" />
            <el-option label="王老师" value="王老师" />
            <el-option label="赵老师" value="赵老师" />
            <el-option label="刘老师" value="刘老师" />
          </el-select>
        </el-form-item>



        <el-form-item label="中学邀请" prop="">
            <el-tree-select
                    v-model="value"
                    :data="data"
                    multiple
                    :render-after-expand="false"
                    show-checkbox
                    style="width: 100%"
            />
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
              :value="college.id"
              :label="college.name"
              :disabled="isCollegeAssigned(college.id)"
            >
              <div style="display: flex; justify-content: space-between; align-items: center; width: 100%;">
                <span :class="{ 'assigned-college': isCollegeAssigned(college.id) }">
                  {{ college.name }}
                  <el-tag v-if="isCollegeAssigned(college.id)" size="small" type="success" style="margin-left: 8px">
                    已指派
                  </el-tag>
                </span>
                <el-button 
                  v-if="isCollegeAssigned(college.id)" 
                  type="danger" 
                  size="small" 
                  link
                  @click.stop="unassignCollege(college.id)"
                  class="unassign-btn"
                >
                  <el-icon><Close /></el-icon>
                  <span style="margin-left: 4px">取消指派</span>
                </el-button>
              </div>
            </el-option>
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
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Plus, Search, Edit, Delete, More, OfficeBuilding, ArrowDown, Check,
  View, Switch, ChatDotRound, Refresh, Star, Ticket, Calendar, Location, Close
} from '@element-plus/icons-vue'
import useUserStore from '@/store/modules/user'
import { listOpenDay, addOpenDay, updateOpenDay, delOpenDay, getOpenDay } from '@/api/system/openDay'
import { listOpenDayCollege, addOpenDayCollege, delOpenDayCollege } from '@/api/system/openDayCollege'
import { listCollege } from '@/api/system/college'

// 组件名称
defineOptions({
  name: 'OpenDayManage'
})

// 状态管理
const userStore = useUserStore()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('active_and_upcoming')
const loading = ref(false)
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
const highlightInput = ref('')
const formRef = ref()

// 消息管理相关数据
const selectedMessages = ref([])
const isBatchMode = ref(false)


// 开放日列表数据
const openDays = ref([])

// 加载开放日列表
const loadOpenDays = async () => {
  loading.value = true
  try {
    const response = await listOpenDay({})
    const allOpenDays = response.rows || response.data || []
    
    // 为每个开放日加载关联的学院信息
    const openDaysWithColleges = await Promise.all(
      allOpenDays.map(async (openDay) => {
        try {
          // 获取该开放日关联的学院
          const collegeResponse = await listOpenDayCollege({ openDayId: openDay.id })
          const collegeRelations = collegeResponse.rows || collegeResponse.data || []
          
          // 将学院信息添加到开放日对象中
          openDay.colleges = collegeRelations.map(relation => {
            const college = availableColleges.value.find(c => c.id === relation.collegeId)
            return college ? {
              id: college.id,
              name: college.name,
              personInCharge: null,
              phone: null
            } : null
          }).filter(Boolean)
          
          return openDay
        } catch (error) {
          console.error(`加载开放日 ${openDay.id} 的学院信息失败:`, error)
          openDay.colleges = []
          return openDay
        }
      })
    )
    
    openDays.value = openDaysWithColleges
  } catch (error) {
    console.error('加载开放日列表失败:', error)
    ElMessage.error('加载开放日列表失败')
    openDays.value = []
  } finally {
    loading.value = false
  }
}

// 组件挂载时加载数据
onMounted(async () => {
  // 先加载学院数据，再加载开放日数据
  await loadColleges()
  await loadOpenDays()
})

// 可选学院列表（从数据库加载）
const availableColleges = ref([])

// 加载学院列表
const loadColleges = async () => {
  try {
    // 获取当前用户的universityId并传递给API
    const universityId = userStore.universityId
    const response = await listCollege({ universityId })
    const collegesData = response.rows || response.data || []
    
    // 映射API返回的数据结构到组件期望的格式
    availableColleges.value = collegesData.map(college => ({
      id: college.collegeId,
      name: college.collegeName
    }))
  } catch (error) {
    console.error('加载学院列表失败:', error)
    ElMessage.error('加载学院列表失败')
    availableColleges.value = []
  }
}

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

// 高校开放日向中学用户发送邀请
const value = ref()

const data = [
    {
        value: '1',
        label: '示范性高中',
        children: [
            {
                value: '1-1',
                label: '华南师范大学附属中学',
            },
            {
                value: '1-2',
                label: '深圳中学',
            },
        ],
    },
    {
        value: '2',
        label: '重点中学',
        children: [
            {
                value: '石门中学',
                label: '石门中学',
            },
        ],
    },
]

// 表单数据
const form = reactive({
  title: '',
  description: '',
  startTime: '',
  endTime: '',
  registrationDeadline: '',
  status: 'upcoming',
  leader: '',
  description: ''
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
  startTime: [
    { required: true, message: '请选择活动开始时间', trigger: 'change' }
  ],
  endTime: [
    { required: true, message: '请选择活动结束时间', trigger: 'change' },
    {
      validator: (rule, value, callback) => {
        if (form.startTime && value && value <= form.startTime) {
          callback(new Error('结束时间必须晚于开始时间'))
        } else {
          callback()
        }
      },
      trigger: 'change'
    }
  ],
  registrationDeadline: [
    { required: true, message: '请选择报名截止时间', trigger: 'change' },
    {
      validator: (rule, value, callback) => {
        if (form.startTime && value && value > form.startTime) {
          callback(new Error('报名截止时间必须早于活动开始时间'))
        } else {
          callback()
        }
      },
      trigger: 'change'
    }
  ],
  leader: [
    { required: true, message: '请输入负责人姓名', trigger: 'blur' },
    { min: 2, max: 50, message: '负责人姓名长度在 2 到 50 个字符', trigger: 'blur' }
  ],
  description: [
    { required: true, message: '请输入开放日描述', trigger: 'blur' },
    { min: 10, max: 500, message: '开放日描述长度在 10 到 500 个字符', trigger: 'blur' }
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
  if (statusFilter.value === 'active_and_upcoming') {
    filtered = filtered.filter(openDay => openDay.status === 'active' || openDay.status === 'upcoming')
  } else if (statusFilter.value === 'all') {
    // 显示全部，不需要过滤
  } else if (statusFilter.value) {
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

// 判断学院是否已被指派
const isCollegeAssigned = (collegeId) => {
  return currentOpenDay.value?.colleges?.some(college => college.id === collegeId) || false
}

// 方法
const getStatusTagType = (status) => {
  const typeMap = {
    'active': 'danger',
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

const formatDateTime = (date) => {
  if (!date) return ''
  return new Date(date).toLocaleString('zh-CN')
}

const deleteOpenDay = (openDay) => {
  ElMessageBox.confirm(
    `确定要删除开放日"${openDay.title}"吗？此操作不可撤销。`,
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(async () => {
    try {
      await delOpenDay(openDay.id)
      ElMessage.success('开放日删除成功')
      // 重新加载列表
      loadOpenDays()
    } catch (error) {
      console.error('删除开放日失败:', error)
      ElMessage.error('删除开放日失败')
    }
  }).catch(() => {
    // 用户取消删除
  })
}

const assignColleges = (openDay) => {
  currentOpenDay.value = openDay
  showAddCollegeDialog.value = true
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
    case 'view':
      viewOpenDay(data)
      break
    case 'copy':
      copyOpenDay(data)
      break
    case 'export':
      exportOpenDay(data)
      break
    case 'status':
      toggleOpenDayStatus(data)
      break
    case 'delete':
      deleteOpenDay(data)
      break
    case 'pass':
      issuePass(data)
      break
  }
}

const issuePass = (openDay) => {
  ElMessageBox.confirm(
    `确定要为开放日活动"${openDay.title}"发放通行证吗？`, 
    '确认通行证发放',
    {
      confirmButtonText: '确定发放',
      cancelButtonText: '取消',
      type: 'info',
    }
  ).then(() => {
    // 模拟通行证发放逻辑
    console.log('为活动发放通行证:', openDay.title)
    ElMessage.success('通行证发放成功')
  }).catch(() => {
    // 用户取消发放
  })
}

const viewOpenDay = (openDay) => {
  ElMessageBox.alert(
    `<div style="max-height: 400px; overflow-y: auto;">
      <h3 style="margin-bottom: 16px;">${openDay.title}</h3>
      <el-descriptions :column="2" border>
        <el-descriptions-item label="活动状态">
          <span :class="['status-tag', getStatusType(openDay.status)]">
            ${getStatusText(openDay.status)}
          </span>
        </el-descriptions-item>
        <el-descriptions-item label="活动时间">
          ${formatDate(openDay.startTime)} - ${formatDate(openDay.endTime)}
        </el-descriptions-item>
        <el-descriptions-item label="活动地点">${openDay.location || '未设置'}</el-descriptions-item>
        <el-descriptions-item label="预计参观人数">${openDay.expectedVisitors || 0}人</el-descriptions-item>
        <el-descriptions-item label="活动容量">${openDay.capacity || 0}人</el-descriptions-item>
        <el-descriptions-item label="已报名人数">${openDay.registeredCount || 0}人</el-descriptions-item>
        <el-descriptions-item label="剩余名额">${(openDay.capacity || 0) - (openDay.registeredCount || 0)}人</el-descriptions-item>
        <el-descriptions-item label="参与学院" :span="2">
          ${openDay.colleges?.map(college => college.name).join('、') || '暂无学院'}
        </el-descriptions-item>
        <el-descriptions-item label="活动描述" :span="2">
          ${openDay.description || '暂无描述'}
        </el-descriptions-item>
        <el-descriptions-item label="活动亮点" :span="2">
          ${openDay.highlights?.length > 0 ? openDay.highlights.map(h => `<span class="highlight-tag">${h}</span>`).join('') : '暂无亮点'}
        </el-descriptions-item>
      </el-descriptions>
    </div>`,
    '活动详情',
    {
      dangerouslyUseHTMLString: true,
      customClass: 'openday-detail-dialog',
      confirmButtonText: '关闭'
    }
  )
}

const copyOpenDay = (openDay) => {
  ElMessageBox.confirm(
    `确定要复制开放日活动"${openDay.title}"吗？这将创建一个新的活动副本。`,
    '确认复制',
    {
      confirmButtonText: '确定复制',
      cancelButtonText: '取消',
      type: 'info',
    }
  ).then(() => {
    const newOpenDay = {
      ...openDay,
      id: Math.max(...openDays.value.map(item => item.id)) + 1,
      title: `${openDay.title} - 副本`,
      status: 'upcoming',
      registeredCount: 0,
      colleges: openDay.colleges?.map(college => ({
        ...college,
        personInCharge: null,
        phone: null
      })) || []
    }
    
    openDays.value.unshift(newOpenDay)
    ElMessage.success('开放日活动已复制')
  }).catch(() => {
    // 用户取消复制
  })
}

const exportOpenDay = (openDay) => {
  // 模拟导出功能
  const exportData = {
    活动标题: openDay.title,
    活动状态: getStatusText(openDay.status),
    活动时间: `${formatDate(openDay.startTime)} - ${formatDate(openDay.endTime)}`,
    活动地点: openDay.location,
    预计参观人数: openDay.expectedVisitors,
    活动容量: openDay.capacity,
    已报名人数: openDay.registeredCount,
    剩余名额: (openDay.capacity || 0) - (openDay.registeredCount || 0),
    参与学院: openDay.colleges?.map(college => college.name).join('、') || '无',
    活动描述: openDay.description,
    活动亮点: openDay.highlights?.join('、') || '无'
  }
  
  // 这里可以添加实际的导出逻辑，比如生成Excel或CSV文件
  console.log('导出数据:', exportData)
  ElMessage.success('数据导出成功（控制台查看）')
}

const toggleOpenDayStatus = (openDay) => {
  const statusOptions = {
    'active': 'upcoming',
    'upcoming': 'ended', 
    'ended': 'active'
  }
  
  const newStatus = statusOptions[openDay.status] || 'upcoming'
  const statusText = {
    'active': '进行中',
    'upcoming': '即将开始',
    'ended': '已结束'
  }
  
  ElMessageBox.confirm(
    `确定要将活动"${openDay.title}"的状态从"${statusText[openDay.status]}"切换到"${statusText[newStatus]}"吗？`,
    '确认状态切换',
    {
      confirmButtonText: '确定切换',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    openDay.status = newStatus
    ElMessage.success('活动状态已更新')
  }).catch(() => {
    // 用户取消状态切换
  })
}

const openCreateDialog = () => {
  resetForm()
  showCreateDialog.value = true
}

const editOpenDay = async (openDay) => {
  try {
    loading.value = true
    // 获取开放日详细信息
    const response = await getOpenDay(openDay.id)
    const openDayDetail = response.data || response
    
    editingOpenDay.value = openDayDetail
    Object.assign(form, {
      title: openDayDetail.title,
      description: openDayDetail.description,
      startTime: openDayDetail.startTime,
      endTime: openDayDetail.endTime,
      registrationDeadline: openDayDetail.registrationDeadline,
      status: openDayDetail.status,
      leader: openDayDetail.leader,
      description: openDayDetail.description
    })
    showCreateDialog.value = true
  } catch (error) {
    console.error('获取开放日详情失败:', error)
    ElMessage.error('获取开放日详情失败')
  } finally {
    loading.value = false
  }
}

const manageColleges = (openDay) => {
  currentOpenDay.value = openDay
  showAddCollegeDialog.value = true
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

const removeCollege = async (openDay, college) => {
  try {
    await ElMessageBox.confirm(
      `确定要将学院"${college.name}"从开放日活动中移除吗？此操作不可恢复。`,
      '确认删除',
      {
        confirmButtonText: '确定删除',
        cancelButtonText: '取消',
        type: 'warning',
      }
    )

    // 由于当前API接口限制，无法精确删除特定学院关联
    // 这里采用先删除所有关联，再重新添加剩余关联的方式
    
    // 1. 获取当前开放日的所有学院关联
    const currentRelations = await listOpenDayCollege({ openDayId: openDay.id })
    const relations = currentRelations.rows || currentRelations.data || []
    
    // 2. 过滤掉要删除的学院
    const remainingRelations = relations.filter(relation => relation.collegeId !== college.id)
    
    // 3. 删除所有关联
    await delOpenDayCollege(openDay.id)
    
    // 4. 重新添加剩余的关联
    if (remainingRelations.length > 0) {
      const addPromises = remainingRelations.map(relation => 
        addOpenDayCollege({
          openDayId: relation.openDayId,
          collegeId: relation.collegeId
        })
      )
      await Promise.all(addPromises)
    }

    // 更新前端显示
    const index = openDay.colleges?.findIndex(c => c.id === college.id)
    if (index > -1) {
      openDay.colleges.splice(index, 1)
      ElMessage.success('学院已从开放日活动中移除')
    }
  } catch (error) {
    if (error !== 'cancel') {
      console.error('移除学院失败:', error)
      ElMessage.error('移除学院失败，请稍后重试')
    }
  }
}

const openAddCollegeDialog = (openDay) => {
  currentOpenDay.value = openDay
  collegeForm.selectedColleges = []
  showAddCollegeDialog.value = true
}

const addColleges = async () => {
  if (collegeForm.selectedColleges.length === 0) {
    ElMessage.warning('请选择至少一个学院')
    return
  }

  addingColleges.value = true

  try {
    // 批量添加学院关联
    const promises = collegeForm.selectedColleges.map(collegeId => {
      return addOpenDayCollege({
        openDayId: currentOpenDay.value.id,
        collegeId: collegeId
      })
    })

    await Promise.all(promises)

    // 更新前端显示
    collegeForm.selectedColleges.forEach(collegeId => {
      const college = availableColleges.value.find(c => c.id === collegeId)
      if (college && !currentOpenDay.value.colleges?.some(c => c.id === collegeId)) {
        if (!currentOpenDay.value.colleges) {
          currentOpenDay.value.colleges = []
        }
        currentOpenDay.value.colleges.push({
          id: college.id,
          name: college.name,
          personInCharge: null,
          phone: null
        })
      }
    })

    ElMessage.success('学院指派成功')
    showAddCollegeDialog.value = false
  } catch (error) {
    console.error('指派学院失败:', error)
    ElMessage.error('指派学院失败，请稍后重试')
  } finally {
    addingColleges.value = false
  }
}

// 取消指派学院
const unassignCollege = async (collegeId) => {
  try {
    await ElMessageBox.confirm(
      `确定要取消指派该学院吗？`,
      '确认取消指派',
      {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning',
      }
    )

    // 调用删除接口
    await delOpenDayCollege(currentOpenDay.value.id)
    
    // 更新前端显示
    if (currentOpenDay.value.colleges) {
      currentOpenDay.value.colleges = currentOpenDay.value.colleges.filter(
        college => college.id !== collegeId
      )
    }
    
    ElMessage.success('取消指派成功')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('取消指派失败:', error)
      ElMessage.error('取消指派失败，请稍后重试')
    }
  }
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

// 活动亮点相关方法
const addHighlight = () => {
  if (!highlightInput.value.trim()) {
    ElMessage.warning('请输入活动亮点内容')
    return
  }
  
  if (form.highlights.includes(highlightInput.value.trim())) {
    ElMessage.warning('该活动亮点已存在')
    return
  }
  
  form.highlights.push(highlightInput.value.trim())
  highlightInput.value = ''
}

const removeHighlight = (index) => {
  form.highlights.splice(index, 1)
}

const submitForm = async () => {
  if (!formRef.value) return

  try {
    await formRef.value.validate()
    submitting.value = true

    // 准备表单数据
    const openDayData = {
      title: form.title,
      description: form.description,
      startTime: form.startTime,
      endTime: form.endTime,
      registrationDeadline: form.registrationDeadline,
      status: form.status,
      universityId: userStore.deptId || userStore.universityId,
      universityName: userStore.name || userStore.username,
      leader: form.leader,
      description: form.description
    }

    if (editingOpenDay.value) {
      // 更新现有开放日
      openDayData.id = editingOpenDay.value.id
      await updateOpenDay(openDayData)
      ElMessage.success('开放日更新成功')
    } else {
      // 新增开放日
      await addOpenDay(openDayData)
      ElMessage.success('开放日创建成功')
    }

    showCreateDialog.value = false
    resetForm()
    // 重新加载列表
    loadOpenDays()
  } catch (error) {
    console.error('操作失败:', error)
    ElMessage.error(editingOpenDay.value ? '更新开放日失败' : '创建开放日失败')
  } finally {
    submitting.value = false
  }
}

const resetForm = () => {
  editingOpenDay.value = null
  Object.assign(form, {
    title: '',
    description: '',
    startTime: '',
    endTime: '',
    registrationDeadline: '',
    status: 'upcoming',
    leader: '',
    description: ''
  })
  highlightInput.value = ''
  if (formRef.value) {
    formRef.value.resetFields()
  }
}

// 消息管理相关计算属性和方法
const messageStats = computed(() => {
  const total = messages.value.length
  const unread = messages.value.filter(msg => !msg.read).length
  const important = messages.value.filter(msg => msg.important).length
  
  return {
    total,
    unread,
    important
  }
})

const toggleMessageSelection = (message) => {
  const index = selectedMessages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    selectedMessages.value.splice(index, 1)
  } else {
    selectedMessages.value.push(message)
  }
}

const toggleAllMessagesSelection = () => {
  if (selectedMessages.value.length === messages.value.length) {
    selectedMessages.value = []
  } else {
    selectedMessages.value = [...messages.value]
  }
}

const toggleMessageImportant = (message) => {
  const index = messages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    messages.value[index].important = !messages.value[index].important
  }
}

const markMessageAsRead = (message) => {
  const index = messages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    messages.value[index].read = true
  }
}

const deleteMessage = (message) => {
  const index = messages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    messages.value.splice(index, 1)
    ElMessage.success('消息删除成功')
  }
}

const deleteSelectedMessages = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请选择要删除的消息')
    return
  }
  
  const selectedIds = selectedMessages.value.map(msg => msg.id)
  messages.value = messages.value.filter(msg => !selectedIds.includes(msg.id))
  selectedMessages.value = []
  ElMessage.success(`成功删除 ${selectedIds.length} 条消息`)
}

const markSelectedAsRead = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请选择要标记为已读的消息')
    return
  }
  
  const selectedIds = selectedMessages.value.map(msg => msg.id)
  messages.value.forEach(msg => {
    if (selectedIds.includes(msg.id)) {
      msg.read = true
    }
  })
  ElMessage.success(`成功标记 ${selectedIds.length} 条消息为已读`)
}

const markSelectedAsImportant = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请选择要标记为重要的消息')
    return
  }
  
  const selectedIds = selectedMessages.value.map(msg => msg.id)
  messages.value.forEach(msg => {
    if (selectedIds.includes(msg.id)) {
      msg.important = true
    }
  })
  ElMessage.success(`成功标记 ${selectedIds.length} 条消息为重要`)
}

const toggleBatchMode = () => {
  isBatchMode.value = !isBatchMode.value
  if (!isBatchMode.value) {
    selectedMessages.value = []
  }
}
</script>

<style scoped>
.openday-manage {
  min-height: 600px;
  padding: 24px;
  background: #f5f7fa;
}

/* 操作工具栏样式 */
.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 24px 32px;
  background: linear-gradient(135deg, #fff8f5 0%, #ffffff 100%);
  border-radius: 16px;
  margin-bottom: 32px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  border: 1px solid #f0f0f0;
}

.toolbar-left {
  display: flex;
  align-items: center;
  gap: 16px;
}

.filter-hint {
  font-size: 13px;
  color: #888;
  font-weight: 400;
  padding: 6px 12px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  border-radius: 8px;
  border: 1px solid #e9ecef;
}

.toolbar-right {
  display: flex;
  align-items: center;
  gap: 16px;
}

.toolbar .el-button--primary {
  background: linear-gradient(135deg, #FF7800 0%, #FF9C33 100%);
  border: none;
  border-radius: 10px;
  padding: 12px 24px;
  font-weight: 500;
  font-size: 14px;
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.3);
  transition: all 0.3s ease;
}

.toolbar .el-button--primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(255, 120, 0, 0.4);
}

/* 列表容器样式 */
.list-container {
  border: none;
  border-radius: 16px;
  box-shadow: 0 6px 24px rgba(0, 0, 0, 0.1);
  transition: all 0.3s ease;
  overflow: hidden;
  margin-bottom: 32px;
}

.list-container:hover {
  box-shadow: 0 10px 36px rgba(0, 0, 0, 0.15);
}

/* 表格样式优化 */
.el-table {
  border-radius: 16px;
  overflow: hidden;
}

.el-table::before {
  display: none;
}

.el-table th {
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  color: #333;
  font-weight: 600;
  border-bottom: 2px solid #f0f0f0;
  padding: 20px 16px;
  font-size: 14px;
}

.el-table td {
  padding: 20px 16px;
  border-bottom: 1px solid #f8f8f8;
  transition: background-color 0.2s ease;
}

.el-table tr:hover td {
  background-color: #f8f9fa;
}



/* 开放日信息样式 */
.openday-info {
  padding: 12px 0;
}

.openday-title-row {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 12px;
}

.openday-title {
  margin: 0;
  font-size: 18px;
  font-weight: 600;
  color: #333;
  line-height: 1.4;
}

.status-tag {
  font-size: 13px;
  font-weight: 500;
  border-radius: 14px;
  padding: 4px 12px;
}

.openday-description {
  margin: 0 0 16px 0;
  font-size: 15px;
  color: #666;
  line-height: 1.6;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.openday-meta {
  display: flex;
  align-items: center;
  gap: 20px;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #888;
}

.meta-item .el-icon {
  font-size: 16px;
  color: #FF7800;
}

/* 状态指示器样式优化 */
.status-indicator {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  padding: 12px;
  border-radius: 10px;
  background: #f8f9fa;
  transition: all 0.3s ease;
}

.status-indicator:hover {
  background: #e9ecef;
  transform: translateY(-1px);
}

.status-dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  animation: pulse 2s infinite;
  box-shadow: 0 3px 6px rgba(0, 0, 0, 0.2);
}

.status-indicator.active .status-dot {
  background: linear-gradient(135deg, #f56c6c 0%, #ff7b7b 100%);
}

.status-indicator.upcoming .status-dot {
  background: linear-gradient(135deg, #e6a23c 0%, #ffb347 100%);
}

.status-indicator.ended .status-dot {
  background: linear-gradient(135deg, #909399 0%, #b8b8b8 100%);
}

.status-indicator span {
  font-size: 13px;
  font-weight: 500;
  color: #333;
}

@keyframes pulse {
  0% {
    transform: scale(1);
    opacity: 1;
  }
  50% {
    transform: scale(1.3);
    opacity: 0.7;
  }
  100% {
    transform: scale(1);
    opacity: 1;
  }
}

/* 开始时间样式 */
.time-cell {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  border-radius: 10px;
  transition: all 0.3s ease;
  justify-content: center;
}

.time-cell:hover {
  background: linear-gradient(135deg, #e9ecef 0%, #f8f9fa 100%);
  transform: translateY(-1px);
}

.time-cell .el-icon {
  color: #FF7800;
  font-size: 16px;
}

.time-cell span {
  font-size: 14px;
  color: #333;
  font-weight: 500;
}

/* 学院数量样式优化 */
.college-count {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  padding: 12px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  border-radius: 10px;
  transition: all 0.3s ease;
}

.college-count:hover {
  background: linear-gradient(135deg, #e9ecef 0%, #f8f9fa 100%);
  transform: translateY(-1px);
}

.count-number {
  font-size: 24px;
  font-weight: 700;
  background: linear-gradient(135deg, #333 0%, #666 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.count-label {
  font-size: 13px;
  color: #888;
  font-weight: 500;
}



/* 操作按钮样式优化 */
.openday-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  justify-content: center;
  align-items: center;
}

.button-wrapper {
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.openday-actions .el-button {
  width: 100px;
  min-width: 100px;
  border-radius: 8px;
  font-weight: 500;
  transition: all 0.3s ease;
  border: none;
  font-size: 13px;
  padding: 10px 16px;
  white-space: nowrap;
  align-self: center;
}

.openday-actions .el-button--primary {
  background: linear-gradient(135deg, #FF7800 0%, #FF9C33 100%);
  box-shadow: 0 3px 8px rgba(255, 120, 0, 0.3);
}

.openday-actions .el-button--primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(255, 120, 0, 0.4);
}

.openday-actions .el-button--success {
  background: linear-gradient(135deg, #67C23A 0%, #85ce61 100%);
  box-shadow: 0 3px 8px rgba(103, 194, 58, 0.3);
}

.openday-actions .el-button--success:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(103, 194, 58, 0.4);
}

.openday-actions .el-button--danger {
  background: linear-gradient(135deg, #F56C6C 0%, #f78989 100%);
  box-shadow: 0 3px 8px rgba(245, 108, 108, 0.3);
  align-self: center;
}

.openday-actions .el-button--danger:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(245, 108, 108, 0.4);
}

.colleges-section {
  padding: 16px 20px;
  border-bottom: 1px solid #f0f0f0;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin-bottom: 16px;
}

.colleges-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 16px;
  margin-bottom: 16px;
}

.college-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px;
  background: #fafafa;
  border-radius: 8px;
  border: 1px solid #e8e8e8;
  transition: all 0.3s ease;
}

.college-item:hover {
  background: #f5f5f5;
  border-color: #d9d9d9;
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

/* 分页样式 */
.pagination-container {
  display: flex;
  justify-content: center;
  margin-top: 20px;
  padding: 20px 0;
}

/* 状态标签样式 */
.status-tag {
  display: inline-block;
  padding: 6px 12px;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.3px;
  white-space: nowrap;
}

.status-active {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: #FFFFFF;
  border: none;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
}

.status-upcoming {
  background: linear-gradient(135deg, #4CAF50, #81C784);
  color: #FFFFFF;
  border: none;
  box-shadow: 0 2px 8px rgba(76, 175, 80, 0.3);
}

.status-ended {
  background-color: #F5F5F5;
  color: #999999;
  border: 1px solid #D9D9D9;
}

.status-default {
  background-color: #FFF1F0;
  color: #FF4D4F;
  border: 1px solid #FFCCC7;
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

/* 活动亮点样式 */
.highlights-preview {
  min-height: 60px;
  padding: 12px;
  border: 1px solid #e4e7ed;
  border-radius: 6px;
  background-color: #fafafa;
  display: flex;
  flex-wrap: wrap;
  align-items: flex-start;
  gap: 8px;
}

.highlight-placeholder {
  font-size: 14px;
  color: #c0c4cc;
  font-style: italic;
}

.highlights-preview .el-tag {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: #FFFFFF;
  border: none;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 500;
  padding: 4px 12px;
  box-shadow: 0 2px 4px rgba(255, 120, 0, 0.2);
  transition: all 0.3s ease;
}

.highlights-preview .el-tag:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(255, 120, 0, 0.3);
}

.highlights-preview .el-tag .el-icon-close {
  color: #FFFFFF;
  font-size: 12px;
  margin-left: 4px;
}

.highlights-preview .el-tag .el-icon-close:hover {
  color: #FFE0B2;
}

.openday-highlights {
  margin: 12px 0;
  padding: 16px;
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  border-radius: 8px;
  border: 1px solid #e9ecef;
}

.highlights-title {
  font-size: 14px;
  font-weight: 600;
  color: #495057;
  margin-bottom: 8px;
}

.highlights-list {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.highlight-tag {
  display: inline-block;
  padding: 4px 12px;
  background: linear-gradient(135deg, #ff7e5f 0%, #feb47b 100%);
  color: white;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 500;
  line-height: 1.4;
  box-shadow: 0 2px 4px rgba(255, 126, 95, 0.3);
  transition: all 0.3s ease;
}

.highlight-tag:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(255, 126, 95, 0.4);
}

/* 报名信息样式 */
.registration-info {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 20px;
  background: linear-gradient(135deg, #f8f9fa, #e9ecef);
  border-bottom: 1px solid #f0f0f0;
}

.registration-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
}

.registration-item .label {
  font-size: 12px;
  color: #666;
  margin-bottom: 4px;
}

.registration-item .value {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.registration-item:nth-child(1) .value {
  color: #409eff;
}

.registration-item:nth-child(2) .value {
  color: #67c23a;
}

.registration-item:nth-child(3) .value {
  color: #e6a23c;
}

/* 已指派学院样式 */
.assigned-college {
  color: #67c23a;
  font-weight: 500;
}

.el-select .el-select-dropdown__item.is-disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.el-select .el-select-dropdown__item.is-disabled .assigned-college {
  color: #67c23a;
}

/* 取消指派按钮样式 */
.unassign-btn {
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  transition: all 0.3s ease;
  background: linear-gradient(135deg, #ff4d4f, #ff7875);
  color: white !important;
  border: none;
  box-shadow: 0 2px 4px rgba(255, 77, 79, 0.3);
}

.unassign-btn:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(255, 77, 79, 0.4);
  background: linear-gradient(135deg, #ff7875, #ff4d4f);
}

.unassign-btn:active {
  transform: translateY(0);
  box-shadow: 0 1px 2px rgba(255, 77, 79, 0.3);
}

.el-select .el-select-dropdown__item.is-disabled .unassign-btn {
  opacity: 1;
  cursor: pointer;
}

</style>


