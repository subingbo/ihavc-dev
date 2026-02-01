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
          <el-option label="报名审核中" value="1" />
          <el-option label="报名通过" value="2" />
          <el-option label="已拒绝" value="3" />
          <el-option label="已取消" value="4" />
        </el-select>
      </div>
    </div>

    <!-- 我的在线咨询活动 -->
    <div class="section" v-loading="loading">
      <h3 class="section-title" v-if="filteredLectures.length > 0 || !loading">
        <el-icon><Promotion /></el-icon>
        同意参加的在线咨询会 ({{ filteredLectures.length }})
      </h3>

      <div class="lecture-list" v-if="filteredLectures.length > 0">
        <el-card
          v-for="lecture in filteredLectures"
          :key="lecture.id"
          class="lecture-card"
          shadow="hover"
        >
          <div class="lecture-header">
            <!-- 左边：学校信息 -->
            <div class="lecture-info">
              <div class="school-info">
                <el-avatar :size="40" :src="lecture.schoolLogo">
                  {{ lecture.schoolName.charAt(0) }}
                </el-avatar>
                <div class="school-details">
                  <h4 class="school-name">{{ lecture.schoolName }}</h4>
                  <p class="lecture-title">{{ lecture.title }}</p>
                  <p class="lecture-theme" v-if="lecture.lectureTheme">{{ lecture.lectureTheme }}</p>
                </div>
              </div>
            </div>

            <!-- 中间：时间信息 -->
            <div class="lecture-time">
              <span class="lecture-date">
                <el-icon><Calendar /></el-icon>
                {{ formatDateTime(lecture.lectureTime) }}
              </span>
              <span class="lecture-deadline" v-if="lecture.deadline">
                <el-icon><Clock /></el-icon>
                截止: {{ formatDateTime(lecture.deadline) }}
              </span>
            </div>

            <!-- 右边：状态标签 -->
            <div class="lecture-status">
              <el-tag :type="getAuditStatusType(lecture.auditStatus)" size="small">
                {{ getAuditStatusText(lecture.auditStatus) }}
              </el-tag>
            </div>
<!--            <div class="lecture-actions">-->
<!--              <el-dropdown @command="(command) => handleLectureCommand(command, lecture)">-->
<!--                <el-button type="primary" :icon="More">-->
<!--                  操作 <el-icon class="el-icon&#45;&#45;right"><arrow-down /></el-icon>-->
<!--                </el-button>-->
<!--                <template #dropdown>-->
<!--                  <el-dropdown-menu>-->
<!--                    <el-dropdown-item command="view">-->
<!--                      <el-icon><View /></el-icon>查看详情-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="materials">-->
<!--                      <el-icon><Document /></el-icon>咨询材料-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="person">-->
<!--                      <el-icon><User /></el-icon>咨询负责人-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="edit" divided>-->
<!--                      <el-icon><Edit /></el-icon>编辑活动-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="complete">-->
<!--                      <el-icon><Check /></el-icon>完成咨询-->
<!--                    </el-dropdown-item>-->
<!--                    <el-dropdown-item command="delete" divided>-->
<!--                      <el-icon><Delete /></el-icon>删除活动-->
<!--                    </el-dropdown-item>-->
<!--                  </el-dropdown-menu>-->
<!--                </template>-->
<!--              </el-dropdown>-->
<!--            </div>-->
          </div>

          <!-- 负责人信息 - 可折叠 -->
          <el-collapse class="person-section-collapse">
            <el-collapse-item name="lecturers">
              <template #title>
                <div class="section-subtitle">
                  <el-icon><User /></el-icon>
                  咨询负责人
                  <el-tag v-if="lecture.lecturers && lecture.lecturers.length > 0" size="small" type="info" style="margin-left: 8px">
                    {{ lecture.lecturers.length }}
                  </el-tag>
                </div>
              </template>

              <div v-if="lecture.lecturers && lecture.lecturers.length > 0">
                <div class="person-info" v-for="lecturer in lecture.lecturers" :key="lecturer.id">
                  <el-avatar :size="32">{{ lecturer.name && lecturer.name.charAt(0) }}</el-avatar>
                  <div class="person-details">
                    <div class="person-name">{{ lecturer.name }}</div>
                    <div class="person-contact">{{ lecturer.position }} · {{ lecturer.department }}</div>
                    <div class="person-status" v-if="lecturer.status" :class="getLecturerStatusClass(lecturer.status)">
                      <el-icon><Timer /></el-icon>
                      <span>{{ lecturer.status }}</span>
                    </div>
                    <div class="person-pass" v-if="lecturer.pass">
                      <span class="pass-label">通行证：</span>
                      <span class="pass-text">{{ lecturer.pass }}</span>
                      <el-button
                        type="text"
                        @click="copyPass(lecturer.pass)"
                        class="copy-pass-btn"
                        title="复制通行证"
                        size="small"
                      >
                        <el-icon><DocumentCopy /></el-icon>
                      </el-button>
                    </div>
                  </div>
                  <div class="lecturer-actions">
                    <el-tag
                      v-if="lecturer.status"
                      :type="getLecturerStatusTagType(lecturer.status)"
                      size="small"
                      class="lecturer-status-tag"
                    >
                      {{ lecturer.status }}
                    </el-tag>
                    <el-button
                      size="small"
                      type="text"
                      @click="removeLecturer(lecture, lecturer)"
                      :icon="Delete"
                      class="remove-lecturer-btn"
                    >
                      移除
                    </el-button>
                  </div>
                </div>
                <el-button
                  size="small"
                  type="text"
                  @click="addLecturer(lecture)"
                  :icon="Plus"
                  class="add-lecturer-btn"
                >
                  添加负责人
                </el-button>
              </div>
              <div v-else class="no-lecturers-content">
                <div class="no-lecturers">暂无指派负责人</div>
                <el-button
                  size="small"
                  type="text"
                  @click="addLecturer(lecture)"
                  :icon="Plus"
                  class="add-lecturer-btn"
                >
                  添加负责人
                </el-button>
              </div>
            </el-collapse-item>
          </el-collapse>
        </el-card>
      </div>
    </div>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredInvitations.length === 0 && acceptedLectures.length === 0 && !loading"
      description="暂无在线咨询活动"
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
      title="添加咨询老师"
      width="1000px"
      draggable
    >
        <div>
            <!-- 从已有教师列表选择 -->
            <div class="teacher-selector-section">
                <div class="selector-header">
                    <span class="selector-title">从已有教师列表选择（快速添加）</span>
                    <el-tag v-if="availableTeachers.length > 0" type="info" size="small">
                        共 {{ availableTeachers.length }} 位教师
                    </el-tag>
                </div>
                <el-select
                    v-model="selectedTeacherId"
                    placeholder="请选择已参加咨询会的教师"
                    filterable
                    clearable
                    :loading="loadingTeachers"
                    style="width: 100%"
                    @change="handleTeacherSelect"
                >
                    <el-option
                        v-for="teacher in availableTeachers"
                        :key="teacher.teacherId"
                        :label="`${teacher.teacherName} - ${teacher.teacherField || '未填写领域'}`"
                        :value="teacher.teacherId"
                    >
                        <div class="teacher-option">
                            <div class="teacher-option-name">{{ teacher.teacherName }}</div>
                            <div class="teacher-option-detail">
                                {{ teacher.teacherField || '未填写领域' }}
                                <span v-if="teacher.teacherPosition" class="separator">·</span>
                                {{ teacher.teacherPosition }}
                            </div>
                        </div>
                    </el-option>
                </el-select>
            </div>

            <el-divider>或手动添加新教师</el-divider>

            <el-button @click="addRow" type="primary">新增咨询老师</el-button>
            <el-table :data="lecturerForm" style="width: 100%">
                <el-table-column prop="name" label="姓名" width="180">
                    <template #default="scope">
                        <div v-if="scope.row.isEdit">
                            <el-input
                                    v-model="scope.row.name"
                                    placeholder="请输入咨询老师姓名"
                                    @input="handleNameChange(scope.row)"
                                    :class="{ 'input-error': scope.row.validation?.name && !scope.row.validation.name.valid }"
                            ></el-input>
                            <div v-if="scope.row.validation?.name && !scope.row.validation.name.valid"
                                 class="validation-error">
                                {{ scope.row.validation.name.message }}
                            </div>
                        </div>
                        <span v-else>{{ scope.row.name }}</span>
                    </template>
                </el-table-column>

                <el-table-column prop="age" label="联系电话" width="200">
                    <template #default="scope">
                        <div v-if="scope.row.isEdit">
                            <el-input
                                    v-model="scope.row.age"
                                    placeholder="请输入联系电话"
                                    @input="handlePhoneChange(scope.row)"
                                    :class="{ 'input-error': scope.row.validation?.phone && !scope.row.validation.phone.valid }"
                            ></el-input>
                            <div v-if="scope.row.validation?.phone && !scope.row.validation.phone.valid"
                                 class="validation-error">
                                {{ scope.row.validation.phone.message }}
                            </div>
                        </div>
                        <span v-else>{{ scope.row.age }}</span>
                    </template>
                </el-table-column>

                <el-table-column prop="department" label="所属单位">
                    <template #default="scope">
                        <el-input
                                v-if="scope.row.isEdit"
                                v-model="scope.row.department"
                                placeholder="请输入所属单位"
                                @input="handlePersonInfoChange(scope.row)"
                        ></el-input>
                        <span v-else>{{ scope.row.department }}</span>
                    </template>
                </el-table-column>

                <el-table-column label="通行证" width="200">
                    <template #default="scope">
                        <div v-if="scope.row.isEdit" class="pass-section">
                            <el-button
                                type="primary"
                                size="small"
                                :disabled="!canGeneratePass(scope.row)"
                                @click="generatePass(scope.row)"
                                :loading="scope.row.generatingPass"
                                style="margin-bottom: 8px"
                            >
                                {{ getPassButtonText(scope.row) }}
                            </el-button>
                            <div v-if="scope.row.pass" class="pass-display">
                                <div class="pass-content">
                                    <span class="pass-text">{{ scope.row.pass }}</span>
                                </div>
                                <el-button
                                    type="text"
                                    @click="copyPass(scope.row.pass)"
                                    class="copy-btn"
                                    title="复制通行证"
                                    size="small"
                                >
                                    <el-icon><DocumentCopy /></el-icon>
                                </el-button>
                            </div>
                        </div>
                        <div v-else-if="scope.row.pass" class="person-pass">
                            <span class="pass-label">通行证：</span>
                            <span class="pass-text">{{ scope.row.pass }}</span>
                            <el-button
                                type="text"
                                @click="copyPass(scope.row.pass)"
                                class="copy-pass-btn"
                                title="复制通行证"
                                size="small"
                            >
                                <el-icon><DocumentCopy /></el-icon>
                            </el-button>
                        </div>
                        <span v-else>-</span>
                    </template>
                </el-table-column>

                <el-table-column label="操作">
                    <template #default="scope">
                        <template v-if="scope.row.isEdit">
                            <el-button @click="saveRow(scope.row)" type="success" size="small">保存</el-button>
                            <el-button @click="cancelRow(scope.row)" size="small">取消</el-button>
                        </template>
                        <template v-else>
                            <el-button @click="editRow(scope.row)" size="small">编辑</el-button>
                            <el-button @click="deleteRow(scope.$index)" type="danger" size="small">删除</el-button>
                        </template>
                    </template>
                </el-table-column>
            </el-table>
        </div>

