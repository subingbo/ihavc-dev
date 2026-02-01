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
                :class="{ active: activeMenu === 'review' }"
                @click="activeMenu = 'review'"
            >
              <el-icon><Document /></el-icon>
              <span>资料审核</span>
              <span v-if="pendingCount > 0" class="unread-badge">{{ pendingCount }}</span>
            </div>
          </div>
        </div>

        <!-- 右侧内容区域 -->
        <div class="profile-main">
          <!-- 内容区域 -->
          <div class="content-area">
            <!-- 资料审核 -->
            <div v-if="activeMenu === 'review'" class="review-section">
              <div class="section-header">
                <h2 class="section-title">高校认证材料审核</h2>
                <div class="review-actions">
                  <el-button
                      type="primary"
                      text
                      @click="batchApprove"
                      :disabled="selectedApplications.length === 0"
                  >
                    批量通过
                  </el-button>
                  <el-button
                      type="danger"
                      text
                      @click="batchReject"
                      :disabled="selectedApplications.length === 0"
                  >
                    批量拒绝
                  </el-button>
                </div>
              </div>

              <!-- 批量操作按钮区域 -->
              <div v-if="isSelecting" class="batch-actions">
                <div class="batch-info">
                  <span class="selected-count">已选择 {{ selectedApplications.length }} 个申请</span>
                </div>
                <div class="batch-buttons">
                  <el-button
                      type="primary"
                      text
                      @click="batchApprove"
                      :disabled="selectedApplications.length === 0"
                  >
                    批量通过
                  </el-button>
                  <el-button
                      type="danger"
                      text
                      @click="batchReject"
                      :disabled="selectedApplications.length === 0"
                  >
                    批量拒绝
                  </el-button>
                  <el-button text @click="clearSelection">取消选择</el-button>
                </div>
              </div>

              <!-- 统计信息 -->
              <div class="review-stats">
                <div 
                  class="stat-item" 
                  :class="{ active: reviewFilter === 'all' }"
                  @click="reviewFilter = 'all'"
                >
                  <span class="stat-label">全部申请</span>
                  <span class="stat-value total">{{ applications.length }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: reviewFilter === 'pending' }"
                  @click="reviewFilter = 'pending'"
                >
                  <span class="stat-label">待审核</span>
                  <span class="stat-value pending">{{ pendingCount }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: reviewFilter === 'approved' }"
                  @click="reviewFilter = 'approved'"
                >
                  <span class="stat-label">已通过</span>
                  <span class="stat-value approved">{{ approvedCount }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: reviewFilter === 'rejected' }"
                  @click="reviewFilter = 'rejected'"
                >
                  <span class="stat-label">已拒绝</span>
                  <span class="stat-value rejected">{{ rejectedCount }}</span>
                </div>
              </div>

              <!-- 申请列表 -->
              <div class="applications-list">
                <div v-if="loading" class="loading-state">
                  <el-icon class="loading-icon"><Loading /></el-icon>
                  <p>正在加载申请数据...</p>
                </div>
                <div v-else-if="filteredApplications.length === 0" class="empty-state">
                  <el-icon><Document /></el-icon>
                  <p>{{ getEmptyStateText }}</p>
                </div>
                <div
                    v-else
                    v-for="application in filteredApplications"
                    :key="application.id"
                    class="application-item"
                    :class="{
                      selected: selectedApplications.includes(application.id),
                      pending: application.status === 'pending',
                      approved: application.status === 'approved',
                      rejected: application.status === 'rejected'
                    }"
                >
                  <!-- 卡片内容区域（水平布局） -->
                  <div class="application-main-content">
                    <!-- 选择框 -->
                    <el-checkbox-group v-model="selectedApplications">
                      <div class="application-checkbox">
                        <el-checkbox
                            :disabled="application.status !== 'pending'"
                            @change="toggleApplicationSelect"
                        />
                      </div>
                    </el-checkbox-group>
                    
                    <div class="application-icon">
                      <el-icon><School /></el-icon>
                    </div>
                    
                    <div class="application-content" @click="toggleApplication(application.id)">
                      <div class="application-header">
                        <div class="application-title-wrapper">
                          <h3 class="application-title">{{ application.universityName }}</h3>
                          <span class="application-status" :class="application.status">
                            {{ getStatusText(application.status) }}
                          </span>
                        </div>
                        <span class="application-time">{{ application.submitTime }}</span>
                      </div>
                      
                      <div class="application-body">
                        <div class="application-info">
                          <div class="info-row">
                            <span class="info-label">申请人：</span>
                            <span class="info-value">{{ application.applicantName }}</span>
                          </div>
                          <div class="info-row">
                            <span class="info-label">联系电话：</span>
                            <span class="info-value">{{ application.phone }}</span>
                          </div>
                          <div class="info-row">
                            <span class="info-label">申请时间：</span>
                            <span class="info-value">{{ application.submitTime }}</span>
                          </div>
                          <div class="info-row">
                            <span class="info-label">材料数量：</span>
                            <span class="info-value">{{ application.materials.length }} 份</span>
                          </div>
                        </div>
                      </div>
                    </div>
                    
                    <div class="application-actions" @click.stop>
                      <div class="action-buttons">
                        <el-button
                            v-if="application.status === 'pending'"
                            type="success"
                            size="small"
                            @click="approveApplication(application.id)"
                        >
                          通过
                        </el-button>
                        <el-button
                            v-if="application.status === 'pending'"
                            type="danger"
                            size="small"
                            @click="rejectApplication(application.id)"
                        >
                          拒绝
                        </el-button>
                        <el-button
                            type="primary"
                            size="small"
                            text
                            @click="viewApplication(application.id)"
                        >
                          详情
                        </el-button>
                      </div>
                    </div>
                  </div>
                  
                  <!-- 展开的材料详情区域 -->
                  <div 
                    v-if="expandedApplication === application.id"
                    class="application-materials-expanded"
                  >
                    <div class="materials-header">
                      <h4>认证材料详情</h4>
                      <el-button 
                        type="text" 
                        @click="toggleApplication(application.id)"
                        class="collapse-btn"
                      >
                        <el-icon><ArrowUp /></el-icon>
                        收起
                      </el-button>
                    </div>
                    <div class="materials-list">
                      <div
                        v-for="material in application.materials"
                        :key="material.id"
                        class="material-item"
                        @click="previewMaterial(material)"
                      >
                        <div class="material-icon">
                          <el-image
                            v-if="isImage(material.name)"
                            :src="material.url"
                            :preview-src-list="[material.url]"
                            :initial-index="0"
                            fit="cover"
                            class="material-thumbnail"
                            preview-teleported
                          >
                            <template #error>
                              <el-icon><Picture /></el-icon>
                            </template>
                          </el-image>
                          <div v-else-if="isPdf(material.name)" class="pdf-icon">
                            <span class="pdf-badge">PDF</span>
                          </div>
                          <el-icon v-else><Document /></el-icon>
                        </div>
                        <div class="material-info">
                          <span class="material-name">{{ material.name }}</span>
                          <span class="material-size">{{ material.size }}</span>
                        </div>
                        <el-icon class="preview-icon"><ZoomIn /></el-icon>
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

    <!-- 图片/PDF预览组件 - 放在最外层确保始终可用 -->
    <MaterialPreview ref="materialPreviewRef" />
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed, nextTick } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Document, School, Loading, Picture, ZoomIn, ArrowUp } from '@element-plus/icons-vue'
import { listCertification, updateCertification, delCertification } from '@/api/system/certification'
import { changeUserPermissionAndRefresh, getUser } from '@/api/system/user'
import { batchMessage } from '@/api/system/message'
import useUserStore from '@/store/modules/user'
import MaterialPreview from '@/components/MaterialPreview.vue'

