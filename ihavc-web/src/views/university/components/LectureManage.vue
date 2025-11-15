<template>
  <div class="lecture-manage">
    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
        <el-button
          type="primary"
          :icon="Plus"
          @click="showCreateDialog = true"
        >
          创建宣讲活动
        </el-button>
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索宣讲活动"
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
          <el-option label="待处理" value="pending" />
          <el-option label="已接受" value="accepted" />
          <el-option label="已拒绝" value="rejected" />
          <el-option label="已完成" value="completed" />
        </el-select>
      </div>
    </div>

    <!-- 宣讲邀请列表 -->
    <div class="section">
      <h3 class="section-title">
        <el-icon><Bell /></el-icon>
        宣讲邀请管理
        <el-badge :value="pendingLectures.length" type="warning" v-if="pendingLectures.length > 0" />
      </h3>

      <div class="lecture-list">
        <el-card
          v-for="lecture in filteredInvitations"
          :key="lecture.id"
          class="invitation-card"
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
                <el-tag :type="getStatusType(lecture.status)">
                  {{ getStatusText(lecture.status) }}
                </el-tag>
                <span class="lecture-date">
                  <el-icon><Calendar /></el-icon>
                  {{ formatDateTime(lecture.lectureTime) }}
                </span>
              </div>
            </div>
            <div class="lecture-actions" v-if="lecture.status === 'pending'">
              <el-button-group size="small">
                <el-button
                  type="success"
                  :icon="Check"
                  @click="acceptInvitation(lecture)"
                >
                  接受
                </el-button>
                <el-button
                  type="danger"
                  :icon="Close"
                  @click="rejectInvitation(lecture)"
                >
                  拒绝
                </el-button>
              </el-button-group>
            </div>
          </div>

          <!-- 宣讲详情 -->
          <div class="lecture-details">
            <p class="description">{{ lecture.description }}</p>
            <div class="contact-info" v-if="lecture.contactPerson">
              <span><strong>联系人：</strong>{{ lecture.contactPerson }}</span>
              <span><strong>电话：</strong>{{ lecture.contactPhone }}</span>
            </div>
          </div>

          <!-- 操作按钮 -->
          <div class="action-buttons" v-if="lecture.status !== 'pending'">
            <el-button
              size="small"
              type="primary"
              :icon="Edit"
              @click="manageLecture(lecture)"
              v-if="lecture.status === 'accepted'"
            >
              管理宣讲
            </el-button>
            <el-button
              size="small"
              type="info"
              :icon="View"
              @click="viewDetails(lecture)"
            >
              查看详情
            </el-button>
          </div>
        </el-card>
      </div>
    </div>

    <!-- 我的宣讲活动 -->
    <div class="section" v-if="acceptedLectures.length > 0">
      <h3 class="section-title">
        <el-icon><Promotion /></el-icon>
        我的宣讲活动
      </h3>

      <div class="lecture-list">
        <el-card
          v-for="lecture in acceptedLectures"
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
                <el-tag type="success">已接受</el-tag>
                <span class="lecture-date">
                  <el-icon><Calendar /></el-icon>
                  {{ formatDateTime(lecture.lectureTime) }}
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
                    <el-dropdown-item command="materials">
                      <el-icon><Document /></el-icon>宣讲材料
                    </el-dropdown-item>
                    <el-dropdown-item command="person">
                      <el-icon><User /></el-icon>宣讲负责人
                    </el-dropdown-item>
                    <el-dropdown-item command="complete" divided>
                      <el-icon><Check /></el-icon>完成宣讲
                    </el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>
          </div>

          <!-- 宣讲材料信息 -->
          <div class="materials-section" v-if="lecture.materials">
            <div class="section-subtitle">宣讲材料</div>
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
          <div class="person-section" v-if="lecture.lecturer">
            <div class="section-subtitle">宣讲负责人</div>
            <div class="person-info">
              <el-avatar :size="32">{{ lecture.lecturer.name.charAt(0) }}</el-avatar>
              <div class="person-details">
                <div class="person-name">{{ lecture.lecturer.name }}</div>
                <div class="person-contact">{{ lecture.lecturer.phone }}</div>
              </div>
              <el-button
                size="small"
                type="text"
                @click="changeLecturer(lecture)"
                :icon="Edit"
              >
                更换
              </el-button>
            </div>
          </div>
        </el-card>
      </div>
    </div>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredInvitations.length === 0 && acceptedLectures.length === 0"
      description="暂无宣讲活动"
      :image-size="200"
    />

    <!-- 宣讲材料上传对话框 -->
    <el-dialog
      v-model="showMaterialsDialog"
      title="上传宣讲材料"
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

    <!-- 指派宣讲负责人对话框 -->
    <el-dialog
      v-model="showLecturerDialog"
      title="指派宣讲负责人"
      width="600px"
    >
      <div class="lecturer-selector">
        <!-- 搜索框 -->
        <div class="search-section">
          <el-input
            v-model="lecturerSearchKeyword"
            placeholder="搜索宣讲负责人姓名"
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
  </div>
