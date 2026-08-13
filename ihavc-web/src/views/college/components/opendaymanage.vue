<template>
  <div class="openday-manage">
    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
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
    <div class="openday-list" v-loading="loading">
      <el-card
        v-for="openDay in filteredOpenDays"
        :key="openDay.id"
        class="openday-card"
        shadow="hover"
      >
        <div class="openday-header">
          <!-- 左边：开放日信息 -->
          <div class="openday-info">
            <div class="openday-title-row">
              <h4 class="openday-title">{{ openDay.title }}</h4>
            </div>
            <p class="openday-description">{{ openDay.description }}</p>
            <div class="openday-meta">
              <div class="meta-item">
                <el-icon><Calendar /></el-icon>
                <span>{{ formatDate(openDay.startTime) }} - {{ formatDate(openDay.endTime) }}</span>
              </div>
              <div class="meta-item" v-if="openDay.location">
                <el-icon><Location /></el-icon>
                <span>{{ openDay.location }}</span>
              </div>
            </div>
          </div>

          <!-- 右边：状态和时间信息 -->
          <div class="openday-status-time">
            <div class="status-badge">
              <div class="status-dot" :class="openDay.status"></div>
              <span class="status-text">{{ getStatusText(openDay.status) }}</span>
            </div>
            <div class="time-info">
              <el-icon><Calendar /></el-icon>
              <span>{{ formatDateTime(openDay.startTime) }}</span>
            </div>
          </div>
        </div>

        <!-- 直播信息 - 可折叠 -->
        <el-collapse class="live-section-collapse">
          <el-collapse-item name="live">
            <template #title>
              <div class="section-subtitle">
                <el-icon><VideoCamera /></el-icon>
                直播设置
                <el-tag v-if="openDay.liveRoom" size="small" type="success" style="margin-left: 8px">
                  已配置
                </el-tag>
                <el-tag v-else size="small" type="info" style="margin-left: 8px">
                  未配置
                </el-tag>
              </div>
            </template>

            <div v-if="openDay.liveRoom" class="live-info">
              <div class="live-field">
                <div class="field-label">直播标题</div>
                <div class="field-value">{{ openDay.liveRoom.title || '未设置' }}</div>
              </div>
              <div class="live-field">
                <div class="field-label">直播描述</div>
                <div class="field-value">{{ openDay.liveRoom.description || '未设置' }}</div>
              </div>
              <div class="live-field">
                <div class="field-label">推流地址</div>
                <div class="stream-info">
                  <span class="stream-url">{{ openDay.liveRoom.streamUrl || '未设置' }}</span>
                  <el-button v-if="openDay.liveRoom.streamUrl" size="small" type="text" @click="copyStreamUrl(openDay.liveRoom.streamUrl)">
                    复制
                  </el-button>
                </div>
              </div>
              <div class="live-field">
                <div class="field-label">推流密钥</div>
                <div class="stream-info">
                  <span class="stream-key">{{ openDay.liveRoom.streamKey || '未设置' }}</span>
                  <el-button v-if="openDay.liveRoom.streamKey" size="small" type="text" @click="copyStreamKey(openDay.liveRoom.streamKey)">
                    复制
                  </el-button>
                </div>
              </div>
              <div class="live-field" v-if="openDay.liveRoom.coverUrl">
                <div class="field-label">直播封面</div>
                <div class="cover-preview">
                  <el-image 
                    :src="openDay.liveRoom.coverUrl" 
                    :preview-src-list="[openDay.liveRoom.coverUrl]"
                    fit="cover"
                    style="width: 80px; height: 60px; border-radius: 4px;"
                  />
                </div>
              </div>
              <div class="live-actions">
                <el-button size="small" type="primary" @click="editLiveRoom(openDay)">
                  编辑直播设置
                </el-button>
                <el-button size="small" type="danger" @click="deleteLiveRoom(openDay)">
                  删除直播
                </el-button>
              </div>
            </div>
            <div v-else class="no-live-content">
              <div class="no-live">暂无直播配置</div>
              <el-button size="small" type="primary" @click="createLiveRoom(openDay)">
                创建直播配置
              </el-button>
            </div>
          </el-collapse-item>
        </el-collapse>

        <!-- 老师信息 - 可折叠 -->
        <el-collapse class="teacher-section-collapse">
          <el-collapse-item name="teachers">
            <template #title>
              <div class="section-subtitle">
                <el-icon><User /></el-icon>
                指派老师
                <el-tag v-if="openDay.teachers && openDay.teachers.length > 0" size="small" type="info" style="margin-left: 8px">
                  {{ openDay.teachers.length }}
                </el-tag>
              </div>
            </template>

            <div v-if="openDay.teachers && openDay.teachers.length > 0">
              <div class="teacher-info" v-for="teacher in openDay.teachers" :key="teacher.id">
                <el-avatar :size="32">{{ (teacher.name || teacher.teacherName) && (teacher.name || teacher.teacherName).charAt(0) }}</el-avatar>
                <div class="teacher-details">
                  <div class="teacher-name">{{ teacher.name || teacher.teacherName }}</div>
                  <div class="teacher-contact">{{ teacher.title || teacher.position }} · {{ teacher.college || teacher.collegeName }}</div>
                  <div class="teacher-status" v-if="teacher.status" :class="getTeacherStatusClass(teacher.status)">
                    <el-icon><Timer /></el-icon>
                    <span>{{ teacher.status }}</span>
                  </div>
                </div>
                <div class="teacher-actions">
                  <el-button
                    size="small"
                    type="text"
                    @click="removeTeacher(openDay, teacher)"
                    :icon="Delete"
                    class="remove-teacher-btn"
                  >
                    移除
                  </el-button>
                </div>
              </div>
              <el-button
                size="small"
                type="text"
                @click="addTeacher(openDay)"
                :icon="Plus"
                class="add-teacher-btn"
              >
                添加老师
              </el-button>
            </div>
            <div v-else class="no-teachers-content">
              <div class="no-teachers">暂无指派老师</div>
              <el-button
                size="small"
                type="text"
                @click="addTeacher(openDay)"
                :icon="Plus"
                class="add-teacher-btn"
              >
                添加老师
              </el-button>
            </div>
          </el-collapse-item>
        </el-collapse>
      </el-card>
    </div>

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

    <!-- 添加老师对话框 -->
    <el-dialog
      v-model="showAddTeacherDialog"
      title="添加参与老师"
      width="500px"
    >
      <el-form :model="teacherForm" label-width="80px">
        <el-form-item label="选择老师">
          <el-select
            v-model="teacherForm.selectedTeachers"
            multiple
            placeholder="请选择参与的老师"
            style="width: 100%"
            filterable
          >
            <el-option
              v-for="teacher in availableTeachers"
              :key="teacher.id"
              :label="teacher.name"
              :value="teacher.id"
            />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showAddTeacherDialog = false">取消</el-button>
          <el-button type="primary" @click="addTeachers" :loading="addingTeachers">
            添加
          </el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 直播配置对话框 -->
    <el-dialog
      v-model="showLiveRoomDialog"
      :title="editingLiveRoom ? '编辑直播配置' : '创建直播配置'"
      width="600px"
      draggable
      overflow
      @closed="resetLiveRoomForm"
    >
      <el-form :model="liveRoomForm" label-width="100px">
        <el-form-item label="直播标题" required>
          <el-input
            v-model="liveRoomForm.title"
            placeholder="请输入直播标题"
            maxlength="50"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="直播描述">
          <el-input
            v-model="liveRoomForm.description"
            type="textarea"
            :rows="3"
            placeholder="请输入直播描述"
            maxlength="200"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="推流地址" required>
          <el-input
            v-model="liveRoomForm.streamUrl"
            placeholder="请输入推流地址"
          />
        </el-form-item>

        <el-form-item label="推流密钥" required>
          <el-input
            v-model="liveRoomForm.streamKey"
            placeholder="请输入推流密钥"
            type="password"
            show-password
          />
        </el-form-item>

        <el-form-item label="直播类型" required>
          <el-select v-model="liveRoomForm.liveType" placeholder="请选择直播类型" style="width: 100%">
            <el-option label="开放日直播" value="开放日直播" />
            <el-option label="招生宣讲" value="招生宣讲" />
            <el-option label="专业介绍" value="专业介绍" />
            <el-option label="校园参观" value="校园参观" />
            <el-option label="在线答疑" value="在线答疑" />
          </el-select>
        </el-form-item>

        <el-form-item label="直播负责人" required>
          <el-input
            v-model="liveRoomForm.leader"
            placeholder="请输入直播负责人姓名"
            maxlength="20"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="主播姓名" required>
          <el-input
            v-model="liveRoomForm.userName"
            placeholder="请输入主播姓名"
            maxlength="20"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="直播封面">
          <el-upload
            class="cover-uploader"
            action="#"
            :show-file-list="false"
            :before-upload="handleCoverUpload"
            accept="image/jpeg,image/png"
          >
            <div v-if="coverPreviewUrl" class="cover-preview-container">
              <el-image
                :src="coverPreviewUrl"
                fit="cover"
                class="cover-image"
              />
              <div class="cover-overlay">
                <el-icon><Plus /></el-icon>
                <span>更换封面</span>
              </div>
            </div>
            <div v-else class="cover-uploader-trigger">
              <el-icon><Plus /></el-icon>
              <div class="el-upload__text">点击上传封面</div>
              <div class="el-upload__tip">支持 JPG/PNG 格式，大小不超过 2MB</div>
            </div>
          </el-upload>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showLiveRoomDialog = false">取消</el-button>
          <el-button type="primary" @click="submitLiveRoom" :loading="submittingLiveRoom">
            {{ editingLiveRoom ? '更新' : '创建' }}
          </el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 指派老师对话框 -->
    <el-dialog
      v-model="showAssignTeacherDialog"
      title="指派老师"
      width="600px"
    >
      <div class="person-selector">
        <!-- 搜索框 -->
        <div class="search-section">
          <el-input
            v-model="teacherSearchKeyword"
            placeholder="搜索老师姓名"
            clearable
            @input="handleTeacherSearch"
          >
            <template #prefix>
              <el-icon><Search /></el-icon>
            </template>
          </el-input>
        </div>

        <!-- 老师列表 -->
        <div class="teacher-list" v-loading="loadingTeachers">
          <div
            v-for="teacher in filteredTeachers"
            :key="teacher.id"
            class="teacher-item"
            :class="{ 'selected': selectedTeacher?.id === teacher.id }"
            @click="selectTeacher(teacher)"
          >
            <div class="teacher-card">
              <div class="teacher-avatar">
                <el-avatar :size="48">{{ teacher.name.charAt(0) }}</el-avatar>
              </div>
              <div class="teacher-info">
                <div class="teacher-name">{{ teacher.name }}</div>
                <div class="teacher-details">
                  <span class="teacher-college">{{ teacher.college }}</span>
                  <span class="teacher-phone">{{ teacher.phone }}</span>
                </div>
              </div>
              <div class="teacher-select">
                <el-icon v-if="selectedTeacher?.id === teacher.id" color="#409eff">
                  <Check />
                </el-icon>
              </div>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <el-empty
          v-if="filteredTeachers.length === 0 && !loadingTeachers"
          description="未找到匹配的老师"
          :image-size="120"
        />

        <!-- 选中信息显示 -->
        <div class="selected-info" v-if="selectedTeacher">
          <el-divider content-position="left">已选老师信息</el-divider>
          <div class="selected-details">
            <el-descriptions :column="2" border>
              <el-descriptions-item label="姓名">{{ selectedTeacher.name }}</el-descriptions-item>
              <el-descriptions-item label="工号">{{ selectedTeacher.employeeId }}</el-descriptions-item>
              <el-descriptions-item label="所属学院">{{ selectedTeacher.college }}</el-descriptions-item>
              <el-descriptions-item label="联系电话">{{ selectedTeacher.phone }}</el-descriptions-item>
              <el-descriptions-item label="职称">{{ selectedTeacher.title }}</el-descriptions-item>
              <el-descriptions-item label="邮箱">{{ selectedTeacher.email }}</el-descriptions-item>
            </el-descriptions>
          </div>
        </div>
      </div>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showAssignTeacherDialog = false">取消</el-button>
          <el-button
            type="primary"
            @click="confirmAssignTeacher"
            :loading="assigningTeacher"
            :disabled="!selectedTeacher"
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
  View, Switch, ChatDotRound, Refresh, Star, Ticket, Calendar, Location, VideoCamera
} from '@element-plus/icons-vue'
import useUserStore from '@/store/modules/user'
import { listOpenDay, addOpenDay, updateOpenDay, delOpenDay, getOpenDay } from '@/api/system/openDay'
import { listOpenTeacher, addOpenTeacher, delOpenTeacher, delOpenTeacherByOpenDayAndTeacher } from '@/api/system/openTeacher'
import { getOpenDaysByCollege, getCollege } from '@/api/system/college'
import { listTeacher, listTeacherByCollegeId, getTeacher } from '@/api/system/teacher'
import { getUniversity } from '@/api/system/university'
import { 
  listLiveRoom, addLiveRoom, updateLiveRoom, delLiveRoom, getLiveRoom, 
  uploadCover 
} from '@/api/system/liveRoom'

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
const showAddTeacherDialog = ref(false)
const showAssignTeacherDialog = ref(false)
const showLiveRoomDialog = ref(false)
const editingOpenDay = ref(null)
const currentOpenDay = ref(null)
const currentTeacher = ref(null)
const submitting = ref(false)
const addingTeachers = ref(false)
const assigningTeacher = ref(false)
const loadingTeachers = ref(false)
const teacherSearchKeyword = ref('')
const selectedTeacher = ref(null)
const highlightInput = ref('')
const formRef = ref()

