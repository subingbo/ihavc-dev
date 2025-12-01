<template>
  <div class="lecture-manage">
    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
        <!-- 删除创建在线咨询活动按钮 -->
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索在线咨询活动"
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
        
        <!-- 学校类型筛选 -->
        <el-select
          v-model="selectedType"
          placeholder="学校类型"
          style="width: 150px; margin-left: 10px"
          clearable
        >
          <el-option label="全部" value="" />
          <el-option v-for="type in schoolTypes" :key="type" :label="type" :value="type" />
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
<!--      <div class="messages-header">-->
<!--        <h2 class="section-title">我的消息</h2>-->
<!--        <div class="messages-actions">-->
<!--          &lt;!&ndash; 批量操作按钮 &ndash;&gt;-->
<!--          <div class="batch-actions" v-if="selectedMessages.length > 0">-->
<!--            <el-button type="primary" @click="markSelectedAsRead">-->
<!--              标记已读-->
<!--            </el-button>-->
<!--            <el-button type="warning" @click="markSelectedAsImportant">-->
<!--              标记重要-->
<!--            </el-button>-->
<!--            <el-button type="danger" @click="deleteSelectedMessages">-->
<!--              批量删除-->
<!--            </el-button>-->
<!--            <span class="selected-count">已选择 {{ selectedMessages.length }} 条消息</span>-->
<!--            <el-button text @click="selectedMessages = []">取消选择</el-button>-->
<!--          </div>-->

<!--          &lt;!&ndash; 单个操作按钮 &ndash;&gt;-->
<!--          <div v-else class="single-actions">-->
<!--            <el-button-->
<!--                :type="isBatchMode ? 'primary' : 'default'"-->
<!--                @click="toggleBatchMode"-->
<!--            >-->
<!--              {{ isBatchMode ? '退出批量模式' : '批量操作' }}-->
<!--            </el-button>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->

<!--      <div class="messages-stats">-->
<!--        <div class="stat-item">-->
<!--          <span class="stat-label">未读消息</span>-->
<!--          <span class="stat-count">{{ messageStats.unread }}</span>-->
<!--        </div>-->
<!--        <div class="stat-item">-->
<!--          <span class="stat-label">重要消息</span>-->
<!--          <span class="stat-count">{{ messageStats.important }}</span>-->
<!--        </div>-->
<!--        <div class="stat-item">-->
<!--          <span class="stat-label">总消息数</span>-->
<!--          <span class="stat-count">{{ messageStats.total }}</span>-->
<!--        </div>-->
<!--      </div>-->

<!--      <div class="messages-list">-->
<!--        <div v-if="messages.length === 0" class="empty-state">-->
<!--          <el-icon><ChatDotRound /></el-icon>-->
<!--          <p>暂无消息通知</p>-->
<!--        </div>-->

<!--        <div-->
<!--            v-else-->
<!--            v-for="message in messages"-->
<!--            :key="message.id"-->
<!--            class="message-item"-->
<!--            :class="{-->
<!--            read: message.read,-->
<!--            unread: !message.read,-->
<!--            [message.type]: true,-->
<!--            important: message.important,-->
<!--            selected: selectedMessages.includes(message.id)-->
<!--          }"-->
<!--        >-->
<!--          &lt;!&ndash; 选择框 &ndash;&gt;-->
<!--          <div class="message-checkbox">-->
<!--            <el-checkbox-->
<!--                v-model="selectedMessages"-->
<!--                :label="message.id"-->
<!--                @click.stop-->
<!--            />-->
<!--          </div>-->

