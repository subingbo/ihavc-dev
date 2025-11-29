<template>
  <div class="lecture-manage">
    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
        <el-button type="primary" :icon="Promotion" @click="createConsultation">
          创建咨询会
        </el-button>
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索高校咨询活动"
          style="width: 250px"
          clearable
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
        </el-input>
        
        <!-- 地区筛选 -->
        <el-select
          v-model="selectedCity"
          placeholder="地区筛选"
          style="width: 150px; margin-left: 10px"
          clearable
        >
          <el-option label="全部" value="" />
          <el-option v-for="city in guangdongCities" :key="city" :label="city" :value="city" />
        </el-select>
        
        <!-- 高校类型筛选 -->
        <el-select
          v-model="selectedType"
          placeholder="高校类型"
          style="width: 150px; margin-left: 10px"
          clearable
        >
          <el-option label="全部" value="" />
          <el-option v-for="type in universityTypes" :key="type" :label="type" :value="type" />
        </el-select>
        
        <!-- 状态筛选 -->
        <el-select
          v-model="statusFilter"
          placeholder="状态筛选"
          style="width: 150px; margin-left: 10px"
          clearable
        >
          <el-option label="全部" value="" />
          <el-option label="待处理" value="pending" />
          <el-option label="已接受" value="accepted" />
          <el-option label="已拒绝" value="rejected" />
          <el-option label="已完成" value="completed" />
          <el-option label="报名中" value="signing" />
          <el-option label="进行中" value="ongoing" />
          <el-option label="已结束" value="ended" />
        </el-select>
      </div>
    </div>

    <!-- 我的消息 -->
    <div class="messages-section">
      <div class="messages-header">
        <h2 class="section-title">我的消息</h2>
        <div class="messages-actions">
          <!-- 批量操作按钮 -->
          <div class="batch-actions" v-if="selectedMessages.length > 0">
            <el-button type="primary" @click="markSelectedAsRead">
              标记已读
            </el-button>
            <el-button type="warning" @click="markSelectedAsImportant">
              标记重要
            </el-button>
            <el-button type="danger" @click="deleteSelectedMessages">
              批量删除
            </el-button>
            <span class="selected-count">已选择 {{ selectedMessages.length }} 条消息</span>
            <el-button text @click="selectedMessages = []">取消选择</el-button>
          </div>

          <!-- 单个操作按钮 -->
          <div v-else class="single-actions">
            <el-button
                :type="isBatchMode ? 'primary' : 'default'"
                @click="toggleBatchMode"
            >
              {{ isBatchMode ? '退出批量模式' : '批量操作' }}
            </el-button>
          </div>
        </div>
      </div>

      <div class="messages-stats">
        <div class="stat-item">
          <span class="stat-label">未读消息</span>
          <span class="stat-count">{{ messageStats.unread }}</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">重要消息</span>
          <span class="stat-count">{{ messageStats.important }}</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">总消息数</span>
          <span class="stat-count">{{ messageStats.total }}</span>
        </div>
      </div>

      <div class="messages-list">
        <div v-if="messages.length === 0" class="empty-state">
          <el-icon><ChatDotRound /></el-icon>
          <p>暂无消息通知</p>
        </div>

        <div
            v-else
            v-for="message in messages"
            :key="message.id"
            class="message-item"
            :class="{
            read: message.read,
            unread: !message.read,
            [message.type]: true,
            important: message.important,
            selected: selectedMessages.includes(message.id)
          }"
        >
          <!-- 选择框 -->
          <div class="message-checkbox">
            <el-checkbox
                v-model="selectedMessages"
                :label="message.id"
                @click.stop
            />
          </div>

          <div class="message-content" @click="toggleMessageSelection(message.id)">
            <div class="message-header">
              <div class="message-title-wrapper">
                <!-- 重要标记 -->
                <el-icon
                    v-if="message.important"
                    class="important-icon"
                    @click.stop="toggleMessageImportant(message.id)"
                >
                  <Star />
                </el-icon>
                <el-icon
                    v-else
                    class="not-important-icon"
                    @click.stop="toggleMessageImportant(message.id)"
                >
                  <Star />
                </el-icon>
                <span class="message-title">{{ message.title }}</span>
              </div>
              <span class="message-time">{{ message.time }}</span>
            </div>
            <div class="message-body">
              {{ message.content }}
            </div>
          </div>

          <!-- 操作按钮区域 - 悬停时显示 -->
          <div class="message-actions">
            <!-- 单个消息操作按钮 -->
            <div class="action-buttons">
              <el-button
                  v-if="!message.read"
                  type="success"
                  size="small"
                  @click="markMessageAsRead(message.id)"
                  class="read-btn"
              >
                标记已读
              </el-button>
              <el-button
                  v-else
                  type="info"
                  size="small"
                  @click="markMessageAsRead(message.id)"
                  class="unread-btn"
              >
                标记未读
              </el-button>

              <!-- 删除按钮 - 悬停显示 -->
              <div class="delete-action">
                <el-tooltip content="删除消息" placement="top">
                  <el-button
                      type="danger"
                      text
                      size="small"
                      @click="deleteMessage(message.id)"
                      class="delete-btn"
                      :icon="Delete"
                  />
                </el-tooltip>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 我的高校咨询活动 -->
    <div class="section" v-if="filteredLectures.length > 0">
      <h3 class="section-title">
        <el-icon><Promotion /></el-icon>
        受邀参加咨询会的高校 ({{ filteredLectures.length }})
      </h3>

      <div class="lecture-list">
        <el-card
          v-for="lecture in filteredLectures"
          :key="lecture.id"
          class="lecture-card"
          shadow="hover"
        >
          <div class="lecture-header">
            <div class="lecture-info">
              <div class="school-info">
                <el-avatar :size="40" :src="lecture.universityLogo">
                  {{ lecture.universityName.charAt(0) }}
                </el-avatar>
                <div class="school-details">
                  <h4 class="school-name">{{ lecture.universityName }}</h4>
                  <p class="lecture-title">{{ lecture.title }}</p>
                </div>
              </div>
              <div class="lecture-meta">
                <el-tag :type="getStatusType(lecture.status)">{{ getStatusText(lecture.status) }}</el-tag>
                <span class="lecture-date">
                  <el-icon><Calendar /></el-icon>
                  {{ formatDateTime(lecture.lectureTime) }}
                </span>
                <span class="lecture-deadline" v-if="lecture.deadline">
                  <el-icon><Clock /></el-icon>
                  截止: {{ formatDateTime(lecture.deadline) }}
                </span>
              </div>
            </div>
            <div class="lecture-actions">
              
              <el-dropdown @command="(command) => handleLectureCommand(command, lecture)">
                <el-button type="primary" :icon="More">
                  操作 <el-icon class="el-icon--right"><arrow-down /></el-icon>
                </el-button>
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item command="view">
                      <el-icon><View /></el-icon>查看详情
                    </el-dropdown-item>
                    <el-dropdown-item command="person">
                      <el-icon><User /></el-icon>咨询负责人
                    </el-dropdown-item>
                    <el-dropdown-item command="edit" divided>
                      <el-icon><Edit /></el-icon>编辑活动
                    </el-dropdown-item>
                    <el-dropdown-item command="complete">
                      <el-icon><Check /></el-icon>完成咨询
                    </el-dropdown-item>
                    <el-dropdown-item command="delete" divided>
                      <el-icon><Delete /></el-icon>删除活动
                    </el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>
          </div>



          <!-- 负责人信息 -->
      <div class="person-section" v-if="lecture.lecturers && lecture.lecturers.length > 0">
        <div class="section-subtitle">咨询负责人</div>
            <div class="person-info" v-for="lecturer in lecture.lecturers" :key="lecturer.id">
              <el-avatar :size="32">{{ lecturer.name.charAt(0) }}</el-avatar>
              <div class="person-details">
                <div class="person-name">{{ lecturer.name }}</div>
                <div class="person-contact">{{ lecturer.phone }}</div>
              </div>
              <el-button
                size="small"
                type="text"
                @click="removeLecturer(lecture, lecturer)"
                :icon="Delete"
              >
                移除
              </el-button>
            </div>
            <el-button
              size="small"
              type="text"
              @click="addLecturer(lecture)"
              :icon="Plus"
            >
              添加负责人
            </el-button>
          </div>
          <div class="person-section" v-else>
            <div class="section-subtitle">咨询负责人</div>
            <el-button
              size="small"
              type="text"
              @click="addLecturer(lecture)"
              :icon="Plus"
            >
              添加负责人
            </el-button>
          </div>
        </el-card>
      </div>
    </div>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredInvitations.length === 0 && acceptedLectures.length === 0"
      description="暂无高校咨询活动"
      :image-size="200"
    />



    <!-- 指派咨询负责人对话框 -->
    <el-dialog
      v-model="showLecturerDialog"
      title="指派咨询负责人"
      width="600px"
    >
      <div class="lecturer-selector">
        <!-- 搜索框 -->
        <div class="search-section">
          <el-input
            v-model="lecturerSearchKeyword"
            placeholder="搜索咨询负责人姓名"
            clearable
            @input="handleLecturerSearch"
          >
            <template #prefix>
              <el-icon><Search /></el-icon>
            </template>
          </el-input>
        </div>

        <!-- 负责人列表 -->
        <div class="lecturer-list" v-loading="loadingLecturers">
          <div
            v-for="lecturer in filteredLecturers"
            :key="lecturer.id"
            class="lecturer-item"
            :class="{ 'selected': selectedLecturer?.id === lecturer.id }"
            @click="selectLecturer(lecturer)"
          >
            <div class="lecturer-avatar">
              <el-avatar :size="40">{{ lecturer.name.charAt(0) }}</el-avatar>
            </div>
            <div class="lecturer-info">
              <div class="lecturer-name">{{ lecturer.name }}</div>
              <div class="lecturer-details">
                <span class="lecturer-position">{{ lecturer.position }}</span>
                <span class="lecturer-college">{{ lecturer.college }}</span>
                <span class="lecturer-phone">{{ lecturer.phone }}</span>
              </div>
            </div>
            <div class="lecturer-select">
              <el-icon v-if="selectedLecturer?.id === lecturer.id" color="#409eff">
                <Check />
              </el-icon>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <el-empty
          v-if="filteredLecturers.length === 0 && !loadingLecturers"
          description="未找到匹配的负责人"
          :image-size="120"
        />

        <!-- 选中信息显示 -->
        <div class="selected-info" v-if="selectedLecturer">
          <el-divider content-position="left">已选负责人信息</el-divider>
          <div class="selected-details">
            <el-descriptions :column="2" border>
              <el-descriptions-item label="姓名">{{ selectedLecturer.name }}</el-descriptions-item>
              <el-descriptions-item label="工号">{{ selectedLecturer.employeeId }}</el-descriptions-item>
              <el-descriptions-item label="职位">{{ selectedLecturer.position }}</el-descriptions-item>
              <el-descriptions-item label="所属部门">{{ selectedLecturer.college }}</el-descriptions-item>
              <el-descriptions-item label="联系电话">{{ selectedLecturer.phone }}</el-descriptions-item>
              <el-descriptions-item label="邮箱">{{ selectedLecturer.email }}</el-descriptions-item>
            </el-descriptions>
          </div>
        </div>
      </div>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showLecturerDialog = false">取消</el-button>
          <el-button
            type="primary"
            @click="assignLecturer"
            :loading="assigningLecturer"
            :disabled="!selectedLecturer"
          >
            确定指派
          </el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 添加咨询负责人对话框 -->
    <el-dialog
      v-model="showAddLecturerDialog"
      title="添加咨询负责人"
      width="500px"
    >
      <div class="lecturer-form">
        <el-form :model="lecturerForm" label-width="80px">
          <el-form-item label="负责人姓名" required>
            <el-input
              v-model="lecturerForm.name"
              placeholder="请输入负责人姓名"
              clearable
            />
          </el-form-item>
          
          <el-form-item label="联系电话" required>
            <el-input
              v-model="lecturerForm.phone"
              placeholder="请输入联系电话"
              clearable
            />
          </el-form-item>
          
          <el-form-item label="职位">
            <el-input
              v-model="lecturerForm.position"
              placeholder="请输入职位（可选）"
              clearable
            />
          </el-form-item>
        </el-form>
      </div>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showAddLecturerDialog = false">取消</el-button>
          <el-button type="primary" @click="saveLecturer">
            添加负责人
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
  Promotion,
  Search,
  More,
  User,
  Check,
  Calendar,
  Plus,
  ArrowDown,
  View,
  Edit,
  Delete,
  Clock,
  Close,
  Bell,
  Star,
  ChatDotRound
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 组件名称
defineOptions({
  name: 'SchoolStreamManage'
})

