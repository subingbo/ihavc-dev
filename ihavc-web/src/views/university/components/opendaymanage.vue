<template>
  <div class="openday-manage">
    <!-- 操作工具栏 -->
    <div class="toolbar">
      <div class="toolbar-left">
        <el-button
          type="primary"
          :icon="Plus"
          @click="showCreateDialog = true"
        >
          创建开放日
        </el-button>
      </div>
      <div class="toolbar-right">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索开放日活动"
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
          <el-option label="进行中" value="active" />
          <el-option label="即将开始" value="upcoming" />
          <el-option label="已结束" value="ended" />
        </el-select>
      </div>
    </div>

    <!-- 我的消息 -->
<!--    <div class="messages-section">-->
<!--      <div class="messages-header">-->
<!--        <h2 class="section-title">我的消息</h2>-->
<!--        <div class="messages-actions">-->
<!--          &lt;!&ndash; 批量操作按钮 &ndash;&gt;-->
<!--          <div class="batch-actions" v-if="selectedMessages.length > 0">-->
<!--            <el-button type="primary" @click="batchMarkAsRead">-->
<!--              标记已读-->
<!--            </el-button>-->
<!--            <el-button type="info" @click="batchMarkAsUnread">-->
<!--              标记未读-->
<!--            </el-button>-->
<!--            <el-button type="warning" @click="batchToggleImportant">-->
<!--              {{ getBatchImportantText }}-->
<!--            </el-button>-->
<!--            <el-button type="danger" @click="batchDeleteMessages">-->
<!--              批量删除-->
<!--            </el-button>-->
<!--            <span class="selected-count">已选择 {{ selectedMessages.length }} 条消息</span>-->
<!--            <el-button text @click="clearSelection">取消选择</el-button>-->
<!--          </div>-->

<!--          &lt;!&ndash; 单个操作按钮 &ndash;&gt;-->
<!--          <div v-else class="single-actions">-->
<!--            <el-button-->
<!--                type="primary"-->
<!--                text-->
<!--                @click="markAllAsRead"-->
<!--                :disabled="unreadCount === 0"-->
<!--            >-->
<!--              全部标记为已读-->
<!--            </el-button>-->
<!--            <el-button-->
<!--                type="info"-->
<!--                text-->
<!--                @click="markAllAsUnread"-->
<!--                :disabled="messages.length === unreadCount"-->
<!--            >-->
<!--              全部标记为未读-->
<!--            </el-button>-->
<!--            <el-button-->
<!--                type="danger"-->
<!--                text-->
<!--                @click="clearAllMessages"-->
<!--                :disabled="messages.length === 0"-->
<!--            >-->
<!--              清空消息-->
<!--            </el-button>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->

<!--      <div class="messages-stats">-->
<!--        <div class="stat-item">-->
<!--          <span class="stat-label">未读消息</span>-->
<!--          <span class="stat-value unread">{{ unreadCount }}</span>-->
<!--        </div>-->
<!--        <div class="stat-item">-->
<!--          <span class="stat-label">重要消息</span>-->
<!--          <span class="stat-value important">{{ importantCount }}</span>-->
<!--        </div>-->
<!--        <div class="stat-item">-->
<!--          <span class="stat-label">总消息数</span>-->
<!--          <span class="stat-value total">{{ messages.length }}</span>-->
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

<!--          <div class="message-content" @click="toggleMessageSelect(message.id)">-->
<!--            <div class="message-header">-->
<!--              <div class="message-title-wrapper">-->
<!--                &lt;!&ndash; 重要标记 &ndash;&gt;-->
<!--                <el-icon-->
<!--                    v-if="message.important"-->
<!--                    class="important-icon"-->
<!--                    @click.stop="toggleImportant(message.id)"-->
<!--                >-->
<!--                  <Star />-->
<!--                </el-icon>-->
<!--                <el-icon-->
<!--                    v-else-->
<!--                    class="not-important-icon"-->
<!--                    @click.stop="toggleImportant(message.id)"-->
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
<!--                  @click="markAsRead(message.id)"-->
<!--                  class="read-btn"-->
<!--              >-->
<!--                标记已读-->
<!--              </el-button>-->
<!--              <el-button-->
<!--                  v-else-->
<!--                  type="info"-->
<!--                  size="small"-->
<!--                  @click="markAsUnread(message.id)"-->
<!--                  class="unread-btn"-->
<!--              >-->
<!--                标记未读-->
<!--              </el-button>-->