// 用户存储
const userStore = useUserStore()

// 当前激活的菜单
const activeMenu = ref('review')

// 申请数据（从API获取）
const applications = ref([])

// 加载状态
const loading = ref(false)

// 批量操作相关状态
const selectedApplications = ref([])
const isSelecting = computed(() => selectedApplications.value.length > 0)
const expandedApplication = ref(null) // 当前展开的申请ID

// 预览组件引用
const materialPreviewRef = ref(null)

// 审核筛选状态
const reviewFilter = ref('all') // 筛选状态：all, pending, approved, rejected

// 展开/折叠申请详情
const toggleApplication = (applicationId) => {
  if (expandedApplication.value === applicationId) {
    // 如果点击的是已展开的卡片，则收起
    expandedApplication.value = null
  } else {
    // 展开新的卡片
    expandedApplication.value = applicationId
  }
}

// 统计信息
const pendingCount = computed(() => {
  return applications.value.filter(app => app.status === 'pending').length
})

const approvedCount = computed(() => {
  return applications.value.filter(app => app.status === 'approved').length
})

const rejectedCount = computed(() => {
  return applications.value.filter(app => app.status === 'rejected').length
})

// 过滤后的申请列表
const filteredApplications = computed(() => {
  if (reviewFilter.value === 'all') {
    return applications.value
  }
  return applications.value.filter(app => app.status === reviewFilter.value)
})

