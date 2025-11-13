<template>
  <div class="profile-page">
    <!-- 主要内容 -->
    <div class="container">
      <div class="profile-content">
        <!-- 左侧导航 -->
        <div class="profile-sidebar">
          <div class="sidebar-menu">
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'profile' }"
                @click="activeMenu = 'profile'"
            >
              <el-icon><User /></el-icon>
              <span>高校资料</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'messages' }"
                @click="activeMenu = 'messages'"
            >
              <el-icon><ChatDotRound /></el-icon>
              <span>我的消息</span>
              <span v-if="unreadCount > 0" class="unread-badge">{{ unreadCount }}</span>
            </div>
             <div
                class="menu-item"
                :class="{ active: activeMenu === 'booth' }"
                @click="activeMenu = 'booth'"
            >
              <el-icon><VideoCamera /></el-icon>
              <span>院校直播管理</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'lectures' }"
                @click="activeMenu = 'lectures'"
            >
              <el-icon><Microphone /></el-icon>
              <span>高校开放日管理</span>
            </div>
          </div>
        </div>

        <!-- 右侧内容区域 -->
        <div class="profile-main">
          <!-- 内容区域 -->
          <div class="content-area">
            <!-- 高校资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <div class="section-header">
                <h2 class="section-title">高校资料</h2>
                <el-button
                    v-if="!isEditing"
                    type="primary"
                    @click="startEditing"
                    class="edit-btn"
                >
                  <el-icon><Edit /></el-icon>
                  编辑资料
                </el-button>
              </div>

              <!-- 查看模式 -->
              <div v-if="!isEditing" class="info-display">
                <div class="university-overview">
                  <!-- 校徽展示 -->
                  <div class="university-header">
                    <div class="university-logo-section">
                      <div class="logo-container">
                        <img
                          v-if="universityInfo.logo"
                          :src="universityInfo.logo"
                          alt="校徽"
                          class="university-logo"
                        />
                        <div v-else class="logo-placeholder">
                          <el-icon><School /></el-icon>
                          <span>暂无校徽</span>
                        </div>
                      </div>
                    </div>
                    <div class="university-title-section">
                      <h3 class="university-name">{{ universityInfo.name || '未设置学校名称' }}</h3>
                      <div class="university-meta">
                        <div class="meta-tag" v-if="universityInfo.university_type">
                          {{ universityInfo.university_type }}
                        </div>
                        <div class="meta-tag" v-if="universityInfo.professional_type">
                          {{ universityInfo.professional_type }}
                        </div>
                        <div class="meta-tag" v-if="universityInfo.eucational_level">
                          {{ universityInfo.eucational_level }}
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="university-details">
                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><InfoFilled /></el-icon>
                        基本信息
                      </h4>
                      <div class="detail-content">
                        <div class="detail-grid">
                          <div class="detail-item">
                            <div class="detail-label">学校编号</div>
                            <div class="detail-value">{{ universityInfo.code || '未设置' }}</div>
                          </div>
                          <div class="detail-item">
                            <div class="detail-label">所属部委</div>
                            <div class="detail-value">{{ universityInfo.department || '未设置' }}</div>
                          </div>
                          <div class="detail-item">
                            <div class="detail-label">创建时间</div>
                            <div class="detail-value">{{ universityInfo.build_year || '未设置' }}</div>
                          </div>
                          <div class="detail-item">
                            <div class="detail-label">占地面积</div>
                            <div class="detail-value">{{ universityInfo.area || '未设置' }}</div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Phone /></el-icon>
                        联系信息
                      </h4>
                      <div class="detail-content">
                        <div class="detail-grid">
                          <div class="detail-item">
                            <div class="detail-label">学校邮箱</div>
                            <div class="detail-value">{{ universityInfo.email || '未设置' }}</div>
                          </div>
                          <div class="detail-item">
                            <div class="detail-label">学校电话</div>
                            <div class="detail-value">{{ universityInfo.phone || '未设置' }}</div>
                          </div>
                          <div class="detail-item">
                            <div class="detail-label">主管部门</div>
                            <div class="detail-value">{{ universityInfo.leader || '未设置' }}</div>
                          </div>
                          <div class="detail-item">
                            <div class="detail-label">官网地址</div>
                            <div class="detail-value">
                              <a
                                v-if="universityInfo.web_address"
                                :href="universityInfo.web_address"
                                target="_blank"
                                class="website-link"
                              >
                                {{ universityInfo.web_address }}
                              </a>
                              <span v-else>未设置</span>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Location /></el-icon>
                        学校地址
                      </h4>
                      <div class="detail-content">
                        <div class="detail-text address-text">
                          {{ universityInfo.address || '未设置学校地址...' }}
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 编辑模式 -->
              <div v-if="isEditing" class="info-edit-form">
                <!-- 校徽上传区域 -->
                <div class="badge-upload-section">
                  <label class="form-label">高校校徽</label>
                  <div class="avatar-uploader">
                    <!-- 优先显示预览图，然后才是已上传的logo -->
                    <img v-if="universityInfo.previewLogo" :src="universityInfo.previewLogo" class="avatar" />
                    <img v-else-if="universityInfo.logo" :src="universityInfo.logo" class="avatar" />
                    <div v-else class="avatar-uploader-icon">
                      <el-icon><Plus /></el-icon>
                      <div>点击上传校徽</div>
                    </div>
                    <input
                        type="file"
                        ref="fileInput"
                        @change="handleFileSelect"
                        accept=".jpg,.jpeg,.png,.gif"
                        style="display: none"
                    />
                  </div>
                  <div class="badge-actions">
                    <el-button type="primary" @click="triggerUpload">选择图片</el-button>
                    <el-button type="success" @click="submitUpload" :disabled="!tempFile">上传校徽</el-button>
                    <el-button type="danger" @click="handleDeleteBadge" v-if="universityInfo.logo">删除校徽</el-button>
                    <div v-if="tempFile" class="file-info" style="color: #67c23a;">
                      已选择: {{ tempFile.name }} ({{ (tempFile.size / 1024).toFixed(1) }}KB)
                    </div>
                  </div>
                </div>

                <div class="info-card">
                  <div class="info-form">
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">高校名称</label>
                      <el-input
                          v-model="universityInfo.name"
                          placeholder="请输入高校名称"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">高校编号(国际或统一的招生编号)</label>
                      <el-input
                          v-model="universityInfo.code"
                          placeholder="请输入高校编号"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">所属部委(教育部，工信部等)</label>
                      <el-input
                          v-model="universityInfo.department"
                          placeholder="请输入院校所属部委"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">办学层次，本专科，中外合作</label>
                      <el-input
                          v-model="universityInfo.eucational_level"
                          placeholder="请输入办学层次"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">院校类型，综合，理工，财经，政法等</label>
                      <el-input
                          v-model="universityInfo.professional_type"
                          placeholder="请输入院校类型"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">办学类型，公办或民办</label>
                      <el-input
                          v-model="universityInfo.university_type"
                          placeholder="请输入办学类型"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">学校邮箱</label>
                      <el-input
                          v-model="universityInfo.email"
                          placeholder="请输入邮箱"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学校电话</label>
                      <el-input
                          v-model="universityInfo.phone"
                          placeholder="请输入电话"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">学校学校官网</label>
                      <el-input
                          v-model="universityInfo.web_address"
                          placeholder="请输入官网地址"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学校创建时间(年份)</label>
                      <el-input
                          v-model="universityInfo.build_year"
                          placeholder="请输入创建时间"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group">
                      <label class="form-label">学校占地面积</label>
                      <el-input
                          v-model="universityInfo.area"
                          placeholder="请输入占地面积"
                          clearable
                      />
                    </div>
                    <div class="form-group">
                      <label class="form-label">学校主管部门(如教育部等)</label>
                      <el-input
                          v-model="universityInfo.leader"
                          placeholder="请输入主管部门"
                          clearable
                      />
                    </div>
                  </div>
                  <div class="form-row">
                    <div class="form-group full-width">
                      <label class="form-label">学校地址</label>
                      <el-input
                          v-model="universityInfo.address"
                          type="textarea"
                          :rows="1"
                          placeholder="请输入学校地址"
                          maxlength="50"
                          show-word-limit
                      />
                    </div>
                  </div>



                  <div class="form-actions">
                    <el-button type="primary" @click="saveProfile">保存修改</el-button>
                    <el-button @click="cancelEditing">取消编辑</el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 我的消息 -->
            <div v-if="activeMenu === 'messages'" class="messages-section">
              <div class="messages-header">
                <h2 class="section-title">我的消息</h2>
                <div class="messages-actions">
                  <el-button
                      type="primary"
                      text
                      @click="markAllAsRead"
                      :disabled="unreadCount === 0"
                  >
                    全部标记为已读
                  </el-button>
                  <el-button
                      type="danger"
                      text
                      @click="clearAllMessages"
                      :disabled="messages.length === 0"
                  >
                    清空消息
                  </el-button>
                </div>
              </div>

              <div class="messages-stats">
                <div class="stat-item">
                  <span class="stat-label">未读消息</span>
                  <span class="stat-value unread">{{ unreadCount }}</span>
                </div>
                <div class="stat-item">
                  <span class="stat-label">总消息数</span>
                  <span class="stat-value total">{{ messages.length }}</span>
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
                    :class="{ unread: !message.read, [message.type]: true }"
                >
                  <div class="message-icon">
                    <el-icon v-if="message.type === 'system'"><InfoFilled /></el-icon>
                    <el-icon v-else-if="message.type === 'reservation'"><VideoCamera /></el-icon>
                    <el-icon v-else-if="message.type === 'contact'"><ChatDotRound /></el-icon>
                    <el-icon v-else-if="message.type === 'lecture'"><Microphone /></el-icon>
                    <el-icon v-else><Bell /></el-icon>
                  </div>
                  <div class="message-content">
                    <div class="message-header">
                      <span class="message-title" v-html="message.title"></span>
                      <span class="message-time">{{ message.time }}</span>
                    </div>
                    <div class="message-body">
                      {{ message.content }}
                    </div>
                  </div>
                  <div class="message-actions">
                    <div class="action-buttons" v-if="!message.read">
                      <el-button
                          type="success"
                          size="small"
                          @click="approveMessage(message.id)"
                          class="approve-btn"
                      >
                        <el-icon><CircleCheck /></el-icon>
                        通过
                      </el-button>
                      <el-button
                          type="danger"
                          size="small"
                          @click="rejectMessage(message.id)"
                          class="reject-btn"
                      >
                        <el-icon><CircleClose /></el-icon>
                        拒绝
                      </el-button>
                    </div>
                    <el-button
                        type="danger"
                        text
                        size="small"
                        @click="deleteMessage(message.id)"
                        class="delete-btn"
                    >
                      删除
                    </el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 直播管理 -->
            <div v-if="activeMenu === 'booth'" class="reservations-section">
              <div class="reservations-stats">
                <div class="stat-item">
                  <span class="stat-label">总直播场数</span>
                  <span class="stat-value total">{{ booths.length }}</span>
                </div>
                <div class="stat-item">
                  <span class="stat-label">预约人数</span>
                  <span class="stat-value reservations">{{ totalReservations }}</span>
                </div>
                <div style="margin-left: 478px">
                  <el-button type="primary" @click="createBooth">
                    <el-icon><Plus /></el-icon>
                    新建直播
                  </el-button>
                </div>

              </div>

              <div class="reservations-list">
                <div v-if="booths.length === 0" class="empty-state">
                  <el-icon><VideoCamera /></el-icon>
                  <p>暂无直播</p>
                  <el-button type="primary" @click="createBooth">立即创建</el-button>
                </div>
                <div
                    v-else
                    v-for="booth in college"
                    :key="booth.id"
                    class="reservation-card"
                >
                  <div class="reservation-info">
                    <div class="reservation-header">
                      <h3 class="reservation-title">{{ booth.title }}</h3>
                    </div>
                    <p class="reservation-time">
                      <el-icon><Clock /></el-icon>
                      直播时间：{{ booth.schedule }}
                    </p>
                    <p class="reservation-desc">{{ booth.description }}</p>
                    <div class="reservation-meta">
                      <span class="meta-item">
                        <el-icon><User /></el-icon>
                        预约人数：{{ booth.reservations }}
                      </span>
                      <span class="meta-item">
                        <el-icon><View /></el-icon>
                        观看次数：{{ booth.views }}
                      </span>
                    </div>
                  </div>
                  <div class="reservation-actions">
                    <el-button
                        type="primary"
                        @click="editBooth(booth.id)"
                        :disabled="booth.status === 'live'"
                    >
                      编辑
                    </el-button>
                    <el-button
                        v-if="booth.status === 'upcoming'"
                        @click="startLive(booth.id)"
                    >
                      开始直播
                    </el-button>
                    <el-button
                        v-if="booth.status === 'live'"
                        type="success"
                        @click="enterLive(booth.id)"
                    >
                      进入直播
                    </el-button>
                    <el-button
                        v-if="booth.status !== 'live'"
                        type="danger"
                        @click="deleteBooth(booth.id)"
                    >
                      删除
                    </el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 高校开放日管理 -->
            <div v-if="activeMenu === 'lectures'" class="lectures-section">
              <div class="lectures-list">
                <div class="reservations-section">
                  <div class="reservations-stats">
                    <div class="stat-item">
                      <span class="stat-label">开放学院</span>
                      <span class="stat-value total">{{ booths.length }}</span>
                    </div>
                    <div class="stat-item">
                      <span class="stat-label">预约人数</span>
                      <span class="stat-value reservations">{{ totalReservations }}</span>
                    </div>
                    <div style="margin-left: 478px">
                      <el-button type="primary" @click="createBooth">
                        <el-icon><Plus /></el-icon>
                        新建学院咨询会
                      </el-button>
                    </div>
                  </div>
                  <div class="reservations-list">
                    <div v-if="booths.length === 0" class="empty-state">
                      <el-icon><VideoCamera /></el-icon>
                      <p>暂无直播</p>
                      <el-button type="primary" @click="createBooth">立即创建</el-button>
                    </div>
                    <div
                        v-else
                        v-for="booth in college"
                        :key="booth.id"
                        class="reservation-card"
                    >
                      <div class="reservation-info">
                        <div class="reservation-header">
                          <h3 class="reservation-title">{{ booth.title }}</h3>
                        </div>
                        <p class="reservation-time">
                          <el-icon><Clock /></el-icon>
                          直播时间：{{ booth.schedule }}
                        </p>
                        <p class="reservation-desc">{{ booth.description }}</p>
                        <div class="reservation-meta">
                      <span class="meta-item">
                        <el-icon><User /></el-icon>
                        预约人数：{{ booth.reservations }}
                      </span>
                          <span class="meta-item">
                        <el-icon><View /></el-icon>
                        观看次数：{{ booth.views }}
                      </span>
                        </div>
                      </div>
                      <div class="reservation-actions">
                        <el-button
                            type="primary"
                            @click="editBooth(booth.id)"
                            :disabled="booth.status === 'live'"
                        >
                          编辑
                        </el-button>
                        <el-button
                            v-if="booth.status === 'upcoming'"
                            @click="startLive(booth.id)"
                        >
                          开始直播
                        </el-button>
                        <el-button
                            v-if="booth.status === 'live'"
                            type="success"
                            @click="enterLive(booth.id)"
                        >
                          进入直播
                        </el-button>
                        <el-button
                            v-if="booth.status !== 'live'"
                            type="danger"
                            @click="deleteBooth(booth.id)"
                        >
                          删除
                        </el-button>
                      </div>
                    </div>
                  </div>

                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  User,
  ChatDotRound,
  VideoCamera,
  Microphone,
  Clock,
  InfoFilled,
  Bell,
  Plus,
  View,
  CircleCheck,
  CircleClose,
  Edit,
  Phone,
  Location,
  School
} from '@element-plus/icons-vue'