<!--              <div v-if="!message.read && (message.type === 'reservation' || message.type === 'openday')" class="review-buttons">-->
<!--                <el-button-->
<!--                    type="success"-->
<!--                    size="small"-->
<!--                    @click="approveMessage(message.id)"-->
<!--                    class="approve-btn"-->
<!--                >-->
<!--                  通过-->
<!--                </el-button>-->
<!--                <el-button-->
<!--                    type="danger"-->
<!--                    size="small"-->
<!--                    @click="rejectMessage(message.id)"-->
<!--                    class="reject-btn"-->
<!--                >-->
<!--                  拒绝-->
<!--                </el-button>-->
<!--              </div>-->
<!--            </div>-->

<!--            &lt;!&ndash; 回复按钮 - 悬停显示 &ndash;&gt;-->
<!--            <div class="reply-action">-->
<!--              <el-tooltip content="回复消息" placement="top">-->
<!--                <el-button-->
<!--                    type="primary"-->
<!--                    text-->
<!--                    size="small"-->
<!--                    @click="openReplyDialog(message)"-->
<!--                    class="reply-btn"-->
<!--                    :icon="ChatDotRound"-->
<!--                />-->
<!--              </el-tooltip>-->
<!--            </div>-->

<!--            &lt;!&ndash; 删除按钮 - 悬停显示 &ndash;&gt;-->
<!--            <div class="delete-action">-->
<!--              <el-tooltip content="删除消息" placement="top">-->
<!--                <el-button-->
<!--                    type="danger"-->
<!--                    text-->
<!--                    size="small"-->
<!--                    @click="deleteMessage(message.id)"-->
<!--                    class="delete-btn"-->
<!--                    :icon="Delete"-->
<!--                />-->
<!--              </el-tooltip>-->
<!--            </div>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->

    <!-- 开放日列表 -->
    <div class="openday-list">
      <el-card
        v-for="openDay in paginatedOpenDays"
        :key="openDay.id"
        class="openday-card"
        shadow="hover"
      >
        <div class="openday-header">
          <div class="openday-info">
            <h3 class="openday-title">{{ openDay.title }}</h3>
            <div class="openday-meta">
              <span :class="['status-tag', getStatusType(openDay.status)]">
                {{ getStatusText(openDay.status) }}
              </span>
              <span class="date-range">
                {{ formatDate(openDay.startDate) }} - {{ formatDate(openDay.endDate) }}
              </span>
            </div>
          </div>
          <div class="openday-actions">
            <el-dropdown @command="handleCommand">
              <el-button type="primary" :icon="More">
                操作 <el-icon class="el-icon--right"><arrow-down /></el-icon>
              </el-button>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item :command="{ action: 'edit', data: openDay }">
                    <el-icon><Edit /></el-icon>编辑活动
                  </el-dropdown-item>
                  <el-dropdown-item :command="{ action: 'colleges', data: openDay }">
                    <el-icon><OfficeBuilding /></el-icon>管理学院
                  </el-dropdown-item>
                  <el-dropdown-item :command="{ action: 'view', data: openDay }">
                    <el-icon><View /></el-icon>查看详情
                  </el-dropdown-item>
                  <el-dropdown-item :command="{ action: 'pass', data: openDay }" divided>
                    <el-icon><Ticket /></el-icon>通行证发放
                  </el-dropdown-item>
                  <el-dropdown-item :command="{ action: 'status', data: openDay }">
                    <el-icon><Switch /></el-icon>状态切换
                  </el-dropdown-item>
                  <el-dropdown-item :command="{ action: 'delete', data: openDay }">
                    <el-icon><Delete /></el-icon>删除活动
                  </el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </div>
        </div>

        <!-- 参与学院信息 -->
        <div class="colleges-section" v-if="openDay.status !== 'upcoming'">
          <div class="section-title">
            <el-icon><OfficeBuilding /></el-icon>
            参与学院 ({{ openDay.colleges?.length || 0 }})
          </div>
          <div class="colleges-grid">
            <div
              v-for="college in openDay.colleges"
              :key="college.id"
              class="college-item"
            >
              <div class="college-avatar">
                <el-avatar :size="40">{{ college.name.charAt(0) }}</el-avatar>
              </div>
              <div class="college-info">
                <div class="college-name">{{ college.name }}</div>
                <div class="college-person" v-if="college.personInCharge">
                  负责人：{{ college.personInCharge }}
                </div>
              </div>
              <div class="college-actions">
                <el-button
                  size="small"
                  type="text"
                  @click="assignPerson(college)"
                  v-if="!college.personInCharge"
                >
                  指派负责人
                </el-button>
                <el-button
                  size="small"
                  type="text"
                  @click="editPerson(college)"
                  v-if="college.personInCharge"
                >
                  编辑负责人
                </el-button>
                <el-button
                  size="small"
                  type="danger"
                  @click="removeCollege(openDay, college)"
                >
                  删除
                </el-button>
              </div>
            </div>
          </div>
          <el-button
            type="text"
            @click="openAddCollegeDialog(openDay)"
            :icon="Plus"
            class="add-college-btn"
          >
            添加学院
          </el-button>
        </div>

        <!-- 报名信息 -->
        <div class="registration-info" v-if="openDay.capacity || openDay.registeredCount">
          <div class="registration-item">
            <span class="label">活动容量：</span>
            <span class="value">{{ openDay.capacity || 0 }}人</span>
          </div>
          <div class="registration-item">
            <span class="label">已报名：</span>
            <span class="value">{{ openDay.registeredCount || 0 }}人</span>
          </div>
          <div class="registration-item">
            <span class="label">剩余名额：</span>
            <span class="value">{{ (openDay.capacity || 0) - (openDay.registeredCount || 0) }}人</span>
          </div>
        </div>

        <!-- 活动亮点 -->
        <div class="openday-highlights" v-if="openDay.highlights && openDay.highlights.length > 0">
          <div class="highlights-title">活动亮点</div>
          <div class="highlights-list">
            <span
              v-for="highlight in openDay.highlights"
              :key="highlight"
              class="highlight-tag"
            >
              {{ highlight }}
            </span>
          </div>
        </div>

        <!-- 活动描述 -->
        <div class="openday-description" v-if="openDay.description">
          {{ openDay.description }}
        </div>
      </el-card>
    </div>

    <!-- 分页组件 -->
    <div class="pagination-container" v-if="filteredOpenDays.length > 0">
      <el-pagination
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :page-sizes="[5, 10, 20, 50]"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        background
      />
    </div>

    <!-- 空状态 -->
    <el-empty
      v-if="filteredOpenDays.length === 0"
      description="暂无开放日活动"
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
      @closed="resetForm"
    >
      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-width="100px"
      >
        <el-form-item label="活动标题" prop="title">
          <el-input
            v-model="form.title"
            placeholder="请输入开放日标题"
            maxlength="50"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="活动描述" prop="description">
          <el-input
            v-model="form.description"
            type="textarea"
            :rows="3"
            placeholder="请输入开放日描述"
            maxlength="300"
            show-word-limit
          />
        </el-form-item>

        <el-form-item label="活动时间" prop="dateRange">
          <el-date-picker
            v-model="form.dateRange"
            type="datetimerange"
            range-separator="至"
            start-placeholder="开始日期时间"
            end-placeholder="结束日期时间"
            format="YYYY-MM-DD HH:mm:ss"
            value-format="YYYY-MM-DD HH:mm:ss"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="活动状态" prop="status">
          <el-select v-model="form.status" placeholder="请选择活动状态" style="width: 100%">
            <el-option label="即将开始" value="upcoming" />
            <el-option label="进行中" value="active" />
            <el-option label="已结束" value="ended" />
          </el-select>
        </el-form-item>

        <el-form-item label="活动亮点" prop="highlights">
          <el-input
            v-model="highlightInput"
            placeholder="请输入活动亮点，按回车键添加"
            @keyup.enter="addHighlight"
            style="width: 100%; margin-bottom: 10px"
          >
            <template #append>
              <el-button @click="addHighlight">添加</el-button>
            </template>
          </el-input>
          <div class="highlights-preview">
            <el-tag
              v-for="(highlight, index) in form.highlights"
              :key="index"
              closable
              @close="removeHighlight(index)"
              style="margin-right: 8px; margin-bottom: 8px"
            >
              {{ highlight }}
            </el-tag>
            <span v-if="form.highlights.length === 0" class="highlight-placeholder">
              暂无活动亮点
            </span>
          </div>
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

    <!-- 添加学院对话框 -->
    <el-dialog
      v-model="showAddCollegeDialog"
      title="添加参与学院"
      width="500px"
    >
      <el-form :model="collegeForm" label-width="80px">
        <el-form-item label="选择学院">
          <el-select
            v-model="collegeForm.selectedColleges"
            multiple
            placeholder="请选择参与的学院"
            style="width: 100%"
            filterable
          >
            <el-option
              v-for="college in availableColleges"
              :key="college.id"
              :label="college.name"
              :value="college.id"
            />
          </el-select>
        </el-form-item>
      </el-form>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showAddCollegeDialog = false">取消</el-button>
          <el-button type="primary" @click="addColleges" :loading="addingColleges">
            添加
          </el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 指派负责人对话框 -->
    <el-dialog
      v-model="showAssignPersonDialog"
      title="指派学院负责人"
      width="600px"
    >
      <div class="person-selector">
        <!-- 搜索框 -->
        <div class="search-section">
          <el-input
            v-model="personSearchKeyword"
            placeholder="搜索负责人姓名"
            clearable
            @input="handlePersonSearch"
          >
            <template #prefix>
              <el-icon><Search /></el-icon>
            </template>
          </el-input>
        </div>

        <!-- 负责人列表 -->
        <div class="person-list" v-loading="loadingPersons">
          <div
            v-for="person in filteredPersons"
            :key="person.id"
            class="person-item"
            :class="{ 'selected': selectedPerson?.id === person.id }"
            @click="selectPerson(person)"
          >
            <div class="person-avatar">
              <el-avatar :size="40">{{ person.name.charAt(0) }}</el-avatar>
            </div>
            <div class="person-info">
              <div class="person-name">{{ person.name }}</div>
              <div class="person-details">
                <span class="person-college">{{ person.college }}</span>
                <span class="person-phone">{{ person.phone }}</span>
              </div>
            </div>
            <div class="person-select">
              <el-icon v-if="selectedPerson?.id === person.id" color="#409eff">
                <Check />
              </el-icon>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <el-empty
          v-if="filteredPersons.length === 0 && !loadingPersons"
          description="未找到匹配的负责人"
          :image-size="120"
        />

        <!-- 选中信息显示 -->
        <div class="selected-info" v-if="selectedPerson">
          <el-divider content-position="left">已选负责人信息</el-divider>
          <div class="selected-details">
            <el-descriptions :column="2" border>
              <el-descriptions-item label="姓名">{{ selectedPerson.name }}</el-descriptions-item>
              <el-descriptions-item label="工号">{{ selectedPerson.employeeId }}</el-descriptions-item>
              <el-descriptions-item label="所属学院">{{ selectedPerson.college }}</el-descriptions-item>
              <el-descriptions-item label="联系电话">{{ selectedPerson.phone }}</el-descriptions-item>
              <el-descriptions-item label="职称">{{ selectedPerson.title }}</el-descriptions-item>
              <el-descriptions-item label="邮箱">{{ selectedPerson.email }}</el-descriptions-item>
            </el-descriptions>
          </div>
        </div>
      </div>

      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showAssignPersonDialog = false">取消</el-button>
          <el-button
            type="primary"
            @click="confirmAssignPerson"
            :loading="assigningPerson"
            :disabled="!selectedPerson"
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
  Plus, Search, Edit, Delete, More, OfficeBuilding, ArrowDown, Check,
  View, Switch, ChatDotRound, Refresh, Star, Ticket
} from '@element-plus/icons-vue'
import useMockUserStore from '@/store/modules/user-mock'