<!--      <div class="lecturer-form">-->
<!--        <el-form :model="lecturerForm" label-width="100px">-->
<!--          <el-form-item label="负责人姓名" required>-->
<!--            <el-input-->
<!--              v-model="lecturerForm.name"-->
<!--              placeholder="请输入负责人姓名"-->
<!--              clearable-->
<!--            />-->
<!--          </el-form-item>-->

<!--          <el-form-item label="联系电话" required>-->
<!--            <el-input-->
<!--              v-model="lecturerForm.phone"-->
<!--              placeholder="请输入联系电话"-->
<!--              clearable-->
<!--            />-->
<!--          </el-form-item>-->

<!--          <el-form-item label="职位">-->
<!--            <el-input-->
<!--              v-model="lecturerForm.position"-->
<!--              placeholder="请输入职位（可选）"-->
<!--              clearable-->
<!--            />-->
<!--          </el-form-item>-->
<!--        </el-form>-->
<!--      </div>-->

      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="saveLecturer">
            确定
          </el-button>
          <el-button @click="showAddLecturerDialog = false">取消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 自定义删除确认弹窗 -->
    <el-dialog
      v-model="showDeleteConfirmDialog"
      :title="deleteConfirmData.title"
      width="400px"
      :close-on-click-modal="false"
      :close-on-press-escape="false"
      class="custom-delete-dialog"
    >
      <div class="delete-confirm-content">
        <div class="warning-icon">
          <el-icon size="48" color="#F56C6C">
            <WarningFilled />
          </el-icon>
        </div>
        <div class="delete-message">
          {{ deleteConfirmData.message }}
        </div>
      </div>

      <template #footer>
        <div class="delete-dialog-footer">
          <el-button
            type="primary"
            @click="confirmDelete"
            class="confirm-delete-btn"
          >
            确定移除
          </el-button>
          <el-button @click="cancelDelete" class="cancel-btn">取消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 报名咨询会弹窗 -->
    <el-dialog
      v-model="showRegistrationDialog"
      title="报名参加咨询会"
      width="700px"
      :close-on-click-modal="false"
      class="registration-dialog"
    >
      <!-- 咨询会信息展示 -->
      <div class="registration-info">
        <div class="info-header">
          <el-avatar :size="50" :src="registrationData.schoolLogo">
            {{ registrationData.schoolName?.charAt(0) }}
          </el-avatar>
          <div class="info-details">
            <h3 class="school-name">{{ registrationData.schoolName }}</h3>
            <p class="lecture-theme">{{ registrationData.lectureTheme }}</p>
          </div>
        </div>
        <div class="info-meta">
          <div class="meta-item">
            <el-icon><Calendar /></el-icon>
            <span>举办时间：{{ registrationData.lectureTime }}</span>
          </div>
        </div>
      </div>

      <el-divider></el-divider>

      <!-- 报名表单 -->
      <el-form :model="registrationForm" label-width="120px">
        <el-form-item label="咨询标题" required>
          <el-input
            v-model="registrationForm.liveTitle"
            placeholder="请输入您的咨询会宣讲标题"
            clearable
          ></el-input>
        </el-form-item>

        <el-form-item label="咨询会简介">
          <el-input
            v-model="registrationForm.description"
            type="textarea"
            :rows="4"
            placeholder="请输入咨询会简介内容（选填）"
            clearable
          ></el-input>
        </el-form-item>

        <el-form-item label="教师列表">
          <div class="teacher-list-container">
            <div class="teacher-header">
              <span>已选教师（{{ registrationForm.teachers.length }}）</span>
              <el-button
                type="primary"
                size="small"
                @click="addTeacherToRegistration"
                :icon="Plus"
              >
                添加教师
              </el-button>
            </div>

            <div v-if="registrationForm.teachers.length === 0" class="no-teachers">
              <el-empty description="暂无教师，请添加教师" :image-size="80"></el-empty>
            </div>

            <div v-else class="teacher-list">
              <div
                v-for="(teacher, index) in registrationForm.teachers"
                :key="index"
                class="teacher-item"
              >
                <el-avatar :size="32">{{ teacher.name?.charAt(0) }}</el-avatar>
                <div class="teacher-info">
                  <div class="teacher-name">{{ teacher.name }}</div>
                  <div class="teacher-detail">{{ teacher.position || teacher.department }}</div>
                </div>
                <el-button
                  type="danger"
                  size="small"
                  :icon="Delete"
                  @click="removeTeacherFromRegistration(index)"
                  circle
                ></el-button>
              </div>
            </div>
          </div>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showRegistrationDialog = false">取消</el-button>
          <el-button type="primary" @click="submitRegistration" :loading="submittingRegistration">
            确认报名
          </el-button>
        </div>
      </template>
    </el-dialog>
  </div>