// 定义props
const props = defineProps({
  // 从消息系统获取的高校咨询邀请数据
  lectureMessages: {
    type: Array,
    default: () => []
  },
  // 从咨询数据文件获取的高校咨询活动数据
  lectureActivities: {
    type: Array,
    default: () => []
  }
})

// 定义emit事件
const emit = defineEmits(['accept-lecture', 'reject-lecture'])

// 状态管理
const mockUserStore = useMockUserStore()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('')
const selectedCity = ref('')
const selectedType = ref('')
const showLecturerDialog = ref(false)
const showAddLecturerDialog = ref(false)
const currentLecture = ref(null)
const assigningLecturer = ref(false)
const loadingLecturers = ref(false)
const lecturerSearchKeyword = ref('')
const selectedLecturer = ref(null)

// 消息管理相关数据
const selectedMessages = ref([])
const isBatchMode = ref(false)
const messages = ref([
  {
    id: 1,
    title: '高校咨询邀请通知',
    content: '您收到来自北京大学的在线咨询邀请，请及时处理。',
    time: '2025-06-20 14:30',
    read: false,
    important: false,
    type: 'consultation'
  },
  {
    id: 2,
    title: '系统维护通知',
    content: '系统将于2025年6月25日 02:00-04:00进行维护，期间可能影响部分功能使用。',
    time: '2025-06-19 09:15',
    read: true,
    important: true,
    type: 'system'
  },
  {
    id: 3,
    title: '新高校咨询通知',
    content: '有3所高校向您发起了在线咨询，请及时查看并回复。',
    time: '2025-06-18 16:45',
    read: true,
    important: false,
    type: 'consultation'
  },
  {
    id: 4,
    title: '咨询数据统计报告',
    content: '您上个月的高校咨询数据统计报告已生成，请及时查看。',
    time: '2025-06-17 10:20',
    read: false,
    important: false,
    type: 'report'
  }
])