// 组件名称
defineOptions({
  name: 'OpenDayManage'
})

// 状态管理
const mockUserStore = useMockUserStore()

// 响应式数据
const searchKeyword = ref('')
const statusFilter = ref('')
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const showCreateDialog = ref(false)
const showAddCollegeDialog = ref(false)
const showAssignPersonDialog = ref(false)
const editingOpenDay = ref(null)
const currentOpenDay = ref(null)
const currentCollege = ref(null)
const submitting = ref(false)
const addingColleges = ref(false)
const assigningPerson = ref(false)
const loadingPersons = ref(false)
const personSearchKeyword = ref('')
const selectedPerson = ref(null)
const highlightInput = ref('')
const formRef = ref()

// 消息管理相关数据
const selectedMessages = ref([])
const isBatchMode = ref(false)
const messages = ref([
    {
    id: 1,
    title: '开放日审核通知',
    content: '您的开放日"2025年校园开放日"已通过审核，请按时准备活动。',
    time: '2025-06-20 14:30',
    read: false,
    important: true,
    type: 'openday'
  },
  {
    id: 2,
    title: '系统维护通知',
    content: '系统将于2025年6月25日 02:00-04:00进行维护，期间可能影响部分功能使用。',
    time: '2025-06-19 09:15',
    read: false,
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
    type: 'user'
  },
  {
    id: 4,
    title: '活动提醒',
    content: '您的开放日活动将于明天上午9点开始，请提前做好准备...',
    time: '2025-06-17 10:20',
    read: true,
    important: false,
    type: 'reminder'
  }
])