<!--          <div class="message-content" @click="toggleMessageSelection(message.id)">-->
<!--            <div class="message-header">-->
<!--              <div class="message-title-wrapper">-->
<!--                &lt;!&ndash; 重要标记 &ndash;&gt;-->
<!--                <el-icon-->
<!--                    v-if="message.important"-->
<!--                    class="important-icon"-->
<!--                    @click.stop="toggleMessageImportant(message.id)"-->
<!--                >-->
<!--                  <Star />-->
<!--                </el-icon>-->
<!--                <el-icon-->
<!--                    v-else-->
<!--                    class="not-important-icon"-->
<!--                    @click.stop="toggleMessageImportant(message.id)"-->
<!--                >-->
<!--                  <Star />-->
<!--                </el-icon>-->
<!--                <span class="message-title">{{ message.title }}</span>-->
<!--              </div>-->
<!--              <span class="message-time">{{ message.time }}</span>-->
<!--            </div>-->
<!--            <div class="message-body">-->
<!--              {{ message.content }}-->
<!--            </div>-->
<!--          </div>-->

<!--          &lt;!&ndash; 操作按钮区域 - 悬停时显示 &ndash;&gt;-->
<!--          <div class="message-actions">-->
<!--            &lt;!&ndash; 单个消息操作按钮 &ndash;&gt;-->
<!--            <div class="action-buttons">-->
<!--              <el-button-->
<!--                  v-if="!message.read"-->
<!--                  type="success"-->
<!--                  size="small"-->
<!--                  @click="markMessageAsRead(message.id)"-->
<!--                  class="read-btn"-->
<!--              >-->
<!--                标记已读-->
<!--              </el-button>-->
<!--              <el-button-->
<!--                  v-else-->
<!--                  type="info"-->
<!--                  size="small"-->
<!--                  @click="markMessageAsRead(message.id)"-->
<!--                  class="unread-btn"-->
<!--              >-->
<!--                标记未读-->
<!--              </el-button>-->

<!--              &lt;!&ndash; 删除按钮 - 悬停显示 &ndash;&gt;-->
<!--              <div class="delete-action">-->
<!--                <el-tooltip content="删除消息" placement="top">-->
<!--                  <el-button-->
<!--                      type="danger"-->
<!--                      text-->
<!--                      size="small"-->
<!--                      @click="deleteMessage(message.id)"-->
<!--                      class="delete-btn"-->
<!--                      :icon="Delete"-->
<!--                  />-->
<!--                </el-tooltip>-->
<!--              </div>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->

    <!-- 我的在线咨询活动 -->
    <div class="section" v-if="filteredLectures.length > 0">
      <h3 class="section-title">
        <el-icon><Promotion /></el-icon>
        同意参加的在线咨询会 ({{ filteredLectures.length }})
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
                <el-avatar :size="40" :src="lecture.schoolLogo">
                  {{ lecture.schoolName.charAt(0) }}
                </el-avatar>
                <div class="school-details">
                  <h4 class="school-name">{{ lecture.schoolName }}</h4>
                  <p class="lecture-title">{{ lecture.title }}</p>
                </div>
              </div>
              <div class="lecture-meta">
<!--                <el-tag :type="getStatusType(lecture.status)">{{ getStatusText(lecture.status) }}</el-tag>-->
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
<!--                <el-button type="primary" :icon="More">-->
<!--                  操作 <el-icon class="el-icon&#45;&#45;right"><arrow-down /></el-icon>-->
<!--                </el-button>-->
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item command="view">
                      <el-icon><View /></el-icon>查看详情
                    </el-dropdown-item>
                    <el-dropdown-item command="materials">
                      <el-icon><Document /></el-icon>咨询材料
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

          <!-- 咨询材料信息 -->
          <div class="materials-section" v-if="lecture.materials">
            <div class="section-subtitle">咨询材料</div>
            <div class="materials-list">
              <div
                v-for="material in lecture.materials"
                :key="material.id"
                class="material-item"
              >
                <el-icon><Document /></el-icon>
                <span class="material-name">{{ material.name }}</span>
                <el-button size="small" type="text" @click="downloadMaterial(material)">
                  下载
                </el-button>
              </div>
            </div>
            <el-button
              size="small"
              type="text"
              @click="uploadMaterials(lecture)"
              :icon="Upload"
            >
              上传材料
            </el-button>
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
      description="暂无在线咨询活动"
      :image-size="200"
    />

    <!-- 咨询材料上传对话框 -->
    <el-dialog
      v-model="showMaterialsDialog"
      title="上传咨询材料"
      width="600px"
    >
      <el-upload
        class="materials-uploader"
        drag
        action="#"
        :auto-upload="false"
        :on-change="handleMaterialChange"
        :file-list="materialFiles"
        multiple
      >
        <el-icon class="el-icon--upload"><upload-filled /></el-icon>
        <div class="el-upload__text">
          将文件拖到此处，或<em>点击上传</em>
        </div>
        <template #tip>
          <div class="el-upload__tip">
            支持 PDF、PPT、Word 文档，文件大小不超过 10MB
          </div>
        </template>
      </el-upload>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showMaterialsDialog = false">取消</el-button>
          <el-button type="primary" @click="uploadMaterialsSubmit" :loading="uploadingMaterials">
            上传材料
          </el-button>
        </div>
      </template>
    </el-dialog>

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
        <el-form :model="lecturerForm" label-width="100px">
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
  </div>