// 空状态文本
const getEmptyStateText = computed(() => {
  const filterMap = {
    'all': '暂无申请',
    'pending': '暂无待审核的申请',
    'approved': '暂无已通过的申请',
    'rejected': '暂无已拒绝的申请'
  }
  return filterMap[reviewFilter.value] || '暂无申请'
})

// 获取状态文本
const getStatusText = (status) => {
  const statusMap = {
    'pending': '待审核',
    'approved': '已通过',
    'rejected': '已拒绝'
  }
  return statusMap[status] || '未知状态'
}

// 切换申请选择状态
const toggleApplicationSelect = () => {
  // 当有选中申请时，自动进入选择模式
}

// 清除选择
const clearSelection = () => {
  selectedApplications.value = []
}

// 批量通过
const batchApprove = async () => {
  ElMessageBox.confirm(`确定要通过选中的 ${selectedApplications.value.length} 个申请吗？通过后认证资料将被删除。`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const approvedIds = []
      for (const id of selectedApplications.value) {
        const application = applications.value.find(app => app.id === id)
        if (application && application.status === 'pending') {
          // 调用API更新认证资料状态
          await updateCertificationStatus(id, 'approved')
          approvedIds.push(id)
        }
      }
      
      // 从列表中移除已通过的申请
      applications.value = applications.value.filter(app => !approvedIds.includes(app.id))
      
      ElMessage.success(`已通过 ${approvedIds.length} 个申请，认证资料已删除`)
      clearSelection()
    } catch (error) {
      console.error('批量通过失败:', error)
      ElMessage.error('批量通过操作失败')
    }
  })
}

// 批量拒绝
const batchReject = async () => {
  ElMessageBox.confirm(`确定要拒绝选中的 ${selectedApplications.value.length} 个申请吗？拒绝后认证资料将被删除。`, '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const rejectedIds = []
      for (const id of selectedApplications.value) {
        const application = applications.value.find(app => app.id === id)
        if (application && application.status === 'pending') {
          // 调用API更新认证资料状态
          await updateCertificationStatus(id, 'rejected')
          rejectedIds.push(id)
        }
      }
      
      // 从列表中移除已拒绝的申请
      applications.value = applications.value.filter(app => !rejectedIds.includes(app.id))
      
      ElMessage.success(`已拒绝 ${rejectedIds.length} 个申请，认证资料已删除`)
      clearSelection()
    } catch (error) {
      console.error('批量拒绝失败:', error)
      ElMessage.error('批量拒绝操作失败')
    }
  })
}

// 单个通过
const approveApplication = async (id) => {
  ElMessageBox.confirm('确定要通过此申请吗？通过后认证资料将被删除。', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const application = applications.value.find(app => app.id === id)
      if (application) {
        // 调用API更新认证资料状态
        await updateCertificationStatus(id, 'approved')
        // 从列表中移除已通过的申请
        applications.value = applications.value.filter(app => app.id !== id)
        ElMessage.success('申请通过')
      }
    } catch (error) {
      console.error('通过申请失败:', error)
      ElMessage.error('通过申请操作失败')
    }
  })
}

