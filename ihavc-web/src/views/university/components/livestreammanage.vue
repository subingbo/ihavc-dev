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
        <div class="filter-hint">默认只显示即将开始和直播中的直播</div>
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
          style="width: 180px; margin-left: 10px"
          clearable
        >
          <el-option label="直播中和即将开始" value="live_and_upcoming" />
          <el-option label="全部" value="all" />
          <el-option label="直播中" value="live" />
          <el-option label="即将开始" value="upcoming" />
          <el-option label="已结束" value="ended" />
        </el-select>
      </div>
    </div>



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
        
        <el-table-column label="直播主题" min-width="300">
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
              <!-- 负责人信息 -->
              <!-- <div class="stream-manager" v-if="row.manager">
                <div class="manager-info">
                  <el-avatar :size="20">{{ row.manager.name.charAt(0) }}</el-avatar>
                  <span class="manager-name">{{ row.manager.name }}</span>
                  <el-tag size="small" type="info">{{ row.manager.position }}</el-tag>
                </div>
              </div> -->
              <!-- 主播信息 -->
              <div class="stream-anchor" v-if="row.userName">
                <div class="anchor-info">
                  <div class="anchor-name">
                    <el-icon><User /></el-icon>
                    <span>主播：{{ row.userName }}</span>
                  </div>
                  <div class="anchor-department" v-if="row.universityName">
                    <el-icon><OfficeBuilding /></el-icon>
                    <span>{{ row.universityName }}</span>
                  </div>
                  <div class="anchor-pass" v-if="row.anchor && row.anchor.pass">
                    <el-icon><CollectionTag /></el-icon>
                    <span class="pass-text">{{ row.anchor.pass }}</span>
                    <el-button
                      type="text"
                      @click="copyStreamPass(row.anchor.pass)"
                      class="copy-stream-pass-btn"
                      size="small"
                      title="复制通行证"
                    >
                      <el-icon><DocumentCopy /></el-icon>
                    </el-button>
                  </div>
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
              <div class="button-wrapper">
                <el-button
                  type="primary"
                  :icon="VideoPlay"
                  @click="enterLivestream(row)"
                  v-if="row.status === 'live'"
                  size="small"
                >
                  进入直播
                </el-button>
              </div>
              <div class="button-wrapper">
                <el-button
                  type="success"
                  :icon="Edit"
                  @click="editStream(row)"
                  size="small"
                >
                  编辑
                </el-button>
              </div>
              <div class="button-wrapper">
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
      width="800px"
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

        <el-form-item label="主播姓名" required>
          <div class="anchor-info-section">
            <el-input
              v-model="form.userName"
              placeholder="请输入主播姓名"
              clearable
              style="margin-bottom: 12px"
            />
            <!-- <el-input
              v-model="anchorUniversity"
              placeholder="主播单位"
              readonly
              style="margin-bottom: 12px"
            /> -->
            <div class="pass-section">
              <el-button
                type="primary"
                :disabled="!canGeneratePass"
                @click="generatePass"
                :loading="generatingPass"
                style="margin-bottom: 12px"
              >
                {{ passButtonText }}
              </el-button>
              <div v-if="form.anchorPass" class="pass-display">
                <div class="pass-content">
                  <span class="pass-label">通行证：</span>
                  <span class="pass-text">{{ form.anchorPass }}</span>
                </div>
                <el-button
                  type="text"
                  @click="copyPass"
                  class="copy-btn"
                  title="复制通行证"
                >
                  <el-icon><DocumentCopy /></el-icon>
                </el-button>
              </div>
            </div>
          </div>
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

        <el-form-item label="直播类型" prop="liveType">
          <el-select v-model="form.liveType" placeholder="请选择直播类型" style="width: 100%">
            <el-option label="招生政策解读" value="招生政策解读" />
            <el-option label="专业介绍" value="专业介绍" />
            <el-option label="校园风光" value="校园风光" />
            <el-option label="就业指导" value="就业指导" />
            <el-option label="在线答疑" value="在线答疑" />
          </el-select>
        </el-form-item>

        <el-form-item label="直播负责人" prop="manager">
          <el-input
            v-model="selectedManagerName"
            placeholder="请选择直播负责人"
            readonly
            style="cursor: pointer"
            @click="openManagerSelector"
          >
            <template #suffix>
              <el-icon><User /></el-icon>
            </template>
          </el-input>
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

        <el-row :gutter="20">
          <el-col :span="14">
            <el-form-item label="开始时间" prop="startTime">
              <el-date-picker
                v-model="form.startTime"
                type="datetime"
                placeholder="选择开始时间"
                format="YYYY-MM-DD HH:mm:ss"
                value-format="YYYY-MM-DD HH:mm:ss"
                style="width: 100%"
                :disabled="isDatePickerDisabled"
                :disabled-date="disabledDate"
                @change="handleTimeChange"
              />
              <div v-if="timeDisabledMessage" class="time-warning">
                <el-icon><WarningFilled /></el-icon>
                <span>{{ timeDisabledMessage }}</span>
              </div>
              <div v-else-if="timeWarning" class="time-warning">
                <el-icon><WarningFilled /></el-icon>
                <span>{{ timeWarning }}</span>
              </div>
            </el-form-item>
          </el-col>
          <el-col :span="10">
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
          </el-col>
        </el-row>

        <el-form-item label="通知用户">
          <div class="notification-section">
            <!-- 一键全选 -->
            <div class="select-all-section">
              <el-checkbox
                v-model="selectAllUsers"
                :indeterminate="isIndeterminate"
                @change="handleSelectAllUsers"
              >
                全选所有用户
              </el-checkbox>
              <span class="selected-count">已选择 {{ selectedUsersCount }} 位用户</span>
            </div>

            <!-- 用户类型分组 -->
            <div class="user-type-groups">
              <!-- 普通用户 -->
              <div class="user-type-group">
                <div class="group-header" @click="toggleGroup('general')">
                  <el-checkbox
                    v-model="userTypeSelection.general"
                    :indeterminate="isTypeIndeterminate.general"
                    @change="handleTypeSelect('general')"
                    @click.stop
                  >
                    <span class="group-title">普通用户</span>
                    <span class="group-count">({{ selectedGeneralUsers.length }}/{{ generalUsers.length }})</span>
                  </el-checkbox>
                  <el-icon class="expand-icon" :class="{ expanded: expandedGroups.general }">
                    <ArrowDown />
                  </el-icon>
                </div>
                <div v-show="expandedGroups.general" class="group-content">
                  <div class="search-box">
                    <el-input
                      v-model="userSearch.general"
                      placeholder="搜索用户"
                      clearable
                      size="small"
                    >
                      <template #prefix>
                        <el-icon><Search /></el-icon>
                      </template>
                    </el-input>
                  </div>
                  <div class="user-list">
                    <el-checkbox-group v-model="selectedUserIds.general">
                      <div
                        v-for="user in filteredGeneralUsers"
                        :key="user.id"
                        class="user-item"
                      >
                        <el-checkbox :label="user.id">
                          <div class="user-info">
                            <el-avatar :size="32">{{ user.name.charAt(0) }}</el-avatar>
                            <div class="user-details">
                              <div class="user-name">{{ user.name }}</div>
                              <div class="user-email">{{ user.email }}</div>
                            </div>
                          </div>
                        </el-checkbox>
                      </div>
                    </el-checkbox-group>
                  </div>
                </div>
              </div>

              <!-- 中学用户 -->
              <div class="user-type-group">
                <div class="group-header" @click="toggleGroup('school')">
                  <el-checkbox
                    v-model="userTypeSelection.school"
                    :indeterminate="isTypeIndeterminate.school"
                    @change="handleTypeSelect('school')"
                    @click.stop
                  >
                    <span class="group-title">中学用户</span>
                    <span class="group-count">({{ selectedSchoolUsers.length }}/{{ schoolUsers.length }})</span>
                  </el-checkbox>
                  <el-icon class="expand-icon" :class="{ expanded: expandedGroups.school }">
                    <ArrowDown />
                  </el-icon>
                </div>
                <div v-show="expandedGroups.school" class="group-content">
                  <div class="search-box">
                    <el-input
                      v-model="userSearch.school"
                      placeholder="搜索用户"
                      clearable
                      size="small"
                    >
                      <template #prefix>
                        <el-icon><Search /></el-icon>
                      </template>
                    </el-input>
                  </div>
                  <div class="user-list">
                    <el-checkbox-group v-model="selectedUserIds.school">
                      <div
                        v-for="user in filteredSchoolUsers"
                        :key="user.id"
                        class="user-item"
                      >
                        <el-checkbox :label="user.id">
                          <div class="user-info">
                            <el-avatar :size="32">{{ user.name.charAt(0) }}</el-avatar>
                            <div class="user-details">
                              <div class="user-name">{{ user.name }}</div>
                              <div class="user-email">{{ user.school }}</div>
                            </div>
                          </div>
                        </el-checkbox>
                      </div>
                    </el-checkbox-group>
                  </div>
                </div>
              </div>

              <!-- 高校用户 -->
              <div class="user-type-group">
                <div class="group-header" @click="toggleGroup('university')">
                  <el-checkbox
                    v-model="userTypeSelection.university"
                    :indeterminate="isTypeIndeterminate.university"
                    @change="handleTypeSelect('university')"
                    @click.stop
                  >
                    <span class="group-title">高校用户</span>
                    <span class="group-count">({{ selectedUniversityUsers.length }}/{{ universityUsers.length }})</span>
                  </el-checkbox>
                  <el-icon class="expand-icon" :class="{ expanded: expandedGroups.university }">
                    <ArrowDown />
                  </el-icon>
                </div>
                <div v-show="expandedGroups.university" class="group-content">
                  <div class="search-box">
                    <el-input
                      v-model="userSearch.university"
                      placeholder="搜索用户"
                      clearable
                      size="small"
                    >
                      <template #prefix>
                        <el-icon><Search /></el-icon>
                      </template>
                    </el-input>
                  </div>
                  <div class="user-list">
                    <el-checkbox-group v-model="selectedUserIds.university">
                      <div
                        v-for="user in filteredUniversityUsers"
                        :key="user.id"
                        class="user-item"
                      >
                        <el-checkbox :label="user.id">
                          <div class="user-info">
                            <el-avatar :size="32">{{ user.name.charAt(0) }}</el-avatar>
                            <div class="user-details">
                              <div class="user-name">{{ user.name }}</div>
                              <div class="user-email">{{ user.university }}</div>
                            </div>
                          </div>
                        </el-checkbox>
                      </div>
                    </el-checkbox-group>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm" :loading="submitting">
            {{ editingStream ? '更新' : '创建' }}
          </el-button>
          <el-button @click="showCreateDialog = false">取消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 负责人选择弹窗 -->
    <el-dialog
      v-model="showManagerSelector"
      title="选择直播负责人"
      width="1000px"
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
            v-for="manager in paginatedManagers"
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

        <!-- 分页组件 -->
        <div v-if="totalManagerPages > 1" class="manager-pagination">
          <el-pagination
            v-model:current-page="managerCurrentPage"
            :page-size="managerPageSize"
            :total="filteredManagers.length"
            layout="prev, pager, next, jumper"
            small
            background
          />
        </div>

        <div v-if="filteredManagers.length === 0" class="empty-result">
          <el-empty description="未找到匹配的负责人" :image-size="120" />
        </div>
      </div>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="cancelManagerSelection">取消</el-button>
          <el-button type="primary" @click="confirmManagerSelection" :disabled="!form.managerId">
            确定
          </el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  Plus, Search, VideoPlay, Edit, Delete, Calendar, User,
  OfficeBuilding, Phone, Message, Check, CollectionTag, ChatDotRound, Refresh, Star, DocumentCopy, WarningFilled, ArrowDown
} from '@element-plus/icons-vue'
import useUserStore from '@/store/modules/user'
import { addLiveRoom } from '../../../api/system/addLiveRoom'
import { getUniversityLiveRooms } from '../../../api/university/liveRooms'
import request from '../../../utils/request'