</template>

<script setup>
import { ref, reactive, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Promotion,
  Search,
  More,
  Document,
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
  Upload,
  UploadFilled,
  Star
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 组件名称
defineOptions({
  name: 'LectureManage'
})

// 定义props
const props = defineProps({
  // 从消息系统获取的在线咨询邀请数据
  lectureMessages: {
    type: Array,
    default: () => []
  },
  // 从在线咨询数据文件获取的在线咨询活动数据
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
const showMaterialsDialog = ref(false)
const showLecturerDialog = ref(false)
const showAddLecturerDialog = ref(false)
const currentLecture = ref(null)
const materialFiles = ref([])
const uploadingMaterials = ref(false)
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
    title: '在线咨询邀请通知',
    content: '您收到来自广州市第一中学的在线咨询邀请，请及时处理。',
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
    title: '新用户咨询通知',
    content: '有3名新用户向您发起了在线咨询，请及时查看并回复。',
    time: '2025-06-18 16:45',
    read: true,
    important: false,
    type: 'consultation'
  },
  {
    id: 4,
    title: '咨询数据统计报告',
    content: '您上个月的在线咨询数据统计报告已生成，请及时查看。',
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

const schoolTypes = ref([
  '普通高中', '完全中学', '初级中学', '九年一贯制', '十二年一贯制'
])

// 在线咨询邀请数据 - 从消息系统获取
const lectureInvitations = computed(() => {
  // 从消息系统中筛选出在线咨询类型的消息
  const lectureMessages = props.lectureMessages.filter(msg => msg.type === 'consultation')
  
  // 将消息数据转换为在线咨询邀请格式
  return lectureMessages.map(msg => ({
    id: msg.id,
    schoolName: msg.lectureData?.schoolName || '未知学校',
    schoolLogo: '',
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
  { id: 1, name: '张教授', employeeId: 'L001', position: '招生办主任', college: '招生办公室', phone: '010-82529666', email: 'zhang@university.edu.cn' },
  { id: 2, name: '李老师', employeeId: 'L002', position: '宣传部部长', college: '宣传部', phone: '010-82753266', email: 'li@university.edu.cn' },
  { id: 3, name: '王主任', employeeId: 'L003', position: '学生处处长', college: '学生工作部', phone: '010-62751201', email: 'wang@university.edu.cn' },
  { id: 4, name: '陈教授', employeeId: 'L004', position: '信息科学技术学院院长', college: '信息科学技术学院', phone: '010-82529888', email: 'chen@university.edu.cn' },
  { id: 5, name: '刘老师', employeeId: 'L005', position: '国际交流处处长', college: '国际交流部', phone: '010-62754401', email: 'liu@university.edu.cn' },
  { id: 6, name: '赵教授', employeeId: 'L006', position: '光华管理学院院长', college: '光华管理学院', phone: '010-82753122', email: 'zhao@university.edu.cn' },
  { id: 7, name: '孙博士', employeeId: 'L007', position: '教务处副处长', college: '教务部', phone: '010-62753000', email: 'sun@university.edu.cn' },
  { id: 8, name: '周老师', employeeId: 'L008', position: '研究生院副院长', college: '研究生院', phone: '010-62753276', email: 'zhou@university.edu.cn' }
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
  // 优先使用从props传入的在线咨询活动数据
  if (props.lectureActivities && props.lectureActivities.length > 0) {
    return props.lectureActivities
  }
  
  // 如果没有传入在线咨询活动数据，则从邀请数据中筛选已接受的在线咨询
  return lectureInvitations.value.filter(lecture => lecture.status === 'accepted')
})

const filteredInvitations = computed(() => {
  let filtered = lectureInvitations.value.filter(lecture => lecture.status === 'pending')

  // 关键词搜索
  if (searchKeyword.value) {
    filtered = filtered.filter(lecture =>
      lecture.schoolName.includes(searchKeyword.value) ||
      lecture.title.includes(searchKeyword.value) ||
      lecture.description.includes(searchKeyword.value)
    )
  }

  // 地区筛选
  if (selectedCity.value) {
    filtered = filtered.filter(lecture => lecture.city === selectedCity.value)
  }

  // 学校类型筛选
  if (selectedType.value) {
    filtered = filtered.filter(lecture => lecture.schoolType === selectedType.value)
  }

  return filtered
})

// 筛选后的在线咨询活动列表（包含所有状态）
const filteredLectures = computed(() => {
  let filtered = acceptedLectures.value

  // 关键词搜索
  if (searchKeyword.value) {
    filtered = filtered.filter(lecture =>
      lecture.schoolName.includes(searchKeyword.value) ||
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

  // 学校类型筛选
  if (selectedType.value) {
    filtered = filtered.filter(lecture => lecture.schoolType === selectedType.value)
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
    `确定接受来自"${lecture.schoolName}"的在线咨询邀请吗？`,
    '确认接受',
    {
      confirmButtonText: '确定接受',
      cancelButtonText: '取消',
      type: 'success',
    }
  ).then(() => {
    // 通过emit事件通知父组件处理在线咨询接受
    emit('accept-lecture', lecture.id)
    ElMessage.success('在线咨询邀请已接受，请准备相关材料和安排咨询负责人')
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
    // 通过emit事件通知父组件处理在线咨询拒绝
    emit('reject-lecture', lecture.id, value || '')
    ElMessage.success('在线咨询邀请已拒绝')
  }).catch(() => {
    // 用户取消
  })
}

const manageLecture = (lecture) => {
  currentLecture.value = lecture
  ElMessage.info('请选择具体操作：上传材料或指派负责人')
}

const viewDetails = (lecture) => {
  ElMessage.info(`查看在线咨询详情：${lecture.title}`)
}

const handleLectureCommand = (command, lecture) => {
  currentLecture.value = lecture

  switch (command) {
    case 'view':
      viewLectureDetails(lecture)
      break
    case 'materials':
      uploadMaterials(lecture)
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

const uploadMaterials = (lecture) => {
  currentLecture.value = lecture
  materialFiles.value = []
  showMaterialsDialog.value = true
}

const handleMaterialChange = (file, fileList) => {
  materialFiles.value = fileList
}

const uploadMaterialsSubmit = () => {
  if (materialFiles.value.length === 0) {
    ElMessage.warning('请选择要上传的材料文件')
    return
  }

  uploadingMaterials.value = true

  setTimeout(() => {
    // 模拟上传成功
    const materials = materialFiles.value.map((file, index) => ({
      id: Date.now() + index,
      name: file.name,
      url: URL.createObjectURL(file.raw)
    }))

    if (!currentLecture.value.materials) {
      currentLecture.value.materials = []
    }
    currentLecture.value.materials.push(...materials)

    ElMessage.success('咨询材料上传成功')
    showMaterialsDialog.value = false
    uploadingMaterials.value = false
  }, 1000)
}

const changeLecturer = (lecture) => {
  currentLecture.value = lecture
  // 如果已有负责人，尝试在列表中找到并预选
  if (lecture.lecturer) {
    selectedLecturer.value = allLecturers.value.find(l => l.name === lecture.lecturer.name && l.phone === lecture.lecturer.phone) || null
  } else {
    selectedLecturer.value = null
  }
  lecturerSearchKeyword.value = ''
  showLecturerDialog.value = true
}

// 咨询负责人选择相关方法
const handleLecturerSearch = () => {
  // 搜索功能已通过计算属性实现
}

const selectLecturer = (lecturer) => {
  selectedLecturer.value = lecturer
}

const assignLecturer = () => {
  if (!selectedLecturer.value) {
    ElMessage.warning('请选择一个咨询负责人')
    return
  }

  assigningLecturer.value = true

  setTimeout(() => {
    currentLecture.value.lecturer = {
      name: selectedLecturer.value.name,
      phone: selectedLecturer.value.phone,
      position: selectedLecturer.value.position
    }

    ElMessage.success('咨询负责人指派成功')
    showLecturerDialog.value = false
    assigningLecturer.value = false
    selectedLecturer.value = null
  }, 500)
}

const downloadMaterial = (material) => {
  ElMessage.info(`正在下载：${material.name}`)
  // 实际下载逻辑
}

const viewLectureDetails = (lecture) => {
  ElMessageBox.alert(
    `
    <div style="max-width: 500px;">
      <h3 style="margin-bottom: 20px; color: #409EFF;">在线咨询活动详情</h3>
      <div style="display: grid; grid-template-columns: 100px 1fr; gap: 10px; margin-bottom: 15px;">
        <strong>学校名称:</strong> <span>${lecture.schoolName}</span>
        <strong>咨询标题:</strong> <span>${lecture.title}</span>
        <strong>咨询时间:</strong> <span>${formatDateTime(lecture.lectureTime)}</span>
        <strong>截止时间:</strong> <span>${lecture.deadline ? formatDateTime(lecture.deadline) : '无'}</span>
        <strong>活动状态:</strong> <span>${getStatusText(lecture.status)}</span>
        <strong>学校类型:</strong> <span>${lecture.schoolType || '未知'}</span>
        <strong>所在城市:</strong> <span>${lecture.city || '未知'}</span>
        <strong>咨询负责人:</strong> <span>${lecture.lecturer ? lecture.lecturer.name : '未指派'}</span>
        <strong>联系电话:</strong> <span>${lecture.lecturer ? lecture.lecturer.phone : '未指派'}</span>
      </div>
      <div style="margin-top: 15px;">
        <strong>活动描述:</strong>
        <p style="margin-top: 5px; color: #666;">${lecture.description || '暂无描述'}</p>
      </div>
    </div>
    `,
    '在线咨询活动详情',
    {
      dangerouslyUseHTMLString: true,
      confirmButtonText: '关闭',
      customClass: 'lecture-details-dialog'
    }
  )
}

const editLecture = (lecture) => {
  ElMessage.info(`编辑在线咨询活动：${lecture.title}`)
  // 这里可以打开编辑对话框
}

const deleteLecture = (lecture) => {
  ElMessageBox.confirm(
    `确定要删除在线咨询活动"${lecture.title}"吗？此操作不可恢复。`,
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'error',
    }
  ).then(() => {
    // 从列表中删除在线咨询活动
    const index = acceptedLectures.value.findIndex(l => l.id === lecture.id)
    if (index > -1) {
      acceptedLectures.value.splice(index, 1)
    }
    ElMessage.success('在线咨询活动已删除')
  }).catch(() => {
    // 用户取消
  })
}

const completeLecture = (lecture) => {
  ElMessageBox.confirm(
    `确定要将在线咨询活动"${lecture.title}"标记为已完成吗？`,
    '确认完成',
    {
      confirmButtonText: '确定完成',
      cancelButtonText: '取消',
      type: 'info',
    }
  ).then(() => {
    lecture.status = 'completed'
    ElMessage.success('在线咨询活动已标记为完成')
  }).catch(() => {
    // 用户取消
  })
}

// 添加咨询负责人
const addLecturer = (lecture) => {
  currentLecture.value = lecture
  lecturerForm.name = ''
  lecturerForm.phone = ''
  lecturerForm.position = ''
  showAddLecturerDialog.value = true
}

// 保存负责人
const saveLecturer = () => {
  if (!lecturerForm.name.trim()) {
    ElMessage.warning('请输入负责人姓名')
    return
  }
  
  if (!lecturerForm.phone.trim()) {
    ElMessage.warning('请输入联系电话')
    return
  }

  // 创建新的负责人对象
  const newLecturer = {
    id: Date.now(),
    name: lecturerForm.name.trim(),
    phone: lecturerForm.phone.trim(),
    position: lecturerForm.position.trim() || '咨询负责人'
  }

  // 初始化lecturers数组（如果不存在）
  if (!currentLecture.value.lecturers) {
    currentLecture.value.lecturers = []
  }

  // 检查是否已存在相同姓名的负责人
  const existingLecturer = currentLecture.value.lecturers.find(
    l => l.name === newLecturer.name && l.phone === newLecturer.phone
  )

  if (existingLecturer) {
    ElMessage.warning('该负责人已存在')
    return
  }

  // 添加新负责人
  currentLecture.value.lecturers.push(newLecturer)
  
  ElMessage.success('负责人添加成功')
  showAddLecturerDialog.value = false
  
  // 清空表单
  lecturerForm.name = ''
  lecturerForm.phone = ''
  lecturerForm.position = ''
}

// 移除负责人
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
    const index = lecture.lecturers.findIndex(l => l.id === lecturer.id)
    if (index > -1) {
      lecture.lecturers.splice(index, 1)
      ElMessage.success('负责人已移除')
    }
  }).catch(() => {
    // 用户取消
  })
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

// 切换单条消息选择状态
const toggleMessageSelection = (message) => {
  const index = selectedMessages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    selectedMessages.value.splice(index, 1)
  } else {
    selectedMessages.value.push(message)
  }
}

// 全选/取消全选
const toggleAllMessagesSelection = () => {
  if (selectedMessages.value.length === messages.value.length) {
    selectedMessages.value = []
  } else {
    selectedMessages.value = [...messages.value]
  }
}

// 切换消息重要状态
const toggleMessageImportant = (message) => {
  const index = messages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    messages.value[index].important = !messages.value[index].important
  }
}

// 标记消息为已读
const markMessageAsRead = (message) => {
  const index = messages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    messages.value[index].read = true
  }
}

// 删除单条消息
const deleteMessage = (message) => {
  const index = messages.value.findIndex(msg => msg.id === message.id)
  if (index > -1) {
    messages.value.splice(index, 1)
    ElMessage.success('消息删除成功')
  }
}

// 删除选中消息
const deleteSelectedMessages = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请先选择要删除的消息')
    return
  }
  
  const selectedIds = selectedMessages.value.map(msg => msg.id)
  messages.value = messages.value.filter(msg => !selectedIds.includes(msg.id))
  selectedMessages.value = []
  ElMessage.success(`已删除 ${selectedIds.length} 条消息`)
}

// 标记选中消息为已读
const markSelectedAsRead = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请先选择要标记的消息')
    return
  }
  
  const selectedIds = selectedMessages.value.map(msg => msg.id)
  messages.value.forEach(msg => {
    if (selectedIds.includes(msg.id)) {
      msg.read = true
    }
  })
  ElMessage.success(`已标记 ${selectedIds.length} 条消息为已读`)
}

// 标记选中消息为重要
const markSelectedAsImportant = () => {
  if (selectedMessages.value.length === 0) {
    ElMessage.warning('请先选择要标记的消息')
    return
  }
  
  const selectedIds = selectedMessages.value.map(msg => msg.id)
  messages.value.forEach(msg => {
    if (selectedIds.includes(msg.id)) {
      msg.important = true
    }
  })
  ElMessage.success(`已标记 ${selectedIds.length} 条消息为重要`)
}

// 切换批量操作模式
const toggleBatchMode = () => {
  isBatchMode.value = !isBatchMode.value
  if (!isBatchMode.value) {
    selectedMessages.value = []
  }
}
</script>

<style scoped>
.lecture-manage {
  padding: 20px;
}

.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding: 16px;
  background: #f5f7fa;
  border-radius: 8px;
}

