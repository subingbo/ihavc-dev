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

    <!-- 举办的咨询会 -->
    <div class="section" v-if="hostedConsultations.length > 0">
      <h3 class="section-title">
        <el-icon><Promotion /></el-icon>
        举办的咨询会 ({{ hostedConsultations.length }})
      </h3>

      <div class="hosted-consultation-list">
        <el-card
          v-for="consultation in hostedConsultations"
          :key="consultation.id"
          class="hosted-consultation-card"
          shadow="hover"
        >
          <div class="consultation-header">
            <div class="consultation-info">
              <div class="consultation-title-row">
                <h4 class="consultation-title">{{ consultation.title }}</h4>
                <el-tag :type="getConsultationStatusType(consultation.status)">
                  {{ getConsultationStatusText(consultation.status) }}
                </el-tag>
              </div>
              <div class="consultation-meta">
                <span class="consultation-date">
                  <el-icon><Calendar /></el-icon>
                  {{ consultation.date }}
                </span>
                <span class="consultation-time">
                  <el-icon><Clock /></el-icon>
                  {{ consultation.time }}
                </span>
                <span class="consultation-location">
                  <el-icon><ChatDotRound /></el-icon>
                  {{ consultation.location }}
                </span>
              </div>
            </div>
            <div class="consultation-actions">
              <div class="action-buttons-group">
                <el-dropdown trigger="click">
                  <el-button type="primary" :icon="User">
                    参加高校 ({{ consultation.participatingUniversities.filter(u => u.status === 'accepted').length }})
                    <el-icon class="el-icon--right"><ArrowDown /></el-icon>
                  </el-button>
                  <template #dropdown>
                    <el-dropdown-menu>
                      <el-dropdown-item
                        v-for="university in consultation.participatingUniversities.filter(u => u.status === 'accepted')"
                        :key="university.id"
                        disabled
                      >
                        <div class="university-dropdown-item">
                          <el-avatar :size="24" :src="university.logo">
                            {{ university.name.charAt(0) }}
                          </el-avatar>
                          <span class="university-name">{{ university.name }}</span>
                        </div>
                      </el-dropdown-item>
                      <el-dropdown-item
                        v-if="consultation.participatingUniversities.filter(u => u.status === 'accepted').length === 0"
                        disabled
                      >
                        暂无参加高校
                      </el-dropdown-item>
                    </el-dropdown-menu>
                  </template>
                </el-dropdown>
                <el-button type="warning" :icon="Edit" @click="openManageUniversitiesDialog(consultation)">
                  管理高校
                </el-button>
              </div>
            </div>
          </div>
        </el-card>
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
              
<!--              <el-dropdown @command="(command) => handleLectureCommand(command, lecture)">-->
<!--                <el-button type="primary" :icon="More">-->
<!--                  操作 <el-icon class="el-icon&#45;&#45;right"><arrow-down /></el-icon>-->
<!--                </el-button>-->
                <el-button type="success" @click="">接受邀请</el-button>
                <el-button type="primary" @click="">拒绝邀请</el-button>