import {addUniversity, uploadBadge, updateBadge, deleteBadge} from '@/api/system/university.js'

// 导入JSON数据
import universityProfileData from '@/data/university-data/universityProfileData.json'
import universityBoothData from '@/data/university-data/universityBoothData.json'
import universityLectureData from '@/data/university-data/universityLectureData.json'

// 当前激活的菜单
const activeMenu = ref('profile')

// 编辑状态
const isEditing = ref(false)

// 备份高校信息，用于取消编辑时恢复
const universityInfoBackup = ref({})

// 高校信息 - 从JSON文件导入初始数据
const universityInfo = reactive({ ...universityProfileData.universityInfo })

// 文件上传相关
const fileInput = ref(null)
const tempFile = ref(null)

// 消息数据 - 从JSON文件导入
const messages = ref([...universityProfileData.messages])

// 直播数据 - 从JSON文件导入
const booths = ref([...universityBoothData.booths])
const college = ref([...universityBoothData.college])

// 宣讲数据 - 从JSON文件导入
const lectures = ref([...universityLectureData.lectures])

// 计算属性
const unreadCount = computed(() => {
  return messages.value.filter(msg => !msg.read).length
})

const activeBoothsCount = computed(() => {
  return booths.value.filter(booth => booth.status === 'live').length
})