.toolbar-left {
  display: flex;
  gap: 10px;
}

.toolbar-right {
  display: flex;
  gap: 10px;
}

.section {
  margin-bottom: 30px;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 16px;
  color: #303133;
  font-size: 18px;
  font-weight: 600;
}

.lecture-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
  gap: 16px;
}

.lecture-card {
  border-radius: 8px;
  transition: all 0.3s ease;
}

.lecture-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.lecture-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 16px;
}

.school-info {
  display: flex;
  align-items: flex-start;
  gap: 12px;
}

.school-details h4 {
  margin: 0 0 4px 0;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.lecture-title {
  margin: 0;
  color: #606266;
  font-size: 14px;
}

.lecture-meta {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-top: 8px;
}

.lecture-date,
.lecture-deadline {
  display: flex;
  align-items: center;
  gap: 4px;
  color: #909399;
  font-size: 12px;
}

.section-subtitle {
  font-weight: 600;
  color: #606266;
  margin-bottom: 8px;
  font-size: 14px;
}

.materials-section,
.person-section {
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #ebeef5;
}

.material-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 0;
  border-bottom: 1px solid #f0f2f5;
}

.material-item:last-child {
  border-bottom: none;
}

.material-name {
  flex: 1;
  color: #606266;
}

.person-info {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 8px 0;
  border-bottom: 1px solid #f0f2f5;
}