// 组件名称
defineOptions({
  name: 'LivestreamManage'
})

// 状态管理
const userStore = useUserStore()
const router = useRouter()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('live_and_upcoming')
const showCreateDialog = ref(false)
const showManagerSelector = ref(false)
const editingStream = ref(null)
const submitting = ref(false)
const formRef = ref()
const managerSearchKeyword = ref('')
const selectedManagerName = ref('')
const loading = ref(false)
const generatingPass = ref(false)
const originalAnchorInfo = ref({ realName: '', department: '' })
const timeWarning = ref('')

// 通知用户相关数据
const selectAllUsers = ref(false)
const userTypeSelection = reactive({
  general: false,
  school: false,
  university: false
})
const expandedGroups = reactive({
  general: false,
  school: false,
  university: false
})
const userSearch = reactive({
  general: '',
  school: '',
  university: ''
})
const selectedUserIds = reactive({
  general: [],
  school: [],
  university: []
})

// 模拟用户数据
const generalUsers = ref([
  { id: 101, name: '张三', email: 'zhangsan@example.com' },
  { id: 102, name: '李四', email: 'lisi@example.com' },
  { id: 103, name: '王五', email: 'wangwu@example.com' },
  { id: 104, name: '赵六', email: 'zhaoliu@example.com' },
  { id: 105, name: '孙七', email: 'sunqi@example.com' },
  { id: 106, name: '周八', email: 'zhouba@example.com' },
  { id: 107, name: '吴九', email: 'wujiu@example.com' },
  { id: 108, name: '郑十', email: 'zhengshi@example.com' }
])