// 开放日列表数据（模拟数据）
const openDays = ref([
  {
    id: 1,
    title: '2025年北京大学校园开放日',
    description: '欢迎高中学生和家长参观北大校园，了解学校专业设置和招生政策',
    startDate: '2025-04-15',
    endDate: '2025-04-17',
    status: 'active',
    location: '全校范围',
    expectedVisitors: 5000,
    highlights: [
      '校园参观',
      '专业介绍',
      '招生政策解读',
      '在校生经验分享',
      '实验室开放'
    ],
    colleges: [
      { id: 1, name: '信息科学技术学院', personInCharge: '张教授', phone: '010-82529666' },
      { id: 2, name: '光华管理学院', personInCharge: '李老师', phone: '010-82753266' },
      { id: 3, name: '元培学院', personInCharge: '王院长', phone: '010-62751201' },
      { id: 4, name: '中国语言文学系', personInCharge: null, phone: null }
    ]
  },
  {
    id: 2,
    title: '2025年北大研究生招生开放日',
    description: '针对有意向报考研究生的学生，展示北大科研实力和导师资源',
    startDate: '2025-05-20',
    endDate: '2025-05-21',
    status: 'upcoming',
    location: '英杰交流中心',
    expectedVisitors: 2000,
    highlights: [
      '导师见面会',
      '科研项目展示',
      '研究生培养方案',
      '奖学金政策'
    ],
    colleges: [
      { id: 1, name: '信息科学技术学院', personInCharge: '陈教授', phone: '010-82529688' },
      { id: 5, name: '数学科学学院', personInCharge: '刘教授', phone: '010-62751800' }
    ]
  },
  {
    id: 3,
    title: '2025年春季校园开放日',
    description: '欢迎高中学生和家长参观校园，了解学校专业设置和招生政策',
    startDate: '2025-04-15',
    endDate: '2025-04-17',
    status: 'active',
    location: '全校范围',
    expectedVisitors: 2000,
    highlights: [
      '校园导览',
      '专业咨询',
      '学生社团展示',
      '宿舍参观'
    ],
    colleges: [
      { id: 1, name: '计算机科学与技术学院', personInCharge: '张教授', phone: '13800138001' },
      { id: 2, name: '外国语学院', personInCharge: '李老师', phone: '13800138002' },
      { id: 3, name: '经济管理学院', personInCharge: null, phone: null }
    ]
  },
  {
    id: 4,
    title: '2025年研究生招生开放日',
    description: '针对有意向报考研究生的学生，展示学校科研实力和导师资源',
    startDate: '2025-05-20',
    endDate: '2025-05-21',
    status: 'upcoming',
    location: '科研楼',
    expectedVisitors: 500,
    highlights: [
      '实验室参观',
      '导师交流',
      '科研设备展示',
      '研究生生活分享'
    ],
    colleges: [
      { id: 1, name: '计算机科学与技术学院', personInCharge: '王教授', phone: '13800138003' }
    ]
  }
])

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

