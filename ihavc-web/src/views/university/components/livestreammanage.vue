<template>
  <div class="livestream-manage">
    <!-- 页面标题 -->

    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
        <el-button
          type="primary"
          :icon="Plus"
          @click="showCreateDialog = true"
        >
          创建直播
        </el-button>
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索直播"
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
          style="width: 150px; margin-left: 10px"
          clearable
        >
          <el-option label="全部" value="" />
          <el-option label="直播中" value="live" />
          <el-option label="即将开始" value="upcoming" />
          <el-option label="已结束" value="ended" />
        </el-select>
      </div>
    </div>

    <!-- 消息显示栏 -->
<!--    <div class="messages-section">-->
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
<!--      -->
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
<!--            </div>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->

    <!-- 直播列表 -->
    <el-card class="list-container">
      <el-table
        :data="filteredStreams"
        style="width: 100%"
        empty-text="暂无直播数据"
        v-loading="loading"
        :default-sort="{ prop: 'createTime', order: 'descending' }"
      >
        <el-table-column label="直播封面" width="120">
          <template #default="{ row }">
            <div class="cover-cell">
              <img
                :src="row.coverImage || '/default-stream-cover.jpg'"
                :alt="row.title"
                class="cover-image"
              />
            </div>
          </template>
        </el-table-column>
        
        <el-table-column label="直播信息" min-width="300">
          <template #default="{ row }">
            <div class="stream-info">
              <div class="stream-title-row">
                <h4 class="stream-title">{{ row.title }}</h4>
                <el-tag 
                  :type="getStatusTagType(row.status)" 
                  size="small"
                  class="status-tag"
                >
                  {{ getStatusText(row.status) }}
                </el-tag>
              </div>
              <p class="stream-description">{{ row.description }}</p>
              <div class="stream-meta">
                <div class="meta-item">
                  <el-icon><Calendar /></el-icon>
                  <span>{{ formatDateTime(row.startTime) }}</span>
                </div>
                <div class="meta-item">
                  <el-icon><User /></el-icon>
                  <span>{{ row.viewerCount || 0 }} 观看</span>
                </div>
                <div class="meta-item">
                  <el-icon><CollectionTag /></el-icon>
                  <span>{{ getTypeText(row.type) }}</span>
                </div>
              </div>
              <!-- 负责人信息 -->
              <div class="stream-manager" v-if="row.manager">
                <div class="manager-info">
                  <el-avatar :size="20">{{ row.manager.name.charAt(0) }}</el-avatar>
                  <span class="manager-name">{{ row.manager.name }}</span>
                  <el-tag size="small" type="info">{{ row.manager.position }}</el-tag>
                </div>
              </div>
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
        
        <el-table-column label="观看人数" width="120" align="center">
          <template #default="{ row }">
            <div class="viewer-count">
              <span class="count-number">{{ row.viewerCount || 0 }}</span>
              <span class="count-label">人</span>
            </div>
          </template>
        </el-table-column>
        
        <el-table-column label="操作" width="200" align="center" fixed="right">
          <template #default="{ row }">
            <div class="stream-actions">
              <el-button
                type="primary"
                :icon="VideoPlay"
                @click="enterLivestream(row)"
                v-if="row.status === 'live'"
                size="small"
              >
                进入直播
              </el-button>
              <div class="horizontal-buttons">
                <el-button
                  type="success"
                  :icon="Edit"
                  @click="editStream(row)"
                  size="small"
                >
                  编辑
                </el-button>
                <el-button
                  type="danger"
                  :icon="Delete"
                  @click="deleteStream(row)"
                  size="small"
                >
                  删除
                </el-button>
              </div>
            </div>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredStreams.length === 0 && !loading"
      description="暂无直播数据"
      :image-size="200"
    >
      <el-button type="primary" @click="showCreateDialog = true">
        创建第一个直播
      </el-button>
    </el-empty>

    <!-- 创建/编辑直播对话框 -->
    <el-dialog
      v-model="showCreateDialog"
      :title="editingStream ? '编辑直播' : '创建直播'"
      width="600px"
      @closed="resetForm"
    >
      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-width="100px"
      >
        <el-form-item label="直播标题" prop="title">
          <el-input
            v-model="form.title"
            placeholder="请输入直播标题"
            maxlength="50"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="直播描述" prop="description">
          <el-input
            v-model="form.description"
            type="textarea"
            :rows="3"
            placeholder="请输入直播描述"
            maxlength="200"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="开始时间" prop="startTime">
          <el-date-picker
            v-model="form.startTime"
            type="datetime"
            placeholder="选择开始时间"
            format="YYYY-MM-DD HH:mm:ss"
            value-format="YYYY-MM-DD HH:mm:ss"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="预计时长" prop="duration">
          <el-input-number
            v-model="form.duration"
            :min="15"
            :max="480"
            :step="15"
            placeholder="分钟"
            style="width: 100%"
          />
          <span class="form-tip">预计直播时长（分钟）</span>
        </el-form-item>

        <el-form-item label="封面图片" prop="coverImage">
          <el-upload
            class="cover-uploader"
            action="#"
            :show-file-list="false"
            :auto-upload="false"
            :on-change="handleCoverChange"
          >
            <img
              v-if="form.coverImage"
              :src="form.coverImage"
              class="cover-preview"
            />
            <el-icon v-else class="cover-uploader-icon"><Plus /></el-icon>
          </el-upload>
          <div class="form-tip">建议尺寸 1280x720，支持 JPG、PNG 格式</div>
        </el-form-item>

        <el-form-item label="直播类型" prop="type">
          <el-select v-model="form.type" placeholder="请选择直播类型" style="width: 100%">
            <el-option label="招生政策解读" value="policy" />
            <el-option label="专业介绍" value="major" />
            <el-option label="校园风光" value="campus" />
            <el-option label="就业指导" value="career" />
            <el-option label="在线答疑" value="qa" />
          </el-select>
        </el-form-item>

        <el-form-item label="直播负责人" prop="manager">
          <el-input
            v-model="selectedManagerName"
            placeholder="请选择直播负责人"
            readonly
            style="cursor: pointer"
            @click="showManagerSelector = true"
          >
            <template #suffix>
              <el-icon style="cursor: pointer"><User /></el-icon>
            </template>
          </el-input>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showCreateDialog = false">取消</el-button>
          <el-button type="primary" @click="submitForm" :loading="submitting">
            {{ editingStream ? '更新' : '创建' }}
          </el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 负责人选择弹窗 -->
    <el-dialog
      v-model="showManagerSelector"
      title="选择直播负责人"
      width="800px"
      :close-on-click-modal="false"
    >
      <div class="manager-selector">
        <!-- 搜索框 -->
        <div class="search-section">
          <el-input
            v-model="managerSearchKeyword"
            placeholder="搜索负责人姓名、职位或学院"
            style="width: 100%"
            clearable
          >
            <template #prefix>
              <el-icon><Search /></el-icon>
            </template>
          </el-input>
        </div>

        <!-- 负责人列表 -->
        <div class="manager-list">
          <div
            v-for="manager in filteredManagers"
            :key="manager.id"
            class="manager-card"
            :class="{ 'selected': form.managerId === manager.id }"
            @click="selectManager(manager)"
          >
            <div class="manager-avatar">
              <el-avatar :size="50">{{ manager.name.charAt(0) }}</el-avatar>
            </div>
            <div class="manager-details">
              <h4 class="manager-name">{{ manager.name }}</h4>
              <p class="manager-position">{{ manager.position }}</p>
              <div class="manager-contact">
                <span class="contact-item">
                  <el-icon><OfficeBuilding /></el-icon>
                  {{ manager.college }}
                </span>
                <span class="contact-item">
                  <el-icon><Phone /></el-icon>
                  {{ manager.phone }}
                </span>
                <span class="contact-item">
                  <el-icon><Message /></el-icon>
                  {{ manager.email }}
                </span>
              </div>
            </div>
            <div class="manager-select">
              <el-icon v-if="form.managerId === manager.id" class="selected-icon"><Check /></el-icon>
            </div>
          </div>
        </div>

        <div v-if="filteredManagers.length === 0" class="empty-result">
          <el-empty description="未找到匹配的负责人" :image-size="120" />
        </div>
      </div>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showManagerSelector = false">取消</el-button>
          <el-button type="primary" @click="confirmManagerSelection" :disabled="!form.managerId">
            确定
          </el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Plus, Search, VideoPlay, Edit, Delete, Calendar, User,
  OfficeBuilding, Phone, Message, Check, CollectionTag, ChatDotRound, Refresh, Star
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 组件名称
defineOptions({
  name: 'LivestreamManage'
})