// 筛选选项数据
const guangdongCities = ref([
  '广州', '深圳', '珠海', '汕头', '佛山', '韶关', '湛江', '肇庆',
  '江门', '茂名', '惠州', '梅州', '汕尾', '河源', '阳江', '清远',
  '东莞', '中山', '潮州', '揭阳', '云浮'
])

const universityTypes = ref([
  '985高校', '211高校', '双一流', '普通本科', '高职高专', '民办高校'
])

// 高校咨询活动数据 - 从本地数据文件导入
const consultationActivities = ref([])

// 加载咨询活动数据
const loadConsultationActivities = async () => {
  try {
    // 模拟异步加载数据
    const response = await fetch('/src/data/middleschool-data/consultationActivities.json')
    const data = await response.json()
    consultationActivities.value = data.activities
  } catch (error) {
    console.error('加载咨询活动数据失败:', error)
    // 使用默认数据作为后备
    consultationActivities.value = [
      {
        id: 1,
        title: '清华大学2024年招生政策解读',
        universityName: '清华大学',
        universityLogo: 'https://static-data.gaokao.cn/upload/logo/132.jpg',
        type: 'admission_policy',
        description: '清华大学招生办公室负责人将详细解读2024年招生政策、录取分数线、专业设置等关键信息。',
        date: '2024-01-20 14:00',
        duration: '2小时',
        platform: '腾讯会议',
        status: 'approved',
        viewCount: 1250,
        lecturer: '张教授',
        lecturerTitle: '招生办公室主任',
        materials: [
          { name: '招生简章.pdf', size: '2.5MB', uploadTime: '2024-01-18 10:30' }
        ],
        contactPerson: '李老师',
        contactPhone: '13800138000',
        important: true,
        createTime: '2024-01-15 09:00'
      }
    ]
  }
}