const schoolUsers = ref([
  { id: 201, name: '陈老师', school: '北京第一中学' },
  { id: 202, name: '林老师', school: '上海第二中学' },
  { id: 203, name: '黄老师', school: '广州第三中学' },
  { id: 204, name: '刘老师', school: '深圳第四中学' },
  { id: 205, name: '何老师', school: '杭州第五中学' },
  { id: 206, name: '罗老师', school: '成都第六中学' }
])

const universityUsers = ref([
  { id: 301, name: '张教授', university: '北京大学' },
  { id: 302, name: '李教授', university: '清华大学' },
  { id: 303, name: '王教授', university: '复旦大学' },
  { id: 304, name: '赵教授', university: '上海交通大学' },
  { id: 305, name: '刘教授', university: '浙江大学' },
  { id: 306, name: '陈教授', university: '南京大学' },
  { id: 307, name: '杨教授', university: '中山大学' },
  { id: 308, name: '周教授', university: '武汉大学' }
])

// 负责人分页相关数据
const managerPageSize = ref(6)
const managerCurrentPage = ref(1)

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

// 直播间列表数据
const livestreams = ref([])

// 通知用户相关计算属性
const selectedGeneralUsers = computed(() => {
  return generalUsers.value.filter(user => selectedUserIds.general.includes(user.id))
})

const selectedSchoolUsers = computed(() => {
  return schoolUsers.value.filter(user => selectedUserIds.school.includes(user.id))
})

const selectedUniversityUsers = computed(() => {
  return universityUsers.value.filter(user => selectedUserIds.university.includes(user.id))
})

const selectedUsersCount = computed(() => {
  return selectedUserIds.general.length +
         selectedUserIds.school.length +
         selectedUserIds.university.length
})

const isIndeterminate = computed(() => {
  const totalUsers = generalUsers.value.length + schoolUsers.value.length + universityUsers.value.length
  const selected = selectedUsersCount.value
  return selected > 0 && selected < totalUsers
})

const isTypeIndeterminate = computed(() => ({
  general: selectedUserIds.general.length > 0 && selectedUserIds.general.length < generalUsers.value.length,
  school: selectedUserIds.school.length > 0 && selectedUserIds.school.length < schoolUsers.value.length,
  university: selectedUserIds.university.length > 0 && selectedUserIds.university.length < universityUsers.value.length
}))

const filteredGeneralUsers = computed(() => {
  if (!userSearch.general) return generalUsers.value
  const keyword = userSearch.general.toLowerCase()
  return generalUsers.value.filter(user =>
    user.name.toLowerCase().includes(keyword) ||
    user.email.toLowerCase().includes(keyword)
  )
})

const filteredSchoolUsers = computed(() => {
  if (!userSearch.school) return schoolUsers.value
  const keyword = userSearch.school.toLowerCase()
  return schoolUsers.value.filter(user =>
    user.name.toLowerCase().includes(keyword) ||
    user.school.toLowerCase().includes(keyword)
  )
})

const filteredUniversityUsers = computed(() => {
  if (!userSearch.university) return universityUsers.value
  const keyword = userSearch.university.toLowerCase()
  return universityUsers.value.filter(user =>
    user.name.toLowerCase().includes(keyword) ||
    user.university.toLowerCase().includes(keyword)
  )
})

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
  coverFile: null, // 保存原始文件对象
  liveType: '',
  leader: '',
  userName: '',
  managerId: null,
  anchorRealName: '',
  anchorDepartment: '',
  anchorPass: ''
})

// 表单验证规则
const rules = computed(() => {
  return {
    title: [
      { required: true, message: '请输入直播标题', trigger: 'blur' },
      { min: 5, max: 50, message: '标题长度在 5 到 50 个字符', trigger: 'blur' }
    ],
    description: [
      { max: 200, message: '描述长度不能超过 200 个字符', trigger: 'blur' }
    ],
    startTime: isDatePickerDisabled.value
      ? []
      : [{ required: true, message: '请选择开始时间', trigger: 'change' }],
    duration: [
      { required: true, message: '请输入预计时长', trigger: 'blur' }
    ],
    liveType: [
      { required: true, message: '请选择直播类型', trigger: 'change' }
    ],
    managerId: [
      { required: true, message: '请选择直播负责人', trigger: 'change' }
    ],
    userName: [
      { required: true, message: '请输入主播姓名', trigger: 'blur' }
    ]
  }
})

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
  if (statusFilter.value === 'live_and_upcoming') {
    // 默认只显示直播中和即将开始的
    filtered = filtered.filter(stream => stream.status === 'live' || stream.status === 'upcoming')
  } else if (statusFilter.value && statusFilter.value !== 'all') {
    // 其他单个状态筛选
    filtered = filtered.filter(stream => stream.status === statusFilter.value)
  }
  // 如果是 'all' 或空值，则显示所有

  return filtered
})

const filteredManagers = computed(() => {
  let filtered = availableManagers.value

  if (managerSearchKeyword.value) {
    const keyword = managerSearchKeyword.value.toLowerCase()
    filtered = filtered.filter(manager =>
      manager.name.toLowerCase().includes(keyword) ||
      manager.position.toLowerCase().includes(keyword) ||
      manager.college.toLowerCase().includes(keyword)
    )
  }

  return filtered
})