// 状态管理
const mockUserStore = useMockUserStore()
const router = useRouter()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('')
const showCreateDialog = ref(false)
const showManagerSelector = ref(false)
const editingStream = ref(null)
const submitting = ref(false)
const formRef = ref()
const managerSearchKeyword = ref('')
const selectedManagerName = ref('')
const loading = ref(false)

// 消息管理相关数据
const selectedMessages = ref([])
const isBatchMode = ref(false)
const messages = ref([
  {
    id: 1,
    title: '直播预约审核通知',
    content: '您的直播"2025年招生政策解读"已通过审核，请按时开始直播。',
    time: '2025-06-20 14:30',
    read: false,
    important: false,
    type: 'system'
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
    title: '新用户注册通知',
    content: '有5名新用户注册了您的学校，请及时查看并处理相关申请。',
    time: '2025-06-18 16:45',
    read: true,
    important: false,
    type: 'notice'
  },
  {
    id: 4,
    title: '直播数据统计报告',
    content: '您上个月的直播数据统计报告已生成，请及时查看。',
    time: '2025-06-17 10:20',
    read: false,
    important: false,
    type: 'report'
  }
])

// 直播间列表数据（模拟数据）
const livestreams = ref([
  {
    id: 1,
    title: '2025年招生政策解读',
    description: '详细解读2025年招生政策和录取要求',
    startTime: '2025-06-25 20:15:00',
    status: 'live',
    viewerCount: 23000,
    type: 'policy',
    coverImage: 'https://static-gkcx.gaokao.cn//upload/live/gkcx_1683698084_6108_thumb.jpg',
    manager: { id: 1, name: '张教授', position: '招生办主任' }
  },
  {
    id: 2,
    title: '计算机科学与技术专业介绍',
    description: '介绍计算机专业的课程设置和发展前景',
    startTime: '2025-06-26 19:00:00',
    status: 'upcoming',
    viewerCount: 0,
    type: 'major',
    coverImage: 'https://static-gkcx.gaokao.cn//upload/live/gkcx_1683698084_6108_thumb.jpg',
    manager: { id: 2, name: '李老师', position: '宣传部部长' }
  },
  {
    id: 3,
    title: '校园风光展示',
    description: '带您领略美丽的校园环境',
    startTime: '2025-06-24 15:00:00',
    status: 'ended',
    viewerCount: 18000,
    type: 'campus',
    coverImage: 'https://static-gkcx.gaokao.cn//upload/live/gkcx_1683698084_6108_thumb.jpg',
    manager: { id: 3, name: '王主任', position: '学生处处长' }
  }
])