// 直播相关数据
const liveRoomForm = ref({
  title: '',
  description: '',
  streamUrl: '',
  streamKey: '',
  liveType: '开放日直播',
  leader: '',
  userName: '',
  coverFile: null,
  coverUrl: ''
})
const editingLiveRoom = ref(null)
const submittingLiveRoom = ref(false)
const coverPreviewUrl = ref('')

// 消息管理相关数据
const selectedMessages = ref([])
const isBatchMode = ref(false)


// 开放日列表数据
const openDays = ref([])

// 加载开放日列表
const loadOpenDays = async () => {
  loading.value = true
  try {
    // 获取当前用户的collegeId并传递给API
    // 对于学院用户，使用deptId作为collegeId
    const collegeId = userStore.deptId
    console.log('当前用户deptId:', collegeId)
    console.log('当前用户信息:', userStore)
    
    if (!collegeId) {
      ElMessage.error('未获取到学院ID，请先登录')
      openDays.value = []
      return
    }
    
    const response = await getOpenDaysByCollege(collegeId)
    console.log('API响应:', response)
    const allOpenDays = response.openDays || response.rows || response.data || []
    console.log('处理后的开放日数据:', allOpenDays)
    
    // 为每个开放日映射状态并加载关联的老师信息和直播信息
    for (const openDay of allOpenDays) {
      // 映射后端状态到前端状态
      openDay.status = mapBackendStatusToFrontend(openDay.status)
      
      try {
        const teacherResponse = await listOpenTeacher({ openId: openDay.id })
        console.log(`开放日 ${openDay.id} 的老师响应:`, teacherResponse)
        const rawTeachers = teacherResponse.rows || teacherResponse.data || []
        
        // 使用 getTeacher 接口获取完整的老师信息
        openDay.teachers = []
        for (const teacher of rawTeachers) {
          try {
            // 获取老师ID - 尝试多种可能的字段名
            const teacherId = teacher.teacherId || teacher.id || teacher.userId
            if (teacherId) {
              const teacherDetail = await getTeacher(teacherId)
              const teacherData = teacherDetail.data || teacherDetail
              
              // 使用 getTeacher 返回的完整老师信息
              openDay.teachers.push({
                id: teacherData.id || teacherId,
                name: teacherData.name || teacherData.teacherName || '未知老师',
                title: teacherData.title || teacherData.position || '老师',
                phone: teacherData.phone || teacherData.telephone || '',
                email: teacherData.email || '',
                status: '在线',
                openTeacherId: teacher.openTeacherId || teacher.id
              })
            }
          } catch (error) {
            console.error(`获取老师 ${teacher.teacherId || teacher.id} 详细信息失败:`, error)
            // 如果获取详细信息失败，使用原始数据
            openDay.teachers.push({
              id: teacher.id || teacher.teacherId || teacher.userId,
              name: teacher.name || teacher.teacherName || '未知老师',
              title: teacher.title || teacher.position || '老师',
              college: teacher.college || teacher.collegeName || '未知学院',
              phone: teacher.phone || teacher.telephone || '',
              email: teacher.email || '',
              status: '在线',
              openTeacherId: teacher.openTeacherId || teacher.id
            })
          }
        }
        
        console.log(`开放日 ${openDay.id} 的老师数据:`, openDay.teachers)
      } catch (error) {
        console.error(`加载开放日 ${openDay.id} 的老师信息失败:`, error)
        openDay.teachers = []
      }
      
      // 加载直播信息
      try {
        const liveRoomResponse = await listLiveRoom({ openDayId: openDay.id })
        console.log(`开放日 ${openDay.id} 的直播响应:`, liveRoomResponse)
        const liveRooms = liveRoomResponse.rows || liveRoomResponse.data || []
        openDay.liveRoom = liveRooms.length > 0 ? liveRooms[0] : null
      } catch (error) {
        console.error(`加载开放日 ${openDay.id} 的直播信息失败:`, error)
        openDay.liveRoom = null
      }
    }
    
    openDays.value = allOpenDays
  } catch (error) {
    console.error('加载开放日列表失败:', error)
    ElMessage.error('加载开放日列表失败')
    openDays.value = []
  } finally {
    loading.value = false
  }
}