// 高校咨询邀请数据 - 从消息系统获取
const lectureInvitations = computed(() => {
  // 从消息系统中筛选出高校咨询类型的消息
  const lectureMessages = props.lectureMessages.filter(msg => msg.type === 'consultation')
  
  // 将消息数据转换为高校咨询邀请格式
  return lectureMessages.map(msg => ({
    id: msg.id,
    universityName: msg.lectureData?.universityName || '未知高校',
    universityLogo: '',
    title: msg.lectureData?.title || msg.title,
    description: msg.lectureData?.description || msg.content,
    lectureTime: msg.lectureData?.lectureTime || msg.time,
    contactPerson: msg.lectureData?.contactPerson || '未知联系人',
    contactPhone: msg.lectureData?.contactPhone || '未知电话',
    status: msg.lectureData?.status || 'pending',
    materials: msg.lectureData?.materials || null,
    lecturer: msg.lectureData?.lecturer || null
  }))
})

// 咨询负责人列表（模拟数据）
const allLecturers = ref([
  { id: 1, name: '张老师', employeeId: 'T001', position: '招生办主任', college: '招生办公室', phone: '010-82529666', email: 'zhang@middle.edu.cn' },
  { id: 2, name: '李老师', employeeId: 'T002', position: '教务处主任', college: '教务处', phone: '010-82753266', email: 'li@middle.edu.cn' },
  { id: 3, name: '王主任', employeeId: 'T003', position: '学生处主任', college: '学生工作处', phone: '010-62751201', email: 'wang@middle.edu.cn' },
  { id: 4, name: '陈老师', employeeId: 'T004', position: '年级组长', college: '高三年级', phone: '010-82529888', email: 'chen@middle.edu.cn' },
  { id: 5, name: '刘老师', employeeId: 'T005', position: '班主任', college: '高三(1)班', phone: '010-62754401', email: 'liu@middle.edu.cn' },
  { id: 6, name: '赵老师', employeeId: 'T006', position: '心理咨询师', college: '心理咨询室', phone: '010-82753122', email: 'zhao@middle.edu.cn' },
  { id: 7, name: '孙老师', employeeId: 'T007', position: '升学指导', college: '升学指导中心', phone: '010-62753000', email: 'sun@middle.edu.cn' },
  { id: 8, name: '周老师', employeeId: 'T008', position: '学科组长', college: '语文组', phone: '010-62753276', email: 'zhou@middle.edu.cn' }
])

// 表单数据
const lecturerForm = reactive({
  name: '',
  phone: '',
  position: ''
})

// 计算属性
const pendingLectures = computed(() => {
  return lectureInvitations.value.filter(lecture => lecture.status === 'pending')
})

const acceptedLectures = computed(() => {
  // 优先使用从本地数据文件加载的咨询活动数据
  if (consultationActivities.value && consultationActivities.value.length > 0) {
    return consultationActivities.value
  }
  
  // 其次使用从props传入的高校咨询活动数据
  if (props.lectureActivities && props.lectureActivities.length > 0) {
    return props.lectureActivities
  }
  
  // 如果没有数据，则从邀请数据中筛选已接受的高校咨询
  return lectureInvitations.value.filter(lecture => lecture.status === 'accepted')
})