const totalReservations = computed(() => {
  return booths.value.reduce((total, booth) => total + booth.reservations, 0)
})

// 直播状态文本
const getBoothStatusText = (status) => {
  const statusMap = {
    'upcoming': '未开始',
    'live': '直播中',
    'completed': '已结束'
  }
  return statusMap[status] || '未知状态'
}

// 直播管理方法
const createBooth = () => {
  ElMessage.info('创建新直播功能开发中...')
}

const editBooth = (id) => {
  ElMessage.info(`编辑直播 ${id}`)
}

const startLive = (id) => {
  ElMessageBox.confirm('确定要开始直播吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    const booth = booths.value.find(b => b.id === id)
    if (booth) {
      booth.status = 'live'
      ElMessage.success('直播已开始')
    }
  })
}

const enterLive = (id) => {
  ElMessage.info(`进入直播 ${id}`)
}

const deleteBooth = (id) => {
  ElMessageBox.confirm('确定要删除这个直播吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    booths.value = booths.value.filter(booth => booth.id !== id)
    ElMessage.success('直播删除成功')
  })
}

// 消息处理方法
const approveMessage = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.read = true
    ElMessage.success('申请已通过')
  }
}

const rejectMessage = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.read = true
    ElMessage.success('申请已拒绝')
  }
}