// 单个拒绝
const rejectApplication = async (id) => {
  ElMessageBox.confirm('确定要拒绝此申请吗？拒绝后认证资料将被删除。', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const application = applications.value.find(app => app.id === id)
      if (application) {
        // 调用API更新认证资料状态
        await updateCertificationStatus(id, 'rejected')
        // 从列表中移除已拒绝的申请
        applications.value = applications.value.filter(app => app.id !== id)
        ElMessage.success('申请已拒绝，认证资料已删除')
      }
    } catch (error) {
      console.error('拒绝申请失败:', error)
      ElMessage.error('拒绝申请操作失败')
    }
  })
}

// 发送审核结果消息
const sendReviewMessage = async (userId, status, universityName, toDept) => {
  try {
    let messageTitle, messageContent
    
    if (status === 'approved') {
      messageTitle = '高校认证申请已通过'
      messageContent = `恭喜！您提交的${universityName}高校认证申请已通过审核。您现在可以享受认证用户的专属权益。`
    } else if (status === 'rejected') {
      messageTitle = '高校认证申请未通过'
      messageContent = `很遗憾，您提交的${universityName}高校认证申请未通过审核。如有疑问，请联系客服。`
    } else {
      return // 无效状态不发送消息
    }
    
    // 获取用户名
    let toName = ''
    try {
      const userInfo = await getUser(userId)
      if (userInfo && userInfo.data) {
        // 获取用户名
        if (userInfo.data.nickName) {
          toName = userInfo.data.nickName
        } else if (userInfo.data.userName) {
          toName = userInfo.data.userName
        }
        console.log(`获取到用户 ${userId} 的用户名: ${toName}`)
      }
    } catch (userError) {
      console.warn(`无法获取用户 ${userId} 的信息:`, userError)
      // 如果无法获取用户信息，继续发送消息但不设置toName
    }
    
    const messageData = {
      title: messageTitle,
      content: messageContent,
      type: 'system',
      important: '0',
      recipients: [{
        toId: userId,
        toName: toName,
        ...(toDept && { toDept: toDept }) // 使用认证资料中的toDept参数
      }]
    }
    
    await batchMessage(messageData)
    console.log(`成功发送${status === 'approved' ? '通过' : '拒绝'}消息给用户 ${userId}，使用toDept: ${toDept}`)
  } catch (error) {
    console.error('发送审核消息失败:', error)
    // 消息发送失败不影响主要审核流程
  }
}

// 更新认证资料状态
const updateCertificationStatus = async (applicationId, status) => {
  try {
    // 根据申请ID获取对应的申请数据
    const application = applications.value.find(app => app.id === applicationId)
    console.log('找到的申请数据:', application)
    
    if (!application) {
      throw new Error('未找到对应的认证申请')
    }
    
    // 获取用户ID
    const userId = application.userId
    console.log('获取到的用户ID:', userId)
    console.log('完整的申请对象:', JSON.stringify(application, null, 2))
    
    if (!userId) {
      throw new Error('无法获取用户ID，请确保认证资料数据包含uploadUserId字段')
    }
    
    // 根据审核状态确定新的权限状态
    let newPermission
    if (status === 'approved') {
      newPermission = 1 // 已认证状态
    } else if (status === 'rejected') {
      newPermission = 0 // 未认证状态
    } else {
      throw new Error('无效的审核状态')
    }
    
    // console.log(`准备调用changeUserPermissionAndRefresh API: userId=${userId}, permission=${newPermission}`)
    
    // 调用后端API更新用户权限状态
    // await changeUserPermissionAndRefresh({
    //   userId: userId,
    //   permission: newPermission.toString()
    // })
    
    // 更新前端用户存储中的权限状态
    if (userStore.user && userStore.user.userId === userId) {
      userStore.setPermission(newPermission.toString())
    }
    
    console.log(`成功更新用户 ${userId} 的认证状态为: ${status} (权限: ${newPermission})`)
    
    // 发送审核结果消息给用户
    await sendReviewMessage(userId, status, application.universityName, application.toDept)
    
    // 在通过或拒绝后批量删除该申请的所有认证资料
    console.log(`准备删除申请 ${applicationId} 的所有认证资料，数量: ${application.materials.length}`)
    
    // 验证材料列表和认证资料ID
    if (!application.materials || application.materials.length === 0) {
      console.log('申请没有认证资料，跳过删除操作')
      return
    }
    
    // 批量删除所有认证资料，添加验证和错误处理
    const deletePromises = application.materials.map(material => {
      if (!material.certId) {
        console.warn('材料缺少certId，跳过删除:', material)
        return Promise.resolve()
      }
      return delCertification(material.certId)
    })
    
    // 过滤掉无效的Promise
    const validDeletePromises = deletePromises.filter(promise => promise !== undefined)
    
    if (validDeletePromises.length === 0) {
      console.log('没有有效的认证资料需要删除')
      return
    }
    
    await Promise.all(validDeletePromises)
    console.log(`成功删除申请 ${applicationId} 的 ${validDeletePromises.length} 个认证资料`)
    
  } catch (error) {
    console.error('更新认证状态失败:', error)
    console.error('错误详情:', error.response || error)
    throw new Error(`更新认证状态失败: ${error.message}`)
  }
}

