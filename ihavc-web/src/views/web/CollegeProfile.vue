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
              <span>{{ collegeInfo.name  || '学院用户' }}</span>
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
                :class="{ active: activeMenu === 'openday' }"
                @click="handleMenuClick('openday')"
            >
              <el-icon><Calendar /></el-icon>
              <span>高校开放日管理</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'settings' }"
                @click="activeMenu = 'settings'"
            >
              <el-icon><Setting /></el-icon>
              <span>账户设置</span>
            </div>
          </div>
        </div>

        <!-- 右侧内容区域 -->
        <div class="profile-main">
          <!-- 内容区域 -->
          <div class="content-area">
            <!-- 学院资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <div class="section-header">
                <h2 class="section-title"></h2>
                <div class="header-actions">
                  <!-- 认证状态按钮已移动到 university-details 区域 -->
                </div>
              </div>

              <!-- 直接编辑模式 -->
              <div class="info-display">
                <div class="college-overview">
                  <!-- 院徽展示和上传 -->
                  <div class="college-header">
                    <div class="college-logo-section">
                      <div class="logo-container">
                        <div class="badge-preview" @mouseenter="showMoreButton = true" @mouseleave="showMoreButton = false" @click="triggerFileInput">
                          <div class="preview-circle">
                            <img
                                v-if="collegeInfo.logo"
                                :src="collegeInfo.logo"
                                alt="院徽"
                                class="college-logo"
                            />
                            <div v-else class="logo-placeholder">
                              <el-icon><School /></el-icon>
                              <span>暂无院徽</span>
                            </div>
                          </div>
                          <!-- 更多按钮（悬停显示） -->
                          <div v-if="showMoreButton" class="more-button-overlay">
                            <el-button 
                              type="primary" 
                              class="more-button"
                              @click="showBadgeDialog = true"
                            >
                              <el-icon><More /></el-icon>
                              更多
                            </el-button>
                          </div>
                          <input
                              type="file"
                              ref="fileInput"
                              @change="handleFileSelect"
                              accept=".jpg,.jpeg,.png,.gif"
                              style="display: none"
                          />
                        </div>
                      </div>
                    </div>
                    <div class="college-title-section">
                      <div class="college-name-display">
                        <h2>{{ collegeInfo.name || userStore.username || '学院用户' }}</h2>
                        <el-button
                            :type="userPermission === '1' ? 'success' : userPermission === '0' ? 'danger' : 'warning'"
                            @click="handleAuthStatus"
                            class="auth-btn"
                        >
                          <el-icon v-if="userPermission === '1'"><SuccessFilled /></el-icon>
                          <el-icon v-else-if="userPermission === '0'"><WarningFilled /></el-icon>
                          <el-icon v-else><Clock /></el-icon>
                            {{ userPermission === '1' ? '已认证' : userPermission === '0' ? '未认证' : userPermission === '2' ? '待审核' : '无此状态' }}
                        </el-button>
                      </div>
                      <div class="college-meta">
                        <div class="meta-item" :class="{ changed: changedFields.has('college_type') }" @click="startEditing('college_type')">
                          <span class="meta-label">学院类型：</span>
                          <span class="meta-value" v-if="editingField !== 'college_type'">{{ collegeInfo.college_type || '暂无' }}</span>
                          <div class="meta-edit" :class="{ changed: changedFields.has('college_type') }" v-else>
                            <el-input
                                v-model="collegeInfo.college_type"
                                placeholder="请输入学院类型"
                                clearable
                                @blur="saveField('college_type')"
                                @keyup.enter="saveField('college_type')"
                            />
                          </div>
                        </div>
                        <div class="meta-item" :class="{ changed: changedFields.has('professional_type') }" @click="startEditing('professional_type')">
                          <span class="meta-label">专业类型：</span>
                          <span class="meta-value" v-if="editingField !== 'professional_type'">{{ collegeInfo.professional_type || '暂无' }}</span>
                          <div class="meta-edit" :class="{ changed: changedFields.has('professional_type') }" v-else>
                            <el-input
                                v-model="collegeInfo.professional_type"
                                placeholder="请输入专业类型"
                                clearable
                                @blur="saveField('professional_type')"
                                @keyup.enter="saveField('professional_type')"
                            />
                          </div>
                        </div>
                        <div class="meta-item" :class="{ changed: changedFields.has('educational_level') }" @click="startEditing('educational_level')">
                          <span class="meta-label">教育层次：</span>
                          <span class="meta-value" v-if="editingField !== 'educational_level'">{{ collegeInfo.educational_level || '暂无' }}</span>
                          <div class="meta-edit" :class="{ changed: changedFields.has('educational_level') }" v-else>
                            <el-input
                                v-model="collegeInfo.educational_level"
                                placeholder="请输入教育层次"
                                clearable
                                @blur="saveField('educational_level')"
                                @keyup.enter="saveField('educational_level')"
                            />
                          </div>
                        </div> 
                          </div>
                        </div>
                      </div>
                  
                      <div class="college-details">
                    
                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><InfoFilled /></el-icon>
                        基本信息
                      </h4>
                      <div class="detail-content">
                        <div class="detail-grid">
                          <div class="detail-item" :class="{ changed: changedFields.has('code') }" @click="startEditing('code')">
                            <label class="detail-label">学院编号</label>
                            <div class="detail-value" v-if="editingField !== 'code'">{{ collegeInfo.code || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('code') }" v-else>
                              <el-input
                                  v-model="collegeInfo.code"
                                  placeholder="请输入学院编号"
                                  clearable
                                  @blur="saveField('code')"
                                  @keyup.enter="saveField('code')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('department') }" @click="startEditing('department')">
                            <label class="detail-label">所属高校</label>
                            <div class="detail-value" v-if="editingField !== 'department'">{{ collegeInfo.department || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('department') }" v-else>
                              <el-input
                                  v-model="collegeInfo.department"
                                  placeholder="请输入所属高校"
                                  clearable
                                  @blur="saveField('department')"
                                  @keyup.enter="saveField('department')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('build_year') }" @click="startEditing('build_year')">
                            <label class="detail-label">创建时间</label>
                            <div class="detail-value" v-if="editingField !== 'build_year'">{{ collegeInfo.build_year || '暂无' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('build_year') }" v-else>
                            <el-input
                                v-model="collegeInfo.build_year"
                                placeholder="请输入创建时间"
                                clearable
                                @blur="saveField('build_year')"
                                @keyup.enter="saveField('build_year')"
                            />
                          </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('area') }" @click="startEditing('area')">
                            <label class="detail-label">占地面积</label>
                            <div class="detail-value" v-if="editingField !== 'area'">{{ collegeInfo.area || '暂无' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('area') }" v-else>
                            <el-input
                                v-model="collegeInfo.area"
                                placeholder="请输入占地面积"
                                clearable
                                @blur="saveField('area')"
                                @keyup.enter="saveField('area')"
                            />
                          </div>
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
                          <div class="detail-item" :class="{ changed: changedFields.has('email') }" @click="startEditing('email')">
                            <label class="detail-label">学院邮箱</label>
                            <div class="detail-value" v-if="editingField !== 'email'">{{ collegeInfo.email || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('email') }" v-else>
                              <el-input
                                  v-model="collegeInfo.email"
                                  placeholder="请输入学院邮箱"
                                  clearable
                                  @blur="saveField('email')"
                                  @keyup.enter="saveField('email')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('phone') }" @click="startEditing('phone')">
                            <label class="detail-label">学院电话</label>
                            <div class="detail-value" v-if="editingField !== 'phone'">{{ collegeInfo.phone || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('phone') }" v-else>
                              <el-input
                                  v-model="collegeInfo.phone"
                                  placeholder="请输入学院电话"
                                  clearable
                                  @blur="saveField('phone')"
                                  @keyup.enter="saveField('phone')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('leader') }" @click="startEditing('leader')">
                            <label class="detail-label">主管部门</label>
                            <div class="detail-value" v-if="editingField !== 'leader'">{{ collegeInfo.leader || '暂无' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('leader') }" v-else>
                            <el-input
                                v-model="collegeInfo.leader"
                                placeholder="请输入主管部门"
                                clearable
                                @blur="saveField('leader')"
                                @keyup.enter="saveField('leader')"
                            />
                          </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('web_address') }" @click="startEditing('web_address')">
                            <label class="detail-label">官网地址</label>
                            <div class="detail-value" v-if="editingField !== 'web_address'">{{ collegeInfo.web_address || '暂无' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('web_address') }" v-else>
                            <el-input
                                v-model="collegeInfo.web_address"
                                placeholder="请输入官网地址"
                                clearable
                                @blur="saveField('web_address')"
                                @keyup.enter="saveField('web_address')"
                            />
                          </div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Location /></el-icon>
                        学院地址
                      </h4>
                      <div class="detail-content">
                        <div class="detail-item full-width" :class="{ changed: changedFields.has('address') }" @click="startEditing('address')">
                          <label class="detail-label">学院地址</label>
                          <div class="detail-value" v-if="editingField !== 'address'">{{ collegeInfo.address || '暂无' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('address') }" v-else>
                            <el-input
                                v-model="collegeInfo.address"
                                type="textarea"
                                :rows="2"
                                placeholder="请输入学院地址"
                                maxlength="100"
                                show-word-limit
                                @blur="saveField('address')"
                                @keyup.enter="saveField('address')"
                            />
                          </div>
                        </div>
                      </div>
                    </div>

                    <!-- 学院资料上传 -->
                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Document /></el-icon>
                        学院认证资料上传
                      </h4>
                      <div class="detail-content">
                        <div class="file-upload-section">
                          <!-- 文件上传区域 -->
                          <div class="upload-area">
                            <el-upload
                                class="upload-demo"
                                action="#"
                                :multiple="true"
                                :show-file-list="false"
                                :before-upload="beforeFileUpload"
                                :http-request="handleFileUpload"
                            >
                              <el-button type="primary">
                                <el-icon><Plus /></el-icon>
                                上传文件
                              </el-button>
                              <template #tip>
                                <div class="upload-tip">
                                  支持格式：PDF、JPG、JPEG、PNG，单个文件不超过10MB
                                </div>
                              </template>
                            </el-upload>
                          </div>
                          
                          <!-- 文件列表 -->
                          <div class="file-list" v-if="uploadedFiles.length > 0">
                            <div class="file-list-title">已上传文件：</div>
                            <div class="file-items">
                              <div 
                                  v-for="(file, index) in uploadedFiles" 
                                  :key="index" 
                                  class="file-item"
                              >
                                <div class="file-info">
                                  <el-icon class="file-icon">
                                    <Document v-if="file.type === 'pdf'" />
                                    <Picture v-else />
                                  </el-icon>
                                  <div class="file-details">
                                    <div class="file-name">{{ file.name }}</div>
                                    <div class="file-size">{{ formatFileSize(file.size) }}</div>
                                  </div>
                                </div>
                                <div class="file-actions">
                                  <el-button 
                                      type="primary" 
                                      link 
                                      @click="previewFile(file)"
                                  >
                                    预览
                                  </el-button>
                                  <el-button 
                                      type="danger" 
                                      link 
                                      @click="deleteFile(index)"
                                  >
                                    删除
                                  </el-button>
                                </div>
                              </div>
                            </div>
                          </div>
                          
                          <!-- 提交按钮 -->
                          <div class="submit-section" v-if="uploadedFiles.length > 0">
                            <el-button 
                                type="primary" 
                                @click="submitFiles"
                                class="submit-btn"
                            >
                              <el-icon><Check /></el-icon>
                              提交资料
                            </el-button>
                            <div class="submit-tip">
                              点击提交将保存所有上传的文件信息
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                    
                    <!-- 右下角按钮区域 -->
                    <div class="bottom-actions">
                      <el-button
                          type="primary"
                          @click="handleQuickImport"
                          class="quick-import-btn"
                      >
                        <el-icon><Upload /></el-icon>
                        一键导入
                      </el-button>
                      
                      <el-button
                          type="primary"
                          @click="saveProfile"
                          class="save-all-btn"
                      >
                        <el-icon><Check /></el-icon>
                        提交
                      </el-button>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- 校徽上传弹窗 -->
            <el-dialog
                v-model="showBadgeDialog"
                title="上传校徽"
                width="500px"
                :close-on-click-modal="false"
            >
              <div class="badge-upload-dialog">
                <!-- 图片预览区域 -->
                <div class="preview-section">
                  <div class="preview-title">图片预览</div>
                  <div class="preview-container">
                    <img v-if="dialogPreviewUrl" :src="dialogPreviewUrl" alt="校徽预览" class="preview-image" />
                    <div v-else class="preview-placeholder">
                      <el-icon><Picture /></el-icon>
                      <span>请选择图片</span>
                    </div>
                  </div>
                </div>

                <!-- 上传操作区域 -->
                <div class="upload-section">
                  <div class="upload-tip">支持 JPG、JPEG、PNG、GIF 格式，文件大小不超过 2MB</div>
                  <div class="upload-actions">
                    <el-button 
                      type="primary" 
                      @click="$refs.dialogFileInput.click()"
                    >
                      <el-icon><Upload /></el-icon>
                      选择图片
                    </el-button>
                    <input
                        type="file"
                        ref="dialogFileInput"
                        @change="handleDialogFileSelect"
                        accept=".jpg,.jpeg,.png,.gif"
                        style="display: none"
                    />
                  </div>
                </div>
              </div>

              <template #footer>
                <span class="dialog-footer">
                  <el-button @click="showBadgeDialog = false">取消</el-button>
                  <el-button 
                    type="primary" 
                    @click="submitDialogUpload" 
                    :disabled="!dialogTempFile"
                  >
                    确认上传
                  </el-button>
                </span>
              </template>
            </el-dialog>

            <!-- 我的消息 -->
            <div v-if="activeMenu === 'messages'" class="messages-section">
              <div class="messages-stats">
                <div 
                  class="stat-item" 
                  :class="{ active: messageFilter === 'all' }"
                  @click="messageFilter = 'all'"
                >
                  <span class="stat-label">全部消息</span>
                  <span class="stat-value total">{{ messages.length }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: messageFilter === 'processed' }"
                  @click="messageFilter = 'processed'"
                >
                  <span class="stat-label">已处理消息</span>
                  <span class="stat-value processed">{{ processedCount }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: messageFilter === 'unprocessed' }"
                  @click="messageFilter = 'unprocessed'"
                >
                  <span class="stat-label">未处理消息</span>
                  <span class="stat-value unprocessed">{{ unprocessedCount }}</span>
                </div>
                <div 
                  class="stat-item" 
                  :class="{ active: messageFilter === 'rejected' }"
                  @click="messageFilter = 'rejected'"
                >
                  <span class="stat-label">待处理消息</span>
                  <span class="stat-value rejected">{{ rejectedCount }}</span>
                </div>
              </div>

              <!-- 批量操作区域 -->
              <div v-if="filteredMessages.length > 0" class="batch-actions-bar">
                <div class="batch-actions-left">
                  <el-checkbox
                    v-model="selectAll"
                    :indeterminate="isIndeterminate"
                    @change="handleSelectAll"
                  >
                    全选
                  </el-checkbox>
                  <span v-if="selectedMessages.length > 0" class="selected-count">
                    已选择 {{ selectedMessages.length }} 条消息
                  </span>
                </div>
                <div class="batch-actions-right">
                  <el-button
                    v-if="selectedMessages.length > 0"
                    type="success"
                    size="small"
                    @click="batchMarkMessagesAsRead"
                    :disabled="selectedMessages.length === 0"
                  >
                    批量标记已读
                  </el-button>
                  <el-button
                    v-if="selectedMessages.length > 0"
                    type="info"
                    size="small"
                    @click="batchMarkAsUnread"
                    :disabled="selectedMessages.length === 0"
                  >
                    批量标记未读
                  </el-button>
                  <el-button
                    v-if="selectedMessages.length > 0"
                    type="warning"
                    size="small"
                    @click="batchToggleImportant"
                    :disabled="selectedMessages.length === 0"
                  >
                    批量重要标记
                  </el-button>
                  <el-button
                    v-if="selectedMessages.length > 0"
                    type="danger"
                    size="small"
                    @click="batchDeleteMessages"
                    :disabled="selectedMessages.length === 0"
                  >
                    批量删除
                  </el-button>
                </div>
              </div>

              <div class="messages-list">
                <div v-if="filteredMessages.length === 0" class="empty-state">
                  <el-icon><ChatDotRound /></el-icon>
                  <p>{{ getEmptyStateText }}</p>
                </div>

                <el-checkbox-group v-else v-model="selectedMessages">
                  <div
                      v-for="message in filteredMessages"
                      :key="message.id"
                      class="message-item"
                      :class="{
                      read: message.read,
                      unread: !message.read,
                      [message.type]: true,
                      important: message.important,
                      selected: selectedMessages.includes(message.id)
                    }"
                  >
                    <!-- 选择框 -->
                    <div class="message-checkbox">
                      <el-checkbox
                          @click.stop
                      />
                    </div>

                    <!-- 消息图标 -->
                    <div class="message-icon">
                      <el-icon>
                        <ChatDotRound v-if="message.type === '邀请'" />
                        <Bell v-else-if="message.type === '通知'" />
                        <Promotion v-else-if="message.type === '预约'" />
                        <Phone v-else-if="message.type === '沟通'" />
                        <InfoFilled v-else />
                      </el-icon>
                    </div>

                  <div class="message-content" @click="toggleMessageSelect(message.id)">
                    <div class="message-header">
                      <div class="message-title-wrapper">
                        <!-- 重要标记 -->
                        <el-icon
                            v-if="message.important"
                            class="important-icon"
                            @click.stop="toggleImportant(message.id)"
                        >
                          <Star />
                        </el-icon>
                        <el-icon
                            v-else
                            class="not-important-icon"
                            @click.stop="toggleImportant(message.id)"
                        >
                          <Star />
                        </el-icon>
                        <span class="message-title">{{ message.title }}</span>
                      </div>
                      <div class="message-time">{{ formatMessageTime(message.time) }}</div>
                    </div>
                    <div class="message-body">
                      {{ message.content }}
                      <!-- 显示发送方信息 -->
                      <div v-if="message.fromUser" class="message-sender">
                        发送方: {{ message.fromUser }}
                      </div>
                    </div>
                  </div>

                  <!-- 操作按钮区域 - 悬停时显示 -->
                  <div class="message-actions">
                    <!-- 单个消息操作按钮 -->
                    <div class="action-buttons">
                      <!-- 需要处理的消息不显示标记已读按钮 -->
                      <el-button
                          v-if="!message.read && !isProcessableMessage(message)"
                          type="success"
                          size="small"
                          @click="markMessageAsRead(message.id)"
                          class="read-btn"
                      >
                        标记已读
                      </el-button>
                      <el-button
                          v-else-if="message.read && !isMessageProcessed(message)"
                          type="info"
                          size="small"
                          @click="markAsUnread(message.id)"
                          class="unread-btn"
                      >
                        标记未读
                      </el-button>

                      <div v-if="!message.read && isProcessableMessage(message)" class="review-buttons">
                        <el-button
                            type="success"
                            size="small"
                            @click="approveMessage(message.id)"
                            class="approve-btn"
                        >
                          同意参加
                        </el-button>
                        <el-button
                            type="danger"
                            size="small"
                            @click="rejectMessage(message.id)"
                            class="reject-btn"
                        >
                          拒绝参加
                        </el-button>
                      </div>

                      <!-- 回复按钮 - 悬停显示 -->
                      <!-- <div class="reply-action">
                        <el-tooltip content="回复消息" placement="top">
                          <el-button
                              type="primary"
                              text
                              size="small"
                              @click="openReplyDialog(message)"
                              class="reply-btn"
                              :icon="ChatDotRound"
                          />
                        </el-tooltip>
                      </div> -->

                      <!-- 删除按钮 - 悬停显示 -->
                      <div class="delete-action">
                        <el-tooltip content="删除消息" placement="top">
                          <el-button
                              type="danger"
                              text
                              size="small"
                              @click="deleteMessage(message.id)"
                              class="delete-btn"
                              :icon="Delete"
                          />
                        </el-tooltip>
                      </div>
                    </div>

                    <!-- 时间显示 - 放在操作按钮下面 -->
                    <div class="message-time-container">
                      <span class="message-time">{{ message.time }}</span>
                    </div>
                  </div>
                </div>
                </el-checkbox-group>
              </div>
            </div>

            <!-- 直播间管理 -->
            <div v-if="activeMenu === 'livestream'" class="management-section">
              <LivestreamManage />
            </div>

            <!-- 高校开放日管理 -->
            <div v-if="activeMenu === 'openday'" class="management-section">
              <CollegeOpenDayManage />
            </div>

            <!-- 中学宣讲管理 -->
            <div v-if="activeMenu === 'lecture'" class="management-section">
              <LectureManage
                ref="lectureManageRef"
                :lecture-messages="messages"
                :lecture-activities="lectures"
                @accept-lecture="handleAcceptLecture"
                @reject-lecture="handleRejectLecture"
              />
            </div>

            <!-- 账户设置 -->
            <div v-if="activeMenu === 'settings'" class="settings-section">
              <div class="section-header">
                <h2 class="section-title">账户设置</h2>
              </div>

              <!-- 更改密码 -->
              <div class="setting-card">
                <div class="setting-header">
                  <div class="setting-title">
                    <el-icon><Lock /></el-icon>
                    <span>更改密码</span>
                  </div>
                  <el-button type="primary" @click="showChangePassword = true">修改密码</el-button>
                </div>
                <div class="setting-description">
                  定期更改密码可以保护您的账户安全
                </div>
              </div>

              <!-- 更改绑定手机号 -->
              <div class="setting-card">
                <div class="setting-header">
                  <div class="setting-title">
                    <el-icon><Phone /></el-icon>
                    <span>绑定手机号</span>
                  </div>
                  <div class="setting-status">
                    <span v-if="collegeInfo.phone" class="phone-number">{{ collegeInfo.phone }}</span>
                    <span v-else class="not-bound">未绑定</span>
                    <el-button type="primary" @click="showChangePhone = true">{{ collegeInfo.phone ? '更换' : '绑定' }}</el-button>
                  </div>
                </div>
                <div class="setting-description">
                  绑定手机号可用于找回密码和接收重要通知
                </div>
              </div>

              <!-- 第三方帐号绑定 -->
              <div class="setting-card">
                <div class="setting-header">
                  <div class="setting-title">
                    <el-icon><Link /></el-icon>
                    <span>第三方帐号绑定</span>
                  </div>
                </div>
                <div class="third-party-bindings">
                  <div class="binding-item">
                    <div class="binding-info">
                      <el-icon class="binding-icon wechat"><Message /></el-icon>
                      <span>微信</span>
                    </div>
                    <el-button 
                      :type="isWechatBound ? 'info' : 'primary'" 
                      @click="handleWechatBinding"
                    >
                      {{ isWechatBound ? '已绑定' : '绑定' }}
                    </el-button>
                  </div>
                  <div class="binding-item">
                    <div class="binding-info">
                      <el-icon class="binding-icon alipay"><Coin /></el-icon>
                      <span>支付宝</span>
                    </div>
                    <el-button 
                      :type="isAlipayBound ? 'info' : 'primary'" 
                      @click="handleAlipayBinding"
                    >
                      {{ isAlipayBound ? '已绑定' : '绑定' }}
                    </el-button>
                  </div>
                  <div class="binding-item">
                    <div class="binding-info">
                      <el-icon class="binding-icon github"><Monitor /></el-icon>
                      <span>GitHub</span>
                    </div>
                    <el-button 
                      :type="isGithubBound ? 'info' : 'primary'" 
                      @click="handleGithubBinding"
                    >
                      {{ isGithubBound ? '已绑定' : '绑定' }}
                    </el-button>
                  </div>
                </div>
              </div>

            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 更改密码弹窗 -->
    <el-dialog
        v-model="showChangePassword"
        title="更改密码"
        width="500px"
        :close-on-click-modal="false"
    >
      <el-form :model="passwordForm" :rules="passwordRules" ref="passwordFormRef" label-width="100px">
        <el-form-item label="当前密码" prop="currentPassword">
          <el-input
              v-model="passwordForm.currentPassword"
              type="password"
              placeholder="请输入当前密码"
              show-password
          />
        </el-form-item>
        <el-form-item label="新密码" prop="newPassword">
          <el-input
              v-model="passwordForm.newPassword"
              type="password"
              placeholder="请输入新密码"
              show-password
          />
        </el-form-item>
        <el-form-item label="确认密码" prop="confirmPassword">
          <el-input
              v-model="passwordForm.confirmPassword"
              type="password"
              placeholder="请再次输入新密码"
              show-password
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="showChangePassword = false">取消</el-button>
          <el-button type="primary" @click="submitPasswordChange">确认修改</el-button>
        </span>
      </template>
    </el-dialog>

    <!-- 更改手机号弹窗 -->
    <el-dialog
        v-model="showChangePhone"
        :title="collegeInfo.phone ? '更换手机号' : '绑定手机号'"
        width="500px"
        :close-on-click-modal="false"
    >
      <el-form :model="phoneForm" :rules="phoneRules" ref="phoneFormRef" label-width="100px">
        <el-form-item label="手机号" prop="phone">
          <el-input
              v-model="phoneForm.phone"
              placeholder="请输入手机号"
              maxlength="11"
          />
        </el-form-item>
        <el-form-item label="验证码" prop="code">
          <div class="code-input-container">
            <el-input
                v-model="phoneForm.code"
                placeholder="请输入验证码"
                maxlength="6"
                style="width: 200px;"
            />
            <el-button 
              type="primary" 
              :disabled="codeCountdown > 0"
              @click="sendVerificationCode"
              style="margin-left: 10px;"
            >
              {{ codeCountdown > 0 ? `${codeCountdown}秒后重发` : '获取验证码' }}
            </el-button>
          </div>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="showChangePhone = false">取消</el-button>
          <el-button type="primary" @click="submitPhoneChange">确认{{ collegeInfo.phone ? '更换' : '绑定' }}</el-button>
        </span>
      </template>
    </el-dialog>

    <!-- 回复消息对话框 -->
    <el-dialog
      v-model="replyDialogVisible"
      title="回复消息"
      width="500px"
      :before-close="cancelReply"
    >
      <div class="reply-dialog-content">
        <div v-if="replyingMessage" class="original-message">
          <h4>原消息：</h4>
          <div class="message-preview">
            <p><strong>标题：</strong>{{ replyingMessage.title }}</p>
            <p><strong>内容：</strong>{{ replyingMessage.content }}</p>
            <p><strong>时间：</strong>{{ replyingMessage.time }}</p>
          </div>
        </div>
        
        <div class="reply-input">
          <el-input
            v-model="replyContent"
            type="textarea"
            :rows="4"
            placeholder="请输入回复内容..."
            maxlength="500"
            show-word-limit
          />
        </div>
      </div>
      
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="cancelReply">取消</el-button>
          <el-button type="primary" @click="submitReply">
            发送回复
          </el-button>
        </span>
      </template>
    </el-dialog>

    <!-- 文件预览组件 -->
    <MaterialPreview ref="materialPreviewRef" />
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed, watch, onUnmounted, nextTick } from 'vue'
import { ElMessage, ElMessageBox, ElTooltip } from 'element-plus'
import {
  User,
  ChatDotRound,
  VideoCamera,
  Microphone,
  Calendar,
  Promotion,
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
  School,
  Star,
  Delete,
  Picture,
  Upload,
  Refresh,
  Check,
  SuccessFilled,
  WarningFilled,
  Document,
  Setting,
  Lock,
  Link,
  Message,
  Coin,
  Monitor
} from '@element-plus/icons-vue'
import MaterialPreview from '@/components/MaterialPreview.vue'
import CollegeOpenDayManage from '../college/components/opendaymanage.vue'
import { updateUserPwd, updateUserProfile, changeUserPermissionAndRefresh } from '@/api/system/user.js'

import { 
  addCollege, 
  getCollege,
  updateCollege,
  uploadBadge, 
  updateBadge, 
  deleteBadge,
  saveCollegeProfile,
  uploadBadgeWithToken,
  updateBadgeWithToken,
  deleteBadgeWithToken
} from '@/api/system/college.js'
import { listMessage, markAsRead, batchMarkAsRead, delMessage, updateMessage, batchDelMessage, batchMessage } from '@/api/system/message.js'
import useUserStore from '@/store/modules/user'
import { useRoute } from 'vue-router'
import { addLiveRoom } from '../../api/system/addLiveRoom'
import { addCertification, listCertification } from '../../api/system/certification'
import { getToken } from '@/utils/auth'
import {getPermissionById, getUser} from "../../api/system/user.js";
import permission from "../../store/modules/permission.js";



// 用户存储
const userStore = useUserStore()

// 路由实例
const route = useRoute()

// 当前激活的菜单
const activeMenu = ref('profile')



// 备份高校信息，用于取消编辑时恢复
const collegeInfoBackup = ref({})

// 高校信息 - 初始化为完整结构，从API获取
const collegeInfo = reactive({
  name: userStore.username || '学院用户',
  university_type: '',
  professional_type: '',
  educational_level: '',
  code: '',
  department: '',
  build_year: '',
  area: '',
  email: '',
  phone: '',
  leader: '',
  web_address: '',
  address: '',
  student_number: 0,
  advanced_subject: '',
  introduction: '',
  logo: ''
})

// 文件上传相关
const fileInput = ref(null)
const tempFile = ref(null)

// 弹窗相关
const showBadgeDialog = ref(false)
const dialogTempFile = ref(null)
const dialogFileInput = ref(null)
const dialogPreviewUrl = ref('')

// 更多按钮显示状态
const showMoreButton = ref(false)

// 账户设置相关状态
const showChangePassword = ref(false)
const showChangePhone = ref(false)
const codeCountdown = ref(0)

// 第三方绑定状态
const isWechatBound = ref(false)
const isAlipayBound = ref(false)
const isGithubBound = ref(false)

// 用户统计和活动
const userStats = reactive({
  totalContributions: 0,
  activeDays: 0,
  reputation: 0
})

const userActivities = ref([])

// 密码表单
const passwordForm = reactive({
  currentPassword: '',
  newPassword: '',
  confirmPassword: ''
})

const passwordFormRef = ref(null)

// 手机号表单
const phoneForm = reactive({
  phone: '',
  code: ''
})

const phoneFormRef = ref(null)

// 消息数据 - 从API获取，初始为空
const messages = ref([])

// 获取大学信息
const fetchCollegeInfo = async () => {
  try {
    // 检查是否有学院ID
    if (!userStore.collegeId) {
      // 使用用户名作为默认名称
      collegeInfo.name = userStore.username || '学院用户'
      return Promise.resolve()
    }

    // 调用学院信息API接口
    const response = await getCollege(userStore.collegeId)

    // 处理响应数据
    if (response && response.data) {
      // 将API返回的数据合并到collegeInfo中
      Object.assign(collegeInfo, response.data)
      return Promise.resolve()
    } else {
      // 确保至少有一个默认名称
      collegeInfo.name = userStore.username || '学院用户'
      return Promise.resolve()
    }
  } catch (error) {
    // 不显示错误提示，静默处理，使用默认信息
    // 确保至少有一个默认名称
    collegeInfo.name = userStore.username || '学院用户'
    return Promise.resolve()
  }
}

// 获取消息数据
const fetchMessages = async () => {
  try {
    
    // 获取当前用户信息
    const currentUser = userStore.username || userStore.name
    const currentCollege = collegeInfo.name || userStore.username || '学院用户'

    getPermission();

    // 构建查询参数 - 添加用户名和大学名过滤
    const queryParams = {
      userId: userStore.id,
      userType: 'college',
      userName: currentUser,
      collegeName: currentCollege,
      toDept: '1', // 接收用户类型：1学院
      toName: currentUser,
      toCollege: currentCollege
    }

    // 调用消息API接口
    const response = await listMessage(queryParams)
    // 处理响应数据：响应拦截器已返回 res.data，直接访问 response.rows
    if (response && response.code === 200 && response.rows) {
      // 直接使用后端返回的消息列表，不再进行前端过滤
      messages.value = response.rows.map(message => ({
        id: message.messageId,
        title: message.title,
        content: message.content,
        time: message.createTime,
        type: message.type,
        read: message.status === '1', // 将字符串状态转换为布尔值
        important: message.important === '1', // 将字符串状态转换为布尔值
        handleStatus: message.handleStatus,
        fromUser: message.fromUser,
        toName: message.toName,
        lectureId: message.lectureId,
        startTime: message.startTime,
        endTime: message.endTime
      }))
    } else {
      messages.value = []
    }
  } catch (error) {
    ElMessage.error('获取消息失败，请稍后重试')
    messages.value = []
  }
}

// 开放日数据 - 从API获取，初始为空
const openDays = ref([])

// 学院数据
const college = ref([])

// 新增：选中的消息ID数组
const selectedMessages = ref([])

// 全选状态
const selectAll = ref(false)
const isIndeterminate = ref(false)

let userPermission = ref(0)

// 监听选中变化，更新全选状态
watch(selectedMessages, (newVal) => {
  const filteredLength = filteredMessages.value.length
  if (filteredLength === 0) {
    selectAll.value = false
    isIndeterminate.value = false
  } else if (newVal.length === 0) {
    selectAll.value = false
    isIndeterminate.value = false
  } else if (newVal.length === filteredLength) {
    selectAll.value = true
    isIndeterminate.value = false
  } else {
    selectAll.value = false
    isIndeterminate.value = true
  }
})

// 全选/取消全选
const handleSelectAll = (checked) => {
  if (checked) {
    selectedMessages.value = filteredMessages.value.map(msg => msg.id)
  } else {
    selectedMessages.value = []
  }
}

// 回复相关状态
const replyDialogVisible = ref(false)
const replyContent = ref('')
const replyingMessage = ref(null)

// 消息过滤状态
const messageFilter = ref('all') // 'all', 'processed', 'unprocessed', 'rejected'

// OpenDayManage 组件引用
const openDayManageRef = ref(null)

// 学院资料上传相关
const uploadedFiles = ref([])

// 文件上传前的验证
const beforeFileUpload = (file) => {
  const allowedTypes = ['application/pdf', 'image/jpeg', 'image/jpg', 'image/png']
  const isLt10M = file.size / 1024 / 1024 < 10
  
  if (!allowedTypes.includes(file.type)) {
    ElMessage.error('只能上传PDF、JPG、JPEG、PNG格式的文件!')
    return false
  }
  
  if (!isLt10M) {
    ElMessage.error('文件大小不能超过10MB!')
    return false
  }
  
  return true
}

// 处理文件上传
const handleFileUpload = async (options) => {
  const { file } = options
  
  // 检查文件是否已存在
  const fileExists = uploadedFiles.value.some(f => f.name === file.name && f.size === file.size)
  if (fileExists) {
    ElMessage.warning('文件已存在，请勿重复上传!')
    return
  }
  
  // 添加文件到列表
  const fileType = file.type === 'application/pdf' ? 'pdf' : 'image'
  uploadedFiles.value.push({
    name: file.name,
    size: file.size,
    type: fileType,
    file: file,
    uploadTime: new Date().toLocaleString()
  })
  getPermission();
  // ElMessage.success('文件上传成功!')
  
  // 每次上传完认证资料后，更新用户权限状态为待审核（2）（已在后端更改）
  // try {
  //   console.log('开始更新权限状态为2，当前权限:', userPermission.value)
  //   const updateResult = await changeUserPermissionAndRefresh({
  //     userId: userStore.id || 0,
  //     permission: '2'
  //   })
  //   console.log('API更新权限结果:', updateResult)
  //
  //   if (updateResult && (updateResult.code === 200 || updateResult.success)) {
  //     console.log('用户权限状态更新成功:', updateResult)
  //     // 更新用户存储中的权限状态
  //     userStore.setPermission('2')
  //     console.log('权限更新后，当前权限:', userPermission.value)
  //     // ElMessage.success('认证状态已更新为"待审核"，请等待管理员审核')
  //   } else {
  //     console.log('用户权限状态更新失败:', updateResult)
  //     ElMessage.warning('文件上传成功，但权限状态更新失败，请联系管理员')
  //   }
  // } catch (updateError) {
  //   console.error('更新用户权限状态时出错:', updateError)
  //   ElMessage.warning('文件上传成功，但权限状态更新失败，请联系管理员')
  // }
}

// 文件预览组件引用
const materialPreviewRef = ref(null)

// 预览文件
const previewFile = (file) => {
  const fileURL = URL.createObjectURL(file.file)
  const material = {
    name: file.name,
    url: fileURL
  }

  if (file.type === 'pdf') {
    // PDF预览 - 使用 MaterialPreview 组件
    if (materialPreviewRef.value) {
      materialPreviewRef.value.openPreview(material)
    }
  } else {
    // 图片预览 - 使用 MaterialPreview 组件
    if (materialPreviewRef.value) {
      materialPreviewRef.value.openPreview(material)
    }
  }
}

// 删除文件
const deleteFile = (index) => {
  ElMessageBox.confirm('确定要删除这个文件吗?', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    uploadedFiles.value.splice(index, 1)
    ElMessage.success('文件删除成功!')
  }).catch(() => {
    // 用户取消删除
  })
}

// 格式化文件大小
const formatFileSize = (bytes) => {
  if (bytes === 0) return '0 Bytes'
  const k = 1024
  const sizes = ['Bytes', 'KB', 'MB', 'GB']
  const i = Math.floor(Math.log(bytes) / Math.log(k))
  return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i]
}

// 密码验证规则
const passwordRules = {
  currentPassword: [
    { required: true, message: '请输入当前密码', trigger: 'blur' }
  ],
  newPassword: [
    { required: true, message: '请输入新密码', trigger: 'blur' },
    { min: 6, message: '密码长度不能少于6位', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, message: '请确认新密码', trigger: 'blur' },
    {
      validator: (rule, value, callback) => {
        if (value !== passwordForm.newPassword) {
          callback(new Error('两次输入密码不一致'))
        } else {
          callback()
        }
      },
      trigger: 'blur'
    }
  ]
}

// 手机号验证规则
const phoneRules = {
  phone: [
    { required: true, message: '请输入手机号', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号', trigger: 'blur' }
  ],
  code: [
    { required: true, message: '请输入验证码', trigger: 'blur' },
    { pattern: /^\d{6}$/, message: '请输入6位验证码', trigger: 'blur' }
  ]
}

// 提交认证资料文件（支持多文件上传）
const submitFiles = async () => {
  if (uploadedFiles.value.length === 0) {
    ElMessage.warning('请先上传文件再提交!')
    return
  }
  
  // 检查 token 是否有效
  const token = getToken()
  if (!token) {
    ElMessage.error('请先登录系统获取有效的 token')
    return
  }
  
  try {
    // 显示上传中状态
    // ElMessage.info('正在提交认证资料，请稍候...')
    
    
    // 准备文件数组
    const files = uploadedFiles.value.map(file => file.file)
    
    // 调用认证资料上传API（多文件上传）
    const response = await addCertification(
      files, // 文件对象数组
      0, // messageId设置为null
      userStore.username || '', // 上传用户
      userStore.id || 0, // 上传用户ID
      '0' // 接收用户类型：0高校
    )
    
    // 检查API响应结果
    if (response && (response.code === 200 || response.success)) {
      ElMessage.success(`成功提交 ${uploadedFiles.value.length} 个认证资料文件!`)
      
      // 提交成功后清空文件列表
      uploadedFiles.value = []
    } else {
      ElMessage.error('文件提交失败，请重试!')
    }
    
  } catch (error) {
    ElMessage.error('提交失败，请重试!')
  }
}

// 计算属性
const unreadCount = computed(() => messages.value.filter(msg => !msg.read).length)

// 新增计算属性
const importantCount = computed(() => {
  return messages.value.filter(msg => msg.important).length
})

// 已处理消息数量（已读且不是拒绝状态）
const processedCount = computed(() => {
  return messages.value.filter(msg => msg.read && msg.status !== 'rejected').length
})

// 未处理消息数量（未读且不是拒绝状态）
const unprocessedCount = computed(() => {
  return messages.value.filter(msg => !msg.read && msg.status !== 'rejected').length
})

// 待处理消息数量（拒绝状态）
const rejectedCount = computed(() => {
  return messages.value.filter(msg => msg.status === 'rejected').length
})

const getBatchImportantText = computed(() => {
  const selectedImportantCount = messages.value.filter(msg =>
      selectedMessages.value.includes(msg.id) && msg.important
  ).length
  return selectedImportantCount > 0 ? '取消重要标记' : '标记为重要'
})

// 判断消息是否为需要处理的消息类型
const isProcessableMessage = (message) => {
  // 需要处理的消息类型：邀请、预约等需要用户操作的消息
  const processableTypes = ['邀请', '预约', '1', 1]
  return processableTypes.includes(message.type)
}

// 判断消息是否已经被处理（同意/拒绝）
const isMessageProcessed = (message) => {
  // 如果消息有processed属性且为true，或者有handleStatus且不为空，说明已经被处理
  return message.processed === true || (message.handleStatus && message.handleStatus !== '')
}

// 过滤后的消息列表
const filteredMessages = computed(() => {
  switch (messageFilter.value) {
    case 'processed':
      return messages.value.filter(msg => msg.read && msg.status !== 'rejected')
    case 'unprocessed':
      return messages.value.filter(msg => !msg.read && msg.status !== 'rejected')
    case 'rejected':
      return messages.value.filter(msg => msg.status === 'rejected')
    default:
      return messages.value
  }
})

// 空状态文本
const getEmptyStateText = computed(() => {
  switch (messageFilter.value) {
    case 'processed':
      return '暂无已处理消息'
    case 'unprocessed':
      return '暂无未处理消息'
    case 'rejected':
      return '暂无待处理消息'
    default:
      return '暂无消息通知'
  }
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

// 菜单点击处理
const handleMenuClick = (menuName) => {
  // 需要认证的菜单项
  const authRequiredMenus = ['openday']
  
  if (authRequiredMenus.includes(menuName) && userPermission.value !== '1') {
    ElMessage.warning('请先完成学院认证才能使用此功能')
    return
  }
  
  activeMenu.value = menuName
}

// 当前编辑的字段
const editingField = ref('')
// 跟踪是否有未保存的更改
const hasUnsavedChanges = ref(false)
// 跟踪字段的原始值，用于检测变更
const originalFieldValues = ref({})
// 跟踪哪些字段有未保存的变更
const changedFields = ref(new Set())

// 开始编辑字段
const startEditing = (fieldName) => {
  editingField.value = fieldName
  // 记录字段的原始值
  if (!originalFieldValues.value[fieldName]) {
    originalFieldValues.value[fieldName] = collegeInfo[fieldName] || ''
  }
}

// 取消编辑
const cancelEditing = () => {
  editingField.value = ''
}

// 检查字段是否有变更
const isFieldChanged = (fieldName) => {
  const currentValue = collegeInfo[fieldName] || ''
  const originalValue = originalFieldValues.value[fieldName] || ''
  return currentValue !== originalValue
}

// 保存字段编辑
const saveField = async (fieldName) => {
  // 检查字段是否有变更
  if (isFieldChanged(fieldName)) {
    // 标记字段有未保存的变更
    changedFields.value.add(fieldName)
    // 标记有未保存的更改
    hasUnsavedChanges.value = true
  }
  
  editingField.value = ''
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
const approveMessage = async (messageId) => {
  try {
    const message = messages.value.find(msg => msg.id === messageId)
    if (!message) {
      ElMessage.error('未找到该消息')
      return
    }

    // 检查是否是邀请类型的消息（'邀请' 或 '1'）
    const isInviteMessage = message.type === '邀请' || message.type === '1' || message.type === 1

    if (isInviteMessage) {
      // 邀请类型的消息：切换到宣讲管理标签页并打开报名弹窗
      await markMessageAsRead(messageId)
      message.read = true

      // 切换到 lecture 标签页
      activeMenu.value = 'lecture'

      // 等待组件渲染
      await nextTick()

      // 从 title 中提取宣讲会主题（格式：邀请参加高校咨询会：主题名称）
      let lectureTheme = ''
      if (message.title) {
        const parts = message.title.split('：')
        if (parts.length > 1) {
          lectureTheme = parts[1].trim()
        }
      }

      // 准备宣讲会信息
      const lectureInfo = {
        id: message.lectureId || message.originalData?.id,
        lectureTheme: lectureTheme || message.lectureTheme,
        lectureTime: message.lectureTime || message.startTime || '',
        startTime: message.startTime || '',
        endTime: message.endTime || '',
        schoolName: message.fromUser || '',  // fromUser 就是中学名
        schoolLogo: message.schoolLogo || '',
        title: lectureTheme || message.lectureTheme,
        time: message.lectureTime || message.startTime || ''
      }

      // 打开报名弹窗
      if (lectureManageRef.value && typeof lectureManageRef.value.openSignUpDialog === 'function') {
        lectureManageRef.value.openSignUpDialog(lectureInfo)
      } else {
        ElMessage.error('报名弹窗组件加载失败，请稍后重试')
      }
      return
    }

    // 调用API标记消息为已读
    await markMessageAsRead(messageId)

    if (message.type === 'lecture') {
      // 处理宣讲邀请消息
      if (message.lectureData) {
        message.lectureData.status = 'accepted'
        // 将接受的宣讲添加到宣讲列表
        const newLecture = {
          id: lectures.value.length + 1,
          title: message.lectureData.title,
          time: message.lectureData.time,
          status: 'upcoming',
          schoolName: message.lectureData.schoolName,
          lectureTime: message.lectureData.lectureTime,
          contactPerson: message.lectureData.contactPerson,
          contactPhone: message.lectureData.contactPhone,
          description: message.lectureData.description,
          materials: message.lectureData.materials || [],
          lecturer: message.lectureData.lecturer || {}
        }
        lectures.value.push(newLecture)
        ElMessage.success(`宣讲邀请已接受：${message.lectureData.title}`)
      }
    } else {
      ElMessage.success('申请已通过')
    }

    // 更新本地状态 - 标记为已读且已处理
    message.read = true
    message.processed = true
    message.handleStatus = 'approved'

  } catch (error) {
    ElMessage.error('处理消息失败，请稍后重试')
  }
}

const rejectMessage = async (messageId) => {
  try {
    const message = messages.value.find(msg => msg.id === messageId)
    if (!message) {
      ElMessage.error('未找到该消息')
      return
    }
    
    // 调用API标记消息为已读
    await markMessageAsRead(messageId)
    
    if (message.type === 'lecture') {
      // 处理宣讲邀请消息
      if (message.lectureData) {
        message.lectureData.status = 'rejected'
        ElMessage.success(`宣讲邀请已拒绝：${message.lectureData.title}`)
      }
    } else {
      ElMessage.success('申请已拒绝')
    }
    
    // 更新本地状态 - 标记为已读且已处理
    message.read = true
    message.processed = true
    message.handleStatus = 'rejected'
    
  } catch (error) {
    ElMessage.error('处理消息失败，请稍后重试')
  }
}

const markMessageAsRead = async (messageId) => {
  try {
    const message = messages.value.find(msg => msg.id === messageId)
    if (!message) {
      ElMessage.error('未找到该消息')
      return
    }
    
    // 调用专门的标记已读API
    await markAsRead(messageId)
    
    // 更新本地状态
    message.read = true
    ElMessage.success('消息已标记为已读')
    
  } catch (error) {
    ElMessage.error('标记消息失败，请稍后重试')
  }
}

const markAsUnread = async (messageId) => {
  try {
    const message = messages.value.find(msg => msg.id === messageId)
    if (message) {
      // 检查消息是否已经被处理
      if (isMessageProcessed(message)) {
        ElMessage.warning('该消息已经过处理（同意/拒绝），不能标记为未读')
        return
      }
      
      // 更新本地状态
      message.read = false
      
      // 调用API更新消息状态
      await updateMessage({
        messageId: messageId,
        status: '0' // 未读状态
      })
      
      ElMessage.success('消息已标记为未读')
    }
  } catch (error) {
    ElMessage.error('操作失败，请稍后重试')
  }
}

const markAllAsRead = () => {
  // 过滤掉需要处理的消息
  const processableMessages = messages.value.filter(msg => isProcessableMessage(msg))
  const nonProcessableMessages = messages.value.filter(msg => !isProcessableMessage(msg))
  
  if (nonProcessableMessages.length === 0) {
    ElMessage.warning('没有可标记为已读的消息，所有消息都是需要处理的消息（如邀请、预约等）')
    return
  }
  
  // 只标记非需要处理的消息为已读
  nonProcessableMessages.forEach(msg => {
    msg.read = true
  })
  
  // 如果有需要处理的消息被跳过，显示提示
  if (processableMessages.length > 0) {
    ElMessage.success(`已标记 ${nonProcessableMessages.length} 条消息为已读，跳过了 ${processableMessages.length} 条需要处理的消息`)
  } else {
    ElMessage.success('所有消息已标记为已读')
  }
}

const markAllAsUnread = () => {
  // 过滤掉已处理的消息
  const processedMessages = messages.value.filter(msg => isMessageProcessed(msg))
  const nonProcessedMessages = messages.value.filter(msg => !isMessageProcessed(msg))
  
  if (nonProcessedMessages.length === 0) {
    ElMessage.warning('没有可标记为未读的消息，所有消息都是已处理的消息（同意/拒绝过的）')
    return
  }
  
  // 只标记非已处理的消息为未读
  nonProcessedMessages.forEach(msg => {
    msg.read = false
  })
  
  // 如果有已处理的消息被跳过，显示提示
  if (processedMessages.length > 0) {
    ElMessage.success(`已标记 ${nonProcessedMessages.length} 条消息为未读，跳过了 ${processedMessages.length} 条已处理的消息`)
  } else {
    ElMessage.success('所有消息已标记为未读')
  }
}

const deleteMessage = async (messageId) => {
  try {
    await ElMessageBox.confirm('确定要删除这条消息吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    })
    
    // 调用API删除消息
    const response = await delMessage(messageId)
    
    if (response.code === 200) {
      // API调用成功，重新获取消息数据
      await fetchMessages()
      ElMessage.success('消息删除成功')
    } else {
      ElMessage.error(`删除失败: ${response.msg || '未知错误'}`)
    }
  } catch (error) {
    if (error !== 'cancel') {
      ElMessage.error('网络异常，删除失败')
    }
  }
}

const clearAllMessages = () => {
  ElMessageBox.confirm('确定要清空所有消息吗？此操作不可恢复', '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    messages.value = []
    selectedMessages.value = []
    ElMessage.success('所有消息已清空')
  })
}

// 回复相关方法
const openReplyDialog = (message) => {
  replyingMessage.value = message
  replyContent.value = ''
  replyDialogVisible.value = true
}

const submitReply = async () => {
  if (!replyContent.value.trim()) {
    ElMessage.warning('请输入回复内容')
    return
  }
  
  if (!replyingMessage.value) {
    ElMessage.error('回复消息不存在')
    return
  }
  
  try {
    // 准备回复消息的数据
    const replyData = {
      title: `回复：${replyingMessage.value.title}`,
      content: replyContent.value.trim(),
      type: 'reply',
      fromUser: userStore.username || '学院用户',
      fromCollege: collegeInfo.name,
      toUser: replyingMessage.value.fromUser || '',
      toCollege: replyingMessage.value.fromCollege || '',
      toDept: '0', // 发送给高校
      relatedMessageId: replyingMessage.value.id
    }

    // 调用批量消息API发送回复
    await batchMessage([replyData])

    // 在前端添加回复记录
    const message = messages.value.find(msg => msg.id === replyingMessage.value.id)
    if (message) {
      if (!message.replies) {
        message.replies = []
      }
      message.replies.push({
        content: replyContent.value.trim(),
        timestamp: new Date().toISOString()
      })
    }

    // 关闭对话框
    replyDialogVisible.value = false
    replyContent.value = ''
    replyingMessage.value = null

    ElMessage.success('回复已发送')
  } catch (error) {
    ElMessage.error('回复发送失败，请稍后重试')
  }
}

const cancelReply = () => {
  replyDialogVisible.value = false
  replyContent.value = ''
  replyingMessage.value = null
}



const saveProfile = async () => {
  try {
    console.log('🚀 开始保存学院资料...')
    console.log('📊 当前用户信息:', {
      userId: userStore.id,
      deptId: userStore.deptId,  // 使用deptId作为collegeId
      universityId: userStore.universityId,
      username: userStore.username
    })

    // 保存到本地存储 - 这是关键，确保用户能看到变更
    const savedData = {
      ...collegeInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('collegeInfo', JSON.stringify(savedData))
    console.log('💾 本地存储保存完成:', savedData)

    
    const collegeId = userStore.deptId  // 使用deptId作为collegeId
    console.log('🆔 学院ID (来自deptId):', collegeId)
    
    const apiData = {
      collegeId: collegeId,
      universityId: userStore.universityId || collegeInfo.university_id || collegeInfo.universityId, // 添加universityId字段，防止deptid变为null
      collegeName: collegeInfo.name || '',
      collegeEmail: collegeInfo.email || '',
      collegePhone: collegeInfo.phone || '',
      collegeAddress: collegeInfo.address || '',
      collegeWebsite: collegeInfo.web_address || '',
      collegeLeader: collegeInfo.leader || '',
      studentNumber: collegeInfo.student_number || 0,
      advancedSubject: collegeInfo.advanced_subject || '',
      collegeIntroduction: collegeInfo.introduction || '',
      logo: collegeInfo.logo || ''
    }
    
    console.log('📤 准备发送的API数据:', apiData)
    console.log('🔍 字段映射检查:')
    console.log('  - collegeName:', apiData.collegeName)
    console.log('  - collegeEmail:', apiData.collegeEmail)
    console.log('  - collegePhone:', apiData.collegePhone)
    console.log('  - collegeAddress:', apiData.collegeAddress)
    console.log('  - collegeWebsite:', apiData.collegeWebsite)
    console.log('  - collegeLeader:', apiData.collegeLeader)
    console.log('  - studentNumber:', apiData.studentNumber)
    console.log('  - advancedSubject:', apiData.advancedSubject)
    console.log('  - collegeIntroduction:', apiData.collegeIntroduction)
    console.log('  - logo:', apiData.logo)
    
    try {
      console.log('🌐 开始调用保存API...')
      // 强制调用更新API，不进行新增操作
      console.log('🔄 强制调用更新API，学院ID:', collegeId)
      const response = await updateCollege(apiData)
      console.log('📥 API响应:', response)

      // 响应处理
      console.log('🔍 分析API响应...')
      console.log('  - response:', response)
      console.log('  - response.data:', response.data)
      console.log('  - response.code:', response.code)
      console.log('  - response.status:', response.status)
      
      const isSuccess = 
        (response.data && (response.data.code === 200 || response.data.success)) ||
        (response.code === 200 || response.success) ||
        response.status === 200
      
      console.log('✅ 响应状态判断:', isSuccess)
      
      if (isSuccess) {
        console.log('🎉 API调用成功，更新本地状态')
        // 清除变更状态
        changedFields.value.clear()
        hasUnsavedChanges.value = false
        // 更新原始值记录
        Object.keys(collegeInfo).forEach(field => {
          originalFieldValues.value[field] = collegeInfo[field] || ''
        })
        
        console.log('📝 本地状态更新完成')
        ElMessage.success('学院资料已成功保存')
      } else {
        console.log('❌ API调用失败，响应不符合成功条件')
      }
    } catch (error) {
      console.error('❌ API调用出错:', error)
      console.log('💾 进入本地保存模式...')
      ElMessage.success('学院资料已成功保存（本地模式）')
      // 即使服务器同步失败，也清除本地变更状态
      changedFields.value.clear()
      hasUnsavedChanges.value = false
      Object.keys(collegeInfo).forEach(field => {
        originalFieldValues.value[field] = collegeInfo[field] || ''
      })
      console.log('📝 本地模式保存完成')
    }
  } catch (error) {
    ElMessage.error('保存失败，请稍后重试')
  }
}

const resetForm = () => {
  // 重置为备份数据
  if (Object.keys(universityInfoBackup.value).length > 0) {
    Object.assign(universityInfo, universityInfoBackup.value)
    // 清除变更状态
    changedFields.value.clear()
    hasUnsavedChanges.value = false
    // 更新原始值记录
    Object.keys(universityInfo).forEach(field => {
      originalFieldValues.value[field] = universityInfo[field] || ''
    })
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
  } catch (error) {
    ElMessage.error('文件选择功能暂不可用，请稍后重试')
  }
}

// 触发文件选择
const triggerFileInput = () => {
  if (fileInput.value) {
    fileInput.value.click()
  }
}

const handleFileSelect = (event) => {
  const file = event.target.files[0]
  if (!file) return

  try {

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
    collegeInfo.previewLogo = blobUrl
    collegeInfo.logo = blobUrl

    // 提供明确的用户反馈
    ElMessage.success('图片已选择并显示预览')
  } catch (error) {
    ElMessage.error('图片预览失败，请重试')
  }
}

const submitUpload = async () => {
  if (!tempFile.value) {
    ElMessage.warning('请先选择图片')
    return
  }

  try {
    // 检查 token 是否有效
    const token = getToken()
    if (!token) {
      ElMessage.error('请先登录系统获取有效的 token')
      return
    }

    // 显示上传中状态
    ElMessage.info('正在保存校徽，请稍候...')


    // 直接使用预览URL作为logo URL（模拟环境下）
    collegeInfo.logo = collegeInfo.previewLogo

    // 保存到本地存储 - 这是关键，确保用户能看到变更
    const savedData = {
      ...collegeInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('collegeInfo', JSON.stringify(savedData))

    // 获取学院ID - 使用deptId作为collegeId
    const collegeId = userStore.deptId || (() => {
      ElMessage.error('请先登录获取学院ID')
      throw new Error('未获取到学院ID，请先登录')
    })()

    // 尝试调用后端API并检查响应结果
    try {
      let apiResult
      if (collegeInfo.logo) {
        // 更新院徽 - 使用包含 token 认证的请求
        apiResult = await updateBadgeWithToken(collegeId, tempFile.value, token)
      } else {
        // 新增院徽 - 使用包含 token 认证的请求
        apiResult = await uploadBadgeWithToken(tempFile.value, collegeId, token)
      }
      
      // 检查API响应结果
      if (apiResult && (apiResult.code === 200 || apiResult.success)) {
        ElMessage.success('院徽已成功保存到数据库')
      } else {
        ElMessage.warning('院徽已保存到本地，但数据库同步可能失败')
      }
    } catch (apiError) {
      ElMessage.warning('院徽已保存到本地，但服务器同步失败')
    }

    // 成功提示
    ElMessage.success('校徽已成功保存')

    // 清理预览URL避免内存泄漏
    if (collegeInfo.previewLogo) {
      URL.revokeObjectURL(collegeInfo.previewLogo)
      collegeInfo.previewLogo = null
    }

    // 确保上传按钮状态正确更新
    tempFile.value = null
  } catch (error) {
    ElMessage.error('校徽保存失败，请稍后重试')
  } finally {
    // 确保临时文件总是被重置
    tempFile.value = null
  }
}

// 一键导入处理函数
const handleQuickImport = () => {
  ElMessageBox.confirm('确定要一键导入高校资料吗？这将从预设模板导入基本信息。', '一键导入', {
    confirmButtonText: '确定导入',
    cancelButtonText: '取消',
    type: 'info'
  }).then(() => {
    // 模拟导入预设数据
    const presetData = {
      name: '',
      code: 'UNI001',
      department: '教育部',
      eucational_level: '本科',
      professional_type: '综合类',
      university_type: '公办',
      email: 'info@example.edu.cn',
      phone: '010-12345678',
      web_address: 'https://www.example.edu.cn',
      build_year: '1950',
      area: '1000亩',
      leader: '教育部',
      address: '北京市海淀区学院路1号'
    }
    
    // 导入数据到当前高校信息
    Object.assign(universityInfo, presetData)
    
    ElMessage.success('高校资料已成功导入')
  }).catch(() => {
    // 用户取消导入
    ElMessage.info('已取消导入')
  })
}

// 认证状态处理函数
const handleAuthStatus = () => {
  if (userPermission.value === '1') {
    // 已认证状态，显示认证信息
    ElMessage.info('您的学校资料已通过认证')
  } else if (userPermission.value === '0') {
    // 未认证状态，点击前往认证
    ElMessageBox.confirm('您的学校资料尚未认证，是否立即上传认证资料？', '认证提示', {
      confirmButtonText: '上传认证资料',
      cancelButtonText: '暂不认证',
      type: 'warning'
    }).then(() => {
      // 跳转到认证资料上传区域
      const uploadSection = document.querySelector('.file-upload-section')
      if (uploadSection) {
        uploadSection.scrollIntoView({ behavior: 'smooth', block: 'center' })
        ElMessage.info('请上传认证资料文件')
      }
    }).catch(() => {
      ElMessage.info('您可以选择稍后认证')
    })
  } else {
    // 待审核状态，显示审核中信息
    ElMessage.info('您的认证申请正在审核中，请耐心等待')
  }
}

// 更多按钮操作处理函数
const handleMoreAction = (command) => {
  switch (command) {
    case 'upload':
      triggerUpload()
      break
    case 'view':
      if (collegeInfo.logo) {
        // 在新窗口中查看大图
        window.open(collegeInfo.logo, '_blank')
      }
      break
    case 'remove':
      handleDeleteBadge()
      break
    default:
  }
}

const handleDeleteBadge = async () => {
  try {
    // 检查 token 是否有效
    const token = getToken()
    if (!token) {
      ElMessage.error('请先登录系统获取有效的 token')
      return
    }

    ElMessageBox.confirm('确定要删除校徽吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(async () => {
      // 显示加载提示
      ElMessage.info('正在删除校徽，请稍候...')

      try {
        // 立即在本地清除校徽，提供即时反馈
        collegeInfo.logo = ''

        // 获取学院ID - 使用登录后获得的collegeId
        const universityId = userStore.universityId || (() => {
          ElMessage.error('请先登录获取大学ID')
          throw new Error('未获取到大学ID，请先登录')
        })()
        
        // 使用包含 token 认证的删除请求
        const result = await deleteBadgeWithToken(collegeId, token)

        if (result.code === 200 || result.success) {
          ElMessage.success('院徽删除成功')
        } else {
          ElMessage.warning('本院徽已删除（模拟环境）')
        }
      } catch (error) {
        ElMessage.error('院徽删除失败，请稍后重试')
      }

      // 获取学院ID - 使用登录后获得的collegeId
      const collegeId = userStore.collegeId || (() => {
        ElMessage.error('请先登录获取学院ID')
        throw new Error('未获取到学院ID，请先登录')
      })()

      try {
        // 使用包含 token 认证的删除请求
        const result = await deleteBadgeWithToken(collegeId, token)

        if (result.code === 200) {
          // 更新独立的院徽状态
          collegeInfo.logo = ''

          // 同步更新collegeInfo中的logo属性
          collegeInfo.logo = ''

          // 更新独立的localStorage
          const savedData = {
            ...collegeInfo,
            userId: userStore.id, // 添加用户ID标识
            saveTime: new Date().toISOString() // 添加保存时间
          }
          localStorage.setItem('collegeInfo', JSON.stringify(savedData))

          ElMessage.success('校徽删除成功')
        } else {
          ElMessage.error('校徽删除失败: ' + result.msg)
        }
      } catch (apiError) {
        ElMessage.error('校徽删除失败，请稍后重试')
      }
    })
  } catch (error) {
    ElMessage.error('校徽删除失败，请稍后重试')
  }
}

// 弹窗相关方法
const handleDialogFileSelect = (event) => {
  const file = event.target.files[0]
  if (!file) return

  try {
    // 文件格式验证
    const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif']
    if (!allowedTypes.includes(file.type)) {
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
    dialogTempFile.value = file

    // 创建预览URL
    const blobUrl = URL.createObjectURL(file)
    dialogPreviewUrl.value = blobUrl

    // 提供明确的用户反馈
    ElMessage.success('图片已选择并显示预览')
  } catch (error) {
    ElMessage.error('图片选择失败，请重试')
  }
}

const submitDialogUpload = async () => {
  if (!dialogTempFile.value) {
    ElMessage.warning('请先选择图片')
    return
  }

  try {
    // 检查 token 是否有效
    const token = getToken()
    if (!token) {
      ElMessage.error('请先登录系统获取有效的 token')
      return
    }

    // 显示上传中状态
    ElMessage.info('正在保存校徽，请稍候...')


    // 创建预览URL
    const blobUrl = URL.createObjectURL(dialogTempFile.value)
    
    // 更新校徽信息
    collegeInfo.logo = blobUrl

    // 保存到本地存储
    const savedData = {
      ...collegeInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('collegeInfo', JSON.stringify(savedData))

    // 获取学院ID - 使用deptId作为collegeId
    const collegeId = userStore.deptId || (() => {
      ElMessage.error('请先登录获取学院ID')
      throw new Error('未获取到学院ID，请先登录')
    })()

    // 尝试调用后端API并检查响应结果
    try {
      let apiResult
      if (collegeInfo.logo) {
        // 更新院徽 - 使用包含 token 认证的请求
        apiResult = await updateBadgeWithToken(collegeId, dialogTempFile.value, token)
      } else {
        // 新增院徽 - 使用包含 token 认证的请求
        apiResult = await uploadBadgeWithToken(dialogTempFile.value, collegeId, token)
      }
      
      // 检查API响应结果
      if (apiResult && (apiResult.code === 200 || apiResult.success)) {
        ElMessage.success('校徽已成功保存到数据库')
      } else {
        ElMessage.warning('校徽已保存到本地，但数据库同步可能失败')
      }
    } catch (apiError) {
      ElMessage.warning('校徽已保存到本地，但服务器同步失败')
    }

    // 成功提示
    ElMessage.success('校徽已成功保存')

    // 关闭弹窗
    showBadgeDialog.value = false

    // 清理临时文件和预览URL
    if (dialogPreviewUrl.value) {
      URL.revokeObjectURL(dialogPreviewUrl.value)
      dialogPreviewUrl.value = ''
    }
    dialogTempFile.value = null
    if (dialogFileInput.value) {
      dialogFileInput.value.value = ''
    }

  } catch (error) {
    ElMessage.error('校徽保存失败，请稍后重试')
  }
}

const handleDialogReset = () => {
  // 清理预览URL避免内存泄漏
  if (dialogPreviewUrl.value) {
    URL.revokeObjectURL(dialogPreviewUrl.value)
    dialogPreviewUrl.value = ''
  }
  
  dialogTempFile.value = null
  if (dialogFileInput.value) {
    dialogFileInput.value.value = ''
  }
  ElMessage.info('已重置选择')
}

// 弹窗关闭处理
const handleDialogClose = () => {
  // 清理临时文件
  if (dialogPreviewUrl.value) {
    URL.revokeObjectURL(dialogPreviewUrl.value)
    dialogPreviewUrl.value = ''
  }
  dialogTempFile.value = null
  if (dialogFileInput.value) {
    dialogFileInput.value.value = ''
  }
  showBadgeDialog.value = false
}

// 触发弹窗文件选择
const triggerDialogFileInput = () => {
  if (!dialogFileInput.value) {
    ElMessage.warning('上传组件尚未初始化，请稍后再试')
    return
  }
  dialogFileInput.value.click()
}

// 弹窗上传按钮处理
const handleDialogUpload = () => {
  triggerDialogFileInput()
}

// 查看大图处理
const handleViewBadge = () => {
  if (collegeInfo.logo) {
    window.open(collegeInfo.logo, '_blank')
  }
}



// 新增方法
const toggleMessageSelect = (messageId) => {
  const index = selectedMessages.value.indexOf(messageId)
  if (index > -1) {
    selectedMessages.value.splice(index, 1)
  } else {
    selectedMessages.value.push(messageId)
  }
}

const clearSelection = () => {
  selectedMessages.value = []
}

const batchMarkMessagesAsRead = async () => {
  try {
    // 过滤掉需要处理的消息
    const processableMessages = selectedMessages.value.filter(messageId => {
      const message = messages.value.find(msg => msg.id === messageId)
      return message && isProcessableMessage(message)
    })
    
    // 如果选中的消息都是需要处理的消息，提示用户
    if (processableMessages.length === selectedMessages.value.length) {
      ElMessage.warning('需要处理的消息（如邀请、预约等）不能批量标记为已读，请通过同意/拒绝操作来处理')
      return
    }
    
    // 只处理非需要处理的消息
    const nonProcessableMessages = selectedMessages.value.filter(messageId => {
      const message = messages.value.find(msg => msg.id === messageId)
      return message && !isProcessableMessage(message)
    })
    
    if (nonProcessableMessages.length === 0) {
      ElMessage.warning('没有可批量标记为已读的消息')
      return
    }
    
    // 批量调用API标记消息为已读
    await batchMarkAsRead(nonProcessableMessages)
    
    // 更新本地状态
    nonProcessableMessages.forEach(messageId => {
      const message = messages.value.find(msg => msg.id === messageId)
      if (message) {
        message.read = true
      }
    })
    
    // 如果有部分消息被跳过，显示提示
    if (processableMessages.length > 0) {
      ElMessage.success(`已标记 ${nonProcessableMessages.length} 条消息为已读，跳过了 ${processableMessages.length} 条需要处理的消息`)
    } else {
      ElMessage.success(`已标记 ${nonProcessableMessages.length} 条消息为已读`)
    }
    
    selectedMessages.value = []
  } catch (error) {
    ElMessage.error('操作失败，请稍后重试')
  }
}

const batchMarkAsUnread = async () => {
  try {
    // 过滤掉已处理的消息
    const processedMessages = selectedMessages.value.filter(messageId => {
      const message = messages.value.find(msg => msg.id === messageId)
      return message && isMessageProcessed(message)
    })
    
    // 如果选中的消息都是已处理的消息，提示用户
    if (processedMessages.length === selectedMessages.value.length) {
      ElMessage.warning('已处理的消息（同意/拒绝过的）不能标记为未读')
      return
    }
    
    // 只处理非已处理的消息
    const nonProcessedMessages = selectedMessages.value.filter(messageId => {
      const message = messages.value.find(msg => msg.id === messageId)
      return message && !isMessageProcessed(message)
    })
    
    if (nonProcessedMessages.length === 0) {
      ElMessage.warning('没有可批量标记为未读的消息')
      return
    }
    
    // 批量调用API更新消息状态
    const updatePromises = nonProcessedMessages.map(async (messageId) => {
      const message = messages.value.find(msg => msg.id === messageId)
      if (message) {
        // 更新本地状态
        message.read = false
        
        // 调用API更新消息状态
        await updateMessage({
          messageId: messageId,
          status: '0' // 未读状态
        })
      }
    })
    
    await Promise.all(updatePromises)
    
    // 如果有部分消息被跳过，显示提示
    if (processedMessages.length > 0) {
      ElMessage.success(`已标记 ${nonProcessedMessages.length} 条消息为未读，跳过了 ${processedMessages.length} 条已处理的消息`)
    } else {
      ElMessage.success(`已标记 ${nonProcessedMessages.length} 条消息为未读`)
    }
    
    selectedMessages.value = []
  } catch (error) {
    ElMessage.error('操作失败，请稍后重试')
  }
}

const batchToggleImportant = async () => {
  try {
    const hasImportant = messages.value.some(msg =>
        selectedMessages.value.includes(msg.id) && msg.important
    )

    // 批量调用API更新消息状态
    const updatePromises = selectedMessages.value.map(async (messageId) => {
      const message = messages.value.find(msg => msg.id === messageId)
      if (message) {
        // 更新本地状态
        message.important = !hasImportant
        
        // 调用API更新消息状态
        await updateMessage({
          messageId: messageId,
          important: message.important ? '1' : '0' // 转换为后端需要的字符串格式
        })
      }
    })

    await Promise.all(updatePromises)
    ElMessage.success(`已${hasImportant ? '取消' : '设置'} ${selectedMessages.value.length} 条消息的重要标记`)
    selectedMessages.value = []
  } catch (error) {
    ElMessage.error('操作失败，请稍后重试')
  }
}

const batchDeleteMessages = async () => {
  try {
    if (selectedMessages.value.length === 0) {
      ElMessage.warning('请选择要删除的消息')
      return
    }
    
    await ElMessageBox.confirm(`确定要删除选中的 ${selectedMessages.value.length} 条消息吗？`, '警告', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    })
    
    // 使用批量删除API
    const messageIdsToDelete = [...selectedMessages.value]
    const response = await batchDelMessage(messageIdsToDelete)
    
    if (response.code === 200) {
      // 批量删除成功，重新获取消息数据
      await fetchMessages()
      ElMessage.success(`已成功删除 ${messageIdsToDelete.length} 条消息`)
    } else {
      ElMessage.error(`批量删除失败: ${response.msg || '未知错误'}`)
    }
    
    selectedMessages.value = []
  } catch (error) {
    if (error !== 'cancel') {
      ElMessage.error('批量删除失败，请稍后重试')
    }
  }
}

const toggleImportant = async (messageId) => {
  try {
    const message = messages.value.find(msg => msg.id === messageId)
    if (message) {
      // 更新本地状态
      message.important = !message.important
      
      // 调用API更新消息状态
      await updateMessage({
        messageId: messageId,
        important: message.important ? '1' : '0' // 转换为后端需要的字符串格式
      })
      
      ElMessage.success(`消息已${message.important ? '标记为重要' : '取消重要标记'}`)
    }
  } catch (error) {
    ElMessage.error('操作失败，请稍后重试')
  }
}

// 处理宣讲接受
const handleAcceptLecture = (lectureId) => {
  // 调用现有的approveMessage方法来处理宣讲接受
  approveMessage(lectureId)
}

// 处理宣讲拒绝
const handleRejectLecture = (lectureId, rejectReason) => {
  // 调用现有的rejectMessage方法来处理宣讲拒绝
  rejectMessage(lectureId)

  // 如果有拒绝理由，可以记录到消息中
  if (rejectReason) {
    const message = messages.value.find(msg => msg.id === lectureId)
    if (message && message.type === 'lecture') {
      message.rejectReason = rejectReason
    }
  }
}

// 监听路由查询参数变化，自动切换到对应的tab
watch(
  () => route.query.activeMenu,
  (newActiveMenu) => {
    if (newActiveMenu && ['profile', 'messages', 'livestream', 'openday', 'lecture'].includes(newActiveMenu)) {
      activeMenu.value = newActiveMenu
    }
  },
  { immediate: true }
)

// 页面刷新/关闭时的提示处理
const handleBeforeUnload = (event) => {
  if (hasUnsavedChanges.value) {
    event.preventDefault()
    event.returnValue = '您有未保存的更改，确定要离开页面吗？'
    return '您有未保存的更改，确定要离开页面吗？'
  }
}

// 监听用户状态变化
watch(() => userStore.id, (newId, oldId) => {
  // 当用户ID发生变化时（用户切换），清理数据并重新获取
  if (newId && oldId && newId !== oldId) {
    
    // 清理本地存储的大学信息
    localStorage.removeItem('universityInfo')
    
    // 重置大学信息
    Object.assign(universityInfo, {
      name: userStore.username || '大学用户',
      university_type: '',
      professional_type: '',
      eucational_level: '',
      code: '',
      department: '',
      build_year: '',
      area: '',
      email: '',
      phone: '',
      leader: '',
      web_address: '',
      address: '',
      logo: ''
    })
    
    // 清空消息数据
    messages.value = []
    
    // 清空上传的文件
    uploadedFiles.value = []
    
    // 重新获取数据
    fetchCollegeInfo().then(() => {
      fetchMessages()
    })
  }
})

// 数据库字段到前端字段的映射
const mapDatabaseFieldsToFrontend = (databaseData) => {
  const fieldMap = {
    // 后端字段名 -> 前端字段名
    'collegeName': 'name',
    'collegeEmail': 'email',
    'collegePhone': 'phone',
    'collegeAddress': 'address',
    'collegeWebsite': 'web_address',
    'collegeLeader': 'leader',
    'studentNumber': 'student_number',
    'advancedSubject': 'advanced_subject',
    'collegeIntroduction': 'introduction',
    'logo': 'logo'
  }
  
  const mappedData = {}
  
  // 遍历数据库数据，进行字段映射
  Object.keys(databaseData).forEach(key => {
    if (fieldMap[key]) {
      // 如果字段在映射表中，使用映射后的字段名
      mappedData[fieldMap[key]] = databaseData[key]
    } else {
      // 如果字段不在映射表中，直接使用原字段名
      mappedData[key] = databaseData[key]
    }
  })
  
  console.log('🔀 字段映射结果:', {
    '原始数据': databaseData,
    '映射后数据': mappedData
  })
  
  return mappedData
}

// 从数据库加载学院数据
const loadCollegeDataFromDatabase = async () => {
  try {
    const collegeId = userStore.deptId
    if (!collegeId) {
      console.log('⚠️ 未获取到学院ID，跳过数据库加载')
      return
    }
    
    console.log('📡 从数据库加载学院数据，学院ID:', collegeId)
    const response = await getCollege(collegeId)
    
    if (response && response.data) {
      // 字段映射：将后端字段名映射到前端字段名
      const mappedData = mapDatabaseFieldsToFrontend(response.data)
      
      // 将数据库数据合并到collegeInfo中
      Object.assign(collegeInfo, mappedData)
      console.log('✅ 从数据库成功加载学院数据:', collegeInfo)
      
      // 同时更新本地存储
      const savedData = {
        ...collegeInfo,
        userId: userStore.id,
        saveTime: new Date().toISOString()
      }
      localStorage.setItem('collegeInfo', JSON.stringify(savedData))
      console.log('💾 更新本地存储数据')
    } else {
      console.log('⚠️ 数据库返回空数据或无数据')
    }
  } catch (error) {
    console.error('❌ 从数据库加载学院数据失败:', error)
    // 如果数据库加载失败，尝试从本地存储恢复
    const savedInfo = localStorage.getItem('collegeInfo')
    if (savedInfo) {
      try {
        const parsedInfo = JSON.parse(savedInfo)
        if (parsedInfo.userId === userStore.id) {
          Object.assign(collegeInfo, parsedInfo)
          console.log('📥 从本地存储恢复学院数据（数据库加载失败）:', collegeInfo)
        }
      } catch (parseError) {
        console.error('❌ 解析本地存储数据失败:', parseError)
      }
    }
  }
}

// 组件挂载
onMounted(async () => {
  // 首先从数据库加载学院数据
  await loadCollegeDataFromDatabase()
  
  // 如果数据库加载失败，尝试从本地存储恢复数据
  const savedInfo = localStorage.getItem('collegeInfo')
  if (savedInfo) {
    try {
      const parsedInfo = JSON.parse(savedInfo)
      // 只有当本地存储的数据与当前用户相关时才使用
      if (parsedInfo.userId === userStore.id) {
        // 检查是否已经有数据，如果没有才使用本地存储
        const isEmpty = Object.values(collegeInfo).every(value => !value || value === '' || value === 0)
        if (isEmpty) {
          Object.assign(collegeInfo, parsedInfo)
          console.log('📥 从本地存储恢复学院数据（数据库加载失败）:', collegeInfo)
        }
      } else {
        // 不属于当前用户，清理本地存储
        localStorage.removeItem('collegeInfo')
      }
    } catch (error) {
      localStorage.removeItem('collegeInfo')
    }
  }

  // 初始化时检查路由参数，设置正确的activeMenu
  if (route.query.activeMenu && ['profile', 'messages', 'livestream', 'openday', 'lecture'].includes(route.query.activeMenu)) {
    activeMenu.value = route.query.activeMenu
  }

  // 获取学院信息，完成后获取消息数据
  fetchCollegeInfo().then(() => {
    fetchMessages()
  }).catch(error => {
    // 即使获取学院信息失败，也尝试获取消息数据
    fetchMessages()
  })

  // 添加页面刷新/关闭事件监听器
  window.addEventListener('beforeunload', handleBeforeUnload)
})

// 组件卸载时清理事件监听器
onUnmounted(() => {
  window.removeEventListener('beforeunload', handleBeforeUnload)
})

// 格式化消息时间
const formatMessageTime = (timeString) => {
  if (!timeString) return ''
  
  try {
    const date = new Date(timeString)
    const now = new Date()
    const diffMs = now - date
    const diffMins = Math.floor(diffMs / 60000)
    const diffHours = Math.floor(diffMs / 3600000)
    const diffDays = Math.floor(diffMs / 86400000)
    
    if (diffMins < 1) {
      return '刚刚'
    } else if (diffMins < 60) {
      return `${diffMins}分钟前`
    } else if (diffHours < 24) {
      return `${diffHours}小时前`
    } else if (diffDays < 7) {
      return `${diffDays}天前`
    } else {
      return date.toLocaleDateString('zh-CN', {
        year: 'numeric',
        month: 'short',
        day: 'numeric'
      })
    }
  } catch (error) {
    return timeString
  }
}

// 账户设置相关函数
const submitPasswordChange = async () => {
  if (!passwordFormRef.value) return
  
  try {
    await passwordFormRef.value.validate()
    
    // 调用API修改密码
    const response = await updateUserPwd(passwordForm.currentPassword, passwordForm.newPassword)
    
    // 检查响应结果
    const isSuccess = 
      (response.data && (response.data.code === 200 || response.data.success)) ||
      (response.code === 200 || response.success) ||
      response.status === 200
    
    if (isSuccess) {
      ElMessage.success('密码修改成功')
      showChangePassword.value = false
      
      // 重置表单
      passwordForm.currentPassword = ''
      passwordForm.newPassword = ''
      passwordForm.confirmPassword = ''
    } else {
      ElMessage.error('密码修改失败，请检查当前密码是否正确')
    }
  } catch (error) {
    ElMessage.error('密码修改失败，请检查当前密码是否正确')
  }
}

const sendVerificationCode = () => {
  if (!phoneFormRef.value) return
  
  // 验证手机号格式
  phoneFormRef.value.validateField('phone', (valid) => {
    if (valid) {
      // 模拟发送验证码
      codeCountdown.value = 60
      const timer = setInterval(() => {
        codeCountdown.value--
        if (codeCountdown.value <= 0) {
          clearInterval(timer)
        }
      }, 1000)
      
      ElMessage.success('验证码已发送')
    } else {
      ElMessage.error('请输入正确的手机号')
    }
  })
}

const submitPhoneChange = async () => {
  if (!phoneFormRef.value) return
  
  try {
    await phoneFormRef.value.validate()
    
    // 模拟API调用
    collegeInfo.collegePhone = phoneForm.phone
    ElMessage.success(collegeInfo.collegePhone ? '手机号更换成功' : '手机号绑定成功')
    showChangePhone.value = false
    
    // 重置表单
    phoneForm.phone = ''
    phoneForm.code = ''
    codeCountdown.value = 0
  } catch (error) {
    ElMessage.error('操作失败，请检查输入')
  }
}

// 第三方绑定处理
const handleWechatBinding = () => {
  if (isWechatBound.value) {
    ElMessageBox.confirm('确定要解绑微信账号吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(() => {
      isWechatBound.value = false
      ElMessage.success('微信账号已解绑')
    })
  } else {
    ElMessage.info('微信绑定功能开发中...')
  }
}

const handleAlipayBinding = () => {
  if (isAlipayBound.value) {
    ElMessageBox.confirm('确定要解绑支付宝账号吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(() => {
      isAlipayBound.value = false
      ElMessage.success('支付宝账号已解绑')
    })
  } else {
    ElMessage.info('支付宝绑定功能开发中...')
  }
}

const handleGithubBinding = () => {
  if (isGithubBound.value) {
    ElMessageBox.confirm('确定要解绑GitHub账号吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(() => {
      isGithubBound.value = false
      ElMessage.success('GitHub账号已解绑')
    })
  } else {
    ElMessage.info('GitHub绑定功能开发中...')
  }
}

// 加载用户统计和动态数据
const loadUserStatsAndActivities = () => {
  // 模拟用户统计数据
  userStats.totalContributions = 15
  userStats.activeDays = 28
  userStats.reputation = 120
  
  // 模拟用户动态数据
  userActivities.value = [
    {
      id: 1,
      type: 'contribution',
      title: '完成了一次宣讲活动',
      time: '2024-01-15 14:30'
    },
    {
      id: 2,
      type: 'login',
      title: '登录了系统',
      time: '2024-01-15 09:15'
    },
    {
      id: 3,
      type: 'contribution',
      title: '回答了用户问题',
      time: '2024-01-14 16:45'
    },
    {
      id: 4,
      type: 'other',
      title: '更新了个人资料',
      time: '2024-01-14 10:20'
    }
  ]
}

// 在组件挂载时加载用户统计和动态数据
onMounted(() => {
  loadUserStatsAndActivities()
})

const getPermission = () => {
    getPermissionById(userStore.id).then(res => {
        userPermission.value = res.permission;
    }).catch(error => {
    })
};

</script>

<style scoped>
/* 已读消息样式 */
.message-item.read {
  background-color: #f8f9fa;
  opacity: 0.7;
}

.message-item.read .message-title {
  color: #999;
}

.message-item.read .message-body {
  color: #999;
}

.message-item.read .message-icon {
  background-color: #e9ecef;
}

.message-item.read .message-icon .el-icon {
  color: #999;
}

/* 消息操作区域布局优化 */
.message-actions {
  display: flex;
  flex-direction: row;
  gap: 8px;
  flex-shrink: 0;
  align-items: center;
  opacity: 0;
  transition: all 0.3s ease;
  position: relative;
  z-index: 1;
}

.message-item:hover .message-actions {
  opacity: 1;
}

.action-buttons {
  display: flex;
  flex-direction: row;
  gap: 8px;
  align-items: center;
}

.review-buttons {
  display: flex;
  gap: 8px;
  align-items: center;
}

/* 回复按钮和删除按钮水平排列 */
.reply-action,
.delete-action {
  margin-top: 0;
}

/* 已读按钮样式 */
.read-btn {
  background-color: #67c23a;
  border-color: #67c23a;
  color: white;
}

.read-btn:hover {
  background-color: #5daf34;
  border-color: #5daf34;
}

/* 未读按钮样式 */
.unread-btn {
  background-color: #909399;
  border-color: #909399;
  color: white;
}

.unread-btn:hover {
  background-color: #82848a;
  border-color: #82848a;
}

/* 批量操作区域 */
.batch-actions-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 16px 20px;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  border-radius: 12px;
  margin-bottom: 20px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  border: 1px solid #e2e8f0;
}

.batch-actions-left {
  display: flex;
  align-items: center;
  gap: 16px;
}

.batch-actions-right {
  display: flex;
  align-items: center;
  gap: 8px;
}

.batch-actions {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.selected-count {
  color: #666;
  font-size: 14px;
  margin: 0 8px;
}

/* 消息项选择框 */
.message-checkbox {
  display: flex;
  align-items: center;
  padding-right: 12px;
  flex-shrink: 0;
}

/* 重要消息样式 */
.message-item.important {
  background-color: #fffaf0;
  border-left-color: #e6a23c;
}

.important-icon {
  color: #e6a23c;
  margin-right: 6px;
  cursor: pointer;
  font-size: 16px;
}

.not-important-icon {
  color: #c0c4cc;
  margin-right: 6px;
  cursor: pointer;
  font-size: 16px;
}

.not-important-icon:hover {
  color: #e6a23c;
}

.message-title-wrapper {
  display: flex;
  align-items: center;
}

/* 选中状态 */
.message-item.selected {
  background-color: #f0f7ff;
  border: 1px solid #1890ff;
}

/* 消息列表 */
.messages-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
  width: 100%;
}

.message-item {
  display: flex;
  align-items: flex-start;
  gap: 20px;
  padding: 20px;
  background: linear-gradient(135deg, #ffffff 0%, #fafbfc 100%);
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
  border-left: 6px solid #e2e8f0;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
  overflow: hidden;
  width: 100%;
  box-sizing: border-box;
  border: 1px solid #f1f5f9;
}

.message-item:hover {
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
  transform: translateY(-4px);
  border-color: #cbd5e1;
}

.message-item.unread {
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  border-left-color: #1890ff;
  box-shadow: 0 4px 20px rgba(24, 144, 255, 0.1);
}

.message-item.system {
  border-left-color: #10b981;
  background: linear-gradient(135deg, #f6ffed 0%, #f0ffe6 100%);
}

.message-item.reservation {
  border-left-color: #f59e0b;
  background: linear-gradient(135deg, #fff7e6 0%, #fffbeb 100%);
}

.message-item.contact {
  border-left-color: #8b5cf6;
  background: linear-gradient(135deg, #f9f0ff 0%, #f5f3ff 100%);
}

.message-item.lecture {
  border-left-color: #06b6d4;
  background: linear-gradient(135deg, #e6fffb 0%, #f0fdfa 100%);
}

.message-item.info {
  border-left-color: #3b82f6;
  background: linear-gradient(135deg, #f0f7ff 0%, #eff6ff 100%);
}

/* 消息图标 */
.message-icon {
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

.message-icon::before {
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

.message-item:hover .message-icon {
  transform: scale(1.05);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
}

.message-item:hover .message-icon::before {
  opacity: 1;
}

.message-item.unread .message-icon {
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  box-shadow: 0 4px 16px rgba(24, 144, 255, 0.3);
}

.message-item.system .message-icon {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
}

.message-item.reservation .message-icon {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
}

.message-item.contact .message-icon {
  background: linear-gradient(135deg, #8b5cf6 0%, #7c3aed 100%);
}

.message-item.lecture .message-icon {
  background: linear-gradient(135deg, #06b6d4 0%, #0891b2 100%);
}

.message-item.info .message-icon {
  background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
}

.message-icon .el-icon {
  font-size: 24px;
  color: white;
  filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.2));
}

.message-item.unread .message-icon .el-icon {
  color: white;
}

/* 消息内容 */
.message-content {
  flex: 1;
  min-width: 0;
  cursor: pointer;
  overflow: hidden;
  word-wrap: break-word;
  word-break: break-word;
  transition: all 0.3s ease;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 12px;
  gap: 16px;
}

.message-title-wrapper {
  display: flex;
  align-items: center;
  gap: 8px;
  flex: 1;
  min-width: 0;
}

.message-title {
  font-size: 18px;
  font-weight: 700;
  color: #1e293b;
  flex: 1;
  min-width: 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  line-height: 1.4;
  transition: all 0.3s ease;
}

.message-item.unread .message-title {
  color: #1890ff;
  font-weight: 800;
  text-shadow: 0 1px 2px rgba(24, 144, 255, 0.2);
}

.message-time {
  font-size: 13px;
  color: #64748b;
  flex-shrink: 0;
  white-space: nowrap;
  padding: 6px 12px;
  border-radius: 8px;
  font-weight: 500;
  background: linear-gradient(135deg, #f1f5f9 0%, #e2e8f0 100%);
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
}

.message-item:hover .message-time {
  background: linear-gradient(135deg, #e2e8f0 0%, #cbd5e1 100%);
}

.message-body {
  font-size: 15px;
  color: #475569;
  line-height: 1.7;
  word-wrap: break-word;
  word-break: break-word;
  margin-bottom: 12px;
  padding: 12px 0;
  border-bottom: 1px solid #f1f5f9;
  transition: all 0.3s ease;
}

.message-item:hover .message-body {
  border-bottom-color: #e2e8f0;
}

/* 发送方信息样式 */
.message-sender {
  font-size: 13px;
  color: #64748b;
  margin-top: 8px;
  padding-top: 8px;
  border-top: 1px solid #f1f5f9;
  font-style: italic;
  transition: all 0.3s ease;
}

.message-item:hover .message-sender {
  border-top-color: #e2e8f0;
}

/* 高校资料上传样式 */
.file-upload-section {
  margin-top: 16px;
}

.upload-area {
  margin-bottom: 24px;
  border: 2px dashed #dcdfe6;
  border-radius: 8px;
  padding: 24px;
  text-align: center;
  background-color: #fafafa;
  transition: all 0.3s ease;
}

.upload-area:hover {
  border-color: #ff7800;
  background-color: #f5f5f5;
}

.upload-tip {
  font-size: 12px;
  color: #999;
  margin-top: 8px;
}

.file-list {
  border: 1px solid #e8e8e8;
  border-radius: 8px;
  padding: 16px;
  background-color: #fafafa;
}

.file-list-title {
  font-weight: 600;
  margin-bottom: 12px;
  color: #333;
}

.file-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px;
  border: 1px solid #e8e8e8;
  border-radius: 6px;
  margin-bottom: 8px;
  background-color: white;
  transition: all 0.3s ease;
}

.file-item:hover {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border-color: #ff7800;
}

.file-info {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
}

.file-icon {
  font-size: 24px;
  color: #ff7800;
}

.file-details {
  display: flex;
  flex-direction: column;
}

.file-name {
  font-weight: 500;
  color: #333;
  margin-bottom: 4px;
}

.file-size {
  font-size: 12px;
  color: #999;
}

.file-actions {
  display: flex;
  gap: 8px;
}

/* 提交按钮样式 */
.submit-section {
  margin-top: 24px;
  padding-top: 16px;
  border-top: 1px solid #e8e8e8;
  text-align: center;
}

.submit-btn {
  padding: 12px 32px;
  font-size: 16px;
  font-weight: 600;
}

.submit-tip {
  font-size: 12px;
  color: #999;
  margin-top: 8px;
}

/* 响应式调整 */
@media (max-width: 768px) {
  .batch-actions-bar {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
    padding: 12px;
  }

  .batch-actions-left {
    width: 100%;
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .batch-actions-right {
    width: 100%;
    flex-direction: column;
    gap: 8px;
  }

  .batch-actions-right .el-button {
    width: 100%;
  }

  .batch-actions {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .selected-count {
    margin-left: 0;
  }

  .message-actions {
    flex-direction: column;
    width: 100%;
    min-width: auto;
    opacity: 1;
    margin-top: 12px;
    align-items: stretch;
  }

  .action-buttons {
    flex-direction: column;
    width: 100%;
  }

  .action-buttons .el-button {
    width: 100%;
  }

  .review-buttons {
    flex-direction: column;
    width: 100%;
  }

  .message-item {
    flex-direction: column;
    gap: 12px;
    padding: 16px;
  }

  .message-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .message-title {
    white-space: normal;
    text-overflow: clip;
  }

  .message-time {
    align-self: flex-end;
  }

  .message-checkbox {
    align-self: flex-start;
  }

  .message-icon {
    align-self: center;
  }
}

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
  border-radius: 50%;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  cursor: pointer;
  transition: all 0.3s ease;
  gap: 10px;
}

.avatar {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  object-fit: cover;
}

.avatar-uploader {
  cursor: pointer;
  display: inline-block;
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
  max-width: 1500px;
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
  background-color: #fff5f0;
  color: #FF7800;
  border-left-color: #FF7800;
  font-weight: 500;
}

.menu-item.disabled {
  cursor: not-allowed;
  opacity: 0.5;
  pointer-events: none;
}

.menu-item.disabled:hover {
  background-color: transparent;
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
  border-radius: 50%;
  padding: 1px;
  font-size: 12px;
  min-width: 21px;
  min-height: 21px;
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

/* 管理模块容器样式 */
.management-section {
  padding: 20px;
  background-color: #fff;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

/* 个人资料表单 */
.info-card {
  max-width: 800px;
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

.header-actions {
  display: flex;
  align-items: center;
  gap: 12px;
}

.quick-import-btn {
  background-color: #67c23a;
  border-color: #67c23a;
  color: white;
}

.quick-import-btn:hover {
  background-color: #5daf34;
  border-color: #5daf34;
}

.auth-status-btn {
  background-color: #e6a23c;
  border-color: #e6a23c;
  color: white;
}

.auth-status-btn:hover {
  background-color: #cf9236;
  border-color: #cf9236;
}

.auth-status-btn.verified {
  background-color: #67c23a;
  border-color: #67c23a;
}

.auth-status-btn.verified:hover {
  background-color: #5daf34;
  border-color: #5daf34;
}

.edit-btn {
  display: flex;
  align-items: center;
  gap: 6px;
}

/* 查看模式样式 */
.info-display {
  max-width: 1200px;
}

.university-overview {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.college-header {
  display: flex;
  align-items: center;
  gap: 32px;
  padding: 32px;
  background: #f8f9fa;
  border-bottom: 1px solid #e5e5e5;
}

.college-logo-section {
  flex-shrink: 0;
}

.logo-container {
  width: 120px;
  height: 120px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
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

.college-title-section {
  flex: 1;
}

.college-name {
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
  position: relative;
}

/* 按钮区域样式 - 右上端 */
.detail-actions {
  position: absolute;
  top: 32px;
  right: 32px;
  display: flex;
  gap: 12px;
  align-items: center;
  z-index: 10;
}

.detail-section {
  margin-bottom: 32px;
}

.detail-section:last-child {
  margin-bottom: 0;
}

.college-details {
  padding: 32px 20px 24px 20px;
}

.college-meta {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  justify-content: center;
}

.detail-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 25px;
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
  padding: 8px 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.detail-item:hover {
  background-color: #f8f9fa;
  border-color: #e9ecef;
  transform: translateY(-1px);
}

.detail-item:active {
  background-color: #e9ecef;
  transform: translateY(0);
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
  min-height: 24px;
}

.detail-edit {
  width: 100%;
}

.detail-edit .el-input {
  width: 100%;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 6px 10px;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.meta-item:hover {
  background-color: #f8f9fa;
  border-color: #e9ecef;
}

.meta-label {
  font-size: 14px;
  color: #666;
  font-weight: 600;
}

.meta-value {
  font-size: 14px;
  color: #333;
  min-width: 60px;
  min-height: 20px;
}

.meta-edit {
  flex: 1;
}

.meta-edit .el-input {
  width: 100%;
}

/* 校徽预览区域（悬停显示更多按钮） */
.badge-preview {
  position: relative;
  display: inline-block;
  transition: transform 0.3s ease;
}

.badge-preview:hover {
  transform: scale(1.02);
}

.preview-circle {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  overflow: hidden;
  background: #fff;
  border: 2px solid #e5e5e5;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s ease;
}

.badge-preview:hover .preview-circle {
  border-color: #FF7800;
  box-shadow: 0 4px 16px rgba(255, 120, 0, 0.2);
}

.more-button-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 120px;
  height: 120px;
  display: flex;
  align-items: center;
  justify-content: center;
  background-color: rgba(0, 0, 0, 0.5);
  border-radius: 50%;
  opacity: 0;
  transform: scale(0.8);
  transition: all 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
  pointer-events: none;
}

.badge-preview:hover .more-button-overlay {
  opacity: 1;
  transform: scale(1);
  pointer-events: auto;
}

.more-button {
  background-color: #FF7800;
  border-color: #FF7800;
  color: white;
  border-radius: 20px;
  padding: 8px 16px;
  font-size: 12px;
  pointer-events: auto;
  transform: translateY(10px);
  opacity: 0;
  transition: all 0.3s cubic-bezier(0.34, 1.56, 0.64, 1) 0.1s;
}

.badge-preview:hover .more-button {
  transform: translateY(0);
  opacity: 1;
}

.more-button:hover {
  background-color: #e66a00;
  border-color: #e66a00;
  transform: translateY(-2px) scale(1.05);
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.3);
}

.college-name-display {
  cursor: pointer;
  padding: 12px 16px;
  border-radius: 8px;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.college-name-display:hover {
  background-color: #f8f9fa;
  border-color: #e9ecef;
}

.name-edit {
  width: 100%;
}

.name-edit .el-input {
  width: 100%;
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
  margin: 0 auto;
}

.form-row {
  display: flex;
  gap: 80px;
  margin-bottom: 50px;
  justify-content: flex-start;
}

.form-group {
  flex: 1;
  display: flex;
  align-items: center;
  gap: 8px;
}

.form-group.full-width {
  flex: 0 0 100%;
}

.form-label {
  flex-shrink: 0;
  width: 80px;
  font-weight: 800;
  color: #333333;
  text-align: left;
}

.form-group .el-input {
  flex: 1;
  min-width: 200px;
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
  height: 3px;
  background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
  transform: scaleX(0);
  transition: transform 0.4s ease;
}

.stat-item:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
  border-color: #e2e8f0;
}

.stat-item:hover::before {
  transform: scaleX(1);
}

.stat-item.active {
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  border-color: #1890ff;
  box-shadow: 0 8px 25px rgba(24, 144, 255, 0.15);
}

.stat-item.active::before {
  background: linear-gradient(90deg, #1890ff 0%, #36cfc9 100%);
  transform: scaleX(1);
}

.stat-item.active .stat-label {
  color: #1890ff;
  font-weight: 600;
}

.stat-item.active .stat-value {
  color: #1890ff;
  text-shadow: 0 2px 4px rgba(24, 144, 255, 0.2);
}

.stat-label {
  font-size: 14px;
  color: #64748b;
  font-weight: 500;
  letter-spacing: 0.5px;
}

.stat-value {
  font-size: 28px;
  font-weight: 700;
  line-height: 1;
  transition: all 0.3s ease;
}

.stat-value.unread {
  color: #ff4d4f;
}

.stat-value.important {
  color: #e6a23c;
}

.stat-value.total {
  color: #1890ff;
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-value.ongoing {
  color: #67C23A;
}

.stat-value.reservations {
  color: #FF7800;
}

.stat-value.processed {
  color: #10b981;
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-value.unprocessed {
  color: #ef4444;
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-value.rejected {
  color: #f59e0b;
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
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
  margin: 0;
  font-size: 18px;
  font-weight: 500;
  line-height: 1.6;
  color: #475569;
}

/* 编辑模式校徽和高校名称区域 */
.university-header-edit {
  display: flex;
  align-items: flex-start;
  gap: 40px;
  margin-bottom: 32px;
  padding: 24px;
  background: #f8f9fa;
  border-radius: 12px;
  max-width: 1600px;
  margin-left: auto;
  margin-right: auto;
}

.badge-preview-section {
  flex-shrink: 0;
}

.badge-preview-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
}

.badge-preview {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
}

.badge-preview-circle {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  background: #fff;
  border: 2px solid #e5e5e5;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.badge-image {
  width: 100%;
  height: 100%;
  object-fit: contain;
}

.badge-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #999;
  padding: 20px;
}

.badge-placeholder .el-icon {
  font-size: 32px;
}

.badge-placeholder span {
  font-size: 14px;
  text-align: center;
}

.badge-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  justify-content: center;
}

.import-action {
  margin-top: 8px;
}

.import-btn {
  width: 100%;
  min-width: 120px;
}

.university-name-section {
  flex: 1;
  min-width: 300px;
}

.university-name-section .form-group {
  margin-bottom: 0;
}

.university-name-section .form-label {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 12px;
}

.university-name-section .el-input {
  width: 100%;
}

.college-name-display {
  display: flex;
  align-items: center;
  gap: 16px;
}

.college-name-display h2 {
  margin: 0;
  font-size: 32px;
  font-weight: 700;
  color: #333;
  line-height: 1.2;
  padding: 0;
  min-height: 120px;
  display: flex;
  align-items: center;
}

.college-name-display .auth-btn {
  margin: 0;
  white-space: nowrap;
}

.bottom-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  margin-top: 24px;
  padding-top: 16px;
  border-top: 1px solid #f0f0f0;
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

/* Element Plus Select 组件橙色主题 - 全局样式 */
:deep(.el-select) {
  --el-select-input-focus-border-color: #FF7800 !important;
}

:deep(.el-select .el-input__wrapper) {
  &:hover {
    border-color: #FFB366 !important;
  }

  &.is-focus {
    border-color: #FF7800 !important;
    box-shadow: 0 0 0 1px #FF7800 inset !important;
  }
}

:deep(.el-select .el-input__suffix) {
  color: #FF7800 !important;
}

:deep(.el-select .el-input__suffix .el-icon) {
  color: #FF7800 !important;
}

:deep(.el-select-dropdown) {
  border: 1px solid #FF7800 !important;
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.15) !important;
}

:deep(.el-select-dropdown__item) {
  &:hover {
    background-color: #fff5f0 !important;
    color: #FF7800 !important;
  }

  &.selected {
    background-color: #fff2e8 !important;
    color: #FF7800 !important;
    font-weight: 600 !important;
  }

  &.is-selected {
    background-color: #fff2e8 !important;
    color: #FF7800 !important;
    font-weight: 600 !important;
  }
}

/* 字段变更提示样式 */
.meta-item.changed {
  border-left: 4px solid #ff4d4f !important;
  background-color: #fff2f0 !important;
  padding-left: 12px;
  margin-left: -4px;
}

.detail-item.changed {
  border: 2px solid #ff4d4f !important;
  background-color: #fff2f0 !important;
  border-radius: 8px;
  padding: 8px 12px;
  transition: all 0.3s ease;
}

.detail-item.changed .detail-label {
  color: #ff4d4f;
  font-weight: 600;
}

.detail-item.changed .detail-value {
  color: #ff4d4f;
  font-weight: 500;
}

/* 编辑状态下的变更提示 */
.detail-edit.changed .el-input__wrapper {
  border-color: #ff4d4f !important;
  box-shadow: 0 0 0 1px #ff4d4f inset !important;
}

.meta-edit.changed .el-input__wrapper {
  border-color: #ff4d4f !important;
  box-shadow: 0 0 0 1px #ff4d4f inset !important;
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

  .college-header {
    flex-direction: column;
    gap: 20px;
    padding: 24px 20px;
    text-align: center;
  }

  .college-name {
    font-size: 24px;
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

  .messages-stats {
    flex-direction: column;
    gap: 16px;
  }

  .action-buttons {
    flex-direction: column;
    gap: 8px;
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

/* 回复功能样式 */
.reply-action {
  margin-left: 8px;
}

.reply-btn {
  color: #409eff !important;
}

.reply-btn:hover {
  color: #66b1ff !important;
}

/* 回复对话框样式 */
.reply-dialog-content {
  padding: 16px 0;
}

.original-message {
  margin-bottom: 20px;
  padding: 16px;
  background-color: #f8f9fa;
  border-radius: 6px;
  border-left: 4px solid #409eff;
}

.original-message h4 {
  margin: 0 0 12px 0;
  color: #333;
  font-size: 14px;
  font-weight: 600;
}

.message-preview p {
  margin: 4px 0;
  font-size: 13px;
  line-height: 1.4;
}

.message-preview strong {
  color: #666;
  min-width: 50px;
  display: inline-block;
}

.reply-input {
  margin-top: 16px;
}

/* 响应式调整 */
@media (max-width: 768px) {
  .reply-action {
    margin-left: 4px;
  }
  
  .reply-dialog-content {
    padding: 12px 0;
  }
  
  .original-message {
    padding: 12px;
  }
}

/* 校徽上传弹窗样式 */
.badge-upload-dialog {
  text-align: center;
}

.preview-section {
  margin-bottom: 24px;
}

.preview-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 12px;
}

.preview-container {
  display: flex;
  justify-content: center;
  align-items: center;
  width: 200px;
  height: 200px;
  border: 2px dashed #e5e5e5;
  border-radius: 50%;
  background-color: #fafafa;
  transition: border-color 0.3s ease;
  margin: 0 auto;
}

.preview-container:hover {
  border-color: #FF7800;
}

img.preview-image {
  width: 190px;
  height: 190px;
  border-radius: 50%;
  border: 3px solid #FF7800;
  object-fit: cover;
}

.preview-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #999;
}

.preview-placeholder .el-icon {
  font-size: 48px;
}

.upload-section {
  margin-bottom: 24px;
}

.upload-tip {
  font-size: 14px;
  color: #999;
  margin-bottom: 16px;
}

.upload-actions {
  display: flex;
  justify-content: center;
  gap: 12px;
}

/* 当前校徽显示区域 */
.current-badge-display {
  display: flex;
  align-items: center;
  gap: 20px;
  margin-bottom: 20px;
}

.badge-preview {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  border: 1px solid #dcdfe6;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  background-color: #f5f5f5;
}

.badge-preview img {
  width: 100%;
  height: 100%;
  object-fit: contain;
}

.badge-actions {
  display: flex;
  gap: 12px;
}

/* 响应式调整 */
@media (max-width: 768px) {
  .preview-image img {
    width: 250px;
    height: 250px;
  }
  
  .upload-actions {
    flex-direction: column;
  }
  
  .current-badge-display {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
  }
}

@media (max-width: 480px) {
  .preview-image img {
    width: 200px;
    height: 200px;
  }
}



/* 校徽弹窗样式 */
.badge-dialog-content {
  padding: 20px 0;
}

.current-badge-section {
  margin-bottom: 30px;
}

.current-badge-section h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 16px;
}

.current-badge-display {
  display: flex;
  align-items: center;
  gap: 20px;
}

.upload-section {
  border-top: 1px solid #e8e8e8;
  padding-top: 20px;
}

.upload-section h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 16px;
}

.upload-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.upload-preview {
  display: flex;
  align-items: center;
  gap: 20px;
}

.preview-image {
  width: 120px;
  height: 120px;
  border: 1px solid #dcdfe6;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  background-color: #f5f5f5;
}

.preview-image img {
  width: 100%;
  height: 100%;
  object-fit: contain;
}

.upload-info {
  flex: 1;
}

.upload-info p {
  margin: 4px 0;
  font-size: 14px;
  color: #666;
}

.upload-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.upload-tips {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #67c23a;
  background-color: #f0f9ff;
  padding: 8px 12px;
  border-radius: 4px;
  border-left: 4px solid #67c23a;
}

.file-size {
  color: #999;
}

/* 账户设置页面样式 */
.settings-section {
  width: 100%;
}

.setting-card {
  background: white;
  border-radius: 8px;
  padding: 24px;
  margin-bottom: 20px;
  border: 1px solid #E5E5E5;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  width: 100%;
  box-sizing: border-box;
}

.setting-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
}

.setting-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 18px;
  font-weight: 600;
  color: #333;
}

.setting-title .el-icon {
  color: #FF7800;
}

.setting-status {
  display: flex;
  align-items: center;
  gap: 12px;
}

.phone-number {
  color: #28a745;
  font-weight: 500;
}

.not-bound {
  color: #dc3545;
  font-style: italic;
}

.setting-description {
  color: #6c757d;
  font-size: 14px;
  line-height: 1.5;
}

/* 第三方绑定样式 */
.third-party-bindings {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.binding-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px;
  background: white;
  border-radius: 6px;
  border: 1px solid #dee2e6;
}

.binding-info {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 16px;
  font-weight: 500;
}

.binding-icon {
  font-size: 24px;
}

.binding-icon.wechat {
  color: #07c160;
}

.binding-icon.alipay {
  color: #1677ff;
}

.binding-icon.github {
  color: #333;
}

/* 贡献统计样式 */
.contribution-stats {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  margin-bottom: 24px;
}

.stat-item {
  text-align: center;
  padding: 20px;
  background: white;
  border-radius: 8px;
  border: 1px solid #e9ecef;
}

.stat-value {
  font-size: 32px;
  font-weight: bold;
  color: #FF7800;
  margin-bottom: 8px;
}

.stat-label {
  font-size: 14px;
  color: #6c757d;
}

/* 动态时间线样式 */
.activity-timeline {
  margin-top: 24px;
}

.timeline-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 16px;
  padding-bottom: 8px;
  border-bottom: 2px solid #FF7800;
}

.empty-activities {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  color: #6c757d;
}

.empty-activities .el-icon {
  font-size: 48px;
  margin-bottom: 12px;
  opacity: 0.5;
}

.activities-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.activity-item {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px;
  background: white;
  border-radius: 6px;
  border: 1px solid #e9ecef;
  transition: all 0.3s ease;
}

.activity-item:hover {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  transform: translateY(-1px);
}

.activity-icon {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f8f9fa;
  border-radius: 50%;
  color: #FF7800;
}

.activity-content {
  flex: 1;
}

.activity-title {
  font-size: 14px;
  font-weight: 500;
  color: #333;
  margin-bottom: 4px;
}

.activity-time {
  font-size: 12px;
  color: #6c757d;
}

/* 验证码输入容器 */
.code-input-container {
  display: flex;
  align-items: center;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .contribution-stats {
    grid-template-columns: 1fr;
    gap: 12px;
  }
  
  .setting-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }
  
  .binding-item {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }
  
  .code-input-container {
    flex-direction: column;
    gap: 10px;
  }
  
  .code-input-container .el-button {
    width: 100%;
    margin-left: 0 !important;
  }
}
</style>