.person-info:last-child {
  border-bottom: none;
}

.person-details {
  flex: 1;
}

.person-name {
  font-weight: 500;
  color: #303133;
  margin-bottom: 2px;
}

.person-contact {
  color: #909399;
  font-size: 12px;
}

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
  border: 1px solid #ebeef5;
  border-radius: 4px;
}

.lecturer-item {
  display: flex;
  align-items: center;
  padding: 12px;
  cursor: pointer;
  border-bottom: 1px solid #f0f2f5;
  transition: background-color 0.2s;
}

.lecturer-item:last-child {
  border-bottom: none;
}

.lecturer-item:hover {
  background-color: #f5f7fa;
}

.lecturer-item.selected {
  background-color: #ecf5ff;
  border-left: 3px solid #409eff;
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
  margin-left: auto;
}

.selected-info {
  margin-top: 16px;
}

.lecturer-form {
  padding: 20px 0;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}

@media (max-width: 768px) {
  .toolbar {
    flex-direction: column;
    gap: 16px;
  }
  
  .toolbar-right {
    width: 100%;
  }
  
  .lecture-list {
    grid-template-columns: 1fr;
  }
  
  .lecture-header {
    flex-direction: column;
    gap: 12px;
  }
  
  .lecture-actions {
    align-self: flex-end;
  }
}