</template>

<script setup>
import { ref, reactive, computed, onMounted, watch, nextTick } from 'vue'
import { useRouter, useRoute } from 'vue-router'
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
  Timer,
  Star,
  DocumentCopy,
  WarningFilled
} from '@element-plus/icons-vue'
import useUserStore from '@/store/modules/user'
import { listLectureLives, universitySignUp } from '@/api/system/lectureLive'
import { addTeacher, addTeacherWithLives, deleteTeacherWithLives, listTeacher } from '@/api/system/teacher'
import { batchMessage } from '@/api/system/message'

const router = useRouter()
const route = useRoute()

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
const userStore = useUserStore()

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

// API相关数据
const lectureLives = ref([]) // 存储从API获取的咨询会数据
const loading = ref(false) // 加载状态

const dialogTableVisible = ref(false)
const dialogFormVisible = ref(false)
const formLabelWidth = '140px'

// 消息管理相关数据
const selectedMessages = ref([])
const isBatchMode = ref(false)
const messages = ref([])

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
  // 检查props.lectureMessages是否存在且有数据
  if (!props.lectureMessages || props.lectureMessages.length === 0) {
    return []
  }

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
    lecturer: msg.lectureData?.lecturer || null
  }))
})

// 咨询负责人列表
const allLecturers = ref([])

// 可选择的教师列表
const availableTeachers = ref([])
const loadingTeachers = ref(false)
const selectedTeacherId = ref(null)

// 添加咨询老师表单数据
const lecturerForm = ref([])

// 新增一行
const addRow = () => {
    const newRow = {
        name: '',
        phone: '',
        department: '',
        pass: '',
        generatingPass: false,
        originalInfo: { name: '', department: '' },
        isEdit: true,
        // 验证状态
        validation: {
            name: { valid: true, message: '' },
            phone: { valid: true, message: '' }
        }
    }
    lecturerForm.value.push(newRow)
}

// 编辑行
const editRow = (row) => {
    row.isEdit = true
}

// 保存行
const saveRow = (row) => {
    row.isEdit = false
}

// 取消编辑
const cancelRow = (row) => {
    if (!row.name && !row.phone && !row.department) {
        // 如果是空的新增行，直接删除
        const index = lecturerForm.value.indexOf(row)
        if (index > -1) {
            lecturerForm.value.splice(index, 1)
        }
    } else {
        row.isEdit = false
    }
}

// 通行证相关方法
const canGeneratePass = (row) => {
    return row.name?.trim() && row.department?.trim()
}

// 姓名验证：只允许汉字、字母
const validateName = (name) => {
    if (!name || !name.trim()) {
        return { valid: false, message: '姓名不能为空' }
    }
    // 允许汉字、大小写字母
    const namePattern = /^[\u4e00-\u9fa5a-zA-Z]+$/
    if (!namePattern.test(name.trim())) {
        return { valid: false, message: '姓名只能包含汉字和字母' }
    }
    return { valid: true, message: '' }
}

// 电话号码验证：符合中国电话格式
const validatePhone = (phone) => {
    if (!phone || !phone.trim()) {
        // 电话是可选的，如果为空则通过验证
        return { valid: true, message: '' }
    }
    const phoneTrim = phone.trim()

    // 手机号验证：11位数字，以1开头
    const mobilePattern = /^1[3-9]\d{9}$/
    // 座机验证：区号(3-4位) + 号码(7-8位)，可带横杠或空格
    const landlinePattern = /^(0\d{2,3}[- ]?)?\d{7,8}$/

    if (mobilePattern.test(phoneTrim)) {
        return { valid: true, message: '' }
    }

    if (landlinePattern.test(phoneTrim)) {
        return { valid: true, message: '' }
    }

    return {
        valid: false,
        message: '请输入正确的电话号码（手机号：11位，座机：区号+号码）'
    }
}

const getPassButtonText = (row) => {
    if (row.generatingPass) return '生成中...'

    const currentInfo = {
        name: row.name?.trim() || '',
        department: row.department?.trim() || ''
    }

    const originalInfo = row.originalInfo || { name: '', department: '' }

    if (currentInfo.name === originalInfo.name &&
        currentInfo.department === originalInfo.department &&
        row.pass) {
        return '重新生成'
    }

    return '生成通行证'
}

const handlePersonInfoChange = (row) => {
    // 如果个人信息发生变化，且已有通行证，则清除通行证
    if (row.pass) {
        const currentInfo = {
            name: row.name?.trim() || '',
            department: row.department?.trim() || ''
        }

        const originalInfo = row.originalInfo || { name: '', department: '' }

        if (currentInfo.name !== originalInfo.name ||
            currentInfo.department !== originalInfo.department) {
            row.pass = ''
        }
    }
}

// 处理姓名输入变化
const handleNameChange = (row) => {
    if (!row.validation) {
        row.validation = {
            name: { valid: true, message: '' },
            phone: { valid: true, message: '' }
        }
    }
    const result = validateName(row.name)
    row.validation.name = result
}

// 处理电话号码输入变化
const handlePhoneChange = (row) => {
    if (!row.validation) {
        row.validation = {
            name: { valid: true, message: '' },
            phone: { valid: true, message: '' }
        }
    }
    const result = validatePhone(row.phone)
    row.validation.phone = result
}

const generatePass = async (row) => {
    if (!canGeneratePass(row)) return

    row.generatingPass = true

    try {
        // 模拟API调用生成通行证
        await new Promise(resolve => setTimeout(resolve, 1500))

        // 生成通行证逻辑
        const timestamp = Date.now().toString(36)
        const nameCode = row.name.substring(0, 2).toUpperCase()
        const deptCode = row.department.substring(0, 2).toUpperCase()
        const randomNum = Math.random().toString(36).substring(2, 6).toUpperCase()

        row.pass = `LECTURE-${nameCode}${deptCode}-${timestamp}-${randomNum}`

        // 保存当前个人信息
        row.originalInfo = {
            name: row.name.trim(),
            department: row.department.trim()
        }

        ElMessage.success('通行证生成成功')
    } catch (error) {
        console.error('生成通行证失败:', error)
        ElMessage.error('生成通行证失败，请重试')
    } finally {
        row.generatingPass = false
    }
}

