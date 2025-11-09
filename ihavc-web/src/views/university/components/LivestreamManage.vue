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
          创建直播间
        </el-button>
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索直播间"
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
    <div class="livestream-grid">
      <div
        v-for="stream in filteredStreams"
        :key="stream.id"
        class="livestream-card"
      >
        <el-card class="stream-card" shadow="hover">
          <!-- 直播间封面 -->
          <div class="stream-cover">
            <img
              :src="stream.coverImage || '/default-stream-cover.jpg'"
              :alt="stream.title"
              class="cover-image"
            />
            <div class="stream-status" :class="stream.status">
              {{ getStatusText(stream.status) }}
            </div>
            <div class="stream-actions">
              <el-button-group size="small">
                <el-button
                  type="primary"
                  :icon="VideoPlay"
                  @click="enterLivestream(stream)"
                  v-if="stream.status === 'live'"
                >
                  进入直播
                </el-button>
                <el-button
                  type="success"
                  :icon="Edit"
                  @click="editStream(stream)"
                >
                  编辑
                </el-button>
                <el-button
                  type="danger"
                  :icon="Delete"
                  @click="deleteStream(stream)"
                >
                  删除
                </el-button>
              </el-button-group>
            </div>
          </div>

          <!-- 直播间信息 -->
          <div class="stream-info">
            <h3 class="stream-title">{{ stream.title }}</h3>
            <p class="stream-description">{{ stream.description }}</p>
            <div class="stream-meta">
              <div class="meta-item">
                <el-icon><Calendar /></el-icon>
                <span>{{ formatDateTime(stream.startTime) }}</span>
              </div>
              <div class="meta-item">
                <el-icon><User /></el-icon>
                <span>{{ stream.viewerCount || 0 }} 观看</span>
              </div>
            </div>
          </div>
        </el-card>
      </div>
    </div>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredStreams.length === 0"
      description="暂无直播间数据"
      :image-size="200"
    >
      <el-button type="primary" @click="showCreateDialog = true">
        创建第一个直播间
      </el-button>
    </el-empty>

    <!-- 创建/编辑直播间对话框 -->
    <el-dialog
      v-model="showCreateDialog"
      :title="editingStream ? '编辑直播间' : '创建直播间'"
      width="600px"
      @closed="resetForm"
    >
      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-width="100px"
      >
        <el-form-item label="直播间标题" prop="title">
          <el-input
            v-model="form.title"
            placeholder="请输入直播间标题"
            maxlength="50"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="直播间描述" prop="description">
          <el-input
            v-model="form.description"
            type="textarea"
            :rows="3"
            placeholder="请输入直播间描述"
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

        <el-form-item label="直播间类型" prop="type">
          <el-select v-model="form.type" placeholder="请选择直播间类型" style="width: 100%">
            <el-option label="招生政策解读" value="policy" />
            <el-option label="专业介绍" value="major" />
            <el-option label="校园风光" value="campus" />
            <el-option label="就业指导" value="career" />
            <el-option label="在线答疑" value="qa" />
          </el-select>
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
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Plus, Search, VideoPlay, Edit, Delete, Calendar, User
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 组件名称
defineOptions({
  name: 'LivestreamManage'
})

// 状态管理
const mockUserStore = useMockUserStore()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('')
const showCreateDialog = ref(false)
const editingStream = ref(null)
const submitting = ref(false)
const formRef = ref()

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

// 表单数据
const form = reactive({
  title: '',
  description: '',
  startTime: '',
  duration: 60,
  coverImage: '',
  type: ''
})