const filteredInvitations = computed(() => {
  let filtered = lectureInvitations.value.filter(lecture => lecture.status === 'pending')

  // 关键词搜索
  if (searchKeyword.value) {
    filtered = filtered.filter(lecture =>
      lecture.universityName.includes(searchKeyword.value) ||
      lecture.title.includes(searchKeyword.value) ||
      lecture.description.includes(searchKeyword.value)
    )
  }

  // 地区筛选
  if (selectedCity.value) {
    filtered = filtered.filter(lecture => lecture.city === selectedCity.value)
  }

  // 高校类型筛选
  if (selectedType.value) {
    filtered = filtered.filter(lecture => lecture.universityType === selectedType.value)
  }

  return filtered
})

// 筛选后的高校咨询活动列表（包含所有状态）
const filteredLectures = computed(() => {
  let filtered = acceptedLectures.value

  // 关键词搜索
  if (searchKeyword.value) {
    filtered = filtered.filter(lecture =>
      lecture.universityName.includes(searchKeyword.value) ||
      lecture.title.includes(searchKeyword.value) ||
      lecture.description.includes(searchKeyword.value)
    )
  }

  // 状态筛选
  if (statusFilter.value) {
    filtered = filtered.filter(lecture => lecture.status === statusFilter.value)
  }

  // 地区筛选
  if (selectedCity.value) {
    filtered = filtered.filter(lecture => lecture.city === selectedCity.value)
  }

  // 高校类型筛选
  if (selectedType.value) {
    filtered = filtered.filter(lecture => lecture.universityType === selectedType.value)
  }

  return filtered
})

// 过滤后的咨询负责人列表
const filteredLecturers = computed(() => {
  if (!lecturerSearchKeyword.value) {
    return allLecturers.value
  }

  return allLecturers.value.filter(lecturer =>
    lecturer.name.includes(lecturerSearchKeyword.value) ||
    lecturer.position.includes(lecturerSearchKeyword.value) ||
    lecturer.college.includes(lecturerSearchKeyword.value) ||
    lecturer.phone.includes(lecturerSearchKeyword.value)
  )
})

// 消息统计
const messageStats = computed(() => {
  const unread = messages.value.filter(msg => !msg.read).length
  const important = messages.value.filter(msg => msg.important).length
  const total = messages.value.length

  return { unread, important, total }
})

// 方法
const getStatusType = (status) => {
  const typeMap = {
    'pending': 'warning',
    'accepted': 'success',
    'rejected': 'danger',
    'completed': 'info',
    'in-progress': 'primary',
    'cancelled': 'danger'
  }
  return typeMap[status] || 'info'
}

const getStatusText = (status) => {
  const statusMap = {
    'pending': '待处理',
    'accepted': '已接受',
    'rejected': '已拒绝',
    'completed': '已完成',
    'in-progress': '进行中',
    'cancelled': '已取消'
  }
  return statusMap[status] || '未知'
}

const formatDateTime = (dateTime) => {
  if (!dateTime) return ''
  return new Date(dateTime).toLocaleString('zh-CN')
}

const acceptInvitation = (lecture) => {
  ElMessageBox.confirm(
    `确定接受来自"${lecture.universityName}"的高校咨询邀请吗？`,
    '确认接受',
    {
      confirmButtonText: '确定接受',
      cancelButtonText: '取消',
      type: 'success',
    }
  ).then(() => {
    // 通过emit事件通知父组件处理高校咨询接受
    emit('accept-lecture', lecture.id)
    ElMessage.success('高校咨询邀请已接受，请准备相关材料和安排咨询负责人')
  }).catch(() => {
    // 用户取消
  })
}

const rejectInvitation = (lecture) => {
  ElMessageBox.prompt('请输入拒绝理由（可选）', '确认拒绝', {
    confirmButtonText: '确定拒绝',
    cancelButtonText: '取消',
    type: 'warning',
    inputPlaceholder: '请输入拒绝理由'
  }).then(({ value }) => {
    // 通过emit事件通知父组件处理高校咨询拒绝
    emit('reject-lecture', lecture.id, value || '')
    ElMessage.success('高校咨询邀请已拒绝')
  }).catch(() => {
    // 用户取消
  })
}

const manageLecture = (lecture) => {
  currentLecture.value = lecture
  ElMessage.info('请选择具体操作：上传材料或指派负责人')
}

const viewDetails = (lecture) => {
  ElMessage.info(`查看高校咨询详情：${lecture.title}`)
}

const handleLectureCommand = (command, lecture) => {
  currentLecture.value = lecture

  switch (command) {
    case 'view':
      viewLectureDetails(lecture)
      break
    case 'person':
      // 修改为打开添加负责人弹窗
      addLecturer(lecture)
      break
    case 'edit':
      editLecture(lecture)
      break
    case 'complete':
      completeLecture(lecture)
      break
    case 'delete':
      deleteLecture(lecture)
      break
  }
}



const changeLecturer = (lecture) => {
  currentLecture.value = lecture
  
  // 如果已有负责人，预选中
  if (lecture.lecturer) {
    selectedLecturer.value = allLecturers.value.find(l => l.id === lecture.lecturer.id)
  } else {
    selectedLecturer.value = null
  }
  
  lecturerSearchKeyword.value = ''
  showLecturerDialog.value = true
}