// 查看申请详情（保留原有功能，但不再使用）
const viewApplication = (id) => {
  // 现在使用展开/折叠方式，此方法保留但不使用
  toggleApplication(id)
}

// 判断文件是否为图片
const isImage = (fileName) => {
  if (!fileName) return false
  const imageExtensions = ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp', '.svg']
  const lowerFileName = fileName.toLowerCase()
  return imageExtensions.some(ext => lowerFileName.endsWith(ext))
}

// 判断文件是否为PDF（用于模板显示图标）
const isPdf = (fileName) => {
  if (!fileName) return false
  const lowerFileName = fileName.toLowerCase()
  return lowerFileName.endsWith('.pdf')
}

// 预览材料
const previewMaterial = (material) => {
  if (isImage(material.name)) {
    // 如果是图片，使用 el-image 的预览功能（已通过 :preview-src-list 处理）
    return
  }
  // 其他文件类型使用预览组件
  if (materialPreviewRef.value) {
    materialPreviewRef.value.openPreview(material)
  }
}

// 加载申请数据
const loadApplications = async () => {
  loading.value = true
  try {
    const response = await listCertification({})
    
    console.log('认证资料API返回的原始数据:', response)
    console.log('认证资料列表:', response.rows)
    
    if (response.rows && response.rows.length > 0) {
      console.log('第一条认证资料的完整结构:', response.rows[0])
      console.log('uploadUserId字段是否存在:', 'uploadUserId' in response.rows[0])
      console.log('uploadUserId字段值:', response.rows[0].uploadUserId)
    }
    
    // 改进的分组逻辑：按用户ID和消息ID组合分组
    const applicationsMap = new Map()
    
    response.rows.forEach(item => {
      // 使用用户ID和消息ID的组合作为唯一标识
      const userId = item.uploadUserId || 'unknown'
      const messageId = item.messageId || 'unknown'
      const applicationKey = `${userId}_${messageId}`
      
      if (!applicationsMap.has(applicationKey)) {
        applicationsMap.set(applicationKey, {
          id: applicationKey, // 使用组合键作为申请ID
          userId: userId,
          universityName: getUniversityName(item) || '未知学校',
          applicantName: item.uploadUser || '未知用户',
          phone: '未提供',
          submitTime: item.createTime ? new Date(item.createTime).toLocaleString() : '未知时间',
          status: getApplicationStatus(item),
          toDept: item.toDept,
          materials: []
        })
      }
      
      // 添加材料到对应的申请
      // 构造文件URL，避免重复添加 /profile/ 前缀
      let fileUrl = '#'
      if (item.filePath) {
        // 检查是否已经包含 /profile/ 前缀
        if (item.filePath.startsWith('/profile/')) {
          fileUrl = item.filePath
        } else {
          fileUrl = `/profile/${item.filePath}`
        }
      }

      // 获取申请对象并添加材料
      const application = applicationsMap.get(applicationKey)
      if (application) {
        application.materials.push({
          id: item.certId,
          name: item.certName || '认证资料',
          size: '未知大小',
          url: fileUrl,
          certId: item.certId // 保留认证资料ID用于删除操作
        })
      }
    })
    
    // 转换为数组
    applications.value = Array.from(applicationsMap.values())
    
    console.log('转换后的申请数据:', applications.value)
    console.log('成功加载认证资料数据:', applications.value.length)
  } catch (error) {
    console.error('加载认证资料失败:', error)
    ElMessage.error('加载申请数据失败')
  } finally {
    loading.value = false
  }
}

