<template>
  <div class="livestream-manage">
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
          <el-option label="直播中" value="live" />
          <el-option label="即将开始" value="upcoming" />
          <el-option label="已结束" value="ended" />
        </el-select>
      </div>
    </div>

    <!-- 直播间列表 -->
    <div class="livestream-list">
      <el-table
        :data="filteredStreams"
        style="width: 100%"
        :row-class-name="tableRowClassName"
        empty-text="暂无直播数据"
      >
        <el-table-column label="直播间信息" min-width="300">
          <template #default="scope">
            <div class="stream-info-cell">
              <div class="stream-cover">
                <img
                  :src="scope.row.coverImage || '/default-stream-cover.jpg'"
                  :alt="scope.row.title"
                  class="cover-image"
                />
                <div class="stream-status" :class="scope.row.status">
                  {{ getStatusText(scope.row.status) }}
                </div>
              </div>
              <div class="stream-details">
                <h4 class="stream-title">{{ scope.row.title }}</h4>
                <p class="stream-description">{{ scope.row.description }}</p>
                <div class="stream-meta">
                  <div class="meta-item">
                    <el-icon><Calendar /></el-icon>
                    <span>{{ formatDateTime(scope.row.startTime) }}</span>
                  </div>
                  <div class="meta-item">
                    <el-icon><User /></el-icon>
                    <span>{{ scope.row.viewerCount || 0 }} 观看</span>
                  </div>
                </div>
              </div>
            </div>
          </template>
        </el-table-column>
        
        <el-table-column label="直播类型" width="120">
          <template #default="scope">
            <el-tag :type="getTypeTagType(scope.row.type)">
              {{ getTypeText(scope.row.type) }}
            </el-tag>
          </template>
        </el-table-column>
        
        <el-table-column label="负责人" width="150">
          <template #default="scope">
            <div v-if="scope.row.manager" class="manager-info">
              <el-avatar :size="24">{{ scope.row.manager.name.charAt(0) }}</el-avatar>
              <span class="manager-name">{{ scope.row.manager.name }}</span>
            </div>
            <span v-else class="no-manager">未指派</span>
          </template>
        </el-table-column>
        
        <el-table-column label="操作" width="200" fixed="right">
          <template #default="scope">
            <el-button-group size="small">
              <el-button
                type="primary"
                :icon="VideoPlay"
                @click="enterLivestream(scope.row)"
                v-if="scope.row.status === 'live'"
              >
                进入直播
              </el-button>
              <el-button
                type="success"
                :icon="Edit"
                @click="editStream(scope.row)"
                v-hasPermi="['university:livestream:edit']"
              >
                编辑
              </el-button>
              <el-button
                type="danger"
                :icon="Delete"
                @click="deleteStream(scope.row)"
                v-hasPermi="['university:livestream:delete']"
              >
                删除
              </el-button>
            </el-button-group>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredStreams.length === 0"
      description="暂无直播数据"
      :image-size="200"
    >
      <el-button type="primary" @click="showCreateDialog = true" v-hasPermi="['university:livestream:create']">
        创建第一个直播
      </el-button>
    </el-empty>

    <!-- 创建/编辑直播间对话框 -->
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
  OfficeBuilding, Phone, Message, Check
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
    coverImage: 'https://static-gkcx.gaokao.cn//upload/live/gkcx_1683698084_6108_thumb.jpg'
  },
  {
    id: 2,
    title: '计算机科学与技术专业介绍',
    description: '介绍计算机专业的课程设置和发展前景',
    startTime: '2025-06-26 19:00:00',
    status: 'upcoming',
    viewerCount: 0,
    type: 'major',
    coverImage: 'https://static-gkcx.gaokao.cn//upload/live/gkcx_1683698084_6108_thumb.jpg'
  },
  {
    id: 3,
    title: '校园风光展示',
    description: '带您领略美丽的校园环境',
    startTime: '2025-06-24 15:00:00',
    status: 'ended',
    viewerCount: 18000,
    type: 'campus',
    coverImage: 'https://static-gkcx.gaokao.cn//upload/live/gkcx_1683698084_6108_thumb.jpg'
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

const getTypeTagType = (type) => {
  const typeMap = {
    'policy': 'primary',
    'major': 'success',
    'campus': 'warning',
    'career': 'info',
    'qa': 'danger'
  }
  return typeMap[type] || ''
}

const tableRowClassName = ({ row }) => {
  if (row.status === 'live') {
    return 'live-row'
  } else if (row.status === 'upcoming') {
    return 'upcoming-row'
  } else if (row.status === 'ended') {
    return 'ended-row'
  }
  return ''
}

const formatDateTime = (dateTime) => {
  if (!dateTime) return ''
  return new Date(dateTime).toLocaleString('zh-CN')
}

const enterLivestream = (stream) => {
  ElMessage.success(`正在进入直播间：${stream.title}`)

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
      ElMessage.success('直播间已删除')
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
      // 更新直播间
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
      // 创建新直播间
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

// 生命周期
onMounted(() => {
  // 初始化数据
  console.log('直播管理组件已加载')
})
</script>

<style scoped>
.livestream-manage {
  min-height: 500px;
  background: #f8f9fa;
  padding: 20px;
}

.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding: 20px;
  background: linear-gradient(135deg, #fff5f0 0%, #ffffff 100%);
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  border: 1px solid #ffe8d6;
}

.toolbar-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.livestream-list {
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
  overflow: hidden;
  border: 1px solid #f0f0f0;
}

.stream-info-cell {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 12px 0;
}

.stream-cover {
  position: relative;
  width: 140px;
  height: 90px;
  overflow: hidden;
  border-radius: 8px;
  flex-shrink: 0;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.cover-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.stream-cover:hover .cover-image {
  transform: scale(1.05);
}

.stream-status {
  position: absolute;
  top: 6px;
  right: 6px;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 11px;
  font-weight: 600;
  color: white;
  background: rgba(0, 0, 0, 0.8);
  backdrop-filter: blur(4px);
  letter-spacing: 0.5px;
}

.stream-status.live {
  background: linear-gradient(45deg, #ff4757, #ff6b81);
  box-shadow: 0 2px 4px rgba(255, 107, 129, 0.3);
}

.stream-status.upcoming {
  background: linear-gradient(45deg, #2e86de, #54a0ff);
  box-shadow: 0 2px 4px rgba(84, 160, 255, 0.3);
}

.stream-status.ended {
  background: linear-gradient(45deg, #57606f, #747d8c);
  box-shadow: 0 2px 4px rgba(116, 125, 140, 0.3);
}

.stream-details {
  flex: 1;
  min-width: 0;
}

.stream-title {
  margin: 0 0 6px 0;
  font-size: 15px;
  font-weight: 700;
  color: #2c3e50;
  line-height: 1.3;
  letter-spacing: -0.2px;
}

.stream-description {
  margin: 0 0 10px 0;
  font-size: 13px;
  color: #7f8c8d;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.stream-meta {
  display: flex;
  gap: 20px;
  font-size: 12px;
  color: #95a5a6;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-weight: 500;
}

.meta-item .el-icon {
  font-size: 14px;
  color: #FF7800;
}

.manager-info {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 12px;
  background: #f8f9fa;
  border-radius: 8px;
  border: 1px solid #e9ecef;
}

.manager-name {
  font-size: 13px;
  color: #2c3e50;
  font-weight: 600;
}

.no-manager {
  font-size: 13px;
  color: #adb5bd;
  font-style: italic;
  padding: 8px 12px;
  background: #f8f9fa;
  border-radius: 8px;
  border: 1px dashed #dee2e6;
}

/* 表格行样式 */
:deep(.live-row) {
  background: linear-gradient(90deg, #fff0f0 0%, #ffffff 100%) !important;
  border-left: 4px solid #ff4757;
}

:deep(.upcoming-row) {
  background: linear-gradient(90deg, #f0f8ff 0%, #ffffff 100%) !important;
  border-left: 4px solid #2e86de;
}

:deep(.ended-row) {
  background: linear-gradient(90deg, #f8f9fa 0%, #ffffff 100%) !important;
  border-left: 4px solid #57606f;
}

:deep(.el-table) {
  border-radius: 12px;
  overflow: hidden;
}

:deep(.el-table__header) {
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
}

:deep(.el-table__header th) {
  background: transparent !important;
  color: #2c3e50;
  font-weight: 700;
  font-size: 14px;
  border-bottom: 2px solid #dee2e6;
}

:deep(.el-table__row) {
  transition: all 0.3s ease;
  border-bottom: 1px solid #f1f3f4;
}

:deep(.el-table__row:hover) {
  background: linear-gradient(90deg, #f8f9fa 0%, #ffffff 100%) !important;
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

:deep(.el-table__cell) {
  padding: 16px 12px;
  border: none;
}

/* 按钮样式优化 */
:deep(.el-button-group .el-button) {
  border-radius: 6px !important;
  font-weight: 600;
  transition: all 0.3s ease;
}

:deep(.el-button--primary) {
  background: linear-gradient(45deg, #FF7800, #ff9337);
  border: none;
  box-shadow: 0 2px 6px rgba(255, 120, 0, 0.3);
}

:deep(.el-button--primary:hover) {
  background: linear-gradient(45deg, #E65C00, #ff7b00);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.4);
}

:deep(.el-button--success) {
  background: linear-gradient(45deg, #10ac84, #1dd1a1);
  border: none;
  box-shadow: 0 2px 6px rgba(16, 172, 132, 0.3);
}

:deep(.el-button--danger) {
  background: linear-gradient(45deg, #ee5a24, #ff9f43);
  border: none;
  box-shadow: 0 2px 6px rgba(238, 90, 36, 0.3);
}

/* 标签样式优化 */
:deep(.el-tag) {
  border: none;
  font-weight: 600;
  font-size: 12px;
  padding: 4px 10px;
  border-radius: 20px;
}

:deep(.el-tag--primary) {
  background: linear-gradient(45deg, #2e86de, #54a0ff);
  color: white;
}

:deep(.el-tag--success) {
  background: linear-gradient(45deg, #10ac84, #1dd1a1);
  color: white;
}

:deep(.el-tag--warning) {
  background: linear-gradient(45deg, #ff9f43, #ffbe76);
  color: white;
}

:deep(.el-tag--info) {
  background: linear-gradient(45deg, #57606f, #747d8c);
  color: white;
}

:deep(.el-tag--danger) {
  background: linear-gradient(45deg, #ff6b6b, #ff8e8e);
  color: white;
}

/* 输入框和选择器样式优化 */
:deep(.el-input__wrapper) {
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

:deep(.el-select .el-input__wrapper) {
  border-radius: 8px;
}

/* 空状态样式优化 */
:deep(.el-empty) {
  padding: 60px 0;
}

:deep(.el-empty__description) {
  color: #6c757d;
  font-size: 16px;
  margin-top: 16px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .livestream-manage {
    padding: 12px;
  }
  
  .toolbar {
    flex-direction: column;
    gap: 16px;
    padding: 16px;
  }
  
  .toolbar-right {
    width: 100%;
    justify-content: space-between;
  }
  
  .stream-info-cell {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }
  
  .stream-cover {
    width: 120px;
    height: 80px;
  }
  
  .stream-meta {
    flex-direction: column;
    gap: 8px;
  }
  
  :deep(.el-table__cell) {
    padding: 12px 8px;
  }
}

/* 动画效果 */
@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.livestream-list {
  animation: fadeInUp 0.6s ease-out;
}

/* 滚动条样式优化 */
:deep(.el-table__body-wrapper)::-webkit-scrollbar {
  width: 6px;
}

:deep(.el-table__body-wrapper)::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

:deep(.el-table__body-wrapper)::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

:deep(.el-table__body-wrapper)::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}
</style>