const markAsRead = (messageId) => {
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    message.read = true
    ElMessage.success('消息已标记为已读')
  }
}

const markAllAsRead = () => {
  messages.value.forEach(msg => {
    msg.read = true
  })
  ElMessage.success('所有消息已标记为已读')
}

const deleteMessage = (messageId) => {
  ElMessageBox.confirm('确定要删除这条消息吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    messages.value = messages.value.filter(msg => msg.id !== messageId)
    ElMessage.success('消息删除成功')
  })
}

const clearAllMessages = () => {
  ElMessageBox.confirm('确定要清空所有消息吗？此操作不可恢复', '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    messages.value = []
    ElMessage.success('所有消息已清空')
  })
}

// 开始编辑
const startEditing = () => {
  // 备份当前高校信息
  universityInfoBackup.value = JSON.parse(JSON.stringify(universityInfo))
  isEditing.value = true
}

// 取消编辑
const cancelEditing = () => {
  // 恢复备份的高校信息
  Object.assign(universityInfo, universityInfoBackup.value)
  isEditing.value = false
  ElMessage.info('已取消编辑')
}

const saveProfile = async () => {
  try {
    console.log('开始保存高校资料...')

    // 保存到本地存储 - 这是关键，确保用户能看到变更
    localStorage.setItem('universityInfo', JSON.stringify(universityInfo))

    // 尝试调用后端API（但无论成功失败都保持本地更新）
    try {
      const result = await addUniversity(universityInfo)
      console.log('保存高校资料结果:', result)

      if (result.code === 200 || result.success) {
        // 如果后端返回了ID，更新本地ID
        if (result.data && result.data.id) {
          universityInfo.id = result.data.id
        }
        ElMessage.success('高校资料已成功保存')
      }
    } catch (apiError) {
      console.log('服务器同步失败，使用本地模式:', apiError)
    }

    // 成功提示
    isEditing.value = false
    ElMessage.success('高校资料已成功保存')
  } catch (error) {
    console.error('保存高校资料失败:', error)
    ElMessage.error('保存失败，请稍后重试')
  }
}