<!--                <template #dropdown>-->
<!--                  <el-dropdown-menu>-->
<!--                    <el-dropdown-item command="view">-->
<!--                      <el-icon><View /></el-icon>查看详情-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="accept" divided>-->
<!--                      <el-icon><Check /></el-icon>接受邀请-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="reject">-->
<!--                      <el-icon><Close /></el-icon>拒绝邀请-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="delete" divided>-->
<!--                      <el-icon><Delete /></el-icon>删除活动-->
<!--                    </el-dropdown-item>-->
<!--                  </el-dropdown-menu>-->
<!--                </template>-->
<!--              </el-dropdown>-->
            </div>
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

    <!-- 创建咨询会对话框 -->
    <el-dialog
      v-model="showCreateDialog"
      title="创建高校咨询会"
      width="600px"
      :close-on-click-modal="false"
    >
      <el-form :model="consultationForm" label-width="120px" :rules="consultationRules" ref="consultationFormRef">
        <el-form-item label="咨询会标题" prop="title">
          <el-input v-model="consultationForm.title" placeholder="请输入咨询会标题" maxlength="50" show-word-limit />
        </el-form-item>

        <el-form-item label="联系人" prop="contactPerson">
          <el-input v-model="consultationForm.contactPerson" placeholder="请输入联系人姓名" />
        </el-form-item>

        <el-form-item label="联系电话" prop="contactPhone">
          <el-input v-model="consultationForm.contactPhone" placeholder="请输入联系电话" />
        </el-form-item>

        <el-form-item label="咨询描述" prop="description">
          <el-input
            v-model="consultationForm.description"
            type="textarea"
            :rows="3"
            placeholder="请输入咨询会详细描述"
            maxlength="200"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="活动开始时间" prop="startTime">
          <el-date-picker
            v-model="consultationForm.startTime"
            type="datetime"
            placeholder="请选择活动开始时间"
            format="YYYY-MM-DD HH:mm"
            value-format="YYYY-MM-DD HH:mm:ss"
            :disabled-date="disabledDate"
            :editable="false"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="报名截止时间" prop="deadline">
          <el-date-picker
            v-model="consultationForm.deadline"
            type="datetime"
            placeholder="请选择报名截止时间"
            format="YYYY-MM-DD HH:mm"
            value-format="YYYY-MM-DD HH:mm:ss"
            :disabled-date="disabledDate"
            :editable="false"
            style="width: 100%"
          />
          <div style="margin-top: 8px; font-size: 12px; color: #909399;">
            报名截止时间必须早于活动开始时间
          </div>
        </el-form-item>

        <el-form-item label="邀请高校" prop="invitedUniversities">
          <el-select
            v-model="consultationForm.invitedUniversities"
            multiple
            filterable
            remote
            reserve-keyword
            placeholder="请输入高校名称搜索并选择"
            :remote-method="searchUniversities"
            :loading="loadingUniversities"
            :no-match-text="filteredUniversityList.length === 0 ? '正在加载高校列表...' : '未找到匹配的高校'"
            style="width: 100%"
          >
            <el-option
              v-for="university in filteredUniversityList"
              :key="university.id"
              :label="university.schoolName || university.name"
              :value="university.id"
            >
              <div style="display: flex; align-items: center; gap: 8px;">
                <el-avatar :size="24" :src="university.badge">
                  {{ (university.schoolName || university.name || '高校').charAt(0) }}
                </el-avatar>
                <span>{{ university.schoolName || university.name }}</span>
                <span v-if="university.province" style="color: #909399; font-size: 12px;">
                  ({{ university.province }})
                </span>
              </div>
            </el-option>
          </el-select>
          <div style="margin-top: 8px; font-size: 12px; color: #909399;">
            已选择 {{ consultationForm.invitedUniversities.length }} 所高校
          </div>
        </el-form-item>

        <el-form-item label="重要标记" prop="important">
          <el-switch v-model="consultationForm.important" active-text="重要" inactive-text="普通" />
        </el-form-item>
      </el-form>

      <template #footer>
        <span class="dialog-footer">
          <el-button @click="cancelCreateConsultation" :disabled="creatingConsultation">取消</el-button>
          <el-button type="primary" @click="submitConsultation" :loading="creatingConsultation">
            {{ creatingConsultation ? '创建中...' : '创建咨询会' }}
          </el-button>
        </span>
      </template>
    </el-dialog>

    <!-- 管理高校对话框 -->
    <el-dialog
      v-model="showManageUniversitiesDialog"
      :title="`管理参加高校 - ${currentConsultation?.title || ''}`"
      width="700px"
      :close-on-click-modal="false"
    >
      <div class="manage-universities-content">
        <div class="consultation-summary">
          <el-descriptions :column="2" border size="small">
            <el-descriptions-item label="咨询会时间">
              {{ currentConsultation?.date }} {{ currentConsultation?.time }}
            </el-descriptions-item>
            <el-descriptions-item label="举办地点">
              {{ currentConsultation?.location }}
            </el-descriptions-item>
            <el-descriptions-item label="咨询会状态">
              <el-tag :type="getConsultationStatusType(currentConsultation?.status)">
                {{ getConsultationStatusText(currentConsultation?.status) }}
              </el-tag>
            </el-descriptions-item>
            <el-descriptions-item label="参加高校数量">
              {{ currentConsultation?.participatingUniversities?.length || 0 }} 所
            </el-descriptions-item>
          </el-descriptions>
        </div>

        <el-divider content-position="left">
          <span class="divider-title">参加高校列表</span>
        </el-divider>

        <div class="universities-list" v-if="currentConsultation?.participatingUniversities?.length > 0">
          <div
            v-for="university in currentConsultation.participatingUniversities"
            :key="university.id"
            class="university-item"
          >
            <div class="university-item-info">
              <el-avatar :size="40" :src="university.logo">
                {{ university.name.charAt(0) }}
              </el-avatar>
              <div class="university-details">
                <div class="university-name-row">
                  <span class="university-name">{{ university.name }}</span>
                  <el-tag :type="getUniversityStatusType(university.status)" size="small">
                    {{ getUniversityStatusText(university.status) }}
                  </el-tag>
                </div>
              </div>
            </div>
            <div class="university-item-actions">
              <el-button
                type="danger"
                size="small"
                :icon="Delete"
                @click="removeUniversity(university)"
                :disabled="university.status === 'rejected'"
              >
                移出会议
              </el-button>
            </div>
          </div>
        </div>

        <el-empty
          v-else
          description="暂无参加高校"
          :image-size="100"
        />

        <el-divider content-position="left">
          <span class="divider-title">邀请新高校</span>
        </el-divider>

        <div class="invite-section">
          <el-form :model="inviteForm" label-width="100px" size="default">
            <el-form-item label="选择高校">
              <el-select
                v-model="inviteForm.selectedUniversities"
                multiple
                filterable
                remote
                reserve-keyword
                placeholder="请输入高校名称搜索并选择"
                :remote-method="searchUniversities"
                :loading="loadingUniversities"
                :no-match-text="filteredUniversityList.length === 0 ? '正在加载高校列表...' : '未找到匹配的高校'"
                style="width: 100%"
              >
                <el-option
                  v-for="university in filteredUniversityList"
                  :key="university.id"
                  :label="university.schoolName || university.name"
                  :value="university.id"
                  :disabled="isUniversityInvited(university.id)"
                >
                  <div style="display: flex; align-items: center; gap: 8px;">
                    <el-avatar :size="24" :src="university.badge">
                      {{ (university.schoolName || university.name || '高校').charAt(0) }}
                    </el-avatar>
                    <span>{{ university.schoolName || university.name }}</span>
                    <span v-if="university.province" style="color: #909399; font-size: 12px;">
                      ({{ university.province }})
                    </span>
                    <el-tag v-if="isUniversityInvited(university.id)" size="small" type="info" style="margin-left: auto;">
                      已邀请
                    </el-tag>
                  </div>
                </el-option>
              </el-select>
              <div style="margin-top: 8px; font-size: 12px; color: #909399;">
                已选择 {{ inviteForm.selectedUniversities.length }} 所高校
              </div>
            </el-form-item>
          </el-form>
        </div>
      </div>

      <template #footer>
        <span class="dialog-footer">
          <el-button @click="closeManageUniversitiesDialog">关闭</el-button>
          <el-button
            type="primary"
            @click="sendInvitations"
            :loading="sendingInvitations"
            :disabled="inviteForm.selectedUniversities.length === 0"
          >
            {{ sendingInvitations ? '发送中...' : `发送邀请 (${inviteForm.selectedUniversities.length})` }}
          </el-button>
        </span>
      </template>
    </el-dialog>






  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, watch } from 'vue'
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
import useUserStore from '@/store/modules/user'
import { getAllUniversityInfo } from '@/api/public/university'
import { addLecture } from '@/api/system/lecture'
import { getSchool } from '@/api/system/school'
import { batchMessage } from '@/api/system/message'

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
const userStore = useUserStore()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('')
const selectedCity = ref('')
const selectedType = ref('')
const currentLecture = ref(null)