/* 消息显示栏样式 */
.messages-section {
  margin-bottom: 30px;
  background: #fff;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.messages-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 20px;
  background: #f5f7fa;
  border-bottom: 1px solid #ebeef5;
}

.messages-title {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #303133;
  font-size: 16px;
  font-weight: 600;
  margin: 0;
}

.messages-actions {
  display: flex;
  gap: 8px;
}

.messages-stats {
  display: flex;
  gap: 20px;
  padding: 12px 20px;
  background: #fafafa;
  border-bottom: 1px solid #ebeef5;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 4px;
  color: #606266;
  font-size: 14px;
}

.stat-count {
  font-weight: 600;
  color: #409eff;
}

.messages-list {
  min-height: 200px;
  max-height: 400px;
  overflow-y: auto;
}

.messages-list::-webkit-scrollbar {
  width: 6px;
}

.messages-list::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

.messages-empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  color: #909399;
  text-align: center;
}

.messages-empty-icon {
  font-size: 48px;
  margin-bottom: 16px;
  color: #c0c4cc;
}

.messages-empty-text {
  font-size: 14px;
  margin-bottom: 8px;
}

.messages-empty-subtext {
  font-size: 12px;
  color: #c0c4cc;
}

.message-item {
  display: flex;
  align-items: flex-start;
  padding: 16px 20px;
  border-bottom: 1px solid #f0f2f5;
  transition: background-color 0.2s;
  cursor: pointer;
}