</template>

<script setup>
import { ref, reactive, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Plus, Search, Check, Close, Edit, View, Bell, Calendar,
  More, ArrowDown, Document, User, Upload, UploadFilled
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 组件名称
defineOptions({
  name: 'LectureManage'
})

// 状态管理
const mockUserStore = useMockUserStore()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('')
const showMaterialsDialog = ref(false)
const showLecturerDialog = ref(false)
const currentLecture = ref(null)
const materialFiles = ref([])
const uploadingMaterials = ref(false)
const assigningLecturer = ref(false)
const loadingLecturers = ref(false)
const lecturerSearchKeyword = ref('')
const selectedLecturer = ref(null)

// 宣讲邀请数据（模拟数据）
const lectureInvitations = ref([
  {
    id: 1,
    schoolName: '北京四中',
    schoolLogo: '',
    title: '2025年招生政策宣讲会',
    description: '希望贵校能够派老师来我校进行招生政策宣讲，为高三学生和家长介绍贵校的专业设置、录取要求等信息。',
    lectureTime: '2025-06-20 14:00:00',
    contactPerson: '张老师',
    contactPhone: '010-12345678',
    status: 'pending',
    materials: null,
    lecturer: null
  },
  {
    id: 2,
    schoolName: '人大附中',
    schoolLogo: '',
    title: '高考志愿填报指导',
    description: '邀请贵校招生老师为我校高三学生提供专业的高考志愿填报指导服务。',
    lectureTime: '2025-06-25 15:00:00',
    contactPerson: '李主任',
    contactPhone: '010-87654321',
    status: 'accepted',
    materials: [
      { id: 1, name: '2025年招生简章.pdf', url: '#' },
      { id: 2, name: '专业介绍.pptx', url: '#' }
    ],
    lecturer: {
      name: '王教授',
      phone: '13800138000',
      position: '招生办主任'
    }
  },
  {
    id: 3,
    schoolName: '清华附中',
    schoolLogo: '',
    title: '大学专业选择指导',
    description: '希望邀请贵校专家为我校学生进行专业选择指导讲座。',
    lectureTime: '2025-06-18 16:00:00',
    contactPerson: '赵老师',
    contactPhone: '010-11223344',
    status: 'rejected',
    materials: null,
    lecturer: null
  }
])

// 宣讲负责人列表（模拟数据）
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

  return filtered
})

// 过滤后的宣讲负责人列表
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
    'completed': 'info'
  }
  return typeMap[status] || 'info'
}

const getStatusText = (status) => {
  const statusMap = {
    'pending': '待处理',
    'accepted': '已接受',
    'rejected': '已拒绝',
    'completed': '已完成'
  }
  return statusMap[status] || '未知'
}

const formatDateTime = (dateTime) => {
  if (!dateTime) return ''
  return new Date(dateTime).toLocaleString('zh-CN')
}

const acceptInvitation = (lecture) => {
  ElMessageBox.confirm(
    `确定接受来自"${lecture.schoolName}"的宣讲邀请吗？`,
    '确认接受',
    {
      confirmButtonText: '确定接受',
      cancelButtonText: '取消',
      type: 'success',
    }
  ).then(() => {
    lecture.status = 'accepted'
    ElMessage.success('宣讲邀请已接受，请准备相关材料和安排宣讲负责人')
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
    lecture.status = 'rejected'
    lecture.rejectReason = value || ''
    ElMessage.success('宣讲邀请已拒绝')
  }).catch(() => {
    // 用户取消
  })
}

const manageLecture = (lecture) => {
  currentLecture.value = lecture
  ElMessage.info('请选择具体操作：上传材料或指派负责人')
}

const viewDetails = (lecture) => {
  ElMessage.info(`查看宣讲详情：${lecture.title}`)
}