// 可选负责人列表（模拟数据）
const availableManagers = ref([
  { id: 1, name: '张教授', position: '招生办主任', college: '招生办公室', phone: '010-82529666', email: 'zhang@peking.edu.cn' },
  { id: 2, name: '李老师', position: '宣传部部长', college: '宣传部', phone: '010-82753266', email: 'li@peking.edu.cn' },
  { id: 3, name: '王主任', position: '学生处处长', college: '学生工作部', phone: '010-62751201', email: 'wang@peking.edu.cn' },
  { id: 4, name: '陈教授', position: '信息科学技术学院院长', college: '信息科学技术学院', phone: '010-82529888', email: 'chen@peking.edu.cn' },
  { id: 5, name: '刘老师', position: '国际交流处处长', college: '国际交流部', phone: '010-62754401', email: 'liu@peking.edu.cn' },
  { id: 6, name: '赵教授', position: '光华管理学院院长', college: '光华管理学院', phone: '010-82753122', email: 'zhao@peking.edu.cn' },
  { id: 7, name: '孙博士', position: '教务处副处长', college: '教务部', phone: '010-62753000', email: 'sun@peking.edu.cn' },
  { id: 8, name: '周老师', position: '研究生院副院长', college: '研究生院', phone: '010-62753276', email: 'zhou@peking.edu.cn' }
])

// 表单数据
const form = reactive({
  title: '',
  description: '',
  startTime: '',
  duration: 60,
  coverImage: '',
  type: '',
  managerId: null
})

// 表单验证规则
const rules = {
  title: [
    { required: true, message: '请输入直播标题', trigger: 'blur' },
    { min: 5, max: 50, message: '标题长度在 5 到 50 个字符', trigger: 'blur' }
  ],
  description: [
    { required: true, message: '请输入直播描述', trigger: 'blur' },
    { min: 10, max: 200, message: '描述长度在 10 到 200 个字符', trigger: 'blur' }
  ],
  startTime: [
    { required: true, message: '请选择开始时间', trigger: 'change' }
  ],
  duration: [
    { required: true, message: '请输入预计时长', trigger: 'blur' }
  ],
  type: [
    { required: true, message: '请选择直播类型', trigger: 'change' }
  ]
}