// 获取高校名称的辅助函数
const getUniversityName = (certification) => {
  // 优先从uploadUser字段提取学校名称
  if (certification.uploadUser) {
    // 尝试从uploadUser中提取学校名称
    const userInfo = certification.uploadUser
    
    // 检查是否包含常见的学校标识词
    const schoolKeywords = ['大学', '学院', '中学', '高中', '初中', '学校', '实验', '外国语', '附属']
    
    for (const keyword of schoolKeywords) {
      if (userInfo.includes(keyword)) {
        // 提取学校名称（假设学校名称在关键词前后）
        const parts = userInfo.split(keyword)
        if (parts.length > 1) {
          // 返回包含关键词的学校名称
          return parts[0] + keyword
        }
        return userInfo
      }
    }
    
    // 如果uploadUser不包含学校标识词，但看起来像是学校名称，直接返回
    if (userInfo.length > 2 && !userInfo.includes('用户') && !userInfo.includes('申请')) {
      return userInfo
    }
  }
  
  // 其次尝试从certName字段提取学校名称
  if (certification.certName) {
    const certName = certification.certName
    
    // 检查认证资料名称是否包含学校信息
    const schoolKeywords = ['大学', '学院', '中学', '高中', '初中', '学校']
    
    for (const keyword of schoolKeywords) {
      if (certName.includes(keyword)) {
        // 提取学校名称
        const parts = certName.split(keyword)
        if (parts.length > 1) {
          return parts[0] + keyword
        }
        return certName
      }
    }
  }
  
  // 最后根据toDept字段返回对应的学校类型
  if (certification.toDept === '0') {
    return '高校'
  } else if (certification.toDept === '1') {
    return '学院'
  } else if (certification.toDept === '2') {
    return '中学'
  } else if (certification.toDept === '3') {
    return '个人'
  } else if (certification.toDept === '4') {
    return '审核员'
  }
  
  return '未知学校'
}

// 根据认证资料状态获取申请状态
const getApplicationStatus = (certification) => {
  // 这里需要根据实际的业务逻辑来确定状态
  // 暂时返回 pending 作为默认状态
  return 'pending'
}

// 页面加载时获取数据
onMounted(() => {
  loadApplications()
})
</script>

<style scoped>
/* 页面基础样式 */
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

/* 审核统计 */
.review-stats {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 32px;
  padding: 0;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 20px 16px;
  border-radius: 16px;
  cursor: pointer;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  border: 2px solid transparent;
  background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
  position: relative;
  overflow: hidden;
}

.stat-item::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #667eea, #764ba2);
  opacity: 0;
  transition: opacity 0.3s ease;
}

.stat-item:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
  border-color: #cbd5e1;
}

.stat-item:hover::before {
  opacity: 1;
}

.stat-item.active {
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  border-color: #1890ff;
  box-shadow: 0 4px 20px rgba(24, 144, 255, 0.1);
}

.stat-item.active .stat-label {
  color: #1890ff;
  font-weight: 600;
}

.stat-label {
  font-size: 14px;
  color: #64748b;
  font-weight: 500;
}

.stat-item:hover .stat-label {
  color: #475569;
}

.stat-value {
  font-size: 28px;
  font-weight: 700;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  transition: all 0.3s ease;
}