// 高校列表数据
const universityList = ref([])
const filteredUniversityList = ref([]) // 用于搜索过滤的列表
const loadingUniversities = ref(false)

// 中学信息
const schoolInfo = ref(null)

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

// 举办的咨询会数据
const hostedConsultations = ref([
  {
    id: 1,
    title: '2024年春季高校招生咨询会',
    date: '2024-03-15',
    time: '09:00-17:00',
    location: '学校大礼堂',
    status: 'signing',
    participatingUniversities: [
      { id: 1, name: '清华大学', logo: 'https://static-data.gaokao.cn/upload/logo/132.jpg', status: 'accepted' },
      { id: 2, name: '北京大学', logo: 'https://static-data.gaokao.cn/upload/logo/131.jpg', status: 'accepted' },
      { id: 3, name: '复旦大学', logo: 'https://static-data.gaokao.cn/upload/logo/133.jpg', status: 'pending' },
      { id: 4, name: '上海交通大学', logo: 'https://static-data.gaokao.cn/upload/logo/134.jpg', status: 'accepted' }
    ],
    createTime: '2024-02-15 10:00'
  },
  {
    id: 2,
    title: '艺术类专场咨询会',
    date: '2024-04-20',
    time: '14:00-18:00',
    location: '艺术楼报告厅',
    status: 'ongoing',
    participatingUniversities: [
      { id: 5, name: '中央美术学院', logo: 'https://static-data.gaokao.cn/upload/logo/201.jpg', status: 'accepted' },
      { id: 6, name: '中国美术学院', logo: 'https://static-data.gaokao.cn/upload/logo/202.jpg', status: 'accepted' }
    ],
    createTime: '2024-03-10 09:30'
  },
  {
    id: 3,
    title: '综合类大学专场',
    date: '2024-05-10',
    time: '09:00-16:00',
    location: '体育馆',
    status: 'ended',
    participatingUniversities: [
      { id: 7, name: '浙江大学', logo: 'https://static-data.gaokao.cn/upload/logo/135.jpg', status: 'accepted' },
      { id: 8, name: '南京大学', logo: 'https://static-data.gaokao.cn/upload/logo/136.jpg', status: 'accepted' },
      { id: 9, name: '中山大学', logo: 'https://static-data.gaokao.cn/upload/logo/137.jpg', status: 'rejected' },
      { id: 10, name: '武汉大学', logo: 'https://static-data.gaokao.cn/upload/logo/138.jpg', status: 'accepted' }
    ],
    createTime: '2024-04-01 14:20'
  }
])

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