const copyPass = async (pass) => {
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

// 删除行
const deleteRow = (index) => {
    lecturerForm.value.splice(index, 1)
}

// 表单数据
// const lecturerForm = reactive({
//   name: '',
//   phone: '',
//   position: ''
// })

// 计算属性
const pendingLectures = computed(() => {
  return lectureInvitations.value.filter(lecture => lecture.status === 'pending')
})

const acceptedLectures = computed(() => {
  // 优先使用从API获取的数据
  if (lectureLives.value && lectureLives.value.length > 0) {
    return lectureLives.value
  }

  // 其次使用从props传入的在线咨询活动数据
  if (props.lectureActivities && props.lectureActivities.length > 0) {
    return props.lectureActivities
  }

  // 最后从邀请数据中筛选已接受的在线咨询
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

  // 状态筛选（基于 auditStatus）
  if (statusFilter.value) {
    filtered = filtered.filter(lecture => {
      const auditStatus = lecture.auditStatus
      // statusFilter.value = '1' 表示审核中
      // statusFilter.value = '2' 表示通过（包括 null 和 2）
      // statusFilter.value = '3' 表示已拒绝
      // statusFilter.value = '4' 表示已取消
      if (statusFilter.value === '1') {
        return auditStatus === '1' || auditStatus === 1
      } else if (statusFilter.value === '2') {
        return auditStatus === null || auditStatus === '2' || auditStatus === 2
      } else if (statusFilter.value === '3') {
        return auditStatus === '3' || auditStatus === 3
      } else if (statusFilter.value === '4') {
        return auditStatus === '4' || auditStatus === 4
      }
      return false
    })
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
// 获取咨询会数据
const fetchLectureLives = async () => {
  loading.value = true
  try {
    const params = {
      pageNum: 1,
      pageSize: 100,
      universityName: userStore.username // 使用store的username作为universityName参数
      // 可以根据需要添加其他筛选参数
    }

    const response = await listLectureLives(params)

    if (response.code === 200 && response.rows) {
      // 将API返回的数据转换为组件需要的格式
      lectureLives.value = response.rows.map(item => ({
        id: item.id,
        schoolName: item.middleSchoolName || '未知中学',
        schoolLogo: '',
        title: item.liveTitle || item.liveTopic || '在线咨询会',
        lectureTheme: item.lectureTheme || '',
        description: item.description || '',
        lectureTime: item.liveTime || item.startTime,
        contactPerson: '', // API中没有这个字段
        contactPhone: '', // API中没有这个字段
        status: item.status || 'pending',
        auditStatus: item.auditStatus || null, // 添加审核状态字段
        lecturer: null,
        lecturers: item.teacherList ? item.teacherList
        .filter(teacher => teacher.teacherName !== null && teacher.teacherName !== undefined) // 过滤掉无效教师
        .map(teacher => ({
          id: teacher.teacherId,
          name: teacher.teacherName,
          position: teacher.teacherPosition,
          department: teacher.teacherField, // 使用teacherField作为department
          phone: '', // API中没有电话字段
          status: teacher.status,
          collegeId: teacher.collegeId,
          universityId: teacher.universityId
        })) : [], // 使用API返回的teacherList，如果没有则为空数组
        // 保留原始数据以备后续使用
        rawData: item
      }))
    } else {
      ElMessage.error('获取咨询会数据失败')
      lectureLives.value = []
    }
  } catch (error) {
    ElMessage.error('获取咨询会数据失败')
    lectureLives.value = []
  } finally {
    loading.value = false
  }
}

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

// 获取审核状态标签类型
const getAuditStatusType = (auditStatus) => {
  // null 或 '2' 或 2 表示通过 - 成功标签（绿色）
  // '1' 或 1 表示审核中 - 警告标签（橙色）
  // '3' 或 3 表示已拒绝 - 危险标签（红色）
  // '4' 或 4 表示已取消 - 信息标签（灰色）
  if (auditStatus === null || auditStatus === '2' || auditStatus === 2) {
    return 'success'
  } else if (auditStatus === '1' || auditStatus === 1) {
    return 'warning'
  } else if (auditStatus === '3' || auditStatus === 3) {
    return 'danger'
  } else if (auditStatus === '4' || auditStatus === 4) {
    return 'info'
  }
  return 'info'
}

// 获取审核状态文本
const getAuditStatusText = (auditStatus) => {
  if (auditStatus === null || auditStatus === '2' || auditStatus === 2) {
    return '报名通过'
  } else if (auditStatus === '1' || auditStatus === 1) {
    return '报名审核中'
  } else if (auditStatus === '3' || auditStatus === 3) {
    return '已拒绝'
  } else if (auditStatus === '4' || auditStatus === 4) {
    return '已取消'
  }
  return '未知状态'
}

const formatDateTime = (dateTime) => {
  if (!dateTime) return ''
  return new Date(dateTime).toLocaleString('zh-CN')
}

// 获取讲师状态样式类
const getLecturerStatusClass = (status) => {
  const statusMap = {
    '在线': 'status-online',
    '忙碌': 'status-busy',
    '离线': 'status-offline',
    '会议中': 'status-meeting',
    '请假': 'status-leave'
  }
  return statusMap[status] || 'status-default'
}

// 获取讲师状态标签类型
const getLecturerStatusTagType = (status) => {
  const typeMap = {
    '在线': 'success',
    '忙碌': 'warning',
    '离线': 'info',
    '会议中': 'danger',
    '请假': 'info'
  }
  return typeMap[status] || 'info'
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
  // lecturerForm.name = ''
  // lecturerForm.phone = ''
  // lecturerForm.position = ''
  showAddLecturerDialog.value = true
  // 加载当前高校的可选教师列表
  fetchAvailableTeachers()
}

// 获取当前高校下所有参加咨询会的教师
const fetchAvailableTeachers = async () => {
  loadingTeachers.value = true
  try {
    const response = await listTeacher({
      universityId: userStore.universityId,
      pageNum: 1,
      pageSize: 1000
    })

    if (response.code === 200 && response.rows) {
      availableTeachers.value = response.rows
    } else {
      availableTeachers.value = []
    }
  } catch (error) {
    console.error('获取教师列表失败:', error)
    availableTeachers.value = []
  } finally {
    loadingTeachers.value = false
  }
}

// 处理教师选择
const handleTeacherSelect = (teacherId) => {
  if (!teacherId) return

  // 从教师列表中找到选中的教师
  const selectedTeacher = availableTeachers.value.find(t => t.teacherId === teacherId)
  if (!selectedTeacher) return

  // 检查该教师是否已经在当前咨询会的负责人列表中
  const isDuplicate = currentLecture.value.lecturers?.some(
    l => l.id === selectedTeacher.teacherId
  )

  if (isDuplicate) {
    ElMessage.warning('该教师已在当前咨询会的负责人列表中')
    selectedTeacherId.value = null
    return
  }

  // 检查是否在待添加列表中
  const isInForm = lecturerForm.value.some(
    row => row.tempTeacherId === selectedTeacher.teacherId
  )

  if (isInForm) {
    ElMessage.warning('该教师已在待添加列表中')
    selectedTeacherId.value = null
    return
  }

  // 自动添加到表单
  const newRow = {
    tempTeacherId: selectedTeacher.teacherId, // 临时ID，用于标识已选教师
    name: selectedTeacher.teacherName || '',
    phone: selectedTeacher.teacherPhone || '',
    department: selectedTeacher.teacherField || selectedTeacher.teacherPosition || '',
    pass: '',
    generatingPass: false,
    originalInfo: {
      name: selectedTeacher.teacherName || '',
      department: selectedTeacher.teacherField || ''
    },
    isEdit: false, // 直接设为非编辑状态
    teacherData: selectedTeacher, // 保存完整的教师数据
    // 验证状态（已有教师默认通过）
    validation: {
      name: { valid: true, message: '' },
      phone: { valid: true, message: '' }
    }
  }

  lecturerForm.value.push(newRow)
  ElMessage.success(`已添加教师：${selectedTeacher.teacherName}`)

  // 清空选择器
  selectedTeacherId.value = null
}

// 保存负责人
const saveLecturer = async () => {
  // 重写判断逻辑：只要存在非空行就认为是有效的
  if (!lecturerForm.value || lecturerForm.value.length === 0) {
    ElMessage.warning('请先选择或添加咨询老师')
    return
  }

  // 验证所有行
  const validationErrors = []

  lecturerForm.value.forEach((row, index) => {
    // 如果是从已有教师列表选择的，跳过验证
    if (row.isExistingTeacher) return

    // 初始化验证状态
    if (!row.validation) {
        row.validation = {
            name: { valid: true, message: '' },
            phone: { valid: true, message: '' }
        }
    }

    // 验证姓名
    if (row.name) {
        const nameResult = validateName(row.name)
        row.validation.name = nameResult
        if (!nameResult.valid) {
            validationErrors.push(`第 ${index + 1} 行姓名：${nameResult.message}`)
        }
    }

    // 验证电话
    if (row.phone && row.phone.trim()) {
        const phoneResult = validatePhone(row.phone)
        row.validation.phone = phoneResult
        if (!phoneResult.valid) {
            validationErrors.push(`第 ${index + 1} 行电话：${phoneResult.message}`)
        }
    }
  })

  // 如果有验证错误，显示并返回
  if (validationErrors.length > 0) {
    ElMessage.error({
        message: '表单验证失败：' + validationErrors.join('；'),
        duration: 5000
    })
    return
  }

  // 修改验证：只要姓名和单位的基本信息就通过（电话改为可选）
  let validCount = 0
  const processedLecturers = []

  lecturerForm.value.forEach((row, index) => {
    const nameValid = row.name && typeof row.name === 'string' && row.name.trim().length > 0
    const departmentValid = row.department && typeof row.department === 'string' && row.department.trim().length > 0

    if (nameValid && departmentValid) {
      validCount++
      const lecturerData = {
        id: Date.now() + Math.random() + index, // 确保唯一性
        name: row.name.trim(),
        department: row.department.trim(),
        position: row.position || row.department.trim(),
        phone: row.phone ? row.phone.trim() : '', // 电话改为可选字段
        pass: row.pass ? row.pass.trim() : '',
        // 标识是否来自已有教师列表
        isExistingTeacher: !!row.tempTeacherId,
        teacherId: row.tempTeacherId || null,
        teacherData: row.teacherData || null
      }
      processedLecturers.push(lecturerData)
    }
  })

  if (validCount === 0) {
    ElMessage.error('请至少完整填写一个负责人的姓名和所属单位')
    return
  }

  // 判断是否为报名模式
  const isRegistrationMode = currentLecture.value?.id === registrationData.value.lectureId

  if (isRegistrationMode) {
    // 报名模式：只添加到报名表单，不调用API
    let addedCount = 0
    for (const lecturer of processedLecturers) {
      // 检查重复
      const isDuplicate = registrationForm.value.teachers.some(existing =>
        existing.name === lecturer.name && existing.phone === lecturer.phone
      )

      if (!isDuplicate) {
        registrationForm.value.teachers.push(lecturer)
        addedCount++
      }
    }

    if (addedCount > 0) {
      ElMessage.success(`成功添加 ${addedCount} 个教师`)
    } else {
      ElMessage.warning('所有教师都已存在，未添加新的教师')
    }

    showAddLecturerDialog.value = false
    // 清空表单和选择器
    lecturerForm.value = []
    selectedTeacherId.value = null
    return
  }

  // 正常模式：初始化lecturers数组（如果不存在）
  if (!currentLecture.value.lecturers) {
    currentLecture.value.lecturers = []
  }

  // 添加负责人
  let addedCount = 0
  for (const lecturer of processedLecturers) {
    // 检查重复（基于姓名和电话）
    const isDuplicate = currentLecture.value.lecturers.some(existing =>
      existing.name === lecturer.name && existing.phone === lecturer.phone
    )

    if (!isDuplicate) {
      try {
        if (lecturer.isExistingTeacher && lecturer.teacherId) {
          // 从已有教师列表选择的：调用关联直播间API
          const response = await addTeacherWithLives({
            teacherId: lecturer.teacherId,
            liveIds: [currentLecture.value.id]
          })

          if (response.code === 200) {
            // API调用成功，添加到本地列表
            currentLecture.value.lecturers.push({
              id: lecturer.teacherId,
              name: lecturer.name,
              department: lecturer.department,
              phone: lecturer.phone,
              pass: lecturer.pass,
              status: lecturer.teacherData?.status || '在线',
              collegeId: lecturer.teacherData?.collegeId,
              universityId: lecturer.teacherData?.universityId
            })
            addedCount++
          } else {
            console.error('关联教师失败:', response.msg)
            ElMessage.error(`关联教师"${lecturer.name}"失败: ${response.msg}`)
          }
        } else {
          // 手动新增的：调用创建教师API
          const teacherData = {
            teacherName: lecturer.name,
            teacherPosition: lecturer.department, // 使用department作为职位
            teacherField: lecturer.department, // 使用department作为领域
            status: '在线', // 默认状态为在线
            universityId: userStore.universityId || 0, // 使用当前用户的universityId
            collegeId: currentLecture.value.id, // 使用当前咨询会的ID作为collegeId
            liveIds: [currentLecture.value.id] // 关联到当前咨询会直播间
          }

          // 调用新API创建教师并关联直播间
          const response = await addTeacherWithLives(teacherData)

          if (response.code === 200) {
            // API调用成功，添加到本地列表
            currentLecture.value.lecturers.push({
              ...lecturer,
              status: teacherData.status,
              collegeId: teacherData.collegeId,
              universityId: teacherData.universityId
            })
            addedCount++
          } else {
            console.error('添加教师失败:', response.msg)
            ElMessage.error(`添加教师"${lecturer.name}"失败: ${response.msg}`)
          }
        }
      } catch (error) {
        console.error('添加教师API调用失败:', error)
        ElMessage.error(`添加教师"${lecturer.name}"时发生网络异常`)
      }
    }
  }

  if (addedCount > 0) {
    ElMessage.success(`成功添加 ${addedCount} 个负责人`)
    showAddLecturerDialog.value = false
    // 清空表单和选择器
    lecturerForm.value = []
    selectedTeacherId.value = null
  } else {
    ElMessage.warning('所有负责人都已存在，未添加新的负责人')
  }
}

// 移除负责人
const removeLecturer = (lecture, lecturer) => {
  // 显示自定义删除确认弹窗
  showDeleteConfirmDialog.value = true
  deleteConfirmData.value = {
    lecture: lecture,
    lecturer: lecturer,
    title: '确认移除',
    message: `确定要移除负责人"${lecturer.name}"吗？`
  }
}

// 删除确认弹窗相关数据
const showDeleteConfirmDialog = ref(false)
const deleteConfirmData = ref({})

// 报名弹窗相关数据
const showRegistrationDialog = ref(false)
const submittingRegistration = ref(false)
const registrationData = ref({
  lectureTheme: '',
  lectureTime: '',
  startTime: '',
  endTime: '',
  schoolName: '',
  schoolLogo: '',
  lectureId: null
})
const registrationForm = ref({
  liveTitle: '',
  description: '',
  teachers: []
})

// 添加教师到报名表单
const addTeacherToRegistration = () => {
  // 打开添加教师对话框，复用现有的添加教师功能
  // 创建一个临时lecture对象来存储教师
  const tempLecture = {
    id: registrationData.value.lectureId,
    lecturers: registrationForm.value.teachers
  }

  currentLecture.value = tempLecture
  showAddLecturerDialog.value = true
  fetchAvailableTeachers()
}

// 从报名表单中移除教师
const removeTeacherFromRegistration = (index) => {
  registrationForm.value.teachers.splice(index, 1)
}

// 提交报名
const submitRegistration = async () => {
  // 验证表单
  if (!registrationForm.value.liveTitle || !registrationForm.value.liveTitle.trim()) {
    ElMessage.warning('请输入宣讲标题')
    return
  }

  console.log('当前教师列表:', registrationForm.value.teachers)

  if (registrationForm.value.teachers.length === 0) {
    ElMessage.warning('请至少添加一位教师')
    return
  }

  submittingRegistration.value = true

  try {
    // 构建 teachers 数组
    const teachers = registrationForm.value.teachers.map(teacher => {
      if (teacher.isExistingTeacher && teacher.teacherId) {
        // 已有教师：只传 teacherId
        return {
          teacherId: teacher.teacherId,
          teacherName: null,
          teacherPosition: null,
          teacherField: null,
          collegeId: null
        }
      } else {
        // 新建教师：传递所有信息
        return {
          teacherId: null,
          teacherName: teacher.name || '',
          teacherPosition: teacher.position || teacher.department || '',
          teacherField: teacher.department || '',
          collegeId: userStore.universityId || null
        }
      }
    })

    // 构建请求数据
    const requestData = {
      universityId: userStore.universityId,
      lectureId: registrationData.value.lectureId,
      liveTitle: registrationForm.value.liveTitle.trim(),
      liveTopic: registrationData.value.lectureTheme || '',
      lecturer: '',
      liveTime: registrationData.value.lectureTime || '',
      liveUrl: '',
      maxViewers: null,
      description: registrationForm.value.description || '',
      startTime: registrationData.value.startTime || '',
      endTime: registrationData.value.endTime || '',
      teachers: teachers  // 使用 teachers 数组
    }

    console.log('提交报名数据:', requestData)

    // 调用后端API提交报名信息
    const response = await universitySignUp(requestData)

    if (response.code === 200) {
      // 发送报名成功消息
      try {
        // 构建教师信息字符串
        const teachersInfo = registrationForm.value.teachers
          .map(teacher => {
            const details = []
            details.push(teacher.name)
            if (teacher.position || teacher.department) {
              details.push(teacher.position || teacher.department)
            }
            return details.join(' - ')
          })
          .join('；')

        // 构建消息内容
        const messageContent = `您已成功报名参加咨询会！

【咨询会信息】
学校：${registrationData.value.schoolName}
主题：${registrationData.value.lectureTheme}
时间：${registrationData.value.lectureTime}

【报名信息】
宣讲标题：${registrationForm.value.liveTitle}
参会教师：${teachersInfo}

感谢您的参与！`

        // 使用批量接口发送消息（避免类型转换问题）
        await batchMessage({
          title: '报名成功',
          content: messageContent,
          type: 'notice',
          important: '0',
          fromUser: userStore.username,
          lectureId: registrationData.value.lectureId,
          recipients: [
            {
              toId: userStore.id,
              toName: userStore.name || userStore.username,
              toDept: '0'  // 0=高校
            }
          ]
        })
      } catch (messageError) {
        console.error('发送消息失败:', messageError)
        // 消息发送失败不影响报名成功的结果
      }

      ElMessage.success('报名成功！')

      // 关闭弹窗
      showRegistrationDialog.value = false

      // 刷新咨询会列表
      await fetchLectureLives()

      // 清空表单
      registrationForm.value = {
        liveTitle: '',
        teachers: []
      }
    } else {
      ElMessage.error(response.msg || '报名失败，请稍后重试')
    }
  } catch (error) {
    console.error('报名失败:', error)
    ElMessage.error('报名失败，请稍后重试')
  } finally {
    submittingRegistration.value = false
  }
}

// 确认删除
const confirmDelete = async () => {
  const { lecture, lecturer } = deleteConfirmData.value

  try {
    // 调用后端API删除教师及其关联
    const response = await deleteTeacherWithLives([lecturer.id])

    if (response.code === 200) {
      // API调用成功，从本地列表中移除
      const index = lecture.lecturers.findIndex(l => l.id === lecturer.id)
      if (index > -1) {
        lecture.lecturers.splice(index, 1)
        ElMessage.success('负责人已移除')
      }
    } else {
      ElMessage.error(`删除失败: ${response.msg || '未知错误'}`)
    }
  } catch (error) {
    console.error('删除负责人API调用失败:', error)
    ElMessage.error('网络异常，删除失败')
  }

  showDeleteConfirmDialog.value = false
  deleteConfirmData.value = {}
}

// 取消删除
const cancelDelete = () => {
  showDeleteConfirmDialog.value = false
  deleteConfirmData.value = {}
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

// 组件挂载时获取咨询会数据
onMounted(() => {
  fetchLectureLives()

  // 使用 nextTick 确保在 DOM 更新后再检查报名参数
  nextTick(() => {
    checkRegistrationParams()
  })
})

// 监听路由变化
watch(() => route.query, (newQuery) => {
  // 当检测到 action=register 参数时，打开报名弹窗
  if (newQuery.action === 'register') {
    nextTick(() => {
      checkRegistrationParams()
    })
  }
}, { immediate: false, deep: true })

// 检查路由参数，判断是否需要打开报名弹窗
const checkRegistrationParams = () => {
  const currentRoute = router.currentRoute.value
  const query = currentRoute.query
  const state = currentRoute.state || history.state

  if (query.action === 'register' && state?.lectureData) {
    // 设置报名数据
    registrationData.value = {
      lectureTheme: state.lectureData.lectureTheme || '',
      lectureTime: state.lectureData.lectureTime || '',
      startTime: state.lectureData.startTime || '',
      endTime: state.lectureData.endTime || '',
      schoolName: state.lectureData.schoolName || '',
      schoolLogo: state.lectureData.schoolLogo || '',
      lectureId: state.lectureData.id
    }

    // 清空URL参数（避免刷新后重复弹出）
    router.replace({
      query: { activeMenu: query.activeMenu }
    }).then(() => {
      // 打开报名弹窗
      showRegistrationDialog.value = true
    })
  }
}

// 打开报名弹窗的方法（供父组件调用）
const openSignUpDialog = (lectureInfo) => {
  if (!lectureInfo) {
    ElMessage.error('宣讲会信息为空')
    return
  }

  // 设置报名数据
  registrationData.value = {
    lectureTheme: lectureInfo.lectureTheme || lectureInfo.title || '',
    lectureTime: lectureInfo.lectureTime || lectureInfo.time || '',
    startTime: lectureInfo.startTime || '',
    endTime: lectureInfo.endTime || '',
    schoolName: lectureInfo.schoolName || '',
    schoolLogo: lectureInfo.schoolLogo || '',
    lectureId: lectureInfo.id || lectureInfo.lectureId
  }

  // 重置报名表单
  registrationForm.value = {
    liveTitle: '',
    description: '',
    teachers: []
  }

  // 打开弹窗
  showRegistrationDialog.value = true
}

// 暴露方法给父组件
defineExpose({
  openSignUpDialog
})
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
  margin-bottom: 20px;
  color: #303133;
  font-size: 30px;
  font-weight: 1000;
}

.lecture-list {
  display: flex;
  flex-direction: column;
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
  align-items: center;
  margin-bottom: 16px;
  position: relative;
}

.school-info {
  display: flex;
  align-items: center;
  gap: 12px;
  min-width: 0;
  flex: 1;
}

.lecture-info {
  flex: 0 0 auto;
}

.lecture-time {
  position: absolute;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  flex-direction: column;
  gap: 4px;
  align-items: center;
  justify-content: center;
  text-align: center;
}

.lecture-status {
  flex: 0 0 auto;
  display: flex;
  flex-direction: column;
  gap: 8px;
  align-items: flex-end;
  justify-content: center;
}

.school-details h4 {
  margin: 0 0 4px 0;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.lecture-title {
  margin: 0 0 4px 0;
  color: #606266;
  font-size: 14px;
}

.lecture-theme {
  margin: 0;
  color: #FF7800;
  font-size: 13px;
  font-weight: 500;
  line-height: 1.4;
}

.lecture-date,
.lecture-deadline {
  display: flex;
  align-items: center;
  gap: 4px;
  color: #909399;
  font-size: 12px;
  white-space: nowrap;
}

.section-subtitle {
  font-weight: 600;
  color: #606266;
  margin-bottom: 8px;
  font-size: 14px;
}

.person-section {
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #ebeef5;
}

/* 折叠面板样式 */
.person-section-collapse {
  margin-top: 16px;
  border-top: 1px solid #ebeef5;
  padding-top: 12px;
}

.person-section-collapse :deep(.el-collapse-item__header) {
  height: auto;
  line-height: 1.5;
  padding: 0;
  border: none;
  background: transparent;
}

.person-section-collapse :deep(.el-collapse-item__wrap) {
  border: none;
}

.person-section-collapse :deep(.el-collapse-item__content) {
  padding-top: 12px;
}

.person-section-collapse .section-subtitle {
  display: flex;
  align-items: center;
  gap: 6px;
  font-weight: 600;
  color: #606266;
  font-size: 14px;
  cursor: pointer;
  user-select: none;
}

.person-section-collapse .section-subtitle:hover {
  color: #FF7800;
}

.no-lecturers-content {
  text-align: center;
  padding: 12px 0;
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
  margin-bottom: 2px;
}

.person-status {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  margin-top: 2px;
}

.lecturer-actions {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-left: auto;
  flex-shrink: 0;
}

.lecturer-status-tag {
  flex-shrink: 0;
}

.add-lecturer-btn,
.remove-lecturer-btn {
  color: #FF7800 !important;
  padding: 4px 8px;
  font-size: 12px;
  display: flex;
  align-items: center;
  gap: 4px;
}

.add-lecturer-btn {
  margin-top: 12px;
  border: 1px dashed #FFB366;
  border-radius: 4px;
  background-color: #fff8f0;
}

.add-lecturer-btn:hover {
  border-color: #FF7800;
  background-color: #fff2e8;
}

.remove-lecturer-btn:hover {
  color: #ff6600 !important;
}

.no-lecturers {
  color: #909399;
  font-size: 14px;
  text-align: center;
  padding: 20px 0;
  font-style: italic;
}

/* 讲师状态样式 */
.person-status.status-online {
  color: #67c23a;
}

.person-status.status-busy {
  color: #e6a23c;
}

.person-status.status-offline {
  color: #909399;
}

.person-status.status-meeting {
  color: #f56c6c;
}

.person-status.status-leave {
  color: #909399;
}

.person-status.status-default {
  color: #606266;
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

  .lecture-header {
    flex-direction: column;
    gap: 12px;
    align-items: flex-start;
    position: relative;
  }

  .lecture-time {
    position: static;
    transform: none;
    align-items: flex-start;
    width: 100%;
  }

  .lecture-status {
    align-items: flex-start;
    width: 100%;
  }

  .lecture-actions {
    align-self: flex-end;
  }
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

/* 通行证相关样式 */
.pass-section {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.pass-display {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  background: linear-gradient(135deg, #fff8e1 0%, #ffffff 100%);
  border: 1px solid #ffb74d;
  border-radius: 6px;
  max-width: 100%;
}

.pass-content {
  flex: 1;
  min-width: 0;
}

.pass-text {
  font-size: 12px;
  color: #f57c00;
  font-weight: 600;
  font-family: 'Courier New', monospace;
  word-break: break-all;
}

.pass-label {
  font-size: 12px;
  color: #666;
  margin-right: 4px;
  white-space: nowrap;
}

.copy-btn {
  color: #FF7800 !important;
  padding: 4px;
  min-height: auto;
}

.copy-btn .el-icon {
  color: inherit !important;
}

.copy-pass-btn {
  color: #FF7800 !important;
  padding: 2px 4px;
  min-height: auto;
  font-size: 12px;
}

.copy-pass-btn .el-icon {
  color: inherit !important;
}

.person-pass {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-top: 4px;
  padding: 4px 8px;
  background: linear-gradient(135deg, #fff8e1 0%, #ffffff 100%);
  border: 1px solid #ffb74d;
  border-radius: 4px;
  font-size: 12px;
}

.person-pass .pass-label {
  color: #666;
  font-weight: 500;
}

.person-pass .pass-text {
  color: #f57c00;
  font-weight: 600;
  font-family: 'Courier New', monospace;
  word-break: break-all;
}

/* 表格中的通行证样式优化 */
.el-table .pass-section {
  padding: 4px 0;
}

.el-table .pass-display {
  margin-top: 4px;
}

/* 表格输入框样式优化 */
.el-table .el-input {
  width: 100%;
}

/* 表格列宽调整 */
.el-table-column {
  min-width: 120px;
}

/* 姓名列稍微宽一些 */
.el-table-column:first-child {
  min-width: 150px;
}

/* 通行证列更宽 */
.el-table-column[label="通行证"] {
  min-width: 250px;
}

/* 教师选择器区域样式 */
.teacher-selector-section {
  margin-bottom: 20px;
  padding: 16px;
  background: #f8f9fa;
  border-radius: 8px;
  border: 1px solid #e9ecef;
}

.selector-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.selector-title {
  font-size: 14px;
  font-weight: 600;
  color: #303133;
}

.teacher-option {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.teacher-option-name {
  font-size: 14px;
  font-weight: 500;
  color: #303133;
}

.teacher-option-detail {
  font-size: 12px;
  color: #909399;
}

.teacher-option-detail .separator {
  margin: 0 4px;
}

/* 表单验证样式 */
.input-error {
  border-color: #f56c6c !important;
}

.input-error :deep(.el-input__wrapper) {
  border-color: #f56c6c !important;
  box-shadow: 0 0 0 1px #f56c6c inset !important;
}

.input-error :deep(.el-input__wrapper:hover) {
  border-color: #f56c6c !important;
}

.input-error :deep(.el-input__wrapper.is-focus) {
  border-color: #f56c6c !important;
  box-shadow: 0 0 0 1px #f56c6c inset !important;
}

.validation-error {
  color: #f56c6c;
  font-size: 12px;
  line-height: 1.2;
  margin-top: 4px;
  display: flex;
  align-items: center;
  gap: 4px;
}

.validation-error::before {
  content: '!';
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 14px;
  height: 14px;
  background-color: #f56c6c;
  color: #fff;
  border-radius: 50%;
  font-size: 10px;
  font-weight: bold;
  flex-shrink: 0;
}

/* 样式穿透 */

:deep(.el-input) {
  --el-input-focus-border-color: #ffa348;
}

:deep(.person-section .el-button span) {
  color: #f57c00;
}

:deep(.el-icon) {
  fill: #f57c00;
  color: #f57c00;
}

:deep(.el-select-dropdown__item.is-selected) {
  color: #f57c00;
}

/* Element Plus Select 组件橙色主题样式 - 使用全局样式强制覆盖 */
/* 直接针对所有相关元素 */
.el-select .el-input__wrapper {
  transition: all 0.3s ease !important;
}

.el-select:hover .el-input__wrapper,
.el-select .el-input__wrapper:hover {
  border-color: #FFB366 !important;
  box-shadow: 0 0 0 1px #FFB366 inset !important;
}

.el-select.is-focus .el-input__wrapper {
  border-color: #FF7800 !important;
  /* box-shadow: 0 0 0 1px #FF7800 inset, 0 0 0 2px rgba(255, 120, 0, 0.2) !important; */
}

/* 下拉箭头样式 */
.el-select .el-input__suffix,
.el-select .el-select__caret,
.el-select .el-icon {
  color: #FF7800 !important;
}

.el-select:hover .el-input__suffix,
.el-select:hover .el-select__caret,
.el-select:hover .el-icon {
  color: #FF6600 !important;
}

/* 下拉面板样式 - 去掉边框和阴影 */
.el-select-dropdown {
  border: none !important;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1) !important;
  margin-top: 4px !important;
}

.el-select-dropdown__item {
  transition: all 0.2s ease !important;
}

.el-select-dropdown__item:hover {
  background-color: #fff5f0 !important;
  color: #FF7800 !important;
}

.el-select-dropdown__item.selected,
.el-select-dropdown__item.is-selected {
  background-color: #fff2e8 !important;
  color: #FF7800 !important;
  font-weight: 600 !important;
}

/* 使用deep样式作为备用 */
:deep(.el-select .el-input__wrapper) {
  transition: all 0.3s ease !important;
}

:deep(.el-select:hover .el-input__wrapper),
:deep(.el-select .el-input__wrapper:hover) {
  border-color: #FFB366 !important;
  box-shadow: 0 0 0 1px #FFB366 inset !important;
}

:deep(.el-select.is-focus .el-input__wrapper) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 1px #FF7800 inset, 0 0 0 2px rgba(255, 120, 0, 0.2) !important;
}

/* 针对具体的类名 .el-select__wrapper.is-focused */
:deep(.el-select__wrapper.is-focused) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 1px #FF7800 inset, 0 0 0 2px rgba(255, 120, 0, 0.2) !important;
}

/* 强制覆盖所有可能的聚焦状态 */
:deep(.el-select .el-select__wrapper.is-focused),
:deep(.el-select.is-focused .el-select__wrapper),
:deep(.el-select:focus .el-select__wrapper),
:deep(.el-select:focus-within .el-select__wrapper) {
  border-color: #FF7800 !important;
  box-shadow: 0 0 0 1px #FF7800 inset, 0 0 0 2px rgba(255, 120, 0, 0.2) !important;
}

:deep(.el-input__wrapper.is-focus) {
  border-color:#FF7800 !important;
}


:deep(.el-select .el-input__suffix),
:deep(.el-select .el-select__caret),
:deep(.el-select .el-icon) {
  color: #FF7800 !important;
}

:deep(.el-select:hover .el-input__suffix),
:deep(.el-select:hover .el-select__caret),
:deep(.el-select:hover .el-icon) {
  color: #FF6600 !important;
}

:deep(.el-select-dropdown) {
  border: none !important;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1) !important;
}

:deep(.el-select-dropdown__item:hover) {
  background-color: #fff5f0 !important;
  color: #FF7800 !important;
}

:deep(.el-select-dropdown__item.selected),
:deep(.el-select-dropdown__item.is-selected) {
  background-color: #fff2e8 !important;
  color: #FF7800 !important;
  font-weight: 600 !important;
}

/* 自定义删除确认弹窗样式 */
.custom-delete-dialog {
  .el-dialog__header {
    text-align: center;
    font-weight: 600;
    color: #303133;
  }

  .delete-confirm-content {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 20px 0;

    .warning-icon {
      margin-bottom: 16px;
    }

    .delete-message {
      font-size: 16px;
      color: #606266;
      text-align: center;
      line-height: 1.6;
    }
  }

  .delete-dialog-footer {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    margin-top: 20px;

    .cancel-btn {
      padding: 10px 20px;
      border: 1px solid #dcdfe6;
      color: #606266;

      &:hover {
        color: #409eff;
        border-color: #c6e2ff;
        background-color: #ecf5ff;
      }
    }

    .confirm-delete-btn {
      padding: 10px 20px;
      background-color: #FF7800 !important;
      border-color: #FF7800 !important;
      color: #ffffff !important;

      &:hover {
        background-color: #ff6600 !important;
        border-color: #ff6600 !important;
      }

      &:active {
        background-color: #e65a00 !important;
        border-color: #e65a00 !important;
      }

      &:focus {
        background-color: #FF7800 !important;
        border-color: #FF7800 !important;
        color: #ffffff !important;
      }
    }
  }
}

/* 报名咨询会弹窗样式 */
.registration-dialog .registration-info {
  padding: 20px;
  background: linear-gradient(135deg, #fff8f0 0%, #ffffff 100%);
  border-radius: 8px;
  margin-bottom: 16px;
}

.registration-dialog .info-header {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 16px;
}

.registration-dialog .info-details {
  flex: 1;
}

.registration-dialog .info-details .school-name {
  margin: 0 0 8px 0;
  font-size: 18px;
  font-weight: 600;
  color: #303133;
}

.registration-dialog .info-details .lecture-theme {
  margin: 0;
  font-size: 14px;
  color: #606266;
  line-height: 1.5;
}

.registration-dialog .info-meta {
  display: flex;
  gap: 24px;
}

.registration-dialog .meta-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #606266;
}

.registration-dialog .teacher-list-container {
  width: 100%;
  border: 1px solid #dcdfe6;
  border-radius: 6px;
  padding: 16px;
  background-color: #fafafa;
}

.registration-dialog .teacher-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
  padding-bottom: 8px;
  border-bottom: 1px solid #e4e7ed;
}

.registration-dialog .teacher-header span {
  font-size: 14px;
  font-weight: 500;
  color: #606266;
}

.registration-dialog .no-teachers {
  padding: 20px 0;
  text-align: center;
}

.registration-dialog .teacher-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
  max-height: 200px;
  overflow-y: auto;
}

.registration-dialog .teacher-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 8px 12px;
  background: white;
  border-radius: 6px;
  border: 1px solid #ebeef5;
  transition: all 0.2s;
}

.registration-dialog .teacher-item:hover {
  border-color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.1);
}

.registration-dialog .teacher-info {
  flex: 1;
  min-width: 0;
}

.registration-dialog .teacher-name {
  font-weight: 500;
  color: #303133;
  margin-bottom: 2px;
}

.registration-dialog .teacher-detail {
  font-size: 12px;
  color: #909399;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.registration-dialog .dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}
</style>