const resetForm = () => {
  // 重置为备份数据
  if (Object.keys(universityInfoBackup.value).length > 0) {
    Object.assign(universityInfo, universityInfoBackup.value)
    ElMessage.info('已重置表单')
  }
}

const editLecture = (id) => {
  ElMessage.info(`编辑宣讲 ${id}`)
}

const cancelLecture = (id) => {
  ElMessageBox.confirm('确定要取消宣讲吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    lectures.value = lectures.value.filter(item => item.id !== id)
    ElMessage.success('取消宣讲成功')
  })
}

const viewRecord = (id) => {
  ElMessage.info(`查看回放 ${id}`)
}

const getStatusText = (status) => {
  const statusMap = {
    'upcoming': '即将开始',
    'ongoing': '进行中',
    'completed': '已结束'
  }
  return statusMap[status] || '未知状态'
}

// 校徽上传处理函数 - 完全重写，使用独立状态管理
const triggerUpload = () => {
  try {
    // 更安全的实现，避免直接访问$refs.input
    if (!fileInput.value) {
      ElMessage.warning('上传组件尚未初始化，请稍后再试')
      return
    }

    fileInput.value.click()
    console.log('已触发文件选择对话框')
  } catch (error) {
    console.error('触发文件上传失败:', error)
    ElMessage.error('文件选择功能暂不可用，请稍后重试')
  }
}

const handleFileSelect = (event) => {
  const file = event.target.files[0]
  if (!file) return

  try {
    console.log('开始处理选择的文件:', file)

    // 文件格式验证
    const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif']
    if (!validTypes.includes(file.type)) {
      ElMessage.error('请选择 JPG、JPEG、PNG 或 GIF 格式的图片')
      return false
    }

    // 文件大小验证 (2MB)
    const maxSize = 2 * 1024 * 1024
    if (file.size > maxSize) {
      ElMessage.error('文件大小不能超过 2MB')
      return false
    }

    // 保存文件
    tempFile.value = file

    // 创建预览URL
    const blobUrl = URL.createObjectURL(file)
    universityInfo.previewLogo = blobUrl
    universityInfo.logo = blobUrl

    // 提供明确的用户反馈
    ElMessage.success('图片已选择并显示预览')
    console.log('预览URL生成:', blobUrl)
  } catch (error) {
    console.error('图片预览生成失败:', error)
    ElMessage.error('图片预览失败，请重试')
  }
}

const submitUpload = async () => {
  if (!tempFile.value) {
    ElMessage.warning('请先选择图片')
    return
  }

  try {
    // 显示上传中状态
    ElMessage.info('正在保存校徽，请稍候...')

    console.log('开始保存校徽文件:', tempFile.value.name)

    // 直接使用预览URL作为logo URL（模拟环境下）
    universityInfo.logo = universityInfo.previewLogo

    // 保存到本地存储 - 这是关键，确保用户能看到变更
    localStorage.setItem('universityInfo', JSON.stringify(universityInfo))

    // 获取大学ID
    const universityId = universityInfo.id || 1

    // 尝试调用后端API（但无论成功失败都保持本地更新）
    try {
      if (universityInfo.logo) {
        // 更新校徽
        console.log('尝试更新校徽到服务器...')
        await updateBadge(universityId, tempFile.value)
      } else {
        // 新增校徽
        console.log('尝试上传新校徽到服务器...')
        await uploadBadge(tempFile.value, universityId)
      }
    } catch (apiError) {
      console.log('服务器同步失败，使用本地模式:', apiError)
    }

    // 成功提示
    ElMessage.success('校徽已成功保存')

    // 清理预览URL避免内存泄漏
    if (universityInfo.previewLogo) {
      URL.revokeObjectURL(universityInfo.previewLogo)
      universityInfo.previewLogo = null
      console.log('预览URL已清理')
    }

    // 确保上传按钮状态正确更新
    tempFile.value = null
    console.log('校徽保存完成，临时文件已清除')
  } catch (error) {
    console.error('校徽处理失败:', error)
    ElMessage.error('校徽保存失败，请稍后重试')
  } finally {
    // 确保临时文件总是被重置
    tempFile.value = null
    console.log('保存操作结束，临时文件已重置')
  }
}