const handleLectureCommand = (command, lecture) => {
  currentLecture.value = lecture

  switch (command) {
    case 'materials':
      uploadMaterials(lecture)
      break
    case 'person':
      changeLecturer(lecture)
      break
    case 'complete':
      completeLecture(lecture)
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

    ElMessage.success('宣讲材料上传成功')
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

// 宣讲负责人选择相关方法
const handleLecturerSearch = () => {
  // 搜索功能已通过计算属性实现
}

const selectLecturer = (lecturer) => {
  selectedLecturer.value = lecturer
}

const assignLecturer = () => {
  if (!selectedLecturer.value) {
    ElMessage.warning('请选择一个宣讲负责人')
    return
  }

  assigningLecturer.value = true

  setTimeout(() => {
    currentLecture.value.lecturer = {
      name: selectedLecturer.value.name,
      phone: selectedLecturer.value.phone,
      position: selectedLecturer.value.position
    }

    ElMessage.success('宣讲负责人指派成功')
    showLecturerDialog.value = false
    assigningLecturer.value = false
    selectedLecturer.value = null
  }, 500)
}

const downloadMaterial = (material) => {
  ElMessage.info(`正在下载：${material.name}`)
  // 实际下载逻辑
}

const completeLecture = (lecture) => {
  ElMessageBox.confirm(
    `确定要将宣讲活动"${lecture.title}"标记为已完成吗？`,
    '确认完成',
    {
      confirmButtonText: '确定完成',
      cancelButtonText: '取消',
      type: 'info',
    }
  ).then(() => {
    lecture.status = 'completed'
    ElMessage.success('宣讲活动已标记为完成')
  }).catch(() => {
    // 用户取消
  })
}
</script>

<style scoped>
.lecture-manage {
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

.section {
  margin-bottom: 30px;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 18px;
  font-weight: 600;
  color: #2c3e50;
  margin-bottom: 20px;
  padding-bottom: 10px;
  border-bottom: 2px solid #e9ecef;
}

.lecture-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.invitation-card,
.lecture-card {
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.invitation-card:hover,
.lecture-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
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
  gap: 12px;
  margin-bottom: 12px;
}

.school-details {
  flex: 1;
}

.school-name {
  margin: 0 0 4px 0;
  font-size: 16px;
  font-weight: 600;
  color: #2c3e50;
}

.lecture-title {
  margin: 0;
  font-size: 14px;
  color: #666;
  font-weight: 500;
}

.lecture-meta {
  display: flex;
  align-items: center;
  gap: 12px;
}

.lecture-date {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  color: #666;
}

.lecture-actions {
  flex-shrink: 0;
}

.lecture-details {
  margin-bottom: 16px;
}

.description {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
  margin: 0 0 12px 0;
}

.contact-info {
  display: flex;
  gap: 20px;
  font-size: 13px;
  color: #888;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

.materials-section,
.person-section {
  margin-top: 16px;
  padding: 12px;
  background: #f8f9fa;
  border-radius: 8px;
}

.section-subtitle {
  font-size: 14px;
  font-weight: 500;
  color: #333;
  margin-bottom: 8px;
  display: flex;
  align-items: center;
  gap: 6px;
}

.materials-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 12px;
}

.material-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px;
  background: white;
  border-radius: 6px;
  border: 1px solid #e9ecef;
}

.material-name {
  flex: 1;
  font-size: 14px;
  color: #333;
}

.person-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.person-details {
  flex: 1;
}

.person-name {
  font-size: 14px;
  font-weight: 500;
  color: #333;
  margin-bottom: 2px;
}

.person-contact {
  font-size: 12px;
  color: #666;
}

.materials-uploader {
  width: 100%;
}

/* 宣讲负责人选择弹窗样式 */
.lecturer-selector {
  min-height: 400px;
}

.search-section {
  margin-bottom: 16px;
}

.lecturer-list {
  max-height: 300px;
  overflow-y: auto;
  border: 1px solid #e4e7ed;
  border-radius: 6px;
  padding: 8px;
  margin-bottom: 16px;
}

.lecturer-item {
  display: flex;
  align-items: center;
  padding: 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.2s ease;
  border: 1px solid transparent;
}

.lecturer-item:hover {
  background-color: #f5f7fa;
  border-color: #e4e7ed;
}

.lecturer-item.selected {
  background-color: #ecf5ff;
  border-color: #409eff;
}

.lecturer-avatar {
  flex-shrink: 0;
  margin-right: 12px;
}

.lecturer-info {
  flex: 1;
}

.lecturer-name {
  font-size: 14px;
  font-weight: 500;
  color: #303133;
  margin-bottom: 4px;
}

.lecturer-details {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  font-size: 12px;
  color: #909399;
}

.lecturer-position,
.lecturer-college,
.lecturer-phone {
  display: flex;
  align-items: center;
  gap: 4px;
}

.lecturer-select {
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

  .lecture-header {
    flex-direction: column;
    gap: 12px;
  }

  .lecture-actions {
    align-self: flex-end;
  }

  .contact-info {
    flex-direction: column;
    gap: 8px;
  }

  .person-info {
    flex-wrap: wrap;
  }

  .lecturer-selector {
    min-height: 350px;
  }

  .lecturer-list {
    max-height: 200px;
  }

  .lecturer-details {
    flex-direction: column;
    gap: 4px;
  }
}
</style>