// 表单验证规则
const rules = {
  title: [
    { required: true, message: '请输入直播间标题', trigger: 'blur' },
    { min: 5, max: 50, message: '标题长度在 5 到 50 个字符', trigger: 'blur' }
  ],
  description: [
    { required: true, message: '请输入直播间描述', trigger: 'blur' },
    { min: 10, max: 200, message: '描述长度在 10 到 200 个字符', trigger: 'blur' }
  ],
  startTime: [
    { required: true, message: '请选择开始时间', trigger: 'change' }
  ],
  duration: [
    { required: true, message: '请输入预计时长', trigger: 'blur' }
  ],
  type: [
    { required: true, message: '请选择直播间类型', trigger: 'change' }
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

// 方法
const getStatusText = (status) => {
  const statusMap = {
    'live': '直播中',
    'upcoming': '即将开始',
    'ended': '已结束'
  }
  return statusMap[status] || '未知'
}

const formatDateTime = (dateTime) => {
  if (!dateTime) return ''
  return new Date(dateTime).toLocaleString('zh-CN')
}

const enterLivestream = (stream) => {
  ElMessage.success(`正在进入直播间：${stream.title}`)
  // 这里可以跳转到直播间管理界面
}

const editStream = (stream) => {
  editingStream.value = stream
  Object.assign(form, {
    title: stream.title,
    description: stream.description,
    startTime: stream.startTime,
    duration: stream.duration || 60,
    coverImage: stream.coverImage,
    type: stream.type
  })
  showCreateDialog.value = true
}

const deleteStream = (stream) => {
  ElMessageBox.confirm(
    `确定要删除直播间"${stream.title}"吗？此操作不可恢复。`,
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

    if (editingStream.value) {
      // 更新直播间
      const index = livestreams.value.findIndex(item => item.id === editingStream.value.id)
      if (index > -1) {
        livestreams.value[index] = {
          ...livestreams.value[index],
          ...form
        }
      }
      ElMessage.success('直播间更新成功')
    } else {
      // 创建新直播间
      const newStream = {
        id: Date.now(),
        ...form,
        status: 'upcoming',
        viewerCount: 0,
        universityId: mockUserStore.universityInfo?.universityId
      }
      livestreams.value.unshift(newStream)
      ElMessage.success('直播间创建成功')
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
    type: ''
  })
  if (formRef.value) {
    formRef.value.resetFields()
  }
}

// 生命周期
onMounted(() => {
  // 初始化数据
  console.log('直播间管理组件已加载')
})
</script>

<style scoped>
.livestream-manage {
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

.livestream-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
  gap: 20px;
}

.stream-card {
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.stream-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.stream-cover {
  position: relative;
  width: 100%;
  height: 200px;
  overflow: hidden;
  border-radius: 8px 8px 0 0;
}

.cover-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.stream-status {
  position: absolute;
  top: 10px;
  right: 10px;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
  color: white;
  background: rgba(0, 0, 0, 0.7);
}

.stream-status.live {
  background: #f56c6c;
}

.stream-status.upcoming {
  background: #409eff;
}

.stream-status.ended {
  background: #909399;
}

.stream-actions {
  position: absolute;
  bottom: 10px;
  left: 50%;
  transform: translateX(-50%);
  opacity: 0;
  transition: opacity 0.2s ease;
}

.stream-cover:hover .stream-actions {
  opacity: 1;
}

.stream-info {
  padding: 15px;
}

.stream-title {
  margin: 0 0 8px 0;
  font-size: 16px;
  font-weight: 600;
  color: #2c3e50;
  line-height: 1.4;
}

.stream-description {
  margin: 0 0 12px 0;
  font-size: 14px;
  color: #7f8c8d;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.stream-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 12px;
  color: #95a5a6;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
}

.cover-uploader {
  display: inline-block;
}

.cover-uploader :deep(.el-upload) {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  transition: border-color 0.2s ease;
}

.cover-uploader :deep(.el-upload:hover) {
  border-color: #409eff;
}

.cover-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 178px;
  height: 100px;
  line-height: 100px;
  text-align: center;
}

.cover-preview {
  width: 178px;
  height: 100px;
  object-fit: cover;
}

.form-tip {
  font-size: 12px;
  color: #909399;
  margin-top: 4px;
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

  .livestream-grid {
    grid-template-columns: 1fr;
  }
}
</style>