const paginatedManagers = computed(() => {
  const startIndex = (managerCurrentPage.value - 1) * managerPageSize.value
  const endIndex = startIndex + managerPageSize.value
  return filteredManagers.value.slice(startIndex, endIndex)
})

const totalManagerPages = computed(() => {
  return Math.ceil(filteredManagers.value.length / managerPageSize.value)
})

// 主播单位计算属性
const anchorUniversity = computed(() => {
  return userStore.username || ''
})

// 主播信息相关计算属性
const canGeneratePass = computed(() => {
  return form.anchorRealName.trim() && form.anchorDepartment.trim()
})

const passButtonText = computed(() => {
  if (generatingPass.value) return '生成中...'

  const currentInfo = {
    realName: form.anchorRealName.trim(),
    department: form.anchorDepartment.trim()
  }

  const originalInfo = originalAnchorInfo.value

  if (currentInfo.realName === originalInfo.realName &&
      currentInfo.department === originalInfo.department &&
      form.anchorPass) {
    return '重新生成'
  }

  return '生成通行证'
})

// 判断是否应该禁用日期选择器
const isDatePickerDisabled = computed(() => {
  // 如果不是编辑模式，不禁用
  if (!editingStream.value) {
    return false
  }

  // 如果是编辑模式，检查直播是否已经开始
  const startTime = new Date(editingStream.value.startTime).getTime()
  const currentTime = Date.now()

  // 如果当前时间已超过开始时间，禁用日期选择
  return currentTime >= startTime
})

// 时间提示信息
const timeDisabledMessage = computed(() => {
  if (editingStream.value) {
    const startTime = new Date(editingStream.value.startTime).getTime()
    const currentTime = Date.now()

    if (currentTime >= startTime) {
      return '直播已经开始，无法修改开始时间'
    }
  }
  return ''
})

// 时间验证相关方法
const disabledDate = (time) => {
  // 如果编辑已开始的直播，禁用所有日期
  if (isDatePickerDisabled.value) {
    return true
  }

  // 禁止选择当前时间之前的时间
  return time.getTime() < Date.now() - 8.64e7 // 减去一天，避免时区问题
}

const handleTimeChange = (value) => {
  if (!value) {
    timeWarning.value = ''
    return
  }

  const selectedTime = new Date(value).getTime()
  const currentTime = Date.now()

  if (selectedTime < currentTime) {
    timeWarning.value = '无法选择更早的时间'
  } else {
    timeWarning.value = ''
  }
}

// 方法

// 通知用户相关方法
const handleSelectAllUsers = (checked) => {
  if (checked) {
    // 全选所有用户
    selectedUserIds.general = generalUsers.value.map(u => u.id)
    selectedUserIds.school = schoolUsers.value.map(u => u.id)
    selectedUserIds.university = universityUsers.value.map(u => u.id)
    userTypeSelection.general = true
    userTypeSelection.school = true
    userTypeSelection.university = true
  } else {
    // 取消全选
    selectedUserIds.general = []
    selectedUserIds.school = []
    selectedUserIds.university = []
    userTypeSelection.general = false
    userTypeSelection.school = false
    userTypeSelection.university = false
  }
}

const handleTypeSelect = (type) => {
  const checked = userTypeSelection[type]

  let users, userIdKey
  if (type === 'general') {
    users = generalUsers.value
    userIdKey = 'general'
  } else if (type === 'school') {
    users = schoolUsers.value
    userIdKey = 'school'
  } else if (type === 'university') {
    users = universityUsers.value
    userIdKey = 'university'
  }

  if (checked) {
    selectedUserIds[userIdKey] = users.map(u => u.id)
  } else {
    selectedUserIds[userIdKey] = []
  }

  // 更新全选状态
  updateSelectAllStatus()
}

const updateSelectAllStatus = () => {
  const totalUsers = generalUsers.value.length + schoolUsers.value.length + universityUsers.value.length
  const selected = selectedUsersCount.value

  if (selected === 0) {
    selectAllUsers.value = false
  } else if (selected === totalUsers) {
    selectAllUsers.value = true
  } else {
    selectAllUsers.value = false
  }

  // 更新各类型选择状态
  userTypeSelection.general = selectedUserIds.general.length === generalUsers.value.length
  userTypeSelection.school = selectedUserIds.school.length === schoolUsers.value.length
  userTypeSelection.university = selectedUserIds.university.length === universityUsers.value.length
}

const toggleGroup = (type) => {
  expandedGroups[type] = !expandedGroups[type]
}

// !!!DANGER 下面的代码用于登录接口未完成时的临时调试获取token，登录完成后必须删除
// import { login } from "@/api/login"

// const setToken = async () => {
//   try {
//     console.log('测试：获取token');
    
//     const resToken = await login("admin", "admin123")
//     mockUserStore.token = resToken.token
//     console.log("测试能否正确获取token :", mockUserStore.token == resToken.token);
//   }catch(err) {
//     console.error("UniversityProfile.vue获取token失败")
//     console.error(err)
//   }
// }

// // 绕开登录直接获取token
// setToken()

// 获取直播间列表
const fetchLiveRooms = async () => {
    if (!userStore.universityId) {
    ElMessage.error('未找到高校ID，无法获取直播间列表')
    return
  }

  try {
    loading.value = true
    const res = await getUniversityLiveRooms(userStore.universityId)
    console.log('获取直播间列表成功:', res)

    if (res.code === 200 && res.rows) {
      // 映射后端数据到前端格式
      livestreams.value = res.rows.map(room => ({
        id: room.id || room.liveRoomId,
        title: room.title,
        description: room.description || '',
        startTime: room.startTime,
        endTime: room.endTime,
        status: mapStatusFromBackend(room.status),
        viewerCount: room.viewerCount || 0,
        likeCount: room.likeCount || 0,
        liveType: room.liveType,
        leader: room.leader,
        userName: room.userName,
        universityId: room.universityId,
        universityName: room.universityName,
        coverImage: room.coverUrl || '/default-stream-cover.jpg',
        manager: room.manager || null,
        anchor: room.anchor || null
      }))
    } else {
      livestreams.value = []
      ElMessage.warning(res.msg || '未获取到直播间数据')
    }
  } catch (error) {
    console.error('获取直播间列表失败:', error)
    livestreams.value = []
    ElMessage.error('获取直播间列表失败，请稍后重试')
  } finally {
    loading.value = false
  }
}