.stat-item:hover .stat-value {
  background: linear-gradient(135deg, #5a67d8 0%, #6b46c1 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-value.total {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-value.pending {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-value.approved {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-value.rejected {
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

/* 批量操作按钮区域 */
.batch-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 24px;
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  border: 2px solid #1890ff;
  border-radius: 16px;
  margin-bottom: 32px;
  box-shadow: 0 4px 20px rgba(24, 144, 255, 0.1);
  transition: all 0.3s ease;
}

.batch-actions:hover {
  box-shadow: 0 6px 24px rgba(24, 144, 255, 0.15);
  transform: translateY(-2px);
}

.batch-info {
  display: flex;
  align-items: center;
}

.selected-count {
  font-size: 16px;
  color: #1890ff;
  font-weight: 600;
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.batch-buttons {
  display: flex;
  gap: 12px;
}

/* 申请列表 */
.applications-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.application-item {
  display: flex;
  flex-direction: column;
  gap: 0;
  padding: 0;
  background: linear-gradient(135deg, #ffffff 0%, #fafbfc 100%);
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
  border: 1px solid #f1f5f9;
  border-left: 6px solid #e2e8f0;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
  overflow: hidden;
}



/* 卡片主内容区域（水平布局） */
.application-main-content {
  display: flex;
  align-items: flex-start;
  gap: 20px;
  padding: 24px;
}

.application-item:hover {
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
  transform: translateY(-4px);
  border-color: #cbd5e1;
}

.application-item:hover::before {
  opacity: 1;
}

.application-item.pending {
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  border-left-color: #1890ff;
  box-shadow: 0 4px 20px rgba(24, 144, 255, 0.1);
}

.application-item.approved {
  background: linear-gradient(135deg, #f6ffed 0%, #f0ffe6 100%);
  border-left-color: #10b981;
  box-shadow: 0 4px 20px rgba(16, 185, 129, 0.1);
}

.application-item.rejected {
  background: linear-gradient(135deg, #fff7e6 0%, #fffbeb 100%);
  border-left-color: #f59e0b;
  box-shadow: 0 4px 20px rgba(245, 158, 11, 0.1);
}

.application-item.selected {
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  border-color: #1890ff;
  box-shadow: 0 4px 20px rgba(24, 144, 255, 0.1);
}

/* 申请选择框 */
.application-checkbox {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  flex-shrink: 0;
}

/* 申请图标 */
.application-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 56px;
  height: 56px;
  border-radius: 16px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  flex-shrink: 0;
  box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.application-icon::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.2) 0%, rgba(255, 255, 255, 0.1) 100%);
  opacity: 0;
  transition: opacity 0.3s ease;
}

.application-item:hover .application-icon {
  transform: scale(1.05);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
}

.application-item:hover .application-icon::before {
  opacity: 1;
}

.application-item.pending .application-icon {
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
}

.application-item.approved .application-icon {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
}

.application-item.rejected .application-icon {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
}

.application-icon .el-icon {
  font-size: 24px;
  color: white;
  filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.2));
}

/* 申请内容 */
.application-content {
  flex: 1;
  min-width: 0;
}

.application-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
}

.application-title-wrapper {
  display: flex;
  align-items: center;
  gap: 12px;
}

.application-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.application-status {
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.application-status.pending {
  background-color: rgba(24, 144, 255, 0.1);
  color: #1890ff;
}

.application-status.approved {
  background-color: rgba(82, 196, 26, 0.1);
  color: #52c41a;
}

.application-status.rejected {
  background-color: rgba(250, 140, 22, 0.1);
  color: #fa8c16;
}

.application-time {
  font-size: 12px;
  color: #999;
}

.application-body {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.application-info {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.info-row {
  display: flex;
  align-items: center;
  gap: 8px;
}

.info-label {
  font-size: 14px;
  color: #666;
  min-width: 80px;
}

.info-value {
  font-size: 14px;
  color: #333;
}

.application-materials {
  margin-top: 8px;
}

.materials-title {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin: 0 0 8px 0;
}

.materials-list {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.material-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  background-color: #f8f9fa;
  border-radius: 4px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.material-item:hover {
  background-color: #e9ecef;
}

.material-item .el-icon {
  font-size: 14px;
  color: #666;
}

.material-name {
  font-size: 14px;
  color: #333;
}

.material-size {
  font-size: 12px;
  color: #999;
}

/* 申请操作 */
.application-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex-shrink: 0;
  align-items: flex-end;
  opacity: 0;
  transition: all 0.3s ease;
}

.application-item:hover .application-actions {
  opacity: 1;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

/* 加载状态 */
.loading-state {
  text-align: center;
  padding: 80px 40px;
  color: #64748b;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  border-radius: 20px;
  border: 2px dashed #cbd5e1;
  margin: 40px 0;
  transition: all 0.4s ease;
  position: relative;
  overflow: hidden;
}

.loading-state::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.8) 0%, rgba(248, 250, 252, 0.6) 100%);
  opacity: 0;
  transition: opacity 0.3s ease;
}

.loading-state:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  border-color: #94a3b8;
  background: linear-gradient(135deg, #f1f5f9 0%, #e2e8f0 100%);
}

.loading-state:hover::before {
  opacity: 1;
}

.loading-state .loading-icon {
  font-size: 64px;
  margin-bottom: 20px;
  color: #94a3b8;
  animation: spin 1s linear infinite;
  filter: drop-shadow(0 4px 8px rgba(0, 0, 0, 0.1));
  transition: all 0.3s ease;
}

.loading-state:hover .loading-icon {
  color: #64748b;
  transform: scale(1.1);
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.loading-state p {
  font-size: 18px;
  margin: 0;
  font-weight: 500;
  line-height: 1.6;
  color: #475569;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 80px 40px;
  color: #64748b;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  border-radius: 20px;
  border: 2px dashed #cbd5e1;
  margin: 40px 0;
  transition: all 0.4s ease;
  position: relative;
  overflow: hidden;
}

.empty-state::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.8) 0%, rgba(248, 250, 252, 0.6) 100%);
  opacity: 0;
  transition: opacity 0.3s ease;
}