// 咨询会状态类型
const getConsultationStatusType = (status) => {
  const typeMap = {
    'signing': 'warning',
    'ongoing': 'primary',
    'ended': 'info',
    'cancelled': 'danger'
  }
  return typeMap[status] || 'info'
}

// 咨询会状态文本
const getConsultationStatusText = (status) => {
  const statusMap = {
    'signing': '报名中',
    'ongoing': '进行中',
    'ended': '已结束',
    'cancelled': '已取消'
  }
  return statusMap[status] || '未知'
}

// 高校参与状态类型
const getUniversityStatusType = (status) => {
  const typeMap = {
    'accepted': 'success',
    'pending': 'warning',
    'rejected': 'danger'
  }
  return typeMap[status] || 'info'
}

// 高校参与状态文本
const getUniversityStatusText = (status) => {
  const statusMap = {
    'accepted': '已参加',
    'pending': '待确认',
    'rejected': '已拒绝'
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
    case 'accept':
      acceptInvitation(lecture)
      break
    case 'reject':
      rejectInvitation(lecture)
      break
    case 'delete':
      deleteLecture(lecture)
      break
  }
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

// 创建咨询会表单数据
const consultationForm = reactive({
  title: '',
  description: '',
  contactPerson: '',
  contactPhone: '',
  startTime: '', // 活动开始时间
  deadline: '', // 报名截止时间
  important: false,
  invitedUniversities: [] // 邀请的高校列表
})

// 邀请高校表单数据
const inviteForm = reactive({
  selectedUniversities: [] // 选中的要邀请的高校ID列表
})

// 发送邀请状态
const sendingInvitations = ref(false)

// 创建咨询会对话框状态
const showCreateDialog = ref(false)
const creatingConsultation = ref(false)
const consultationFormRef = ref(null)

// 管理高校对话框状态
const showManageUniversitiesDialog = ref(false)
const currentConsultation = ref(null)

// 咨询会类型选项
const consultationTypes = [
  { label: '招生政策解读', value: 'admission_policy' },
  { label: '专业介绍', value: 'major_introduction' },
  { label: '校园开放日', value: 'campus_open_day' },
  { label: '在线答疑', value: 'online_qa' },
  { label: '录取指导', value: 'admission_guidance' },
  { label: '其他', value: 'other' }
]

// 平台选项
const platformOptions = [
  '腾讯会议', '钉钉', 'Zoom', '微信视频', '其他平台'
]

// 时长选项
const durationOptions = [
  '1小时', '1.5小时', '2小时', '2.5小时', '3小时', '其他时长'
]

// 表单验证规则
const consultationRules = {
  title: [
    { required: true, message: '请输入咨询会标题', trigger: 'blur' },
    { min: 2, max: 50, message: '标题长度在 2 到 50 个字符', trigger: 'blur' }
  ],
  contactPerson: [
    { required: true, message: '请输入联系人姓名', trigger: 'blur' }
  ],
  contactPhone: [
    { required: true, message: '请输入联系电话', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$|^\d{3,4}-\d{7,8}$/, message: '请输入正确的手机号或座机号', trigger: 'blur' }
  ],
  startTime: [
    { required: true, message: '请选择活动开始时间', trigger: 'change' }
  ],
  deadline: [
    { required: true, message: '请选择报名截止时间', trigger: 'change' },
    {
      validator: (rule, value, callback) => {
        if (value && consultationForm.startTime) {
          const deadlineTime = new Date(value).getTime()
          const startTime = new Date(consultationForm.startTime).getTime()
          if (deadlineTime >= startTime) {
            callback(new Error('报名截止时间必须早于活动开始时间'))
          } else {
            callback()
          }
        } else {
          callback()
        }
      },
      trigger: 'change'
    }
  ]
}

// 禁用过去的日期
const disabledDate = (time) => {
  return time.getTime() < Date.now() - 8.64e7 // 禁用今天之前的日期
}

// 创建咨询会
const createConsultation = () => {
  // 重置表单
  Object.assign(consultationForm, {
    title: '',
    description: '',
    contactPerson: '',
    contactPhone: '',
    startTime: '',
    deadline: '',
    important: false,
    invitedUniversities: []
  })

  showCreateDialog.value = true
}

// 提交创建咨询会
const submitConsultation = async () => {
  // 表单验证
  try {
    await consultationFormRef.value.validate()
  } catch (error) {
    ElMessage.warning('请完善表单信息')
    return
  }

  creatingConsultation.value = true

  try {
    // 检查中学信息是否已加载
    if (!schoolInfo.value) {
      console.error('schoolInfo.value 为 null 或 undefined')
      console.error('userStore.schoolId:', userStore.schoolId)
      ElMessage.error('未获取到中学信息，请刷新页面重试')
      creatingConsultation.value = false
      return
    }

    // 检查 schoolName 是否存在
    if (!schoolInfo.value.name) {
      console.error('schoolInfo.value:', JSON.stringify(schoolInfo.value, null, 2))
      ElMessage.error('中学名称缺失，请完善中学信息后重试')
      creatingConsultation.value = false
      return
    }

    // 准备提交到后端的数据
    const lectureData = {
      lectureTheme: consultationForm.title.trim(),
      startTime: consultationForm.startTime,
      endTime: consultationForm.deadline, // 使用截止时间作为结束时间
      schoolName: schoolInfo.value.name, // 从 getSchool 返回的 name 字段获取学校名称
      schoolLogo: schoolInfo.value.logo || '', // 从 logo 字段获取学校 logo
      city: schoolInfo.value.city || '',
      schoolType: '', // getSchool 返回对象中没有此字段
      nature: '', // getSchool 返回对象中没有此字段
      level: schoolInfo.value.level || '',
      status: 'signing', // 报名中状态
      remark: consultationForm.description.trim()
      // 注意：邀请高校的信息暂时不传到后端
    }

    console.log('schoolInfo 完整信息:', JSON.stringify(schoolInfo.value, null, 2))
    console.log('准备提交咨询会数据:', JSON.stringify(lectureData, null, 2))

    // 调用后端API创建咨询会
    const res = await addLecture(lectureData)

    if (res.code === 200) {
      // 获取新创建的咨询会ID
      const newLectureId = res.data

      // 向邀请的高校批量发送消息
      if (consultationForm.invitedUniversities.length > 0) {
        try {
          // 准备批量消息的公共部分
          const messageData = {
            title: `邀请参加高校咨询会：${consultationForm.title.trim()}`,
            content: `${schoolInfo.value.name} 邀请您参加高校咨询会\n\n主题：${consultationForm.title.trim()}\n时间：${consultationForm.startTime}\n报名截止：${consultationForm.deadline}\n描述：${consultationForm.description.trim() || '暂无描述'}`,
            type: '1', // 消息类型：咨询会邀请
            important: consultationForm.important ? '1' : '0', // 是否重要
            fromUser: schoolInfo.value.name, // 发送者：中学名称
            lectureId: newLectureId, // 咨询会ID
            recipients: [] // 接收者列表
          }

          // 构建接收者列表
          for (const univId of consultationForm.invitedUniversities) {
            const university = universityList.value.find(u => u.id === univId)
            if (university) {
              messageData.recipients.push({
                toName: university.schoolName || university.name, // 高校名称
                toDept: '0' // 接收用户类型：0高校
              })
            } else {
              console.warn(`未找到高校ID为 ${univId} 的高校信息`)
            }
          }

          // 批量发送消息
          if (messageData.recipients.length > 0) {
            const messageRes = await batchMessage(messageData)
            if (messageRes.code === 200) {
              console.log(`成功向 ${messageData.recipients.length} 所高校发送邀请消息`)
            } else {
              console.error(`批量发送邀请消息失败:`, messageRes.msg)
            }
          }
        } catch (error) {
          console.error(`批量发送邀请消息时出错:`, error)
        }
      }

      // 根据邀请的高校ID获取高校详细信息（仅用于本地显示）
      const invitedUniversityDetails = consultationForm.invitedUniversities.map(univId => {
        const university = universityList.value.find(u => u.id === univId)
        return {
          id: university.id,
          name: university.schoolName || university.name,
          logo: university.badge || '',
          status: 'pending' // 初始状态为待确认
        }
      })

      // 创建新的咨询活动（仅用于前端显示）
      const newConsultation = {
        id: res.data || Date.now(), // 使用后端返回的ID，如果没有则使用时间戳
        title: consultationForm.title.trim(),
        universityName: '待定高校',
        universityLogo: '',
        type: 'other',
        description: consultationForm.description.trim(),
        date: consultationForm.startTime ? consultationForm.startTime.split(' ')[0] : new Date().toISOString().split('T')[0],
        time: consultationForm.startTime ? consultationForm.startTime.split(' ')[1].substring(0, 5) : '14:00',
        duration: '2小时',
        platform: '待定平台',
        status: 'signing',
        viewCount: 0,
        lecturer: null,
        lecturerTitle: '',
        materials: [],
        contactPerson: consultationForm.contactPerson.trim(),
        contactPhone: consultationForm.contactPhone.trim(),
        startTime: consultationForm.startTime,
        deadline: consultationForm.deadline,
        important: consultationForm.important,
        participatingUniversities: invitedUniversityDetails,
        createTime: new Date().toISOString()
      }

      // 同时添加到举办的咨询会列表
      const newHostedConsultation = {
        id: newConsultation.id,
        title: newConsultation.title,
        date: newConsultation.date,
        time: newConsultation.time,
        location: '待定地点',
        status: 'signing',
        participatingUniversities: invitedUniversityDetails,
        startTime: consultationForm.startTime,
        deadline: consultationForm.deadline,
        createTime: newConsultation.createTime
      }

      // 添加到咨询活动列表
      consultationActivities.value.unshift(newConsultation)
      // 添加到举办的咨询会列表
      hostedConsultations.value.unshift(newHostedConsultation)

      creatingConsultation.value = false
      showCreateDialog.value = false

      // 根据邀请的高校数量显示不同的成功消息
      const inviteCount = consultationForm.invitedUniversities.length
      if (inviteCount > 0) {
        ElMessage.success(`高校咨询会创建成功！已向 ${inviteCount} 所高校发送邀请`)
      } else {
        ElMessage.success('高校咨询会创建成功！')
      }
    } else {
      ElMessage.error(res.msg || '创建咨询会失败')
      creatingConsultation.value = false
    }
  } catch (error) {
    console.error('创建咨询会失败:', error)
    ElMessage.error('创建咨询会失败，请稍后重试')
    creatingConsultation.value = false
  }
}

// 取消创建
const cancelCreateConsultation = () => {
  showCreateDialog.value = false
  // 重置表单验证状态
  if (consultationFormRef.value) {
    consultationFormRef.value.clearValidate()
  }
}

// 打开管理高校对话框
const openManageUniversitiesDialog = async (consultation) => {
  currentConsultation.value = consultation
  showManageUniversitiesDialog.value = true

  // 重置邀请表单
  inviteForm.selectedUniversities = []

  // 如果高校列表未加载，则加载高校列表
  if (universityList.value.length === 0) {
    await loadUniversityList()
  }
}

// 关闭管理高校对话框
const closeManageUniversitiesDialog = () => {
  showManageUniversitiesDialog.value = false
  currentConsultation.value = null
  inviteForm.selectedUniversities = []
}

// 判断高校是否已经被邀请
const isUniversityInvited = (universityId) => {
  if (!currentConsultation.value || !currentConsultation.value.participatingUniversities) {
    return false
  }
  return currentConsultation.value.participatingUniversities.some(u => u.id === universityId)
}

// 发送邀请
const sendInvitations = async () => {
  if (inviteForm.selectedUniversities.length === 0) {
    ElMessage.warning('请选择要邀请的高校')
    return
  }

  if (!schoolInfo.value) {
    ElMessage.error('中学信息未加载，请稍后重试')
    return
  }

  try {
    sendingInvitations.value = true

    // 准备批量消息数据
    const messageData = {
      title: `邀请参加高校咨询会：${currentConsultation.value.title}`,
      content: `${schoolInfo.value.name} 邀请您参加高校咨询会\n\n主题：${currentConsultation.value.title}\n时间：${currentConsultation.value.date} ${currentConsultation.value.time}\n地点：${currentConsultation.value.location || '待定'}\n状态：${getConsultationStatusText(currentConsultation.value.status)}`,
      type: '1',
      important: '0',
      fromUser: schoolInfo.value.name,
      lectureId: currentConsultation.value.id,
      recipients: []
    }

    // 遍历选中的高校ID，添加到recipients数组
    for (const univId of inviteForm.selectedUniversities) {
      const university = universityList.value.find(u => u.id === univId)
      if (university) {
        messageData.recipients.push({
          toDept: '0', // 高校
          toName: university.schoolName || university.name
        })
      }
    }

    console.log('准备发送邀请消息，recipients数量:', messageData.recipients.length)

    // 批量发送消息
    if (messageData.recipients.length > 0) {
      const messageRes = await batchMessage(messageData)
      if (messageRes.code === 200) {
        console.log(`成功向 ${messageData.recipients.length} 所高校发送邀请消息`)

        // 将新邀请的高校添加到当前咨询会的参加高校列表
        const newInvitedUniversities = inviteForm.selectedUniversities.map(univId => {
          const university = universityList.value.find(u => u.id === univId)
          return {
            id: university.id,
            name: university.schoolName || university.name,
            logo: university.badge || '',
            status: 'pending' // 初始状态为待确认
          }
        })

        // 更新当前咨询会的参加高校列表
        if (currentConsultation.value.participatingUniversities) {
          currentConsultation.value.participatingUniversities.push(...newInvitedUniversities)
        } else {
          currentConsultation.value.participatingUniversities = newInvitedUniversities
        }

        // 清空选择
        inviteForm.selectedUniversities = []

        ElMessage.success(`成功邀请 ${newInvitedUniversities.length} 所高校参加咨询会`)
      } else {
        console.error(`批量发送邀请消息失败:`, messageRes.msg)
        ElMessage.error(`发送邀请失败：${messageRes.msg || '未知错误'}`)
      }
    }
  } catch (error) {
    console.error(`发送邀请消息时出错:`, error)
    ElMessage.error('发送邀请失败，请稍后重试')
  } finally {
    sendingInvitations.value = false
  }
}

// 移出高校
const removeUniversity = (university) => {
  ElMessageBox.confirm(
    `确定要将"${university.name}"移出该咨询会吗？移出后，该高校将无法参加此咨询会。`,
    '确认移出',
    {
      confirmButtonText: '确定移出',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    // 从当前咨询会的参加高校列表中移除该高校
    if (currentConsultation.value && currentConsultation.value.participatingUniversities) {
      const index = currentConsultation.value.participatingUniversities.findIndex(
        u => u.id === university.id
      )
      if (index > -1) {
        currentConsultation.value.participatingUniversities.splice(index, 1)
        ElMessage.success(`已将"${university.name}"移出咨询会`)
      }
    }
  }).catch(() => {
    // 用户取消
  })
}

// 页面加载时初始化数据
const initData = () => {
  // 加载咨询活动数据
  loadConsultationActivities()
  // 加载高校列表（异步加载，不阻塞页面）
  // loadUniversityList()
  // 加载中学信息
  loadSchoolInfo()
}

// 加载中学信息
const loadSchoolInfo = async () => {
  if (userStore.schoolId) {
    try {
      const res = await getSchool(userStore.schoolId)
      if (res.code === 200 && res.data) {
        schoolInfo.value = res.data
        console.log('中学信息加载成功:', schoolInfo.value)
      }
    } catch (error) {
      console.error('加载中学信息失败:', error)
    }
  }
}

// 监听对话框打开时再加载高校列表
watch(showCreateDialog, (newVal) => {
  if (newVal && universityList.value.length === 0) {
    loadUniversityList()
  }
})

// 加载高校列表
const loadUniversityList = async () => {
  try {
    loadingUniversities.value = true
    const res = await getAllUniversityInfo()
    universityList.value = res.data || []
    filteredUniversityList.value = res.data || []
    console.log('高校列表加载成功，共', universityList.value.length, '所高校')
  } catch (error) {
    console.error('加载高校列表失败:', error)
    ElMessage.error('加载高校列表失败，请稍后重试')
    universityList.value = []
    filteredUniversityList.value = []
  } finally {
    loadingUniversities.value = false
  }
}

// 搜索高校方法（远程搜索）
const searchUniversities = (query) => {
  if (query !== '') {
    loadingUniversities.value = true
    // 从完整的高校列表中过滤
    filteredUniversityList.value = universityList.value.filter(university => {
      const name = university.schoolName || university.name || ''
      return name.toLowerCase().includes(query.toLowerCase())
    })
    setTimeout(() => {
      loadingUniversities.value = false
    }, 300)
  } else {
    // 如果查询为空，显示完整列表
    filteredUniversityList.value = universityList.value
  }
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

/* 举办的咨询会列表 */
.hosted-consultation-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(500px, 1fr));
  gap: 20px;
}