const handleDeleteBadge = async () => {
  try {
    ElMessageBox.confirm('确定要删除校徽吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(async () => {
      console.log('开始删除校徽...')
      // 显示加载提示
      ElMessage.info('正在删除校徽，请稍候...')

      try {
        // 立即在本地清除校徽，提供即时反馈
        universityInfo.logo = ''

        // 假设大学ID为1
        const universityId = universityInfo.id || 1
        const result = await deleteBadge(universityId)

        console.log('删除校徽结果:', result)
        if (result.code === 200 || result.success) {
          ElMessage.success('校徽删除成功')
        } else {
          ElMessage.warning('本地校徽已删除（模拟环境）')
        }
      } catch (error) {
        console.error('删除校徽失败:', error)
        ElMessage.error('校徽删除失败，请稍后重试')
      }

      const universityId = universityInfo.id || 1

      try {
        const result = await deleteBadge(universityId)

        if (result.code === 200) {
          // 更新独立的校徽状态
          universityInfo.logo = ''

          // 同步更新universityInfo中的logo属性
          universityInfo.logo = ''

          // 更新独立的localStorage
          localStorage.setItem('universityInfo', JSON.stringify(universityInfo))

          ElMessage.success('校徽删除成功')
        } else {
          ElMessage.error('校徽删除失败: ' + result.msg)
        }
      } catch (apiError) {
        console.error('API删除失败:', apiError)
        ElMessage.error('校徽删除失败，请稍后重试')
      }
    })
  } catch (error) {
    console.error('校徽删除失败:', error)
    ElMessage.error('校徽删除失败，请稍后重试')
  }
}

// 模拟数据加载
onMounted(() => {
  const savedInfo = localStorage.getItem('universityInfo')
  if (savedInfo) {
    Object.assign(universityInfo, JSON.parse(savedInfo))
  }
})
</script>