const handleLecturerSearch = () => {
  loadingLecturers.value = true
  
  // 模拟搜索延迟
  setTimeout(() => {
    loadingLecturers.value = false
  }, 500)
}

const selectLecturer = (lecturer) => {
  selectedLecturer.value = lecturer
}

const assignLecturer = () => {
  if (!selectedLecturer.value) {
    ElMessage.warning('请选择咨询负责人')
    return
  }

  assigningLecturer.value = true

  // 模拟指派过程
  setTimeout(() => {
    assigningLecturer.value = false
    showLecturerDialog.value = false
    
    // 更新当前高校咨询的负责人信息
    if (currentLecture.value) {
      currentLecture.value.lecturer = selectedLecturer.value
    }
    
    ElMessage.success('咨询负责人指派成功')
    selectedLecturer.value = null
  }, 1500)
}

const addLecturer = (lecture) => {
  currentLecture.value = lecture
  lecturerForm.name = ''
  lecturerForm.phone = ''
  lecturerForm.position = ''
  showAddLecturerDialog.value = true
}

const saveLecturer = () => {
  if (!lecturerForm.name.trim()) {
    ElMessage.warning('请输入负责人姓名')
    return
  }

  if (!lecturerForm.phone.trim()) {
    ElMessage.warning('请输入联系电话')
    return
  }

  // 检查是否已存在相同姓名的负责人
  const existingLecturer = allLecturers.value.find(l => 
    l.name === lecturerForm.name.trim()
  )

  if (existingLecturer) {
    ElMessage.warning('该负责人已存在')
    return
  }

  // 创建新的负责人
  const newLecturer = {
    id: Date.now(),
    name: lecturerForm.name.trim(),
    phone: lecturerForm.phone.trim(),
    position: lecturerForm.position.trim() || '咨询负责人',
    employeeId: `T${Date.now().toString().slice(-4)}`,
    college: '中学咨询团队',
    email: `${lecturerForm.name.trim()}@middle.edu.cn`
  }

  // 添加到负责人列表
  allLecturers.value.push(newLecturer)

  // 如果当前有选中的高校咨询，直接指派
  if (currentLecture.value) {
    currentLecture.value.lecturer = newLecturer
  }

  showAddLecturerDialog.value = false
  ElMessage.success('负责人添加成功')
}

const removeLecturer = (lecture, lecturer) => {
  ElMessageBox.confirm(
    `确定要移除负责人"${lecturer.name}"吗？`,
    '确认移除',
    {
      confirmButtonText: '确定移除',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    // 从当前高校咨询中移除负责人
    if (lecture.lecturer && lecture.lecturer.id === lecturer.id) {
      lecture.lecturer = null
    }
    
    // 如果当前高校咨询有lecturers数组，从中移除
    if (lecture.lecturers) {
      const index = lecture.lecturers.findIndex(l => l.id === lecturer.id)
      if (index > -1) {
        lecture.lecturers.splice(index, 1)
      }
    }
    
    ElMessage.success('负责人已移除')
  }).catch(() => {
    // 用户取消
  })
}

const downloadMaterial = (material) => {
  ElMessage.info(`开始下载材料：${material.name}`)
  
  // 模拟下载过程
  setTimeout(() => {
    ElMessage.success(`材料"${material.name}"下载完成`)
  }, 1000)
}

const viewLectureDetails = (lecture) => {
  const detailsHtml = `
    <div style="max-width: 500px;">
      <h3 style="margin-bottom: 16px; color: #409eff;">${lecture.title}</h3>
      <p><strong>高校名称：</strong>${lecture.universityName}</p>
      <p><strong>咨询时间：</strong>${formatDateTime(lecture.lectureTime)}</p>
      <p><strong>咨询状态：</strong>${getStatusText(lecture.status)}</p>
      ${lecture.description ? `<p><strong>咨询描述：</strong>${lecture.description}</p>` : ''}
      ${lecture.contactPerson ? `<p><strong>联系人：</strong>${lecture.contactPerson}</p>` : ''}
      ${lecture.contactPhone ? `<p><strong>联系电话：</strong>${lecture.contactPhone}</p>` : ''}
    </div>
  `

  ElMessageBox.alert(detailsHtml, '高校咨询详情', {
    dangerouslyUseHTMLString: true,
    confirmButtonText: '关闭',
    customClass: 'lecture-details-dialog'
  })
}

const editLecture = (lecture) => {
  ElMessage.info('编辑高校咨询功能开发中...')
}

const completeLecture = (lecture) => {
  ElMessageBox.confirm(
    '确定要标记该高校咨询为已完成吗？',
    '确认完成',
    {
      confirmButtonText: '确定完成',
      cancelButtonText: '取消',
      type: 'success',
    }
  ).then(() => {
    lecture.status = 'completed'
    ElMessage.success('高校咨询已标记为完成')
  }).catch(() => {
    // 用户取消
  })
}