// 状态映射函数：将后端状态映射到前端状态
const mapBackendStatusToFrontend = (backendStatus) => {
  const statusMap = {
    '0': 'active',      // 后端返回的"0"对应前端的"active"（进行中）
    '1': 'upcoming',    // 后端返回的"1"对应前端的"upcoming"（即将开始）
    '2': 'ended',       // 后端返回的"2"对应前端的"ended"（已结束）
    'active': 'active',
    'upcoming': 'upcoming',
    'ended': 'ended'
  }
  return statusMap[backendStatus] || 'upcoming' // 默认返回upcoming
}

// 组件挂载时加载数据
onMounted(() => {
  loadOpenDays()
  loadTeachersByCollege()
})

// 可选学院列表（模拟数据）
const availableColleges = ref([
  { id: 6, name: '物理学院' },
  { id: 7, name: '化学与分子工程学院' },
  { id: 8, name: '生命科学学院' },
  { id: 9, name: '城市与环境学院' },
  { id: 10, name: '法学院' },
  { id: 11, name: '马克思主义学院' },
  { id: 12, name: '政府管理学院' },
  { id: 13, name: '外国语学院' },
  { id: 14, name: '艺术学院' }
])

// 老师列表（从API获取）
const allTeachers = ref([])

// 加载学院老师列表
const loadTeachersByCollege = async () => {
  try {
    const collegeId = userStore.deptId
    
    if (!collegeId) {
      allTeachers.value = []
      return
    }
    
    // 使用listTeacher接口，支持传递collegeId和universityId参数
    const queryParams = {
      collegeId: collegeId
    }
    
    // 对于学院用户，需要先获取学院信息来获取universityId
    try {
      const collegeInfo = await getCollege(collegeId)
      
      // 从学院信息中提取universityId
      const universityId = collegeInfo.data?.universityId || collegeInfo.universityId
      
      if (universityId) {
        queryParams.universityId = universityId
      }
    } catch (collegeError) {
      // 获取学院信息失败，将只使用collegeId查询
    }
    
    const response = await listTeacher(queryParams)
    
    // 处理API响应，适配不同的响应格式
    const teachersData = response.rows || response.data || response || []
    
    // 映射API返回的数据到前端需要的格式
    allTeachers.value = teachersData.map(teacher => ({
      id: teacher.id || teacher.teacherId,
      name: teacher.name || teacher.teacherName,
      employeeId: teacher.employeeId || teacher.teacherNo,
      college: teacher.college || teacher.collegeName,
      phone: teacher.phone || teacher.telephone,
      title: teacher.title || teacher.position,
      email: teacher.email
    }))
  } catch (error) {
    console.error('加载老师列表失败:', error)
    ElMessage.error('加载老师列表失败')
    allTeachers.value = []
  }
}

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