.hosted-consultation-card {
  transition: all 0.3s ease;
}

.hosted-consultation-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.consultation-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
}

.consultation-info {
  flex: 1;
  min-width: 0;
}

.consultation-title-row {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 12px;
}

.consultation-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0;
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.consultation-meta {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-wrap: wrap;
}

.consultation-date,
.consultation-time,
.consultation-location {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 13px;
  color: #606266;
}

.consultation-actions {
  flex-shrink: 0;
}

/* 操作按钮组样式 */
.action-buttons-group {
  display: flex;
  gap: 8px;
}

/* 管理高校对话框样式 */
.manage-universities-content {
  padding: 8px 0;
}

.consultation-summary {
  margin-bottom: 20px;
}

.divider-title {
  font-size: 14px;
  font-weight: 600;
  color: #303133;
}

.universities-list {
  max-height: 400px;
  overflow-y: auto;
  padding: 8px 0;
}

.university-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px;
  border-radius: 8px;
  margin-bottom: 12px;
  background: #f5f7fa;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.university-item:hover {
  background: #ecf5ff;
  border-color: #409eff;
  box-shadow: 0 2px 8px rgba(64, 158, 255, 0.15);
}

.university-item-info {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
  min-width: 0;
}

.university-details {
  flex: 1;
  min-width: 0;
}