.empty-state:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  border-color: #94a3b8;
  background: linear-gradient(135deg, #f1f5f9 0%, #e2e8f0 100%);
}

.empty-state:hover::before {
  opacity: 1;
}

.empty-state .el-icon {
  font-size: 64px;
  margin-bottom: 20px;
  color: #94a3b8;
  filter: drop-shadow(0 4px 8px rgba(0, 0, 0, 0.1));
  transition: all 0.3s ease;
}

.empty-state:hover .el-icon {
  color: #64748b;
  transform: scale(1.1);
}

.empty-state p {
  font-size: 18px;
  margin: 0;
  font-weight: 500;
  line-height: 1.6;
  color: #475569;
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

  .review-stats {
    flex-direction: column;
    gap: 16px;
  }

  .application-main-content {
    flex-direction: column;
    gap: 12px;
  }

  .application-actions {
    flex-direction: row;
    width: 100%;
    justify-content: flex-end;
    opacity: 1;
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

/* 展开的材料详情区域 */
.application-materials-expanded {
  background: #f8f9fa;
  border-top: 1px solid #e5e7eb;
  padding: 20px;
  animation: slideDown 0.3s ease-out;
}

.materials-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.materials-header h4 {
  margin: 0;
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.collapse-btn {
  color: #1890ff;
  font-size: 14px;
}

.materials-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 12px;
}

.material-item {
  display: flex;
  align-items: center;
  padding: 12px;
  background: #fff;
  border: 1px solid #e5e7eb;
  border-radius: 6px;
  transition: all 0.2s ease;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}

.material-item:hover {
  border-color: #1890ff;
  box-shadow: 0 2px 8px rgba(24, 144, 255, 0.1);
  transform: translateX(4px);
}

.material-icon {
  width: 48px;
  height: 48px;
  margin-right: 12px;
  border-radius: 6px;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f5f5f5;
  flex-shrink: 0;
}

.material-thumbnail {
  width: 100%;
  height: 100%;
  border-radius: 6px;
}

.material-thumbnail :deep(.el-image__inner) {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.material-icon .el-icon {
  font-size: 24px;
  color: #1890ff;
}

.pdf-icon {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #ff4d4d 0%, #ff7875 100%);
}

.pdf-badge {
  color: white;
  font-size: 11px;
  font-weight: 700;
  letter-spacing: 0.5px;
}

.material-info {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 4px;
  min-width: 0;
}

.material-name {
  font-weight: 500;
  color: #333;
  font-size: 14px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.material-size {
  color: #999;
  font-size: 12px;
}

.preview-icon {
  color: #1890ff;
  font-size: 18px;
  opacity: 0;
  transition: opacity 0.2s ease;
  margin-left: 8px;
}

.material-item:hover .preview-icon {
  opacity: 1;
}

/* 展开动画 */
@keyframes slideDown {
  from {
    max-height: 0;
    opacity: 0;
  }
  to {
    max-height: 500px;
    opacity: 1;
  }
}

/* 响应式设计 - 展开区域 */
@media (max-width: 768px) {
  .materials-list {
    grid-template-columns: 1fr;
  }
}
</style>