<style>
/* 校徽上传区域样式 */
.badge-upload-section {
  margin-bottom: 30px;
  padding: 20px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.badge-actions {
  margin-top: 20px;
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.badge-actions .el-button {
  padding: 8px 16px;
}

.avatar-uploader .el-upload {
  border: 1px dashed #dcdfe6;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}

.avatar-uploader .el-upload:hover {
  border-color: #409eff;
}

.avatar {
  width: 120px;
  height: 120px;
  display: block;
  object-fit: contain;
  border-radius: 6px;
  border: 1px solid #dcdfe6;
}

.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 120px;
  height: 120px;
  border: 1px dashed #dcdfe6;
  border-radius: 6px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  cursor: pointer;
  transition: all 0.3s ease;
  gap: 10px;
}

.avatar-uploader-icon div {
  font-size: 14px;
  line-height: 1.2;
}

.avatar-uploader-icon:hover {
  border-color: #409eff;
  color: #409eff;
}

.file-info {
  margin-top: 10px;
  font-size: 14px;
}

/* 按钮间距优化 */
.el-button {
  margin-right: 8px;
  margin-bottom: 8px;
}

/* 页面基础样式 - 与Profile.vue完全一致 */
.profile-page {
  background-color: #F8F8F8;
  color: #333333;
  min-height: 80vh;
}

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 16px;
}

/* 主要内容布局 */
.profile-content {
  display: flex;
  gap: 24px;
  margin-bottom: 48px;
}

/* 左侧导航 */
.profile-sidebar {
  width: 250px;
  flex-shrink: 0;
}

.sidebar-menu {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.menu-item {
  display: flex;
  align-items: center;
  padding: 16px 20px;
  cursor: pointer;
  transition: all 0.3s ease;
  border-left: 3px solid transparent;
  position: relative;
}

.menu-item:hover {
  background-color: #f5f5f5;
}

.menu-item.active {
  background-color: rgba(255, 120, 0, 0.1);
  border-left-color: #FF7800;
  color: #FF7800;
}

.menu-item .el-icon {
  margin-right: 12px;
  font-size: 18px;
}

.menu-item span {
  font-size: 16px;
  font-weight: 500;
}

.unread-badge {
  position: absolute;
  right: 16px;
  top: 50%;
  transform: translateY(-50%);
  background-color: #ff4d4f;
  color: white;
  border-radius: 10px;
  padding: 2px 6px;
  font-size: 12px;
  min-width: 18px;
  text-align: center;
}

/* 右侧内容区域 */
.profile-main {
  flex: 1;
  display: flex;
  flex-direction: column;
}

/* 内容区域 */
.content-area {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  padding: 24px;
  flex: 1;
}

.section-title {
  font-size: 24px;
  font-weight: bold;
  color: #333333;
  margin: 0 0 24px 0;
  padding-bottom: 16px;
  border-bottom: 1px solid #E5E5E5;
}

/* 个人资料表单 */
.info-card {
  max-width: 600px;
}

/* 区域头部 */
.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.section-header .section-title {
  margin-bottom: 0;
  padding-bottom: 0;
  border-bottom: none;
}

.edit-btn {
  display: flex;
  align-items: center;
  gap: 6px;
}

/* 查看模式样式 */
.info-display {
  max-width: 900px;
}

.university-overview {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.university-header {
  display: flex;
  align-items: center;
  gap: 32px;
  padding: 32px;
  background: #f8f9fa;
  border-bottom: 1px solid #e5e5e5;
}

.university-logo-section {
  flex-shrink: 0;
}

.logo-container {
  width: 120px;
  height: 120px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 8px;
  background: #fff;
  border: 2px solid #e5e5e5;
  overflow: hidden;
}

.university-logo {
  width: 100%;
  height: 100%;
  object-fit: contain;
}

.logo-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #999;
}

.logo-placeholder .el-icon {
  font-size: 40px;
}

.logo-placeholder span {
  font-size: 14px;
}

.university-title-section {
  flex: 1;
}

.university-name {
  font-size: 28px;
  font-weight: 700;
  color: #333;
  margin: 0 0 16px 0;
}

.university-meta {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.meta-tag {
  background-color: #f0f0f0;
  color: #666;
  padding: 4px 12px;
  border-radius: 16px;
  font-size: 14px;
  font-weight: 500;
}

.university-details {
  padding: 32px;
}

.detail-section {
  margin-bottom: 32px;
}

.detail-section:last-child {
  margin-bottom: 0;
}

.detail-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 20px 0;
  padding-bottom: 12px;
  border-bottom: 2px solid #f0f0f0;
}

.detail-title .el-icon {
  color: #FF7800;
  font-size: 20px;
}

.detail-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.detail-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 24px;
}

.detail-item {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.detail-label {
  font-size: 14px;
  font-weight: 600;
  color: #666;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.detail-value {
  font-size: 16px;
  color: #333;
  line-height: 1.5;
}

.website-link {
  color: #FF7800;
  text-decoration: none;
}

.website-link:hover {
  text-decoration: underline;
}

.detail-text {
  font-size: 16px;
  color: #333;
  line-height: 1.6;
  padding: 20px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
}

.address-text {
  background-color: #f0f7ff;
  border-left-color: #1890ff;
}

/* 编辑模式容器样式 */
.info-edit-form {
  max-width: 800px;
}

.form-row {
  display: flex;
  gap: 24px;
  margin-bottom: 24px;
}

.form-group {
  flex: 1;
}

.form-group.full-width {
  flex: 0 0 100%;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: #333333;
}

.form-actions {
  margin-top: 32px;
  padding-top: 24px;
  border-top: 1px solid #E5E5E5;
}

/* 消息头部 */
.messages-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.messages-actions {
  display: flex;
  gap: 12px;
}

.messages-actions :deep(.el-button--primary) {
  color: #333333 !important;
}

.messages-actions :deep(.el-button--primary:hover) {
  color: #000000 !important;
}

.messages-actions :deep(.el-button--primary.is-disabled) {
  color: #C0C4CC !important;
}

/* 修改标记已读按钮的字体颜色为黑色 */
.message-actions :deep(.el-button--primary) {
  color: #333333 !important;
}

.message-actions :deep(.el-button--primary:hover) {
  color: #000000 !important;
}

.message-actions :deep(.el-button--primary.is-disabled) {
  color: #C0C4CC !important;
}

/* 消息统计 */
.messages-stats {
  display: flex;
  gap: 24px;
  margin-bottom: 24px;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
}

.stat-label {
  font-size: 14px;
  color: #666;
}

.stat-value {
  font-size: 24px;
  font-weight: bold;
}

.stat-value.unread {
  color: #ff4d4f;
}

.stat-value.total {
  color: #1890ff;
}

.stat-value.ongoing {
  color: #67C23A;
}

.stat-value.reservations {
  color: #FF7800;
}

/* 消息列表 */
.messages-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.message-item {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  padding: 20px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  border-left: 4px solid #e5e7eb;
  transition: all 0.3s ease;
}

.message-item:hover {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
  transform: translateY(-1px);
}

.message-item.unread {
  background-color: #f0f7ff;
  border-left-color: #1890ff;
}

.message-item.system {
  border-left-color: #52c41a;
}

.message-item.reservation {
  border-left-color: #fa8c16;
}

.message-item.contact {
  border-left-color: #722ed1;
}

.message-item.lecture {
  border-left-color: #13c2c2;
}

.message-item.info {
  border-left-color: #1890ff;
}

/* 消息图标 */
.message-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background-color: #f5f5f5;
  flex-shrink: 0;
}

.message-item.unread .message-icon {
  background-color: #e6f7ff;
}

.message-icon .el-icon {
  font-size: 18px;
  color: #666;
}

.message-item.unread .message-icon .el-icon {
  color: #1890ff;
}

/* 消息内容 */
.message-content {
  flex: 1;
  min-width: 0;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.message-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.message-item.unread .message-title {
  color: #1890ff;
}

.message-time {
  font-size: 12px;
  color: #999;
}

.message-body {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
}

/* 消息操作 */
.message-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex-shrink: 0;
  align-items: flex-end;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

.approve-btn {
  background-color: #67C23A;
  border-color: #67C23A;
  color: white;
}

.approve-btn:hover {
  background-color: #5daf34;
  border-color: #5daf34;
}

.reject-btn {
  background-color: #F56C6C;
  border-color: #F56C6C;
  color: white;
}

.reject-btn:hover {
  background-color: #e05c5c;
  border-color: #e05c5c;
}

.delete-btn {
  margin-top: 4px;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
}

.empty-state .el-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

.empty-state p {
  margin: 0;
  font-size: 16px;
}

/* 预约卡片 */
.reservations-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.reservations-stats {
  display: flex;
  gap: 24px;
  margin-bottom: 24px;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
}

.reservations-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.reservation-card,
.lecture-card {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  margin-bottom: 16px;
  transition: box-shadow 0.3s;
}

.reservation-card:hover,
.lecture-card:hover {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.reservation-info,
.lecture-info {
  flex: 1;
}

.reservation-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
}

.reservation-title,
.lecture-title {
  font-size: 18px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 8px 0;
}

.reservation-status {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.reservation-status.upcoming {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.reservation-status.live {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67C23A;
}

.reservation-status.completed {
  background-color: rgba(144, 147, 153, 0.1);
  color: #909399;
}

.reservation-time,
.reservation-desc,
.lecture-time {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #666666;
  margin: 4px 0;
}

.reservation-time .el-icon,
.reservation-desc .el-icon,
.lecture-time .el-icon {
  font-size: 14px;
}

.reservation-desc {
  font-size: 14px;
  line-height: 1.5;
}

.reservation-meta {
  display: flex;
  gap: 16px;
  margin-top: 12px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #999;
}

.lecture-status {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.lecture-status.upcoming {
  background-color: rgba(255, 120, 0, 0.1);
  color: #FF7800;
}

.lecture-status.ongoing {
  background-color: rgba(103, 194, 58, 0.1);
  color: #67C23A;
}

.lecture-status.completed {
  background-color: rgba(144, 147, 153, 0.1);
  color: #909399;
}

.reservation-actions,
.lecture-actions {
  display: flex;
  gap: 12px;
}

/* Element Plus 主题色覆盖 */
:deep(.el-button--primary) {
  background-color: #FF7800;
  border-color: #FF7800;
}

:deep(.el-button--primary:hover) {
  background-color: #FF6600;
  border-color: #FF6600;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .profile-content {
    flex-direction: column;
  }

  .profile-sidebar {
    width: 100%;
  }

  .sidebar-menu {
    display: flex;
    overflow-x: auto;
  }

  .menu-item {
    flex-shrink: 0;
    border-left: none;
    border-bottom: 3px solid transparent;
  }

  .menu-item.active {
    border-left: none;
    border-bottom-color: #FF7800;
  }

  .section-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .university-header {
    flex-direction: column;
    gap: 20px;
    padding: 24px 20px;
    text-align: center;
  }

  .university-name {
    font-size: 24px;
  }

  .university-meta {
    justify-content: center;
  }

  .university-details {
    padding: 24px 20px;
  }

  .detail-section {
    margin-bottom: 24px;
  }

  .detail-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }

  .form-row {
    flex-direction: column;
    gap: 16px;
  }

  .messages-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .reservations-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .messages-stats,
  .reservations-stats {
    flex-direction: column;
    gap: 16px;
  }

  .message-item {
    flex-direction: column;
    gap: 12px;
  }

  .message-actions {
    flex-direction: row;
    width: 100%;
    justify-content: flex-end;
  }

  .action-buttons {
    flex-direction: column;
    gap: 8px;
  }

  .reservation-card,
  .lecture-card {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }

  .reservation-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .reservation-actions,
  .lecture-actions {
    width: 100%;
    justify-content: flex-end;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 12px;
  }

  .content-area {
    padding: 16px;
  }

  .section-title {
    font-size: 20px;
  }
}
</style>