const teacherForm = reactive({
  selectedTeachers: []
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

// 过滤后的老师列表
const filteredTeachers = computed(() => {
  if (!teacherSearchKeyword.value) {
    return allTeachers.value
  }

  return allTeachers.value.filter(teacher =>
    teacher.name.includes(teacherSearchKeyword.value) ||
    teacher.college.includes(teacherSearchKeyword.value) ||
     teacher.phone.includes(teacherSearchKeyword.value)
  )
})

// 方法
const handleOpenDayCommand = (command, openDay) => {
  switch (command) {
    case 'edit':
      editOpenDay(openDay)
      break
    case 'assign':
      addTeacher(openDay)
      break
    case 'delete':
      deleteOpenDay(openDay)
      break
  }
}

const getStatusTagType = (status) => {
  const typeMap = {
    'active': 'danger',
    'upcoming': 'warning',
    'ended': 'info'
  }
  return typeMap[status] || 'info'
}

const getTeacherStatusClass = (status) => {
  const classMap = {
    '在线': 'status-online',
    '离线': 'status-offline',
    '忙碌': 'status-busy'
  }
  return classMap[status] || ''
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

const assignTeachers = (openDay) => {
  currentOpenDay.value = openDay
  showAddTeacherDialog.value = true
}

const addTeacher = async (openDay) => {
  currentOpenDay.value = openDay
  
  // 确保老师数据已加载
  if (allTeachers.value.length === 0) {
    await loadTeachersByCollege()
  }
  
  showAssignTeacherDialog.value = true
}

const removeTeacher = async (openDay, teacher) => {
  try {
    await ElMessageBox.confirm(
      `确定要从开放日"${openDay.title}"中移除${teacher.name}老师吗？`,
      '确认移除',
      {
        confirmButtonText: '确定移除',
        cancelButtonText: '取消',
        type: 'warning',
      }
    )
    
    // 调用API删除老师关联 - 使用根据开放日ID和教师ID删除的接口
    await delOpenTeacherByOpenDayAndTeacher(openDay.id, teacher.id)
    
    // 更新本地数据
    if (!openDay.teachers) {
      openDay.teachers = []
    }
    // 简化过滤逻辑：只移除ID匹配的老师
    openDay.teachers = openDay.teachers.filter(t => t.id !== teacher.id)
    ElMessage.success(`${teacher.name}老师已从活动中移除`)
  } catch (error) {
    if (error !== 'cancel') {
      console.error('移除老师失败:', error)
      ElMessage.error('移除老师失败')
    }
  }
}

const assignColleges = (openDay) => {
  currentOpenDay.value = openDay
  showAddCollegeDialog.value = true
}

// 处理老师搜索
const handleTeacherSearch = () => {
  // 搜索功能由computed属性filteredTeachers自动处理
}

// 选择老师
const selectTeacher = (teacher) => {
  selectedTeacher.value = teacher
}

// 确认指派老师
const confirmAssignTeacher = async () => {
  if (!selectedTeacher.value) {
    ElMessage.warning('请先选择一位老师')
    return
  }
  
  if (!currentOpenDay.value) {
    ElMessage.error('未找到当前开放日信息')
    return
  }
  
  assigningTeacher.value = true
  try {
    // 检查是否已经指派过该老师
    if (currentOpenDay.value.teachers) {
      const isAlreadyAssigned = currentOpenDay.value.teachers.some(
        teacher => teacher.id === selectedTeacher.value.id
      )
      
      if (isAlreadyAssigned) {
        ElMessage.warning(`${selectedTeacher.value.name}老师已经指派给该开放日`)
        return
      }
    }
    
    // 调用API添加老师关联
    const openTeacherData = {
      openId: currentOpenDay.value.id,
      teacherId: selectedTeacher.value.id
    }
    
    const response = await addOpenTeacher(openTeacherData)
    
    // 将老师添加到当前开放日的老师列表
    if (!currentOpenDay.value.teachers) {
      currentOpenDay.value.teachers = []
    }
    
    currentOpenDay.value.teachers.push({
      id: selectedTeacher.value.id,
      name: selectedTeacher.value.name,
      title: selectedTeacher.value.employeeId, // 使用employeeId作为title
      college: selectedTeacher.value.college,
      status: '在线', // 默认状态
      openTeacherId: response.data?.openId || response.data?.id // 保存关联ID
    })
    
    ElMessage.success(`已成功指派 ${selectedTeacher.value.name} 老师`)
    showAssignTeacherDialog.value = false
    selectedTeacher.value = null
  } catch (error) {
    console.error('指派老师失败:', error)
    ElMessage.error('指派老师失败，请稍后重试')
  } finally {
    assigningTeacher.value = false
  }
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

const removeCollege = (openDay, college) => {
  ElMessageBox.confirm(
    `确定要将学院"${college.name}"从开放日活动中移除吗？此操作不可恢复。`,
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    const index = openDay.colleges.findIndex(c => c.id === college.id)
    if (index > -1) {
      openDay.colleges.splice(index, 1)
      ElMessage.success('学院已从开放日活动中移除')
    }
  }).catch(() => {
    // 用户取消删除
  })
}

const openAddCollegeDialog = (openDay) => {
  currentOpenDay.value = openDay
  collegeForm.selectedColleges = []
  showAddCollegeDialog.value = true
}

const addTeachers = async () => {
  if (teacherForm.selectedTeachers.length === 0) {
    ElMessage.warning('请选择至少一位老师')
    return
  }

  addingTeachers.value = true

  try {
    // 批量添加老师关联
    const addPromises = teacherForm.selectedTeachers.map(async (teacherId) => {
      const teacher = availableTeachers.value.find(t => t.id === teacherId)
      
      if (!currentOpenDay.value) {
        throw new Error('未找到当前开放日信息')
      }
      
      // 调用API添加老师关联
      const openTeacherData = {
        openId: currentOpenDay.value.id,
        teacherId: teacher.id
      }
      
      const response = await addOpenTeacher(openTeacherData)
      
      // 添加老师到当前开放日
      if (!currentOpenDay.value.teachers) {
        currentOpenDay.value.teachers = []
      }
      
      currentOpenDay.value.teachers.push({
        id: teacher.id,
        name: teacher.name,
        college: teacher.college,
        openTeacherId: response.data?.openId || response.data?.id // 保存关联ID
      })
      
      return teacher.name
    })

    await Promise.all(addPromises)
    
    ElMessage.success('老师添加成功')
    showAddTeacherDialog.value = false
    teacherForm.selectedTeachers = []
  } catch (error) {
    console.error('添加老师失败:', error)
    ElMessage.error('添加老师失败')
  } finally {
    addingTeachers.value = false
  }
}

const addColleges = () => {
  if (collegeForm.selectedColleges.length === 0) {
    ElMessage.warning('请选择至少一个学院')
    return
  }

  addingColleges.value = true

  setTimeout(() => {
    collegeForm.selectedColleges.forEach(collegeId => {
      const college = availableColleges.value.find(c => c.id === collegeId)
      if (college && !currentOpenDay.value.colleges.some(c => c.id === collegeId)) {
        currentOpenDay.value.colleges.push({
          id: college.id,
          name: college.name,
          personInCharge: null,
          phone: null
        })
      }
    })

    ElMessage.success('学院添加成功')
    showAddCollegeDialog.value = false
    addingColleges.value = false
  }, 500)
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

// 直播相关方法
const copyStreamUrl = (url) => {
  navigator.clipboard.writeText(url).then(() => {
    ElMessage.success('推流地址已复制到剪贴板')
  }).catch(() => {
    ElMessage.error('复制失败，请手动复制')
  })
}

const copyStreamKey = (key) => {
  navigator.clipboard.writeText(key).then(() => {
    ElMessage.success('推流密钥已复制到剪贴板')
  }).catch(() => {
    ElMessage.error('复制失败，请手动复制')
  })
}

const createLiveRoom = (openDay) => {
  currentOpenDay.value = openDay
  editingLiveRoom.value = null
  resetLiveRoomForm()
  showLiveRoomDialog.value = true
}

const editLiveRoom = async (openDay) => {
  currentOpenDay.value = openDay
  try {
    const response = await listLiveRoom({ openDayId: openDay.id })
    const liveRooms = response.rows || response.data || []
    const liveRoomData = liveRooms.length > 0 ? liveRooms[0] : null
    
    if (!liveRoomData) {
      ElMessage.warning('该开放日暂无直播配置')
      return
    }
    
    editingLiveRoom.value = liveRoomData
    
    // 填充表单数据
    liveRoomForm.value = {
      title: liveRoomData.title || '',
      description: liveRoomData.description || '',
      streamUrl: liveRoomData.streamUrl || '',
      streamKey: liveRoomData.streamKey || '',
      coverFile: null,
      coverUrl: liveRoomData.coverUrl || ''
    }
    coverPreviewUrl.value = liveRoomData.coverUrl || ''
    
    showLiveRoomDialog.value = true
  } catch (error) {
    console.error('获取直播信息失败:', error)
    ElMessage.error('获取直播信息失败')
  }
}

const deleteLiveRoom = async (openDay) => {
  try {
    await ElMessageBox.confirm(
      '确定要删除该直播配置吗？此操作不可恢复。',
      '确认删除',
      {
        confirmButtonText: '确定删除',
        cancelButtonText: '取消',
        type: 'warning',
      }
    )
    
    const response = await listLiveRoom({ openDayId: openDay.id })
    const liveRooms = response.rows || response.data || []
    const liveRoomData = liveRooms.length > 0 ? liveRooms[0] : null
    
    if (liveRoomData && liveRoomData.id) {
      await delLiveRoom(liveRoomData.id)
      openDay.liveRoom = null
      ElMessage.success('直播配置已删除')
    } else {
      ElMessage.warning('未找到该开放日的直播配置')
    }
  } catch (error) {
    if (error !== 'cancel') {
      console.error('删除直播配置失败:', error)
      ElMessage.error('删除直播配置失败')
    }
  }
}

const handleCoverUpload = (file) => {
  const isJPG = file.type === 'image/jpeg'
  const isPNG = file.type === 'image/png'
  const isLt2M = file.size / 1024 / 1024 < 2

  if (!isJPG && !isPNG) {
    ElMessage.error('封面图片只能是 JPG 或 PNG 格式!')
    return false
  }
  if (!isLt2M) {
    ElMessage.error('封面图片大小不能超过 2MB!')
    return false
  }
  
  liveRoomForm.value.coverFile = file
  coverPreviewUrl.value = URL.createObjectURL(file)
  return false // 阻止自动上传
}

const submitLiveRoom = async () => {
  submittingLiveRoom.value = true
  try {
    // 获取学院信息以获取对应的大学信息
    let universityId = null
    let universityName = ''
    
    try {
      const collegeInfo = await getCollege(userStore.deptId)
      // 从学院信息中提取universityId
      universityId = collegeInfo.data?.universityId || collegeInfo.universityId
      
      if (universityId) {
        // 复用现有的大学名称，或者使用默认值
        universityName = userStore.name || userStore.nickName || ''
      }
    } catch (error) {
      console.error('获取学院信息失败:', error)
      // 如果获取失败，使用默认值
      universityId = userStore.universityId
      universityName = userStore.name || userStore.nickName
    }
    
    const liveRoomData = {
      title: liveRoomForm.value.title,
      description: liveRoomForm.value.description,
      streamUrl: liveRoomForm.value.streamUrl,
      streamKey: liveRoomForm.value.streamKey,
      openDayId: currentOpenDay.value.id,
      collegeId: userStore.deptId,
      collegeName: userStore.name || userStore.nickName,
      universityId: universityId,
      universityName: universityName,
      liveType: liveRoomForm.value.liveType,
      leader: liveRoomForm.value.leader,
      userName: liveRoomForm.value.userName,
      userId: userStore.id,
      status: 0,
      viewCount: 0,
      likeCount: 0
    }
    
    let response
    if (editingLiveRoom.value) {
      // 更新直播配置
      liveRoomData.id = editingLiveRoom.value.id
      response = await updateLiveRoom(liveRoomData, liveRoomForm.value.coverFile)
      ElMessage.success('直播配置更新成功')
    } else {
      // 创建直播配置
      response = await addLiveRoom(liveRoomData, liveRoomForm.value.coverFile)
      ElMessage.success('直播配置创建成功')
    }
    
    // 更新本地数据
    const newLiveRoom = response.data || response
    currentOpenDay.value.liveRoom = newLiveRoom
    
    showLiveRoomDialog.value = false
    resetLiveRoomForm()
  } catch (error) {
    console.error('保存直播配置失败:', error)
    ElMessage.error(editingLiveRoom.value ? '更新直播配置失败' : '创建直播配置失败')
  } finally {
    submittingLiveRoom.value = false
  }
}

const resetLiveRoomForm = () => {
  liveRoomForm.value = {
    title: '',
    description: '',
    streamUrl: '',
    streamKey: '',
    liveType: '开放日直播',
    leader: '',
    userName: '',
    coverFile: null,
    coverUrl: ''
  }
  coverPreviewUrl.value = ''
  editingLiveRoom.value = null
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

/* 开放日列表样式 */
.openday-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(480px, 1fr));
  gap: 20px;
  padding: 20px 0;
}

.openday-card {
  border-radius: 16px;
  transition: all 0.3s ease;
  border: 1px solid #f0f2f5;
  background: linear-gradient(135deg, #ffffff 0%, #fafbfc 100%);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  overflow: hidden;
}

.openday-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
  border-color: #e1e5eb;
}

.openday-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  padding: 24px;
  border-bottom: 1px solid #f0f2f5;
}

.openday-info {
  flex: 1;
  min-width: 0;
}

.openday-title-row {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 12px;
}

.openday-title {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #1a1a1a;
  line-height: 1.3;
  letter-spacing: -0.01em;
}

.status-tag {
  font-size: 12px;
  font-weight: 600;
  border-radius: 16px;
  padding: 6px 14px;
  border: none;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.openday-description {
  margin: 0 0 20px 0;
  font-size: 15px;
  color: #666;
  line-height: 1.6;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.openday-meta {
  display: flex;
  align-items: center;
  gap: 24px;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #666;
  background: #f8f9fa;
  padding: 6px 12px;
  border-radius: 8px;
}

.meta-item .el-icon {
  font-size: 16px;
  color: #FF7800;
}

.openday-status-time {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 12px;
  min-width: 140px;
}

.status-badge {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  background: #f8f9fa;
  border-radius: 12px;
  border: 1px solid #e9ecef;
}

.status-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  animation: pulse 2s infinite;
}

.status-dot.active {
  background: linear-gradient(135deg, #f56c6c 0%, #ff7b7b 100%);
}

.status-dot.upcoming {
  background: linear-gradient(135deg, #e6a23c 0%, #ffb347 100%);
}

.status-dot.ended {
  background: linear-gradient(135deg, #909399 0%, #b8b8b8 100%);
}

.status-text {
  font-size: 13px;
  font-weight: 600;
  color: #333;
}

.time-info {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 12px;
  background: #f0f7ff;
  border-radius: 8px;
  border: 1px solid #e1f0ff;
}

.time-info .el-icon {
  font-size: 14px;
  color: #1890ff;
}

.time-info span {
  font-size: 13px;
  font-weight: 500;
  color: #1890ff;
}

/* 老师信息样式 */
.teacher-section-collapse {
  margin: 0;
  border-top: none;
}

.teacher-section-collapse :deep(.el-collapse-item__header) {
  height: auto;
  line-height: 1.5;
  padding: 20px 24px;
  border: none;
  background: #f8f9fa;
  border-radius: 0;
  margin: 0;
}

.teacher-section-collapse :deep(.el-collapse-item__wrap) {
  border: none;
  background: #fafbfc;
}

.teacher-section-collapse :deep(.el-collapse-item__content) {
  padding: 20px 24px;
}

.teacher-section-collapse .section-subtitle {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 600;
  color: #333;
  font-size: 15px;
  cursor: pointer;
  user-select: none;
}

.teacher-section-collapse .section-subtitle:hover {
  color: #FF7800;
}

.teacher-section-collapse .section-subtitle .el-icon {
  color: #FF7800;
}

.teacher-info {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px;
  background: white;
  border-radius: 12px;
  border: 1px solid #f0f2f5;
  margin-bottom: 12px;
  transition: all 0.2s ease;
}

.teacher-info:hover {
  border-color: #e1e5eb;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.teacher-info:last-child {
  margin-bottom: 0;
}

.teacher-details {
  flex: 1;
}

.teacher-name {
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 4px;
  font-size: 15px;
}

.teacher-contact {
  color: #666;
  font-size: 13px;
  margin-bottom: 4px;
}

.teacher-status {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  margin-top: 4px;
  font-weight: 500;
}

.teacher-actions {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-left: auto;
  flex-shrink: 0;
}

.add-teacher-btn,
.remove-teacher-btn {
  color: #FF7800 !important;
  padding: 8px 16px;
  font-size: 13px;
  display: flex;
  align-items: center;
  gap: 6px;
  font-weight: 500;
  border-radius: 8px;
  transition: all 0.2s ease;
}

.add-teacher-btn {
  margin-top: 16px;
  border: 1px dashed #FFB366;
  background: linear-gradient(135deg, #fff8f0 0%, #fff2e8 100%);
  width: auto;
  min-width: 120px;
  justify-content: flex-start;
  padding: 8px 16px;
}

.add-teacher-btn:hover {
  border-color: #FF7800;
  background: linear-gradient(135deg, #fff2e8 0%, #ffedd5 100%);
  transform: translateY(-1px);
}

.remove-teacher-btn {
  background: transparent;
  border: 1px solid #ffccc7;
}

.remove-teacher-btn:hover {
  background: #fff2f0;
  border-color: #ffa39e;
  color: #ff4d4f !important;
}

.no-teachers-content {
  text-align: center;
  padding: 40px 20px;
  background: #fafbfc;
  border-radius: 12px;
  border: 2px dashed #e1e5eb;
}

.no-teachers {
  color: #999;
  font-size: 14px;
  text-align: center;
  margin-bottom: 16px;
  font-style: normal;
}

/* 老师状态样式 */
.teacher-status.status-online {
  color: #67c23a;
}

.teacher-status.status-offline {
  color: #909399;
}

.teacher-status.status-busy {
  color: #e6a23c;
}

/* 指派老师弹窗样式 */
.person-selector {
  padding: 0;
}

.search-section {
  margin-bottom: 20px;
}

.teacher-list {
  max-height: 400px;
  overflow-y: auto;
  padding: 0;
}

.teacher-item {
  margin-bottom: 12px;
  cursor: pointer;
  transition: all 0.2s ease;
}

.teacher-item:hover {
  transform: translateY(-1px);
}

.teacher-item.selected {
  border-color: #409eff;
}

.teacher-card {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px;
  background: #f8f9fa;
  border: 2px solid #e9ecef;
  border-radius: 12px;
  transition: all 0.2s ease;
}

.teacher-item.selected .teacher-card {
  background: #f0f7ff;
  border-color: #409eff;
  box-shadow: 0 2px 8px rgba(64, 158, 255, 0.2);
}

.teacher-item:hover .teacher-card {
  background: #f1f3f4;
  border-color: #d1d9e6;
}

.teacher-avatar {
  flex-shrink: 0;
}

.teacher-info {
  flex: 1;
  min-width: 0;
}

.teacher-name {
  font-weight: 600;
  color: #1a1a1a;
  font-size: 16px;
  margin-bottom: 4px;
}

.teacher-details {
  display: flex;
  gap: 16px;
  font-size: 13px;
  color: #666;
}

.teacher-college,
.teacher-phone {
  display: flex;
  align-items: center;
  gap: 4px;
}

.teacher-select {
  flex-shrink: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  border-radius: 50%;
  background: #f0f2f5;
  transition: all 0.2s ease;
}

.teacher-item.selected .teacher-select {
  background: #409eff;
}

.teacher-select .el-icon {
  font-size: 14px;
  color: white;
}

.selected-info {
  margin-top: 20px;
  padding: 20px;
  background: #f8f9fa;
  border-radius: 12px;
  border: 1px solid #e9ecef;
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

/* 直播信息样式 - 与老师样式保持一致 */
.live-section-collapse {
  margin: 0;
  border-top: none;
}

.live-section-collapse :deep(.el-collapse-item__header) {
  height: auto;
  line-height: 1.5;
  padding: 20px 24px;
  border: none;
  background: #f8f9fa;
  border-radius: 0;
  margin: 0;
}

.live-section-collapse :deep(.el-collapse-item__wrap) {
  border: none;
  background: #fafbfc;
}

.live-section-collapse :deep(.el-collapse-item__content) {
  padding: 20px 24px;
}

.live-section-collapse .section-subtitle {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 600;
  color: #333;
  font-size: 15px;
  cursor: pointer;
  user-select: none;
}

.live-section-collapse .section-subtitle:hover {
  color: #FF7800;
}

.live-section-collapse .section-subtitle .el-icon {
  color: #FF7800;
}

.live-info {
  padding: 0;
}

.live-field {
  display: flex;
  align-items: flex-start;
  margin-bottom: 16px;
  padding: 16px;
  background: white;
  border-radius: 12px;
  border: 1px solid #f0f2f5;
  transition: all 0.2s ease;
}

.live-field:hover {
  border-color: #e1e5eb;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.live-field:last-child {
  margin-bottom: 0;
}

.field-label {
  width: 80px;
  font-size: 14px;
  font-weight: 600;
  color: #1a1a1a;
  flex-shrink: 0;
}

.field-value {
  flex: 1;
  font-size: 14px;
  color: #666;
  word-break: break-all;
}

.stream-info {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex: 1;
}

.stream-url,
.stream-key {
  font-family: 'Courier New', monospace;
  font-size: 13px;
  color: #333;
  background: #f5f5f5;
  padding: 6px 10px;
  border-radius: 6px;
  flex: 1;
  margin-right: 8px;
}

.cover-preview {
  margin-top: 8px;
}

.live-actions {
  display: flex;
  gap: 8px;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #f0f0f0;
}

.no-live-content {
  padding: 24px;
  text-align: center;
  background: white;
  border-radius: 12px;
  border: 1px solid #f0f2f5;
}

.no-live {
  font-size: 14px;
  color: #999;
  margin-bottom: 16px;
}

/* 封面上传样式 */
.cover-uploader {
  width: 100%;
}

.cover-preview-container {
  position: relative;
  width: 200px;
  height: 120px;
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  overflow: hidden;
}

.cover-image {
  width: 100%;
  height: 100%;
}

.cover-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  color: white;
  opacity: 0;
  transition: opacity 0.3s;
}

.cover-preview-container:hover .cover-overlay {
  opacity: 1;
}

.cover-uploader-trigger {
  width: 200px;
  height: 120px;
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  color: #8c939d;
  transition: border-color 0.3s;
}

.cover-uploader-trigger:hover {
  border-color: #409eff;
}

.cover-uploader-trigger .el-icon {
  font-size: 28px;
  margin-bottom: 8px;
}

.el-upload__text {
  font-size: 14px;
  color: #606266;
  margin-bottom: 4px;
}

.el-upload__tip {
  font-size: 12px;
  color: #909399;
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



</style>