// 计算属性
const filteredStreams = computed(() => {
  let filtered = livestreams.value

  // 关键词搜索
  if (searchKeyword.value) {
    filtered = filtered.filter(stream =>
      stream.title.includes(searchKeyword.value) ||
      stream.description.includes(searchKeyword.value)
    )
  }

  // 状态筛选
  if (statusFilter.value) {
    filtered = filtered.filter(stream => stream.status === statusFilter.value)
  }

  return filtered
})

const filteredManagers = computed(() => {
  if (!managerSearchKeyword.value) {
    return availableManagers.value
  }

  const keyword = managerSearchKeyword.value.toLowerCase()
  return availableManagers.value.filter(manager =>
    manager.name.toLowerCase().includes(keyword) ||
    manager.position.toLowerCase().includes(keyword) ||
    manager.college.toLowerCase().includes(keyword)
  )
})

// 方法
const getStatusText = (status) => {
  const statusMap = {
    'live': '直播中',
    'upcoming': '即将开始',
    'ended': '已结束'
  }
  return statusMap[status] || '未知'
}

const getStatusTagType = (status) => {
  const typeMap = {
    'live': 'danger',
    'upcoming': 'warning',
    'ended': 'info'
  }
  return typeMap[status] || 'info'
}

const getTypeText = (type) => {
  const typeMap = {
    'policy': '招生政策解读',
    'major': '专业介绍',
    'campus': '校园风光',
    'career': '就业指导',
    'qa': '在线答疑'
  }
  return typeMap[type] || '其他'
}

const formatDateTime = (dateTime) => {
  if (!dateTime) return ''
  return new Date(dateTime).toLocaleString('zh-CN')
}

const enterLivestream = (stream) => {
  ElMessage.success(`正在进入直播：${stream.title}`)

  // 根据用户学校信息找到对应的学校直播
  if (mockUserStore.universityInfo) {
    const universityName = mockUserStore.universityInfo.universityName

    // 导入streams数据
    import('@/data/streams.json').then(({ default: streamsData }) => {
      const universityStream = streamsData.streams.find(
        s => s.institution === universityName
      )

      if (universityStream) {
        // 跳转到对应学校的直播详情页
        const firstSession = universityStream.liveSessions[0]
        router.push({
          name: 'LiveStreamDetail',
          params: {
            id: `${universityStream.id}_${firstSession.sessionId}`
          }
        })
      } else {
        // 如果没找到对应学校，跳转到直播列表页
        router.push('/briefing')
      }
    }).catch(() => {
      // 如果加载失败，跳转到直播列表页
      router.push('/briefing')
    })
  } else {
    // 如果用户没有学校信息，跳转到直播列表页
    router.push('/briefing')
  }
}

// 负责人选择相关方法
const selectManager = (manager) => {
  form.managerId = manager.id
}

const confirmManagerSelection = () => {
  const selectedManager = availableManagers.value.find(m => m.id === form.managerId)
  if (selectedManager) {
    selectedManagerName.value = `${selectedManager.name} - ${selectedManager.position}`
  }
  showManagerSelector.value = false
}

const editStream = (stream) => {
  editingStream.value = stream
  Object.assign(form, {
    title: stream.title,
    description: stream.description,
    startTime: stream.startTime,
    duration: stream.duration || 60,
    coverImage: stream.coverImage,
    type: stream.type,
    managerId: stream.manager?.id || null
  })

  // 设置负责人名称显示
  if (stream.manager) {
    selectedManagerName.value = `${stream.manager.name} - ${stream.manager.position}`
  } else {
    selectedManagerName.value = ''
  }

  showCreateDialog.value = true
}

const deleteStream = (stream) => {
  ElMessageBox.confirm(
    `确定要删除直播"${stream.title}"吗？此操作不可恢复。`,
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    const index = livestreams.value.findIndex(item => item.id === stream.id)
    if (index > -1) {
      livestreams.value.splice(index, 1)
      ElMessage.success('直播已删除')
    }
  }).catch(() => {
    // 用户取消删除
  })
}

const handleCoverChange = (file) => {
  const reader = new FileReader()
  reader.onload = (e) => {
    form.coverImage = e.target.result
  }
  reader.readAsDataURL(file.raw)
}