const deleteLecture = (lecture) => {
  ElMessageBox.confirm(
    '确定要删除该高校咨询吗？此操作不可撤销。',
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'error',
    }
  ).then(() => {
    // 从列表中删除
    const index = acceptedLectures.value.findIndex(l => l.id === lecture.id)
    if (index > -1) {
      acceptedLectures.value.splice(index, 1)
    }
    ElMessage.success('高校咨询已删除')
  }).catch(() => {
    // 用户取消
  })
}



// 消息管理相关方法
const toggleBatchMode = () => {
  isBatchMode.value = !isBatchMode.value
  selectedMessages.value = []
}

const toggleMessageSelection = (messageId) => {
  if (!isBatchMode.value) return
  
  const index = selectedMessages.value.indexOf(messageId)
  if (index > -1) {
    selectedMessages.value.splice(index, 1)
  } else {
    selectedMessages.value.push(messageId)
  }
}

const markMessageAsRead = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.read = !message.read
    ElMessage.success(message.read ? '消息已标记为已读' : '消息已标记为未读')
  }
}

const toggleMessageImportant = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.important = !message.important
    ElMessage.success(message.important ? '消息已标记为重要' : '消息已取消重要标记')
  }
}

const deleteMessage = (messageId) => {
  ElMessageBox.confirm(
    '确定要删除这条消息吗？',
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'error',
    }
  ).then(() => {
    const index = messages.value.findIndex(msg => msg.id === messageId)
    if (index > -1) {
      messages.value.splice(index, 1)
      // 从选中列表中移除
      const selectedIndex = selectedMessages.value.indexOf(messageId)
      if (selectedIndex > -1) {
        selectedMessages.value.splice(selectedIndex, 1)
      }
      ElMessage.success('消息删除成功')
    }
  }).catch(() => {
    // 用户取消
  })
}

const markSelectedAsRead = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请选择要操作的消息')
    return
  }

  messages.value.forEach(msg => {
    if (selectedMessages.value.includes(msg.id)) {
      msg.read = true
    }
  })

  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为已读`)
  selectedMessages.value = []
}

const markSelectedAsImportant = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请选择要操作的消息')
    return
  }

  messages.value.forEach(msg => {
    if (selectedMessages.value.includes(msg.id)) {
      msg.important = true
    }
  })

  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为重要`)
  selectedMessages.value = []
}

const deleteSelectedMessages = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请选择要删除的消息')
    return
  }

  ElMessageBox.confirm(
    `确定要删除选中的 ${selectedMessages.value.length} 条消息吗？`,
    '批量删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'error',
    }
  ).then(() => {
    messages.value = messages.value.filter(msg => !selectedMessages.value.includes(msg.id))
    ElMessage.success(`已删除 ${selectedMessages.value.length} 条消息`)
    selectedMessages.value = []
  }).catch(() => {
    // 用户取消
  })
}

// 创建咨询会
const createConsultation = () => {
  ElMessageBox.confirm(
    '确定要创建新的高校咨询会吗？',
    '创建咨询会',
    {
      confirmButtonText: '确定创建',
      cancelButtonText: '取消',
      type: 'info',
    }
  ).then(() => {
    // 创建新的咨询活动
    const newConsultation = {
      id: Date.now(),
      title: '新建高校咨询会',
      universityName: '待定高校',
      universityLogo: '',
      type: 'admission_policy',
      description: '请填写咨询会详细描述',
      date: new Date().toISOString(),
      duration: '2小时',
      platform: '待定平台',
      status: 'pending',
      viewCount: 0,
      lecturer: null,
      lecturerTitle: '',
      materials: [],
      contactPerson: '',
      contactPhone: '',
      important: false,
      createTime: new Date().toISOString()
    }

    // 添加到咨询活动列表
    consultationActivities.value.unshift(newConsultation)
    
    ElMessage.success('咨询会创建成功！请完善相关信息')
  }).catch(() => {
    // 用户取消
  })
}

// 页面加载时初始化数据
const initData = () => {
  // 加载咨询活动数据
  loadConsultationActivities()
}

// 生命周期
onMounted(() => {
  initData()
})

</script>

<style scoped>
.lecture-manage {
  padding: 20px;
  background: #f5f7fa;
  min-height: calc(100vh - 40px);
}

/* 操作工具栏 */
.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  background: white;
  padding: 16px 20px;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.toolbar-left {
  display: flex;
  align-items: center;
}

.toolbar-right {
  display: flex;
  align-items: center;
  gap: 10px;
}