// 创建直播间
const createLiveRoom = async (query) => {
  try {
    const res = await addLiveRoom(query)
    console.log(res);
    console.log("成功创建直播间");
  }catch (err) {
    console.error("创建直播间失败")
    console.log(err);
  }
}

// 映射后端状态到前端状态
const mapStatusFromBackend = (backendStatus) => {
  const statusMap = {
    0: 'upcoming',  // 即将开始
    1: 'live',      // 直播中
    2: 'ended'      // 已结束
  }
  return statusMap[backendStatus] || 'upcoming'
}

// 映射前端状态到后端状态
const mapStatusToBackend = (frontendStatus) => {
  const statusMap = {
    'upcoming': 0,  // 即将开始
    'live': 1,      // 直播中
    'ended': 2      // 已结束
  }
  return statusMap[frontendStatus] || 0
}

// 映射后端类型到前端类型
const mapTypeFromBackend = (backendType) => {
  const typeMap = {
    'policy': 'policy',
    'major': 'major',
    'campus': 'campus',
    'career': 'career',
    'qa': 'qa'
  }
  return typeMap[backendType] || 'policy'
}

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
  if (userStore.username) {
    const universityName = userStore.username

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

const cancelManagerSelection = () => {
  // 如果是编辑模式，保留原来的选择
  if (!editingStream.value) {
    form.managerId = null
    selectedManagerName.value = ''
  }
  showManagerSelector.value = false
}

const openManagerSelector = () => {
  // 重置分页状态
  managerCurrentPage.value = 1
  managerSearchKeyword.value = ''
  showManagerSelector.value = true
}

const editStream = (stream) => {
  editingStream.value = stream
  Object.assign(form, {
    title: stream.title,
    description: stream.description,
    startTime: stream.startTime,
    duration: stream.duration || 60,
    coverImage: stream.coverImage,
    liveType: stream.liveType || '',
    leader: stream.leader || '',
    userName: stream.userName || '',
    managerId: stream.manager?.id || null,
    anchorRealName: stream.anchor?.realName || '',
    anchorDepartment: stream.anchor?.department || '',
    anchorPass: stream.anchor?.pass || ''
  })

  // 设置负责人名称显示
  if (stream.leader) {
    selectedManagerName.value = stream.leader
  } else if (stream.manager) {
    selectedManagerName.value = `${stream.manager.name} - ${stream.manager.position}`
  } else {
    selectedManagerName.value = ''
  }

  // 保存主播信息用于按钮状态判断
  if (stream.anchor) {
    originalAnchorInfo.value = {
      realName: stream.anchor.realName || '',
      department: stream.anchor.department || ''
    }
  } else {
    originalAnchorInfo.value = { realName: '', department: '' }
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
  ).then(async () => {
    try {
      // 调用删除API
      const response = await request({
        url: `/system/room/${stream.id}`,
        method: 'delete'
      })

      console.log('删除直播间响应:', response)

      if (response.code === 200 || response.success) {
        // 从本地数据中删除
        const index = livestreams.value.findIndex(item => item.id === stream.id)
        if (index > -1) {
          livestreams.value.splice(index, 1)
        }
        ElMessage.success('直播已删除')
      } else {
        ElMessage.error(response.msg || '删除失败')
      }
    } catch (apiError) {
      console.error('删除直播间API调用失败:', apiError)
      // 如果API调用失败，仍然从本地删除（作为降级处理）
      const index = livestreams.value.findIndex(item => item.id === stream.id)
      if (index > -1) {
        livestreams.value.splice(index, 1)
      }
      ElMessage.warning('网络错误，已从本地删除')
    }
  }).catch(() => {
    // 用户取消删除
  })
}

const handleCoverChange = (file) => {
  // 保存原始文件对象用于上传
  form.coverFile = file.raw

  const reader = new FileReader()
  reader.onload = (e) => {
    form.coverImage = e.target.result
  }
  reader.readAsDataURL(file.raw)
}

const submitForm = async () => {
  if (!formRef.value) return

  try {
    // 自定义验证主播信息
    if (!form.userName.trim()) {
      ElMessage.error('请输入主播姓名')
      return
    }

    // 验证时间选择（仅在新建或编辑未开始的直播时验证）
    if (!isDatePickerDisabled.value) {
      if (!form.startTime) {
        ElMessage.error('请选择开始时间')
        return
      }

      const selectedTime = new Date(form.startTime).getTime()
      const currentTime = Date.now()

      if (selectedTime < currentTime) {
        ElMessage.error('无法选择更早的时间，请重新选择开始时间')
        return
      }
    }

    // 在编辑模式下，如果有leader字段，可以跳过managerId验证
    let skipManagerValidation = editingStream.value && editingStream.value.leader

    await formRef.value.validate()
    submitting.value = true

    // 获取负责人信息
    const manager = form.managerId ? availableManagers.value.find(m => m.id === form.managerId) : null

    // 获取主播信息
    const anchor = form.anchorRealName ? {
      realName: form.anchorRealName,
      department: form.anchorDepartment,
      pass: form.anchorPass
    } : null

    if (editingStream.value) {
      // 更新直播 - 调用真实的API
      const updateData = {
        id: editingStream.value.id,
        title: form.title,
        coverUrl: form.coverImage || '',
        userId: editingStream.value.userId || userStore.userId,
        streamKey: editingStream.value.streamKey,
        streamUrl: editingStream.value.streamUrl,
        hlsUrl: editingStream.value.hlsUrl,
        flvUrl: editingStream.value.flvUrl,
        status: mapStatusToBackend(editingStream.value.status),
        viewCount: editingStream.value.viewerCount || 0,
        likeCount: editingStream.value.likeCount || 0,
        startTime: form.startTime,
        endTime: editingStream.value.endTime,
        universityName: userStore.username || editingStream.value.universityName,
        universityId: userStore.universityId || editingStream.value.universityId,
        liveType: form.liveType,
        leader: manager ? manager.name : form.leader,
        description: form.description,
        userName: form.userName
      }

      try {
        const response = await request({
          url: '/system/room',
          method: 'put',
          data: updateData
        })

        console.log('更新直播间响应:', response)

        if (response.code === 200) {
          // 更新本地数据
          const index = livestreams.value.findIndex(item => item.id === editingStream.value.id)
          if (index > -1) {
            livestreams.value[index] = {
              ...livestreams.value[index],
              title: form.title,
              description: form.description,
              startTime: form.startTime,
              liveType: form.liveType,
              leader: manager ? manager.name : form.leader,
              userName: form.userName,
              coverImage: form.coverImage,
              universityName: userStore.username || editingStream.value.universityName,
              universityId: userStore.universityId || editingStream.value.universityId
            }
          }
          ElMessage.success('直播更新成功')
        } else {
          ElMessage.error(response.msg || '更新失败')
        }
      } catch (apiError) {
        console.error('更新直播间API调用失败:', apiError)
        ElMessage.error('更新失败，请稍后重试')
      }
    } else {
      // 创建新直播
      const newStream = {
        id: Date.now(),
        ...form,
        status: 'upcoming',
        viewerCount: 0,
        universityId: userStore.universityId,
        manager: manager,
        anchor: anchor
      }

      // 准备FormData格式的数据
      const formData = new FormData()

      // 添加文件字段
      if (form.coverFile) {
        formData.append('file', form.coverFile)
      }

      // 准备JSON数据
      const liveRoomData = {
        title: form.title,
        userId: userStore.userId || 1001,
        createBy: userStore.username || 'admin',
        streamKey: `stream_${Date.now()}`,
        streamUrl: `rtmp://example.com/live/${Date.now()}`,
        hlsUrl: `https://example.com/live/${Date.now()}.m3u8`,
        flvUrl: `https://example.com/live/${Date.now()}.flv`,
        status: 0, // 0-未开播, 1-直播中, 2-直播结束
        viewCount: 0,
        likeCount: 0,
        startTime: form.startTime || null,
        endTime: null, // 暂时为空，直播开始时设置
        universityName: userStore.username || '示例大学',
        universityId: userStore.universityId || 1001,
        liveType: form.liveType,
        leader: manager ? manager.name : '',
        description: form.description,
        userName: form.userName
      }

      // 将JSON数据作为data字段添加
      formData.append('data', JSON.stringify(liveRoomData))

      await createLiveRoom(formData)
      // 重新获取直播间列表
      await fetchLiveRooms()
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
    coverFile: null,
    liveType: '',
    leader: '',
    userName: '',
    managerId: null,
    anchorRealName: '',
    anchorDepartment: '',
    anchorPass: ''
  })
  selectedManagerName.value = ''
  managerSearchKeyword.value = ''
  originalAnchorInfo.value = { realName: '', department: '' }
  generatingPass.value = false
  timeWarning.value = ''

  // 重置通知用户相关状态
  selectAllUsers.value = false
  userTypeSelection.general = false
  userTypeSelection.school = false
  userTypeSelection.university = false
  expandedGroups.general = false
  expandedGroups.school = false
  expandedGroups.university = false
  userSearch.general = ''
  userSearch.school = ''
  userSearch.university = ''
  selectedUserIds.general = []
  selectedUserIds.school = []
  selectedUserIds.university = []

  if (formRef.value) {
    formRef.value.resetFields()
  }
}

// 主播信息相关方法
const handleAnchorInfoChange = () => {
  // 如果主播信息发生变化，且已有通行证，则清除通行证
  if (form.anchorPass) {
    const currentInfo = {
      realName: form.anchorRealName.trim(),
      department: form.anchorDepartment.trim()
    }

    if (currentInfo.realName !== originalAnchorInfo.value.realName ||
        currentInfo.department !== originalAnchorInfo.value.department) {
      form.anchorPass = ''
    }
  }
}

const generatePass = async () => {
  if (!canGeneratePass.value) return

  generatingPass.value = true

  try {
    // 模拟API调用生成通行证
    await new Promise(resolve => setTimeout(resolve, 1500))

    // 生成通行证逻辑
    const timestamp = Date.now().toString(36)
    const nameCode = form.anchorRealName.substring(0, 2).toUpperCase()
    const deptCode = form.anchorDepartment.substring(0, 2).toUpperCase()
    const randomNum = Math.random().toString(36).substring(2, 6).toUpperCase()

    form.anchorPass = `STREAM-${nameCode}${deptCode}-${timestamp}-${randomNum}`

    // 保存当前主播信息
    originalAnchorInfo.value = {
      realName: form.anchorRealName.trim(),
      department: form.anchorDepartment.trim()
    }

    ElMessage.success('通行证生成成功')
  } catch (error) {
    console.error('生成通行证失败:', error)
    ElMessage.error('生成通行证失败，请重试')
  } finally {
    generatingPass.value = false
  }
}

const copyPass = async () => {
  if (!form.anchorPass) return

  try {
    await navigator.clipboard.writeText(form.anchorPass)
    ElMessage.success('通行证已复制到剪贴板')
  } catch (error) {
    // 降级方案：使用传统复制方法
    try {
      const textArea = document.createElement('textarea')
      textArea.value = form.anchorPass
      textArea.style.position = 'fixed'
      textArea.style.opacity = '0'
      document.body.appendChild(textArea)
      textArea.select()
      document.execCommand('copy')
      document.body.removeChild(textArea)
      ElMessage.success('通行证已复制到剪贴板')
    } catch (fallbackError) {
      console.error('复制失败:', fallbackError)
      ElMessage.error('复制失败，请手动复制')
    }
  }
}

const copyStreamPass = async (pass) => {
  if (!pass) return

  try {
    await navigator.clipboard.writeText(pass)
    ElMessage.success('通行证已复制到剪贴板')
  } catch (error) {
    // 降级方案：使用传统复制方法
    try {
      const textArea = document.createElement('textarea')
      textArea.value = pass
      textArea.style.position = 'fixed'
      textArea.style.opacity = '0'
      document.body.appendChild(textArea)
      textArea.select()
      document.execCommand('copy')
      document.body.removeChild(textArea)
      ElMessage.success('通行证已复制到剪贴板')
    } catch (fallbackError) {
      console.error('复制失败:', fallbackError)
      ElMessage.error('复制失败，请手动复制')
    }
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
  // 初始化数据，获取直播间列表
  console.log('直播管理组件已加载')
  fetchLiveRooms()
})

// 监听用户选择变化，更新全选状态
watch([
  () => selectedUserIds.general,
  () => selectedUserIds.school,
  () => selectedUserIds.university
], () => {
  updateSelectAllStatus()
}, { deep: true })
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

/* 封面图片样式优化 */
.cover-cell {
  display: flex;
  justify-content: center;
  align-items: center;
  width: 120px;
  height: 90px;
  flex-shrink: 0;
}

.cover-image {
  width: 100%;
  height: 100%;
  border-radius: 10px;
  object-fit: cover;
  box-shadow: 0 3px 10px rgba(0, 0, 0, 0.12);
  transition: all 0.3s ease;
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
  border-color: #FF7800;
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
  color: #FF7800;
  transform: scale(1.1);
}

/* 响应式图片自适应 */
@media (max-width: 768px) {
  .cover-cell {
    width: 90px;
    height: 68px;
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
  .cover-cell {
    width: 140px;
    height: 105px;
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
  align-items: center;
}

.button-wrapper {
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
}



.stream-actions .el-button {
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

.stream-actions .el-button--primary {
  background: linear-gradient(135deg, #FF7800 0%, #FF9C33 100%);
  box-shadow: 0 3px 8px rgba(255, 120, 0, 0.3);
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
  align-self: center;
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
    width: 100px;
    min-width: 100px;
  }

  .cover-cell {
    width: 90px;
    height: 68px;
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

/* 负责人选择器样式优化 */
.manager-selector {
  max-height: 500px;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.search-section {
  padding: 0 8px;
}

.manager-list {
  max-height: 400px;
  overflow-y: auto;
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
  gap: 16px;
  padding: 8px;
  margin-bottom: 20px;
}

.manager-pagination {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 16px 0;
  border-top: 1px solid #f0f0f0;
  margin-top: 16px;
}

.manager-pagination .el-pagination {
  justify-content: center;
}

.manager-card {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  padding: 20px;
  border: 2px solid #f0f0f0;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  background: #ffffff;
  position: relative;
  overflow: hidden;
  min-height: 120px;
}

.manager-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(64, 158, 255, 0.1), transparent);
  transition: left 0.6s ease;
}

.manager-card:hover::before {
  left: 100%;
}

.manager-card:hover {
  border-color: #FF7800;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  transform: translateY(-3px) scale(1.01);
  box-shadow: 0 8px 25px rgba(255, 120, 0, 0.2);
}

.manager-card.selected {
  border-color: #FF7800;
  background: linear-gradient(135deg, #fff5f0 0%, #ffffff 100%);
  box-shadow: 0 6px 25px rgba(255, 120, 0, 0.25);
  transform: translateY(-1px);
}

.manager-card.selected::after {
  content: '';
  position: absolute;
  top: 0;
  right: 0;
  width: 0;
  height: 0;
  border-style: solid;
  border-width: 0 30px 30px 0;
  border-color: transparent #FF7800 transparent transparent;
}

.manager-card.selected::before {
  content: '✓';
  position: absolute;
  top: 2px;
  right: 2px;
  color: white;
  font-size: 12px;
  font-weight: bold;
  z-index: 1;
}

.manager-avatar {
  flex-shrink: 0;
}

.manager-avatar .el-avatar {
  background: linear-gradient(135deg, #FF7800 0%, #FF9C33 100%);
  font-weight: 600;
  color: white;
}

.manager-details {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.manager-name {
  margin: 0;
  font-size: 18px;
  font-weight: 600;
  color: #333;
}

.manager-position {
  margin: 0;
  font-size: 14px;
  color: #666;
  font-weight: 500;
}

.manager-contact {
  display: flex;
  flex-direction: column;
  gap: 6px;
  margin-top: 8px;
}

.contact-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  color: #888;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.contact-item .el-icon {
  font-size: 14px;
  color: #FF7800;
  flex-shrink: 0;
}

.contact-item span {
  flex: 1;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.manager-select {
  flex-shrink: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
}

.selected-icon {
  color: #FF7800;
  font-size: 20px;
  font-weight: bold;
}

.empty-result {
  padding: 40px 0;
}

/* 负责人选择器滚动条样式 */
.manager-list::-webkit-scrollbar {
  width: 6px;
}

.manager-list::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.manager-list::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.manager-list::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

/* 负责人选择器响应式设计 */
@media (max-width: 768px) {
  .manager-card {
    flex-direction: column;
    text-align: center;
    gap: 12px;
    padding: 16px;
  }
  
  .manager-contact {
    justify-content: center;
    gap: 12px;
  }
  
  .manager-details {
    align-items: center;
  }
}

/* 负责人选择器动画效果 */
.manager-card {
  animation: slideInUp 0.5s ease forwards;
}

@keyframes slideInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 负责人选择器搜索框样式 */
.search-section .el-input {
  border-radius: 10px;
  overflow: hidden;
}

.search-section .el-input__wrapper {
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  transition: all 0.3s ease;
}

.search-section .el-input__wrapper:hover {
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.search-section .el-input__wrapper.is-focus {
  box-shadow: 0 4px 16px rgba(255, 120, 0, 0.2);
}



/* 弹窗文字大小优化 */
:deep(.el-dialog) {
  font-size: 16px;
}

:deep(.el-dialog__title) {
  font-size: 20px;
  font-weight: 600;
}

:deep(.el-form-item__label) {
  font-size: 16px !important;
  font-weight: 500;
}

:deep(.el-input__inner) {
  font-size: 15px !important;
}

:deep(.el-textarea__inner) {
  font-size: 15px !important;
}

:deep(.el-select__wrapper) {
  font-size: 15px !important;
}

:deep(.el-date-editor) {
  font-size: 15px !important;
}

:deep(.el-input-number) {
  font-size: 15px !important;
}

:deep(.form-tip) {
  font-size: 14px;
}

:deep(.el-input__wrapper.is-focus) {
  border-color:#FF7800 !important;
  box-shadow: 0 0 0 1px #FF7800 inset;
}


/* 主播信息样式 */
.anchor-info-section {
  width: 100%;
  max-width: 500px;
}

.pass-section {
  margin-top: 8px;
}

.pass-display {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 16px;
  background-color: #f0f8ff;
  border: 1px solid #91d5ff;
  border-radius: 8px;
  transition: all 0.3s ease;
}

.pass-display:hover {
  background-color: #e6f7ff;
  border-color: #40a9ff;
}

.pass-content {
  display: flex;
  align-items: center;
  gap: 8px;
  flex: 1;
  min-width: 0;
}

.pass-label {
  font-size: 14px;
  font-weight: 500;
  color: #FF7800;
  white-space: nowrap;
}

.pass-text {
  font-size: 15px;
  font-weight: 600;
  color: #333;
  font-family: 'Courier New', monospace;
  background: linear-gradient(135deg, #1890ff, #40a9ff);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  flex: 1;
  min-width: 0;
}

.copy-btn {
  flex-shrink: 0;
  margin-left: 12px;
  padding: 6px;
  border-radius: 6px;
  transition: all 0.3s ease;
}

.copy-btn:hover {
  background-color: #FF7800;
  color: white;
  transform: scale(1.1);
}

/* 直播列表中的主播信息样式 */
.stream-anchor {
  margin-top: 12px;
  padding-top: 12px;
  border-top: 1px solid #f0f0f0;
}

.anchor-info {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding: 12px 16px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  border-radius: 8px;
  border: 1px solid #e9ecef;
  transition: all 0.3s ease;
}

.anchor-info:hover {
  background: linear-gradient(135deg, #f1f3f4 0%, #ffffff 100%);
  border-color: #d6d9dc;
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.anchor-name,
.anchor-department,
.anchor-pass {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
}

.anchor-name .el-icon {
  color: #FF7800;
  font-size: 16px;
}

.anchor-department .el-icon {
  color: #FF7800;
  font-size: 16px;
}

.anchor-name span {
  font-weight: 500;
  color: #333;
}

.anchor-department span {
  color: #666;
}

.anchor-pass {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 12px;
  background: linear-gradient(135deg, #fff5f0 0%, #ffffff 100%);
  border: 1px solid #ffccc7;
  border-radius: 6px;
}

.anchor-pass .el-icon:not(.copy-stream-pass-btn .el-icon) {
  color: #FF7800;
  font-size: 16px;
  flex-shrink: 0;
}

.anchor-pass .pass-text {
  font-family: 'Courier New', monospace;
  font-size: 13px;
  font-weight: 600;
  color: #d46b08;
  flex: 1;
  min-width: 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  background: linear-gradient(135deg, #FF7800 0%, #FF9C33 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.copy-stream-pass-btn {
  flex-shrink: 0;
  margin-left: 8px;
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 0.3s ease;
  color: #FF7800 !important;
}

.copy-stream-pass-btn:hover {
  background-color: #FF7800;
  color: white !important;
  transform: scale(1.1);
}

.copy-stream-pass-btn .el-icon {
  color: inherit !important;
}

/* 时间警告样式 */
.time-warning {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-top: 8px;
  padding: 8px 12px;
  background-color: #fef0f0;
  border: 1px solid #fde2e2;
  border-radius: 6px;
  color: #f56c6c;
  font-size: 14px;
  animation: fadeIn 0.3s ease;
}

.time-warning .el-icon {
  color: #f56c6c;
  font-size: 16px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .anchor-info-section {
    max-width: 100%;
  }

  .pass-display {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }

  .copy-btn {
    margin-left: 0;
    align-self: flex-end;
  }

  .anchor-pass {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .copy-stream-pass-btn {
    margin-left: 0;
    align-self: flex-end;
  }
}

/* 通知用户样式 */
.notification-section {
  width: 100%;
  max-width: 600px;
  padding: 16px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  border-radius: 12px;
  border: 1px solid #e9ecef;
}

.select-all-section {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 16px;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  border-radius: 8px;
  border: 1px solid #e9ecef;
  margin-bottom: 16px;
}

.select-all-section .el-checkbox {
  font-weight: 600;
  font-size: 15px;
}

.selected-count {
  font-size: 14px;
  color: #FF7800;
  font-weight: 500;
  padding: 4px 12px;
  background: linear-gradient(135deg, #fff5f0 0%, #ffffff 100%);
  border-radius: 12px;
  border: 1px solid #ffccc7;
}

.user-type-groups {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.user-type-group {
  background: #ffffff;
  border-radius: 8px;
  border: 1px solid #e9ecef;
  overflow: hidden;
  transition: all 0.3s ease;
}

.user-type-group:hover {
  border-color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.1);
}

.group-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 16px;
  cursor: pointer;
  background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
  transition: all 0.3s ease;
}

.group-header:hover {
  background: linear-gradient(135deg, #f1f3f4 0%, #ffffff 100%);
}

.group-header .el-checkbox {
  flex: 1;
  font-weight: 500;
  font-size: 14px;
}

.group-title {
  color: #333;
  font-weight: 600;
  margin-right: 8px;
}

.group-count {
  color: #888;
  font-size: 13px;
  font-weight: 400;
}

.expand-icon {
  transition: transform 0.3s ease;
  color: #888;
  font-size: 14px;
}

.expand-icon.expanded {
  transform: rotate(180deg);
  color: #FF7800;
}

.group-content {
  padding: 12px;
  border-top: 1px solid #f0f0f0;
  background: #ffffff;
}

.search-box {
  margin-bottom: 12px;
}

.user-list {
  max-height: 200px;
  overflow-y: auto;
  padding: 4px;
  border: 1px solid #f0f0f0;
  border-radius: 6px;
  background: #fafafa;
}

.user-list::-webkit-scrollbar {
  width: 6px;
}

.user-list::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.user-list::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.user-list::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

.user-item {
  padding: 8px;
  border-bottom: 1px solid #f0f0f0;
  transition: all 0.2s ease;
}

.user-item:last-child {
  border-bottom: none;
}

.user-item:hover {
  background: #f8f9fa;
  border-radius: 4px;
}

.user-item .el-checkbox {
  width: 100%;
  margin: 0;
}

.user-item .el-checkbox :deep(.el-checkbox__label) {
  width: 100%;
  padding-left: 8px;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 12px;
  width: 100%;
}

.user-info .el-avatar {
  background: linear-gradient(135deg, #FF7800 0%, #FF9C33 100%);
  font-weight: 600;
  color: white;
  flex-shrink: 0;
}

.user-details {
  flex: 1;
  min-width: 0;
}

.user-name {
  font-size: 14px;
  font-weight: 500;
  color: #333;
  margin-bottom: 2px;
}

.user-email {
  font-size: 12px;
  color: #888;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

/* 通知用户响应式设计 */
@media (max-width: 768px) {
  .notification-section {
    max-width: 100%;
    padding: 12px;
  }

  .select-all-section {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .user-list {
    max-height: 150px;
  }

  .group-header {
    padding: 10px 12px;
  }

  .group-content {
    padding: 8px;
  }
}

</style>