const submitForm = async () => {
  if (!formRef.value) return

  try {
    await formRef.value.validate()
    submitting.value = true

    // 模拟API调用
    await new Promise(resolve => setTimeout(resolve, 1000))

    // 获取负责人信息
    const manager = form.managerId ? availableManagers.value.find(m => m.id === form.managerId) : null

    if (editingStream.value) {
      // 更新直播
      const index = livestreams.value.findIndex(item => item.id === editingStream.value.id)
      if (index > -1) {
        livestreams.value[index] = {
          ...livestreams.value[index],
          ...form,
          manager: manager
        }
      }
      ElMessage.success('直播更新成功')
    } else {
      // 创建新直播
      const newStream = {
        id: Date.now(),
        ...form,
        status: 'upcoming',
        viewerCount: 0,
        universityId: mockUserStore.universityInfo?.universityId,
        manager: manager
      }
      livestreams.value.unshift(newStream)
      ElMessage.success('直播创建成功')
    }

    showCreateDialog.value = false
  } catch (error) {
    console.error('表单验证失败:', error)
  } finally {
    submitting.value = false
  }
}

const resetForm = () => {
  editingStream.value = null
  Object.assign(form, {
    title: '',
    description: '',
    startTime: '',
    duration: 60,
    coverImage: '',
    type: '',
    managerId: null
  })
  selectedManagerName.value = ''
  managerSearchKeyword.value = ''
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

// 生命周期
onMounted(() => {
  // 初始化数据
  console.log('直播管理组件已加载')
})
</script>

<style scoped>
.livestream-manage {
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

/* 封面图片样式优化 */
.cover-cell {
  display: flex;
  justify-content: center;
  align-items: center;
}

.cover-image {
  width: 100px;
  height: 75px;
  border-radius: 10px;
  object-fit: cover;
  box-shadow: 0 3px 10px rgba(0, 0, 0, 0.12);
  transition: all 0.3s ease;
  max-width: 100%;
  height: auto;
}

.cover-image:hover {
  transform: scale(1.08);
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.2);
}

/* 封面图片上传器样式 */
.cover-uploader {
  width: 100%;
  max-width: 300px;
  height: 180px;
  border: 2px dashed #dcdfe6;
  border-radius: 8px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
}

.cover-uploader:hover {
  border-color: #409eff;
  background-color: #f5f7fa;
}

.cover-preview {
  width: 100%;
  height: 100%;
  object-fit: cover;
  border-radius: 6px;
  transition: all 0.3s ease;
}

.cover-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  transition: all 0.3s ease;
}

.cover-uploader:hover .cover-uploader-icon {
  color: #409eff;
  transform: scale(1.1);
}

/* 响应式图片自适应 */
@media (max-width: 768px) {
  .cover-image {
    width: 80px;
    height: 60px;
  }
  
  .cover-uploader {
    max-width: 100%;
    height: 150px;
  }
  
  .cover-preview {
    object-fit: contain;
  }
}

/* 高分辨率屏幕优化 */
@media (min-width: 1920px) {
  .cover-image {
    width: 120px;
    height: 90px;
  }
  
  .cover-uploader {
    max-width: 350px;
    height: 200px;
  }
}

/* 图片加载失败时的备用样式 */
.cover-image[src*="default"] {
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #8c939d;
  font-size: 12px;
  font-weight: 500;
}

.cover-image[src*="default"]::before {
  content: "暂无封面";
}

/* 图片懒加载优化 */
.cover-image {
  opacity: 0;
  animation: fadeIn 0.5s ease forwards;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: scale(0.95);
  }
  to {
    opacity: 1;
    transform: scale(1);
  }
}

/* 图片加载错误处理 */
.cover-image:error {
  background: #f5f7fa;
  border: 1px solid #e4e7ed;
}

.cover-image:error::after {
  content: "图片加载失败";
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  color: #c0c4cc;
  font-size: 12px;
}

.stream-info {
  padding: 12px 0;
}

.stream-title-row {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 12px;
}