.university-name-row {
  display: flex;
  align-items: center;
  gap: 8px;
}

.university-name {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
}

.university-item-actions {
  flex-shrink: 0;
}

/* 邀请区域样式 */
.invite-section {
  padding: 16px;
  background: #fafafa;
  border-radius: 8px;
  margin-top: 16px;
}

.invite-section :deep(.el-form-item) {
  margin-bottom: 0;
}

.invite-section :deep(.el-select) {
  width: 100%;
}

/* 高校下拉菜单样式 */
.university-dropdown-item {
  display: flex;
  align-items: center;
  gap: 8px;
  width: 100%;
  padding: 4px 0;
}

.university-dropdown-item .el-avatar {
  flex-shrink: 0;
}

.university-dropdown-item .university-name {
  flex: 1;
  font-size: 14px;
  color: #303133;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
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
.materials-section {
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

  .hosted-consultation-list {
    grid-template-columns: 1fr;
  }

  .consultation-header {
    flex-direction: column;
    gap: 12px;
  }

  .consultation-actions {
    width: 100%;
  }

  .consultation-actions .el-button {
    width: 100%;
  }

  .action-buttons-group {
    flex-direction: column;
    width: 100%;
  }

  .action-buttons-group .el-button {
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

  /* 管理高校对话框响应式 */
  .university-item {
    flex-direction: column;
    align-items: stretch;
    gap: 12px;
  }

  .university-item-actions {
    width: 100%;
  }

  .university-item-actions .el-button {
    width: 100%;
  }
}

/* 滚动条样式 */
.messages-list::-webkit-scrollbar,
.lecturer-list::-webkit-scrollbar,
.universities-list::-webkit-scrollbar {
  width: 6px;
}

.messages-list::-webkit-scrollbar-track,
.lecturer-list::-webkit-scrollbar-track,
.universities-list::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb,
.lecturer-list::-webkit-scrollbar-thumb,
.universities-list::-webkit-scrollbar-thumb {
  background: #c0c4cc;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb:hover,
.lecturer-list::-webkit-scrollbar-thumb:hover,
.universities-list::-webkit-scrollbar-thumb:hover {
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