.message-item:last-child {
  border-bottom: none;
}

.message-item:hover {
  background-color: #f5f7fa;
}

.message-item.unread {
  border-left: 3px solid #409eff;
  background-color: #f0f9ff;
}

.message-item.important {
  border-left: 3px solid #e6a23c;
}

.message-item.selected {
  background-color: #ecf5ff;
}

.message-checkbox {
  margin-right: 12px;
  margin-top: 2px;
}

.message-content {
  flex: 1;
  min-width: 0;
}

.message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.message-title {
  font-weight: 600;
  color: #303133;
  font-size: 14px;
  margin: 0;
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.message-item.unread .message-title {
  color: #409eff;
}

.message-time {
  color: #909399;
  font-size: 12px;
  white-space: nowrap;
}

.message-body {
  color: #606266;
  font-size: 13px;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.message-important {
  display: inline-flex;
  align-items: center;
  gap: 2px;
  padding: 1px 6px;
  background: #fdf6ec;
  color: #e6a23c;
  border-radius: 2px;
  font-size: 11px;
  margin-left: 8px;
}

.message-actions {
  display: flex;
  gap: 8px;
  margin-left: 12px;
}

.message-action-btn {
  padding: 4px 8px;
  font-size: 12px;
  border-radius: 4px;
  border: 1px solid #dcdfe6;
  background: #fff;
  color: #606266;
  cursor: pointer;
  transition: all 0.2s;
}

.message-action-btn:hover {
  border-color: #409eff;
  color: #409eff;
}

.message-type-system {
  border-left-color: #67c23a;
}

.message-type-appointment {
  border-left-color: #e6a23c;
}

.message-type-notice {
  border-left-color: #909399;
}

/* 消息显示栏特殊样式 */
.section-title {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #303133;
  font-size: 16px;
  font-weight: 600;
  margin-top: 15px;
  margin-bottom: 15px;
}

.batch-actions {
  display: flex;
  align-items: center;
  gap: 8px;
}

.single-actions {
  display: flex;
  align-items: center;
  gap: 8px;
}

.selected-count {
  color: #606266;
  font-size: 14px;
  margin: 0 8px;
}

.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  color: #909399;
  text-align: center;
}

.empty-state .el-icon {
  font-size: 48px;
  margin-bottom: 16px;
  color: #c0c4cc;
}

.empty-state p {
  font-size: 14px;
  margin: 0;
}

.message-title-wrapper {
  display: flex;
  align-items: center;
  gap: 4px;
  flex: 1;
  min-width: 0;
}

.important-icon {
  color: #e6a23c;
  cursor: pointer;
  transition: color 0.2s;
}

.important-icon:hover {
  color: #d48806;
}

.not-important-icon {
  color: #c0c4cc;
  cursor: pointer;
  transition: color 0.2s;
}

.not-important-icon:hover {
  color: #909399;
}

.action-buttons {
  display: flex;
  align-items: center;
  gap: 8px;
}

.delete-action {
  margin-left: auto;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .messages-header {
    flex-direction: column;
    gap: 12px;
    align-items: flex-start;
  }
  
  .messages-actions {
    width: 100%;
    justify-content: flex-end;
  }
  
  .message-item {
    flex-direction: column;
    gap: 12px;
  }
  
  .message-checkbox {
    align-self: flex-start;
  }
  
  .message-actions {
    width: 100%;
    margin-left: 0;
    justify-content: flex-end;
  }
  
  .message-action-btn {
    flex: 1;
    text-align: center;
  }
}
</style>