.stream-title {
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

.stream-description {
  margin: 0 0 16px 0;
  font-size: 15px;
  color: #666;
  line-height: 1.6;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.stream-meta {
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
  color: #999;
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

.status-indicator.live .status-dot {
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

/* 观看人数样式优化 */
.viewer-count {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  padding: 12px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  border-radius: 10px;
  transition: all 0.3s ease;
}

.viewer-count:hover {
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
.stream-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  justify-content: center;
}

.horizontal-buttons {
  display: flex;
  gap: 8px;
  justify-content: center;
}

.stream-actions .el-button {
  flex: 1;
  min-width: 70px;
  border-radius: 8px;
  font-weight: 500;
  transition: all 0.3s ease;
  border: none;
  font-size: 13px;
}

.stream-actions .el-button--primary {
  background: linear-gradient(135deg, #FF7800 0%, #FF9C33 100%);
  box-shadow: 0 3px 8px rgba(255, 120, 0, 0.3);
  min-width: 100px;
  padding: 10px 16px;
  font-size: 14px;
  white-space: nowrap;
}

.stream-actions .el-button--primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(255, 120, 0, 0.4);
}

.stream-actions .el-button--success {
  background: linear-gradient(135deg, #67C23A 0%, #85ce61 100%);
  box-shadow: 0 3px 8px rgba(103, 194, 58, 0.3);
}

.stream-actions .el-button--success:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(103, 194, 58, 0.4);
}

.stream-actions .el-button--danger {
  background: linear-gradient(135deg, #F56C6C 0%, #f78989 100%);
  box-shadow: 0 3px 8px rgba(245, 108, 108, 0.3);
}

.stream-actions .el-button--danger:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(245, 108, 108, 0.4);
}

/* 负责人信息样式优化 */
.stream-manager {
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #f0f0f0;
}

.manager-info {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 16px;
  background: #f8f9fa;
  border-radius: 8px;
  transition: all 0.3s ease;
}

.manager-info:hover {
  background: #e9ecef;
  transform: translateX(2px);
}

.manager-name {
  font-size: 14px;
  color: #333;
  font-weight: 500;
}

.manager-info .el-tag {
  font-size: 12px;
  border-radius: 12px;
  padding: 2px 8px;
}

/* 状态标签样式优化 */
.status-tag.el-tag--danger {
  background: linear-gradient(135deg, #fff5f0 0%, #fff 100%);
  border: 1px solid #FF7800;
  color: #FF7800;
  font-weight: 500;
}

.status-tag.el-tag--warning {
  background: linear-gradient(135deg, #fdf6ec 0%, #fff 100%);
  border: 1px solid #e6a23c;
  color: #e6a23c;
  font-weight: 500;
}

.status-tag.el-tag--info {
  background: linear-gradient(135deg, #f4f4f5 0%, #fff 100%);
  border: 1px solid #909399;
  color: #909399;
  font-weight: 500;
}

/* 空状态样式优化 */
.el-empty {
  margin: 60px 0;
}

.el-empty__image {
  width: 240px;
  height: 240px;
}

.el-empty__description {
  font-size: 18px;
  color: #666;
  margin: 20px 0;
}

/* 加载状态样式 */
.el-loading-mask {
  border-radius: 16px;
}

/* 响应式设计优化 */
@media (max-width: 768px) {
  .livestream-manage {
    padding: 16px;
  }
  
  .toolbar {
    flex-direction: column;
    gap: 20px;
    padding: 20px;
  }

  .toolbar-left,
  .toolbar-right {
    width: 100%;
  }

  .toolbar-right {
    flex-direction: column;
    gap: 16px;
  }

  .stream-title-row {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }

  .stream-meta {
    flex-direction: column;
    gap: 12px;
    align-items: flex-start;
  }

  .stream-actions {
    flex-direction: column;
    gap: 8px;
  }

  .stream-actions .el-button {
    min-width: auto;
    width: 100%;
  }

  .cover-image {
    width: 80px;
    height: 60px;
  }

  .status-indicator,
  .viewer-count {
    padding: 10px;
  }

  .count-number {
    font-size: 20px;
  }
}

/* 滚动条样式优化 */
.el-table__body-wrapper::-webkit-scrollbar {
  width: 8px;
  height: 8px;
}

.el-table__body-wrapper::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 4px;
}

.el-table__body-wrapper::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 4px;
}

.el-table__body-wrapper::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

/* 动画效果增强 */
.el-table tr {
  transition: all 0.3s ease;
}

.el-table tr:hover {
  transform: translateY(-1px);
  box-shadow: 0 3px 12px rgba(0, 0, 0, 0.1);
}

/* 渐变边框效果 */
.list-container::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #FF7800, #FF9C33, #FF7800);
  background-size: 200% 100%;
  animation: gradientMove 3s ease infinite;
}

@keyframes gradientMove {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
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
  margin: 0;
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