// 负责人列表（模拟数据）
const allPersons = ref([
  { id: 1, name: '张教授', employeeId: 'P001', college: '信息科学技术学院', phone: '010-82529666', title: '教授', email: 'zhang@university.edu.cn' },
  { id: 2, name: '李老师', employeeId: 'P002', college: '光华管理学院', phone: '010-82753266', title: '副教授', email: 'li@university.edu.cn' },
  { id: 3, name: '王院长', employeeId: 'P003', college: '元培学院', phone: '010-62751201', title: '院长', email: 'wang@university.edu.cn' },
  { id: 4, name: '陈教授', employeeId: 'P004', college: '信息科学技术学院', phone: '010-82529688', title: '教授', email: 'chen@university.edu.cn' },
  { id: 5, name: '刘教授', employeeId: 'P005', college: '数学科学学院', phone: '010-62751800', title: '教授', email: 'liu@university.edu.cn' },
  { id: 6, name: '赵老师', employeeId: 'P006', college: '物理学院', phone: '010-62751123', title: '讲师', email: 'zhao@university.edu.cn' },
  { id: 7, name: '孙教授', employeeId: 'P007', college: '化学与分子工程学院', phone: '010-62751500', title: '教授', email: 'sun@university.edu.cn' },
  { id: 8, name: '周老师', employeeId: 'P008', college: '生命科学学院', phone: '010-62759800', title: '副教授', email: 'zhou@university.edu.cn' },
  { id: 9, name: '吴教授', employeeId: 'P009', college: '城市与环境学院', phone: '010-62751101', title: '教授', email: 'wu@university.edu.cn' },
  { id: 10, name: '郑老师', employeeId: 'P010', college: '法学院', phone: '010-62751234', title: '讲师', email: 'zheng@university.edu.cn' },
  { id: 11, name: '钱教授', employeeId: 'P011', college: '马克思主义学院', phone: '010-62751001', title: '教授', email: 'qian@university.edu.cn' },
  { id: 12, name: '冯老师', employeeId: 'P012', college: '政府管理学院', phone: '010-62751688', title: '副教授', email: 'feng@university.edu.cn' },
  { id: 13, name: '卫教授', employeeId: 'P013', college: '外国语学院', phone: '010-62751155', title: '教授', email: 'wei@university.edu.cn' },
  { id: 14, name: '蒋老师', employeeId: 'P014', college: '艺术学院', phone: '010-62751999', title: '讲师', email: 'jiang@university.edu.cn' },
  { id: 15, name: '沈教授', employeeId: 'P015', college: '中国语言文学系', phone: '010-62751023', title: '教授', email: 'shen@university.edu.cn' }
])