/* 消息管理区域 */
.messages-section {
  background: white;
  border-radius: 8px;
  padding: 20px;
  margin-bottom: 20px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.messages-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.section-title {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin: 0;
}

.messages-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.batch-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.selected-count {
  color: #409eff;
  font-size: 14px;
  margin: 0 8px;
}

.messages-stats {
  display: flex;
  gap: 20px;
  margin-bottom: 20px;
  padding: 16px;
  background: #f8f9fa;
  border-radius: 6px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.stat-label {
  font-size: 12px;
  color: #909399;
  margin-bottom: 4px;
}

.stat-count {
  font-size: 20px;
  font-weight: 600;
  color: #303133;
}

.messages-list {
  max-height: 400px;
  overflow-y: auto;
}

.empty-state {
  text-align: center;
  padding: 40px;
  color: #909399;
}

.empty-state .el-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

/* 消息项样式 */
.message-item {
  display: flex;
  align-items: center;
  padding: 12px 16px;
  border-radius: 6px;
  margin-bottom: 8px;
  transition: all 0.3s ease;
  cursor: pointer;
  border: 1px solid transparent;
}

.message-item:hover {
  background: #f5f7fa;
}

.message-item.unread {
  background: #f0f9ff;
  border-left: 3px solid #409eff;
}

.message-item.important {
  border-left: 3px solid #e6a23c;
}

.message-item.selected {
  background: #ecf5ff;
  border: 1px solid #409eff;
}

.message-checkbox {
  margin-right: 12px;
}

.message-content {
  flex: 1;
  min-width: 0;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 4px;
}

.message-title-wrapper {
  display: flex;
  align-items: center;
  gap: 8px;
}

.important-icon {
  color: #e6a23c;
}

.not-important-icon {
  color: #c0c4cc;
}

.message-title {
  font-weight: 600;
  color: #303133;
  font-size: 14px;
}

.message-time {
  font-size: 12px;
  color: #909399;
}

.message-body {
  font-size: 13px;
  color: #606266;
  line-height: 1.4;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.message-actions {
  opacity: 0;
  transition: opacity 0.3s ease;
}

.message-item:hover .message-actions {
  opacity: 1;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

/* 高校咨询活动列表 */
.section {
  background: white;
  border-radius: 8px;
  padding: 20px;
  margin-bottom: 20px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.lecture-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
  gap: 20px;
}

.lecture-card {
  transition: all 0.3s ease;
}

.lecture-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.lecture-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 16px;
}

.lecture-info {
  flex: 1;
}

.school-info {
  display: flex;
  align-items: center;
  margin-bottom: 8px;
}

.school-details {
  margin-left: 12px;
}

.school-name {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 4px 0;
}

.lecture-title {
  font-size: 14px;
  color: #606266;
  margin: 0;
}

.lecture-meta {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.lecture-date,
.lecture-deadline {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #909399;
}

.lecture-actions {
  display: flex;
  align-items: center;
}

/* 材料区域 */
.materials-section,
.person-section {
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #ebeef5;
}

.section-subtitle {
  font-size: 14px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 8px;
}

.materials-list {
  margin-bottom: 8px;
}

.material-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 4px 0;
  font-size: 13px;
}

.material-name {
  flex: 1;
  color: #606266;
}

/* 负责人信息 */
.person-info {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 8px 0;
}

.person-details {
  flex: 1;
}

.person-name {
  font-weight: 600;
  color: #303133;
  font-size: 14px;
}

.person-contact {
  font-size: 12px;
  color: #909399;
}

/* 对话框样式 */
.lecturer-selector {
  max-height: 400px;
  overflow-y: auto;
}

.search-section {
  margin-bottom: 16px;
}

.lecturer-list {
  max-height: 300px;
  overflow-y: auto;
}

.lecturer-item {
  display: flex;
  align-items: center;
  padding: 12px;
  border-radius: 6px;
  margin-bottom: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.lecturer-item:hover {
  background: #f5f7fa;
}

.lecturer-item.selected {
  background: #ecf5ff;
  border-color: #409eff;
}

.lecturer-avatar {
  margin-right: 12px;
}

.lecturer-info {
  flex: 1;
}

.lecturer-name {
  font-weight: 600;
  color: #303133;
  margin-bottom: 4px;
}

.lecturer-details {
  display: flex;
  gap: 12px;
  font-size: 12px;
  color: #909399;
}

.lecturer-select {
  color: #409eff;
}

.selected-info {
  margin-top: 16px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .lecture-manage {
    padding: 10px;
  }
  
  .toolbar {
    flex-direction: column;
    gap: 12px;
    align-items: stretch;
  }
  
  .toolbar-right {
    flex-wrap: wrap;
  }
  
  .lecture-list {
    grid-template-columns: 1fr;
  }
  
  .lecture-header {
    flex-direction: column;
    gap: 12px;
  }
  
  .lecture-actions {
    align-self: stretch;
    justify-content: flex-end;
  }
  
  .messages-stats {
    flex-direction: column;
    gap: 10px;
  }
  
  .batch-actions {
    flex-wrap: wrap;
  }
}

/* 滚动条样式 */
.messages-list::-webkit-scrollbar,
.lecturer-list::-webkit-scrollbar {
  width: 6px;
}

.messages-list::-webkit-scrollbar-track,
.lecturer-list::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb,
.lecturer-list::-webkit-scrollbar-thumb {
  background: #c0c4cc;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb:hover,
.lecturer-list::-webkit-scrollbar-thumb:hover {
  background: #909399;
}

/* 消息类型特定样式 */
.message-item.system {
  border-left-color: #67c23a;
}

.message-item.consultation {
  border-left-color: #409eff;
}

.message-item.report {
  border-left-color: #e6a23c;
}
</style>