// 表单数据
const form = reactive({
  title: '',
  description: '',
  dateRange: [],
  location: '',
  expectedVisitors: 100,
  capacity: 200,
  registeredCount: 0,
  status: 'upcoming',
  highlights: []
})

const collegeForm = reactive({
  selectedColleges: []
})

const personForm = reactive({
  personName: '',
  phoneNumber: ''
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
  dateRange: [
    { required: true, message: '请选择活动日期范围', trigger: 'change' }
  ],
  location: [
    { required: true, message: '请输入活动地点', trigger: 'blur' }
  ],
  expectedVisitors: [
    { required: true, message: '请输入预计参观人数', trigger: 'blur' }
  ],
  capacity: [
    { required: true, message: '请输入活动容量', trigger: 'blur' },
    { 
      validator: (rule, value, callback) => {
        if (value < form.expectedVisitors) {
          callback(new Error('活动容量不能小于预计参观人数'))
        } else {
          callback()
        }
      }, 
      trigger: 'blur' 
    }
  ],
  registeredCount: [
    { required: true, message: '请输入已报名人数', trigger: 'blur' },
    { 
      validator: (rule, value, callback) => {
        if (value > form.capacity) {
          callback(new Error('已报名人数不能超过活动容量'))
        } else {
          callback()
        }
      }, 
      trigger: 'blur' 
    }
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
  if (statusFilter.value) {
    filtered = filtered.filter(openDay => openDay.status === statusFilter.value)
  }

  // 更新总数
  total.value = filtered.length
  
  return filtered
})

// 分页后的开放日列表
const paginatedOpenDays = computed(() => {
  const startIndex = (currentPage.value - 1) * pageSize.value
  const endIndex = startIndex + pageSize.value
  return filteredOpenDays.value.slice(startIndex, endIndex)
})

// 过滤后的负责人列表
const filteredPersons = computed(() => {
  if (!personSearchKeyword.value) {
    return allPersons.value
  }

  return allPersons.value.filter(person =>
    person.name.includes(personSearchKeyword.value) ||
    person.college.includes(personSearchKeyword.value) ||
    person.phone.includes(personSearchKeyword.value)
  )
})

// 方法
const getStatusType = (status) => {
  const typeMap = {
    'active': 'status-active',
    'upcoming': 'status-upcoming',
    'ended': 'status-ended'
  }
  return typeMap[status] || 'status-default'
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
          ${formatDate(openDay.startDate)} - ${formatDate(openDay.endDate)}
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
    活动时间: `${formatDate(openDay.startDate)} - ${formatDate(openDay.endDate)}`,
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

const editOpenDay = (openDay) => {
  editingOpenDay.value = openDay
  Object.assign(form, {
    title: openDay.title,
    description: openDay.description,
    dateRange: [openDay.startDate, openDay.endDate],
    location: openDay.location,
    expectedVisitors: openDay.expectedVisitors,
    capacity: openDay.capacity || 200,
    registeredCount: openDay.registeredCount || 0,
    status: openDay.status,
    highlights: openDay.highlights ? [...openDay.highlights] : []
  })
  showCreateDialog.value = true
}

const manageColleges = (openDay) => {
  currentOpenDay.value = openDay
  showAddCollegeDialog.value = true
}

const deleteOpenDay = (openDay) => {
  ElMessageBox.confirm(
    `确定要删除开放日活动"${openDay.title}"吗？此操作不可恢复。`,
    '确认删除',
    {
      confirmButtonText: '确定删除',
      cancelButtonText: '取消',
      type: 'warning',
    }
  ).then(() => {
    const index = openDays.value.findIndex(item => item.id === openDay.id)
    if (index > -1) {
      openDays.value.splice(index, 1)
      ElMessage.success('开放日活动已删除')
    }
  }).catch(() => {
    // 用户取消删除
  })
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

    // 模拟API调用
    await new Promise(resolve => setTimeout(resolve, 1000))

    if (editingOpenDay.value) {
      // 更新开放日
      const index = openDays.value.findIndex(item => item.id === editingOpenDay.value.id)
      if (index > -1) {
        openDays.value[index] = {
          ...openDays.value[index],
          title: form.title,
          description: form.description,
          startDate: form.dateRange[0],
          endDate: form.dateRange[1],
          location: form.location,
          expectedVisitors: form.expectedVisitors,
          capacity: form.capacity,
          registeredCount: form.registeredCount,
          status: form.status,
          highlights: [...form.highlights]
        }
      }
      ElMessage.success('开放日活动更新成功')
    } else {
      // 创建新开放日
      const newOpenDay = {
        id: Date.now(),
        title: form.title,
        description: form.description,
        startDate: form.dateRange[0],
        endDate: form.dateRange[1],
        location: form.location,
        expectedVisitors: form.expectedVisitors,
        capacity: form.capacity,
        registeredCount: form.registeredCount,
        status: form.status,
        highlights: [...form.highlights],
        universityId: mockUserStore.universityInfo?.universityId,
        colleges: []
      }
      openDays.value.unshift(newOpenDay)
      ElMessage.success('开放日活动创建成功')
    }

    showCreateDialog.value = false
  } catch (error) {
    console.error('表单验证失败:', error)
  } finally {
    submitting.value = false
  }
}

const resetForm = () => {
  editingOpenDay.value = null
  Object.assign(form, {
    title: '',
    description: '',
    dateRange: [],
    location: '',
    expectedVisitors: 100,
    capacity: 200,
    registeredCount: 0,
    status: 'upcoming',
    highlights: []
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
</script>

<style scoped>
.openday-manage {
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

.openday-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.openday-card {
  margin-bottom: 20px;
  border-radius: 12px;
  border: 1px solid #f0f0f0;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  overflow: hidden;
}

.openday-card:hover {
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
  transform: translateY(-2px);
  border-color: #ff7800;
}

.openday-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  padding: 20px 20px 16px;
  border-bottom: 1px solid #f0f0f0;
}

.openday-info {
  flex: 1;
}

.openday-title {
  margin: 0 0 12px 0;
  font-size: 18px;
  font-weight: 700;
  color: #333333;
  line-height: 1.4;
}

.openday-meta {
  display: flex;
  align-items: center;
  gap: 16px;
}

.date-range {
  font-size: 14px;
  color: #666666;
  font-weight: 500;
}

.openday-actions {
  flex-shrink: 0;
}

.openday-actions .el-button {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border: none;
  border-radius: 20px;
  padding: 8px 16px;
  font-weight: 600;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
}

.openday-actions .el-button:hover {
  background: linear-gradient(135deg, #E65C00, #FF7800);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.4);
}

.openday-actions .el-button:active {
  transform: translateY(0);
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

/* 响应式设计 */
@media (max-width: 768px) {
  .messages-section {
    margin: 15px 0;
    border-radius: 8px;
  }

  .messages-header {
    padding: 12px 16px;
    flex-direction: column;
    gap: 12px;
  }

  .messages-title {
    align-self: flex-start;
  }

  .messages-actions {
    align-self: stretch;
    justify-content: space-between;
  }

  .messages-stats {
    padding: 12px 16px;
    gap: 16px;
  }

  .stat-value {
    font-size: 16px;
  }

  .message-item {
    padding: 12px 16px;
    flex-direction: column;
  }

  .message-avatar {
    margin-right: 0;
    margin-bottom: 8px;
  }

  .message-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 4px;
  }

  .message-time {
    margin-left: 0;
  }

  .message-subject {
    white-space: normal;
    -webkit-line-clamp: 1;
  }

  .message-preview {
    -webkit-line-clamp: 1;
  }

  .message-status {
    justify-content: flex-start;
  }

  .message-actions {
    justify-content: flex-start;
  }
}

/* 滚动条样式 */
.messages-list::-webkit-scrollbar {
  width: 6px;
}

.messages-list::-webkit-scrollbar-track {
  background: #f5f5f5;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb {
  background: #c0c4cc;
  border-radius: 3px;
}

.messages-list::-webkit-scrollbar-thumb:hover {
  background: #909399;
}
</style>


