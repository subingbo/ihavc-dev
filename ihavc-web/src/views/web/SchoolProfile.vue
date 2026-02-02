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
              <span>{{ schoolInfo.name || '中学用户' }}</span>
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
                :class="{ active: activeMenu === 'stream-manage', disabled: userPermission !== '1' }"
                @click="handleMenuClick('stream-manage')"
            >
              <el-icon><VideoCamera /></el-icon>
              <span>在线咨询管理</span>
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
            <!-- 中学资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <!-- 直接编辑模式 -->
              <div class="info-display">
                <div class="school-overview">
                  <!-- 校徽展示和上传 -->
                  <div class="school-header">
                    <div class="school-logo-section">
                      <div class="logo-container">
                        <div class="badge-preview" @mouseenter="showMoreButton = true" @mouseleave="showMoreButton = false">
                          <div class="preview-circle">
                            <img
                                v-if="schoolInfo.logo"
                                :src="schoolInfo.logo"
                                alt="校徽"
                                class="school-logo"
                            />
                            <div v-else class="logo-placeholder">
                              <el-icon><School /></el-icon>
                              <span>暂无校徽</span>
                            </div>
                          </div>
                          <!-- 更多按钮（悬停显示） -->
                          <div v-if="showMoreButton" class="more-button-overlay">
                            <el-button 
                              type="primary" 
                              class="more-button"
                              @click="openUploadDialog"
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
                    <div class="school-title-section">
                      <div class="school-name-display">
                        <h2>{{ schoolInfo.name || userStore.username || '中学用户' }}</h2>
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
                      <div class="school-meta">
                        <div class="meta-item" :class="{ changed: changedFields.has('code') }" @click="startEditing('code')">
                          <span class="meta-label">学校代码：</span>
                          <span class="meta-value" v-if="editingField !== 'code'">{{ schoolInfo.code || '暂无' }}</span>
                          <div class="meta-edit" :class="{ changed: changedFields.has('code') }" v-else>
                            <el-input
                                v-model="schoolInfo.code"
                                placeholder="请输入学校代码"
                                clearable
                                @blur="saveField('code')"
                                @keyup.enter="saveField('code')"
                            />
                          </div>
                        </div>
                        <div class="meta-item" :class="{ changed: changedFields.has('region') }" @click="startEditing('region')">
                          <span class="meta-label">所在地区：</span>
                          <span class="meta-value" v-if="editingField !== 'region'">{{ schoolInfo.region || '暂无' }}</span>
                          <div class="meta-edit" :class="{ changed: changedFields.has('region') }" v-else>
                            <el-input
                                v-model="schoolInfo.region"
                                placeholder="请输入所在地区"
                                clearable
                                @blur="saveField('region')"
                                @keyup.enter="saveField('region')"
                            />
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="school-details">
                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Phone /></el-icon>
                        联系信息
                      </h4>
                      <div class="detail-content">
                        <div class="detail-grid">
                          <div class="detail-item" :class="{ changed: changedFields.has('contactPerson') }" @click="startEditing('contactPerson')">
                            <label class="detail-label">联系人</label>
                            <div class="detail-value" v-if="editingField !== 'contactPerson'">{{ schoolInfo.contactPerson || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('contactPerson') }" v-else>
                              <el-input
                                  v-model="schoolInfo.contactPerson"
                                  placeholder="请输入联系人姓名"
                                  clearable
                                  @blur="saveField('contactPerson')"
                                  @keyup.enter="saveField('contactPerson')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('phone') }" @click="startEditing('phone')">
                            <label class="detail-label">联系电话</label>
                            <div class="detail-value" v-if="editingField !== 'phone'">{{ schoolInfo.phone || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('phone') }" v-else>
                              <el-input
                                  v-model="schoolInfo.phone"
                                  placeholder="请输入联系电话"
                                  clearable
                                  @blur="saveField('phone')"
                                  @keyup.enter="saveField('phone')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('email') }" @click="startEditing('email')">
                            <label class="detail-label">邮箱</label>
                            <div class="detail-value" v-if="editingField !== 'email'">{{ schoolInfo.email || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('email') }" v-else>
                              <el-input
                                  v-model="schoolInfo.email"
                                  placeholder="请输入邮箱"
                                  clearable
                                  @blur="saveField('email')"
                                  @keyup.enter="saveField('email')"
                              />
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><InfoFilled /></el-icon>
                        学校简介
                      </h4>
                      <div class="detail-content">
                        <div class="detail-item full-width" :class="{ changed: changedFields.has('description') }" @click="startEditing('description')">
                          <label class="detail-label">学校简介</label>
                          <div class="detail-value" v-if="editingField !== 'description'">{{ schoolInfo.description || '暂无学校简介...' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('description') }" v-else>
                            <el-input
                                v-model="schoolInfo.description"
                                type="textarea"
                                :rows="3"
                                placeholder="请输入学校简介"
                                clearable
                                @blur="saveField('description')"
                                @keyup.enter="saveField('description')"
                            />
                          </div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><ChatDotRound /></el-icon>
                        毕业生情况
                      </h4>
                      <div class="detail-content">
                        <div class="detail-item full-width" :class="{ changed: changedFields.has('graduates') }" @click="startEditing('graduates')">
                          <label class="detail-label">毕业生情况</label>
                          <div class="detail-value" v-if="editingField !== 'graduates'">{{ schoolInfo.graduates || '暂无毕业生情况信息...' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('graduates') }" v-else>
                            <el-input
                                v-model="schoolInfo.graduates"
                                type="textarea"
                                :rows="3"
                                placeholder="请输入毕业生情况"
                                clearable
                                @blur="saveField('graduates')"
                                @keyup.enter="saveField('graduates')"
                            />
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
              
          

                <!-- 中学认证资料上传 -->
                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Document /></el-icon>
                        中学认证资料上传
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
                  </div>
                  
                  <!-- 右下角按钮区域 -->
                  <div class="bottom-actions">
                    <el-button
                        type="primary"
                        @click="handleImport"
                        class="quick-import-btn"
                    >
                      <el-icon><Upload /></el-icon>
                      一键导入
                    </el-button>
                    
                    <el-button
                        type="primary"
                        @click="handleSaveAll"
                        class="save-all-btn"
                    >
                      <el-icon><Check /></el-icon>
                      提交
                    </el-button>
                  </div>
                </div>
              </div>

              <div v-if="activeMenu === 'messages'"
              class="messages-section">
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
                  <span class="stat-label">不予处理消息</span>
                  <span class="stat-value rejected">{{ rejectedCount }}</span>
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

                  <!-- 操作按钮区域 -->
                  <div class="message-actions">
                    <!-- 左侧：标记已读/未读按钮 -->
                    <div class="action-left">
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
                    </div>

                    <!-- 中间：审核按钮（仅对特定类型的未读消息显示） -->
                    <div class="action-center">
                      <!-- 大学报名中学宣讲会类型的审核按钮 -->
                      <template v-if="!message.read && message.type === '大学报名中学宣讲会'">
                        <el-button
                            type="success"
                            size="small"
                            @click="approveSignUp(message)"
                            class="approve-btn"
                        >
                          同意
                        </el-button>
                        <el-button
                            type="danger"
                            size="small"
                            @click="rejectSignUp(message)"
                            class="reject-btn"
                        >
                          不同意
                        </el-button>
                      </template>

                      <!-- 邀请类型的审核按钮 -->
                      <template v-if="!message.read && message.type === '邀请'">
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
                      </template>
                    </div>

                    <!-- 右侧：回复和删除按钮 -->
                    <div class="action-right">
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
                </div>
                </el-checkbox-group>
              </div>
            </div>

            <!-- 回复对话框 -->
            <el-dialog
                v-model="replyDialogVisible"
                title="回复消息"
                width="500px"
                :before-close="cancelReply"
            >
              <div class="reply-dialog">
                <div class="original-message">
                  <h4>原消息：</h4>
                  <p>{{ currentReplyMessage?.content }}</p>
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

            <!-- 拒绝原因对话框 -->
            <el-dialog
                v-model="rejectDialogVisible"
                title="拒绝申请"
                width="500px"
                :before-close="cancelReject"
            >
              <div class="reject-dialog">
                <div class="reject-info">
                  <p class="reject-tip">请填写拒绝原因：</p>
                  <el-input
                      v-model="rejectReason"
                      type="textarea"
                      :rows="4"
                      placeholder="请输入拒绝原因..."
                      maxlength="500"
                      show-word-limit
                  />
                </div>
              </div>
              <template #footer>
                <span class="dialog-footer">
                  <el-button @click="cancelReject">取消</el-button>
                  <el-button type="danger" @click="confirmRejectSignUp" :disabled="!rejectReason.trim()">
                    确认拒绝
                  </el-button>
                </span>
              </template>
            </el-dialog>

            <!-- 直播管理 -->
            <div v-if="activeMenu === 'stream-manage'" class="stream-manage-section">
              <SchoolStreamManage />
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
                    <span v-if="schoolInfo.phone" class="phone-number">{{ schoolInfo.phone }}</span>
                    <span v-else class="not-bound">未绑定</span>
                    <el-button type="primary" @click="showChangePhone = true">{{ schoolInfo.phone ? '更换' : '绑定' }}</el-button>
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
    </div>

    <!-- 更改密码弹窗 -->
    <el-dialog
      v-model="showChangePassword"
      title="更改密码"
      width="500px"
      :before-close="() => showChangePassword = false"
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
      :title="schoolInfo.phone ? '更换手机号' : '绑定手机号'"
      width="500px"
      :before-close="() => showChangePhone = false"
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
            />
            <el-button 
              type="primary" 
              @click="sendVerificationCode"
              :disabled="codeCountdown > 0"
              style="margin-left: 10px;"
            >
              {{ codeCountdown > 0 ? `${codeCountdown}秒后重试` : '获取验证码' }}
            </el-button>
          </div>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="showChangePhone = false">取消</el-button>
          <el-button type="primary" @click="submitPhoneChange">确认{{ schoolInfo.phone ? '更换' : '绑定' }}</el-button>
        </span>
      </template>
    </el-dialog>

    <!-- 校徽上传弹窗 -->
  <div>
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

    <!-- 文件预览组件 -->
    <MaterialPreview ref="materialPreviewRef" />
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed, watch } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  User,
  ChatDotRound,
  Clock,
  InfoFilled,
  Bell,
  CircleCheck,
  CircleClose,
  Edit,
  VideoCamera,
  Document,
  Picture,
  Plus,
  Setting,
  Lock,
  Phone,
  Link,
  Message,
  Coin,
  Monitor,
  Microphone,
  Star,
  Delete,
  RefreshRight,
  Close,
  Calendar,
  View,
  Location,
  DataAnalysis,
  School,
  Upload,
  Check,
  Refresh,
  SuccessFilled,
  WarningFilled,
  More
} from '@element-plus/icons-vue'
import MaterialPreview from '@/components/MaterialPreview.vue'
import useUserStore from '@/store/modules/user'
import SchoolStreamManage from '@/views/web/SchoolStreamManage.vue'
import { addCertification, listCertification } from '../../api/system/certification'
import { getSchool, getSchoolWithLectures, updateSchool, uploadBadge, updateBadge, deleteBadge, uploadBadgeWithToken, updateBadgeWithToken, deleteBadgeWithToken } from '@/api/system/school'
import { listMessage, markAsRead, delMessage, updateMessage, batchDelMessage } from '@/api/system/message.js'
import { updateUserPwd, updateUserProfile } from '@/api/system/user.js'
import { getUniversityLecturesBySchool, reviewSignUp } from '@/api/system/lecture.js'
import { getToken } from '@/utils/auth'

// 导入JSON数据（作为备用数据）
import schoolProfileData from '@/data/middleschool-data/schoolProfileData.json'
import {getPermissionById} from "../../api/system/user.js";

// 用户认证状态 0-未认证 1-已认证 2-审核中
const userPermission = ref(0)
// 当前激活的菜单
const activeMenu = ref('profile')

// 编辑状态
const isEditing = ref(false)

// 备份中学信息，用于取消编辑时恢复
const schoolInfoBackup = ref({})

// 用户存储
const userStore = useUserStore()

// 中学信息 - 从API获取数据
const schoolInfo = reactive({})

// 是否有未保存的更改
const hasUnsavedChanges = ref(false)
// 跟踪字段的原始值，用于检测变更
const originalFieldValues = ref({})
// 跟踪哪些字段有未保存的变更
const changedFields = ref(new Set())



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

// 获取中学信息
const fetchSchoolInfo = async () => {
  try {
    console.log('开始获取中学信息...')

    // 检查是否有中学ID
    if (!userStore.schoolId) {
      console.log('用户没有关联的中学ID')
      // 如果没有中学ID，使用备用数据
      Object.assign(schoolInfo, schoolProfileData.schoolInfo)
      return
    }

    // 调用中学信息及宣讲会列表API接口
    const response = await getSchoolWithLectures(userStore.schoolId)
    console.log('中学信息API响应:', response)

    // 处理响应数据
    if (response && response.data) {
      // 新接口返回结构: { school: {...}, lectures: [...] }
      const schoolData = response.data.school || response.data
      // 将API返回的数据合并到schoolInfo中
      Object.assign(schoolInfo, schoolData)
      console.log('成功获取中学信息:', schoolInfo.name)
    } else {
      console.log('未获取到中学信息，使用备用数据')
      Object.assign(schoolInfo, schoolProfileData.schoolInfo)
    }
  } catch (error) {
    console.error('获取中学信息失败:', error)
    ElMessage.error('获取中学信息失败，使用备用数据')
    Object.assign(schoolInfo, schoolProfileData.schoolInfo)
  }
}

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

// 消息数据 - 从API获取
const messages = ref([])

// 消息相关状态变量
const selectedMessages = ref([])
const replyDialogVisible = ref(false)
const currentReplyMessage = ref(null)
const replyContent = ref('')

// 拒绝原因弹窗相关状态
const rejectDialogVisible = ref(false)
const currentRejectMessage = ref(null)
const rejectReason = ref('')

// 获取消息数据
const fetchMessages = async () => {
  try {
    console.log('开始获取消息数据...')
    
    // 获取当前用户信息
    const currentUser = userStore.username || userStore.name
    const currentSchool = schoolInfo.name

    console.log('当前用户信息:', {
      userName: currentUser,
      schoolName: currentSchool,
      schoolInfoName: schoolInfo.name
    })

    // 构建查询参数 - 添加用户名和中学名过滤
    const queryParams = {
      userId: userStore.id,
      userType: 'school',
      userName: currentUser,
      schoolName: currentSchool,
      toDept: '2', // 接收用户类型：2中学
      toName: currentUser,
      toSchool: currentSchool
    }

    console.log('消息API请求参数:', queryParams)
    
    // 调用消息API接口
    const response = await listMessage(queryParams)
    console.log('消息API响应:', response)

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
        liveId: message.liveId,
        startTime: message.startTime,
        endTime: message.endTime
      }))

      console.log('成功获取消息数量:', messages.value.length)
      console.log('消息列表:', messages.value)
    } else {
      messages.value = []
      console.log('未获取到消息数据, response:', response)
    }

    // 获取高校报名的咨询会信息（auditStatus为"1"的未通过申请）
    try {
      if (userStore.schoolId) {
        console.log('开始获取高校报名咨询会信息...')
        const lectureResponse = await getUniversityLecturesBySchool(userStore.schoolId)
        console.log('高校报名咨询会API响应:', lectureResponse)

        if (lectureResponse && lectureResponse.code === 200 && lectureResponse.rows) {
          // 筛选auditStatus为"1"的数据（高校申请报名未通过）
          const rejectedLectures = lectureResponse.rows.filter(item => item.auditStatus === '1')

          console.log('筛选出未通过的高校报名申请:', rejectedLectures.length)

          // 将这些数据转换为消息格式并添加到messages列表
          const lectureMessages = rejectedLectures.map(lecture => ({
            id: `lecture_${lecture.id}`, // 使用前缀区分消息类型
            title: `${lecture.universityName} 申请报名您的咨询会`,
            content: `直播标题：${lecture.liveTitle}\n直播主题：${lecture.liveTopic}\n申请时间：${lecture.createTime}`,
            time: lecture.createTime,
            type: '大学报名中学宣讲会',
            read: false, // 默认未读
            important: false,
            handleStatus: '0',
            fromUser: lecture.universityName,
            toName: currentUser,
            lectureId: lecture.lectureId,
            liveTitle: lecture.liveTitle,
            universityId: lecture.universityId,
            universityName: lecture.universityName,
            startTime: lecture.startTime,
            endTime: lecture.endTime,
            auditStatus: lecture.auditStatus,
            originalData: lecture // 保存原始数据用于后续处理
          }))

          // 合并消息列表
          messages.value = [...messages.value, ...lectureMessages]
          console.log('合并后的消息列表:', messages.value)
        }
      }
    } catch (lectureError) {
      console.error('获取高校报名咨询会信息失败:', lectureError)
      // 不影响主消息列表的显示，仅记录错误
    }
  } catch (error) {
    console.error('获取消息失败:', error)
    ElMessage.error('获取消息失败，请稍后重试')
    messages.value = []
  }
}

// 消息过滤状态
const messageFilter = ref('all') // 'all', 'processed', 'unprocessed', 'rejected'

// 校徽上传相关状态
const showBadgeDialog = ref(false)
const fileInput = ref(null)
const tempFile = ref(null)

// 弹窗相关
const dialogTempFile = ref(null)
const dialogFileInput = ref(null)
const dialogPreviewUrl = ref('')

// 更多按钮显示状态
const showMoreButton = ref(false)

// 当前编辑的字段
const editingField = ref('')

// 中学资料上传相关
const uploadedFiles = ref([])

// 一键导入功能
const handleImport = () => {
  ElMessageBox.confirm('确定要导入默认中学资料吗？这将覆盖除学校名称外的所有设置', '一键导入', {
    confirmButtonText: '确定导入',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    // 保存当前学校名称
    const currentName = schoolInfo.name
    // 导入默认数据（但不覆盖学校名称）
    Object.assign(schoolInfo, schoolProfileData.schoolInfo)
    // 恢复学校名称
    schoolInfo.name = currentName
    // 标记有未保存的更改
    hasUnsavedChanges.value = true
    ElMessage.success('中学资料导入成功（学校名称保持不变）')
  }).catch(() => {
    ElMessage.info('已取消导入操作')
  })
}

// 全部保存功能
const handleSaveAll = async () => {
  try {
    console.log('开始保存中学资料...')

    // 保存所有当前编辑的字段
    if (editingField.value) {
      await saveField(editingField.value)
    }
    
    // 保存到本地存储 - 这是关键，确保用户能看到变更
    const savedData = {
      ...schoolInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('schoolInfo', JSON.stringify(savedData))

    // 检查是否有中学ID
    if (!userStore.schoolId) {
      ElMessage.warning('未关联中学ID，无法保存到服务器，但已保存到本地')
      return
    }
    
    // 调用API保存中学信息
    const apiData = {
      id: userStore.schoolId,
      name: schoolInfo.name || '',
      code: schoolInfo.code || '',
      region: schoolInfo.region || '',
      contactPerson: schoolInfo.contactPerson || '',
      phone: schoolInfo.phone || '',
      email: schoolInfo.email || '',
      description: schoolInfo.description || '',
      graduates: schoolInfo.graduates || '',
      logo: schoolInfo.logo || '',
      verified: schoolInfo.verified || false
    }
    
    try {
      const response = await updateSchool(apiData)
      console.log('保存中学信息API响应:', response)

      // 响应处理
      const isSuccess = 
        (response.data && (response.data.code === 200 || response.data.success)) ||
        (response.code === 200 || response.success) ||
        response.status === 200
      
      if (isSuccess) {
        ElMessage.success('所有资料已保存成功')
        hasUnsavedChanges.value = false
      } else {
        ElMessage.warning('保存到本地成功，但服务器同步可能失败')
      }
    } catch (error) {
      console.log('服务器同步失败，使用本地模式:', error)
      ElMessage.success('所有资料已保存成功（本地模式）')
    }
  } catch (error) {
    console.error('保存中学信息失败:', error)
    ElMessage.error('保存失败，请检查网络连接')
  }
}

// 认证状态切换
const toggleVerification = () => {
  if (userPermission.value === '1') {
    // 已认证状态，显示认证信息
    ElMessage.info('您的学校资料已通过认证')
  } else {
    // 未认证状态，点击前往认证
    ElMessageBox.confirm('您的学校资料尚未认证，是否立即完成认证？', '认证提示', {
      confirmButtonText: '立即认证',
      cancelButtonText: '暂不认证',
      type: 'warning'
    }).then(() => {
      // 这里应该调用后端API进行认证，暂时模拟认证成功
      ElMessage.success('认证申请已提交，请等待管理员审核')
    }).catch(() => {
      ElMessage.info('您可以选择稍后认证')
    })
  }
}

// 校徽上传相关函数

// 打开上传弹窗
const openUploadDialog = () => {
  showBadgeDialog.value = true
}

// 关闭上传弹窗
const closeUploadDialog = () => {
  showBadgeDialog.value = false
  tempFile.value = null
}

// 触发文件选择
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

// 处理文件选择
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
    schoolInfo.previewLogo = blobUrl
    schoolInfo.logo = blobUrl

    // 提供明确的用户反馈
    ElMessage.success('图片已选择并显示预览')
    console.log('预览URL生成:', blobUrl)
  } catch (error) {
    console.error('图片预览生成失败:', error)
    ElMessage.error('图片预览失败，请重试')
  }
}

// 处理弹窗重置
const handleDialogReset = () => {
  tempFile.value = null
  if (fileInput.value) {
    fileInput.value.value = ''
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
    console.log('弹窗图片已选择:', file.name)
  } catch (error) {
    console.error('弹窗图片选择失败:', error)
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

    console.log('开始保存校徽文件:', dialogTempFile.value.name)

    // 获取中学ID
    const schoolId = schoolInfo.id || 1

    let apiResult
    if (schoolInfo.logo) {
      // 更新校徽 - 使用包含 token 认证的请求
      console.log('尝试更新校徽到服务器...')
      apiResult = await updateBadgeWithToken(schoolId, dialogTempFile.value, token)
    } else {
      // 新增校徽 - 使用包含 token 认证的请求
      console.log('尝试上传新校徽到服务器...')
      apiResult = await uploadBadgeWithToken(dialogTempFile.value, schoolId, token)
    }
    
    // 检查API响应结果
    console.log('API响应:', apiResult)
    if (apiResult && (apiResult.code === 200 || apiResult.success)) {
      console.log('数据库更新成功')
      ElMessage.success('校徽已成功保存到数据库')
    } else {
      console.log('API调用成功但数据库可能未更新:', apiResult)
      ElMessage.warning('校徽已保存到本地，但数据库同步可能失败')
    }

    // 更新本地数据
    const blobUrl = URL.createObjectURL(dialogTempFile.value)
    schoolInfo.logo = blobUrl
    schoolInfo.previewLogo = blobUrl

    // 保存到本地存储
    const savedData = {
      ...schoolInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('schoolInfo', JSON.stringify(savedData))

    // 清理弹窗预览URL避免内存泄漏
    if (dialogPreviewUrl.value) {
      URL.revokeObjectURL(dialogPreviewUrl.value)
      dialogPreviewUrl.value = ''
      console.log('弹窗预览URL已清理')
    }

    // 重置弹窗状态
    dialogTempFile.value = null
    showBadgeDialog.value = false

    console.log('校徽保存完成，弹窗已关闭')
  } catch (error) {
    console.error('校徽处理失败:', error)
    ElMessage.error('校徽保存失败，请稍后重试')
  }
}

// 提交弹窗上传
const submitUpload = async () => {
  if (!tempFile.value) {
    ElMessage.warning('请先选择图片')
    return
  }

  try {
    // 显示上传中状态
    ElMessage.info('正在保存校徽，请稍候...')

    console.log('开始保存校徽文件:', tempFile.value.name)

    // 检查 token 是否有效
    const token = getToken()
    if (!token) {
      ElMessage.error('请先登录系统获取有效的 token')
      return
    }

    // 直接使用预览URL作为logo URL（模拟环境下）
    schoolInfo.logo = schoolInfo.previewLogo

    // 保存到本地存储 - 这是关键，确保用户能看到变更
    const savedData = {
      ...schoolInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('schoolInfo', JSON.stringify(savedData))

    // 获取中学ID
    const schoolId = schoolInfo.id || 1

    // 尝试调用后端API（但无论成功失败都保持本地更新）
    try {
      
      if (schoolInfo.logo) {
        // 更新校徽 - 使用包含 token 认证的请求
        console.log('尝试更新校徽到服务器...')
        const apiResult = await updateBadgeWithToken(schoolId, tempFile.value, token)
        console.log('API响应:', apiResult)
        if (apiResult && (apiResult.code === 200 || apiResult.success)) {
          console.log('数据库更新成功')
        } else {
          console.log('API调用成功但数据库可能未更新:', apiResult)
        }
      } else {
        // 新增校徽 - 使用包含 token 认证的请求
        console.log('尝试上传新校徽到服务器...')
        const apiResult = await uploadBadgeWithToken(tempFile.value, schoolId, token)
        console.log('API响应:', apiResult)
        if (apiResult && (apiResult.code === 200 || apiResult.success)) {
          console.log('数据库更新成功')
        } else {
          console.log('API调用成功但数据库可能未更新:', apiResult)
        }
      }
    } catch (apiError) {
      console.log('服务器同步失败，使用本地模式:', apiError)
    }

    // 成功提示
    ElMessage.success('校徽已成功保存')

    // 清理预览URL避免内存泄漏
    if (schoolInfo.previewLogo) {
      URL.revokeObjectURL(schoolInfo.previewLogo)
      schoolInfo.previewLogo = null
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

// 删除校徽
const removeLogo = async () => {
  ElMessageBox.confirm('确定要删除校徽吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      // 获取中学ID
      const schoolId = schoolInfo.id || 1
      
      // 获取token
      const token = getToken()
      
      // 使用包含 token 认证的删除请求
      console.log('尝试删除校徽...')
      const apiResult = await deleteBadgeWithToken(schoolId, token)
      console.log('API响应:', apiResult)
      
      if (apiResult && (apiResult.code === 200 || apiResult.success)) {
        schoolInfo.logo = ''
        ElMessage.success('校徽删除成功')
        console.log('数据库删除成功')
      } else {
        ElMessage.error('校徽删除失败，请稍后重试')
        console.log('API调用失败:', apiResult)
      }
    } catch (error) {
      console.error('删除校徽失败:', error)
      ElMessage.error('校徽删除失败，请稍后重试')
    }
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

// 文件上传前的验证
const beforeFileUpload = (file) => {
  const allowedTypes = ['application/pdf', 'image/jpeg', 'image/jpg', 'image/png']
  const isLt10M = file.size / 1024 / 1024 < 10
  
  if (!allowedTypes.includes(file.type)) {
    ElMessage.error('只能上传PDF、JPG、JPEG、PNG格式的文件!')
    return false
  }
  
  if (!isLt10M) {
    ElMessage.error('文件大小不能超过 10MB!')
    return false
  }
  
  return true
}

// 处理文件上传
const handleFileUpload = (options) => {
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
  // ElMessage.success(`文件 "${file.name}" 上传成功!`)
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
    ElMessage.info('取消删除')
  })
}

// 密码验证规则
const passwordRules = {
  currentPassword: [
    { required: true, message: '请输入当前密码', trigger: 'blur' },
    { min: 6, message: '密码长度至少6位', trigger: 'blur' }
  ],
  newPassword: [
    { required: true, message: '请输入新密码', trigger: 'blur' },
    { min: 6, message: '密码长度至少6位', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, message: '请确认新密码', trigger: 'blur' },
    { 
      validator: (rule, value, callback) => {
        if (value !== passwordForm.newPassword) {
          callback(new Error('两次输入的密码不一致'))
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
    { 
      pattern: /^1[3-9]\d{9}$/, 
      message: '请输入正确的手机号格式', 
      trigger: 'blur' 
    }
  ],
  code: [
    { required: true, message: '请输入验证码', trigger: 'blur' },
    { pattern: /^\d{6}$/, message: '验证码必须为6位数字', trigger: 'blur' }
  ]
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

// 提交认证资料文件（支持多文件上传）
const submitFiles = async () => {
  if (uploadedFiles.value.length === 0) {
    ElMessage.warning('请先上传文件再提交!')
    return
  }
  
  // 检查是否已登录
  if (!userStore.token) {
    ElMessage.warning('请先登录后再提交认证资料!')
    return
  }
  
  try {
    // 显示上传中状态
    // ElMessage.info('正在提交认证资料，请稍候...')
    
    console.log('开始提交认证资料文件，数量:', uploadedFiles.value.length)
    
    // 准备文件数组
    const files = uploadedFiles.value.map(file => file.file)
    
    // 调用认证资料上传API（多文件上传）
    const response = await addCertification(
      files, // 文件对象数组
      0, // messageId设置为null
      userStore.username || '', // 上传用户
      userStore.id || 0, // 上传用户ID
      '1' // 接收用户类型：1中学
    )
    
    // 检查API响应结果
    console.log('认证资料上传API响应:', response)
    if (response && (response.code === 200 || response.success)) {
      console.log('认证资料上传成功:', response)
      ElMessage.success(`成功提交 ${uploadedFiles.value.length} 个认证资料文件!`)
      
      // 提交成功后清空文件列表
      uploadedFiles.value = []
      
      // 更新用户权限状态为待审核（2）
      // try {
      //   const updateResult = await updateUserProfile({ permission: '2' })
      //   if (updateResult && (updateResult.code === 200 || updateResult.success)) {
      //     console.log('用户权限状态更新成功:', updateResult)
      //     // 更新用户存储中的权限状态
      //     userStore.setPermission('2')
      //     ElMessage.success('认证资料已提交，请等待管理员审核')
      //   } else {
      //     console.log('用户权限状态更新失败:', updateResult)
      //     ElMessage.warning('认证资料提交成功，但权限状态更新失败，请联系管理员')
      //   }
      // } catch (updateError) {
      //   console.error('更新用户权限状态时出错:', updateError)
      //   ElMessage.warning('认证资料提交成功，但权限状态更新失败，请联系管理员')
      // }
    } else {
      console.log('认证资料上传失败:', response)
      ElMessage.error('文件提交失败，请重试!')
    }
    
  } catch (error) {
    console.error('提交认证资料失败:', error)
    ElMessage.error('提交失败，请重试!')
  }
}

// 菜单点击处理
const handleMenuClick = (menuName) => {
  // 需要认证的菜单项
  const authRequiredMenus = ['stream-manage']
    if (authRequiredMenus.includes(menuName) && userPermission.value !== '1') {
      ElMessage.warning('请先完成学校认证才能使用此功能')
    return
  }

  activeMenu.value = menuName
}

// 判断消息是否为需要处理的消息类型
const isProcessableMessage = (message) => {
  // 需要处理的消息类型：邀请、大学报名中学宣讲会等需要用户操作的消息
  const processableTypes = ['邀请', '大学报名中学宣讲会']
  return processableTypes.includes(message.type)
}

// 判断消息是否已经被处理（同意/拒绝）
const isMessageProcessed = (message) => {
  // 如果消息有processed属性且为true，或者有handleStatus且不为空，说明已经被处理
  return message.processed === true || (message.handleStatus && message.handleStatus !== '')
}

// 计算属性
const unreadCount = computed(() => messages.value.filter(msg => !msg.read).length)

// 重要消息统计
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

// 不予处理消息数量（拒绝状态）
const rejectedCount = computed(() => {
  return messages.value.filter(msg => msg.status === 'rejected').length
})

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
      return '暂无不予处理消息'
    default:
      return '暂无消息通知'
  }
})

// 批量操作按钮文本动态计算
const getBatchImportantText = computed(() => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  
  if (selectedImportantCount === 0) {
    return '标记为重要'
  } else if (selectedImportantCount === selectedMessages.value.length) {
    return '取消重要标记'
  } else {
    return '切换重要标记'
  }
})



// 消息处理方法

// 单个消息操作方法
const markMessageAsRead = async (messageId) => {
  try {
    const message = messages.value.find(msg => msg.id === messageId)
    if (!message) {
      ElMessage.error('未找到该消息')
      return
    }
    
    // 调用API更新消息状态为已读
    await updateMessage({
      messageId: messageId,
      status: '1' // 已读状态
    })
    
    // 更新本地状态
    message.read = true
    // ElMessage.success('消息已标记为已读') 
    
  } catch (error) {
    console.error('标记消息为已读失败:', error)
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
    console.error('标记消息为未读失败:', error)
    ElMessage.error('操作失败，请稍后重试')
  }
}

const approveMessage = async (messageId) => {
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
    console.error('处理消息失败:', error)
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
    console.error('处理消息失败:', error)
    ElMessage.error('处理消息失败，请稍后重试')
  }
}

// 同意大学报名中学宣讲会
const approveSignUp = async (message) => {
  try {
    if (!message) {
      ElMessage.error('未找到该消息')
      return
    }

    // 直接使用消息中的 liveId
    if (!message.liveId) {
      ElMessage.error('无法获取直播间ID')
      return
    }

    // 调用审核接口
    const reviewData = {
      liveId: message.liveId,
      approved: true // 同意
    }

    console.log('同意报名申请，审核数据:', reviewData)

    const response = await reviewSignUp(reviewData)
    console.log('审核API响应:', response)

    if (response && response.code === 200) {
      // 标记消息为已读且已处理
      await markMessageAsRead(message.id)
      // 更新本地状态
      const msg = messages.value.find(m => m.id === message.id)
      if (msg) {
        msg.processed = true
        msg.handleStatus = 'approved'
      }
      ElMessage.success('已同意该报名申请')
      // 刷新消息列表
      await fetchMessages()
    } else {
      ElMessage.error(response.msg || '审核失败，请稍后重试')
    }

  } catch (error) {
    console.error('处理消息失败:', error)
    ElMessage.error('处理消息失败，请稍后重试')
  }
}

// 不同意大学报名中学宣讲会
const rejectSignUp = (message) => {
  if (!message) {
    ElMessage.error('未找到该消息')
    return
  }

  // 保存当前消息并显示拒绝原因弹窗
  currentRejectMessage.value = message
  rejectReason.value = ''
  rejectDialogVisible.value = true
}

// 确认拒绝申请
const confirmRejectSignUp = async () => {
  try {
    if (!currentRejectMessage.value) {
      ElMessage.error('未找到该消息')
      return
    }

    if (!rejectReason.value.trim()) {
      ElMessage.warning('请填写拒绝原因')
      return
    }

    const message = currentRejectMessage.value

    // 直接使用消息中的 liveId
    if (!message.liveId) {
      ElMessage.error('无法获取直播间ID')
      return
    }

    // 调用审核接口
    const reviewData = {
      liveId: message.liveId,
      approved: false, // 拒绝
      reason: rejectReason.value.trim() // 拒绝原因
    }

    console.log('拒绝报名申请，审核数据:', reviewData)

    const response = await reviewSignUp(reviewData)
    console.log('审核API响应:', response)

    if (response && response.code === 200) {
      // 标记消息为已读且已处理
      await markMessageAsRead(message.id)
      // 更新本地状态
      const msg = messages.value.find(m => m.id === message.id)
      if (msg) {
        msg.processed = true
        msg.handleStatus = 'rejected'
      }
      ElMessage.success('已拒绝该报名申请')
      // 关闭弹窗
      rejectDialogVisible.value = false
      currentRejectMessage.value = null
      rejectReason.value = ''
      // 刷新消息列表
      await fetchMessages()
    } else {
      ElMessage.error(response.msg || '审核失败，请稍后重试')
    }

  } catch (error) {
    console.error('处理消息失败:', error)
    ElMessage.error('处理消息失败，请稍后重试')
  }
}

// 取消拒绝
const cancelReject = () => {
  rejectDialogVisible.value = false
  currentRejectMessage.value = null
  rejectReason.value = ''
}

const markAllAsRead = () => {
  // 过滤掉需要处理的消息
  const processableMessages = messages.value.filter(msg => isProcessableMessage(msg))
  const nonProcessableMessages = messages.value.filter(msg => !isProcessableMessage(msg))
  
  if (nonProcessableMessages.length === 0) {
    ElMessage.warning('没有可标记为已读的消息，所有消息都是需要处理的消息（如邀请、报名申请等）')
    return
  }
  
  // 只标记非需要处理的消息为已读
  nonProcessableMessages.forEach(msg => {
    userStore.markMessageAsRead(msg.id)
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
    userStore.markMessageAsUnread(msg.id)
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
      console.error('删除消息API调用失败:', error)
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
    userStore.clearAllMessages()
    ElMessage.success('所有消息已清空')
  })
}

// 批量操作方法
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

const batchMarkAsRead = () => {
  // 过滤掉需要处理的消息
  const processableMessages = selectedMessages.value.filter(messageId => {
    const message = messages.value.find(msg => msg.id === messageId)
    return message && isProcessableMessage(message)
  })
  
  // 如果选中的消息都是需要处理的消息，提示用户
  if (processableMessages.length === selectedMessages.value.length) {
    ElMessage.warning('需要处理的消息（如邀请、报名申请等）不能批量标记为已读，请通过同意/拒绝操作来处理')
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
  
  nonProcessableMessages.forEach(messageId => {
    userStore.markMessageAsRead(messageId)
  })
  
  // 如果有部分消息被跳过，显示提示
  if (processableMessages.length > 0) {
    ElMessage.success(`已标记 ${nonProcessableMessages.length} 条消息为已读，跳过了 ${processableMessages.length} 条需要处理的消息`)
  } else {
    ElMessage.success(`已标记 ${nonProcessableMessages.length} 条消息为已读`)
  }
  
  clearSelection()
}

const batchMarkAsUnread = () => {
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
  
  nonProcessedMessages.forEach(messageId => {
    userStore.markMessageAsUnread(messageId)
  })
  
  // 如果有部分消息被跳过，显示提示
  if (processedMessages.length > 0) {
    ElMessage.success(`已标记 ${nonProcessedMessages.length} 条消息为未读，跳过了 ${processedMessages.length} 条已处理的消息`)
  } else {
    ElMessage.success(`已标记 ${nonProcessedMessages.length} 条消息为未读`)
  }
  
  clearSelection()
}

const batchToggleImportant = () => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  
  const shouldMarkImportant = selectedImportantCount === 0
  
  selectedMessages.value.forEach(messageId => {
    const message = messages.value.find(msg => msg.id === messageId)
    if (message) {
      userStore.toggleMessageImportant(messageId)
    }
  })
  
  ElMessage.success(`已${shouldMarkImportant ? '标记' : '取消'} ${selectedMessages.value.length} 条消息为重要`)
  clearSelection()
}

const batchDeleteMessages = async () => {
  try {
    if (selectedMessages.value.length === 0) {
      ElMessage.warning('请选择要删除的消息')
      return
    }
    
    await ElMessageBox.confirm(`确定要删除选中的 ${selectedMessages.value.length} 条消息吗？`, '提示', {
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
    
    clearSelection()
  } catch (error) {
    if (error !== 'cancel') {
      console.error('批量删除消息失败:', error)
      ElMessage.error('批量删除失败，请稍后重试')
    }
  }
}

// 重要标记切换方法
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
      
      ElMessage.success(`消息已${message.important ? '标记' : '取消'}为重要`)
    }
  } catch (error) {
    console.error('切换重要标记失败:', error)
    ElMessage.error('操作失败，请稍后重试')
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
    console.error('密码修改失败:', error)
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
    schoolInfo.phone = phoneForm.phone
    ElMessage.success(schoolInfo.phone ? '手机号更换成功' : '手机号绑定成功')
    showChangePhone.value = false
    
    // 重置表单
    phoneForm.phone = ''
    phoneForm.code = ''
    codeCountdown.value = 0
  } catch (error) {
    console.error('手机号操作失败:', error)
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
  userStats.totalContributions = 12
  userStats.activeDays = 25
  userStats.reputation = 95
  
  // 模拟用户动态数据
  userActivities.value = [
    {
      id: 1,
      type: 'contribution',
      title: '完成了一次在线咨询',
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
      title: '回答了高校问题',
      time: '2024-01-14 16:45'
    },
    {
      id: 4,
      type: 'other',
      title: '更新了学校资料',
      time: '2024-01-14 10:20'
    }
  ]
}

// 在组件挂载时加载用户统计和动态数据
onMounted(() => {
  loadUserStatsAndActivities()
})

// 消息时间格式化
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
    console.error('时间格式化错误:', error)
    return timeString
  }
}

// 回复相关方法
const openReplyDialog = (message) => {
  currentReplyMessage.value = message
  replyContent.value = ''
  replyDialogVisible.value = true
}

const submitReply = () => {
  if (!replyContent.value.trim()) {
    ElMessage.warning('请输入回复内容')
    return
  }
  
  // 模拟回复发送
  ElMessage.success('回复发送成功')
  replyDialogVisible.value = false
  replyContent.value = ''
  currentReplyMessage.value = null
}

const cancelReply = () => {
  replyDialogVisible.value = false
  replyContent.value = ''
  currentReplyMessage.value = null
}

// 编辑状态管理

// 开始编辑字段
const startEditing = (fieldName) => {
  editingField.value = fieldName
  // 记录字段的原始值
  if (!originalFieldValues.value[fieldName]) {
    originalFieldValues.value[fieldName] = schoolInfo[fieldName] || ''
  }
}

// 取消编辑
const cancelEditing = () => {
  editingField.value = ''
}

// 检查字段是否有变更
const isFieldChanged = (fieldName) => {
  const currentValue = schoolInfo[fieldName] || ''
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

const saveProfile = async () => {
  try {
    console.log('开始保存中学资料...')

    // 保存到本地存储 - 这是关键，确保用户能看到变更
    const savedData = {
      ...schoolInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('schoolInfo', JSON.stringify(savedData))

    // 检查是否有中学ID
    if (!userStore.schoolId) {
      ElMessage.warning('未关联中学ID，无法保存到服务器，但已保存到本地')
      return
    }
    
    // 调用API保存中学信息
    const apiData = {
      id: userStore.schoolId,
      name: schoolInfo.name || '',
      code: schoolInfo.code || '',
      region: schoolInfo.region || '',
      contactPerson: schoolInfo.contactPerson || '',
      phone: schoolInfo.phone || '',
      email: schoolInfo.email || '',
      description: schoolInfo.description || '',
      graduates: schoolInfo.graduates || '',
      logo: schoolInfo.logo || '',
      verified: schoolInfo.verified || false
    }
    
    try {
      const response = await updateSchool(apiData)
      console.log('保存中学信息API响应:', response)

      // 响应处理
      const isSuccess = 
        (response.data && (response.data.code === 200 || response.data.success)) ||
        (response.code === 200 || response.success) ||
        response.status === 200
      
      if (isSuccess) {
        ElMessage.success('中学资料已成功保存')
        hasUnsavedChanges.value = false
        // 清除所有字段的变更状态
        changedFields.value.clear()
        // 重置原始值记录
        originalFieldValues.value = {}
      } else {
        ElMessage.warning('保存到本地成功，但服务器同步可能失败')
      }
    } catch (error) {
      console.log('服务器同步失败，使用本地模式:', error)
      ElMessage.success('中学资料已成功保存（本地模式）')
    }
  } catch (error) {
    console.error('保存中学信息失败:', error)
    ElMessage.error('保存失败，请检查网络连接')
  }
}

// 导航到直播管理页面
const navigateToStreamManage = () => {
  activeMenu.value = 'stream-manage'
  // 这里可以添加路由跳转逻辑，如果需要跳转到独立页面
  // router.push('/school-stream-manage')
}

// 直播管理相关状态
const selectedStatus = ref('all')
const streamStatusOptions = [
  { label: '即将开始', value: 'upcoming' },
  { label: '直播中', value: 'live' },
  { label: '已完成', value: 'completed' }
]

// 模拟直播数据
const mockStreams = ref([
  {
    id: 1,
    title: '2024年春季招生宣讲会',
    status: 'upcoming',
    startTime: '2024-03-15 14:00',
    speaker: '张校长',
    duration: 120,
    platform: '腾讯会议',
    description: '详细介绍我校2024年春季招生政策、专业设置和校园环境',
    thumbnail: '/stream1.jpg',
    viewCount: 0
  },
  {
    id: 2,
    title: '校园开放日直播',
    status: 'live',
    startTime: '2024-03-10 09:00',
    speaker: '李老师',
    duration: 180,
    platform: '抖音直播',
    description: '实时展示校园环境、教学设施和学生活动',
    thumbnail: '/stream2.jpg',
    viewCount: 156
  },
  {
    id: 3,
    title: '2023年秋季招生总结',
    status: 'completed',
    startTime: '2023-12-20 10:00',
    speaker: '王主任',
    duration: 90,
    platform: 'B站直播',
    description: '回顾2023年秋季招生情况，分享成功经验',
    thumbnail: '/stream3.jpg',
    viewCount: 234
  }
])

// 计算属性
const filteredStreams = computed(() => {
  if (selectedStatus.value === 'all') {
    return mockStreams.value
  }
  return mockStreams.value.filter(stream => stream.status === selectedStatus.value)
})

const stats = computed(() => {
  const upcoming = mockStreams.value.filter(s => s.status === 'upcoming').length
  const live = mockStreams.value.filter(s => s.status === 'live').length
  const completed = mockStreams.value.filter(s => s.status === 'completed').length
  const total = mockStreams.value.length
  
  return { upcoming, live, completed, total }
})

const hasActiveFilters = computed(() => {
  return selectedStatus.value !== 'all'
})

const activeFilters = computed(() => {
  const filters = []
  if (selectedStatus.value !== 'all') {
    const statusOption = streamStatusOptions.find(opt => opt.value === selectedStatus.value)
    if (statusOption) {
      filters.push({
        type: 'status',
        value: selectedStatus.value,
        text: `状态: ${statusOption.label}`
      })
    }
  }
  return filters
})

// 直播管理方法
const filterByStatus = (status) => {
  selectedStatus.value = status
}

const removeFilter = (type, value) => {
  if (type === 'status') {
    selectedStatus.value = 'all'
  }
}

const clearAllFilters = () => {
  selectedStatus.value = 'all'
}

const getStreamStatusText = (status) => {
  const statusMap = {
    upcoming: '即将开始',
    live: '直播中',
    completed: '已完成'
  }
  return statusMap[status] || status
}

const createStream = () => {
  ElMessage.info('创建宣讲会功能正在开发中...')
}

const refreshStreams = () => {
  ElMessage.success('直播列表已刷新')
}

const approveStream = (streamId) => {
  ElMessage.success(`已通过直播ID: ${streamId}`)
}

const rejectStream = (streamId) => {
  ElMessage.warning(`已拒绝直播ID: ${streamId}`)
}

// 创建新直播
const createNewStream = () => {
  ElMessage.info('创建新直播功能正在开发中...')
}

// 监听用户状态变化
watch(() => userStore.id, (newId, oldId) => {
  // 当用户ID发生变化时（用户切换），清理数据并重新获取
  if (newId && oldId && newId !== oldId) {
    console.log('检测到用户切换，清理数据并重新获取')
    
    // 清理本地存储的中学信息
    localStorage.removeItem('schoolInfo')
    
    // 重置中学信息
    Object.assign(schoolInfo, {})
    
    // 清空消息数据
    messages.value = []
    
    // 清空上传的文件
    uploadedFiles.value = []
    
    // 重新获取数据
    fetchSchoolInfo().then(() => {
      fetchMessages()
    })
  }
})

// 组件挂载
onMounted(() => {
  // 检查本地存储的数据是否属于当前用户
  const savedInfo = localStorage.getItem('schoolInfo')
  if (savedInfo) {
    try {
      const parsedInfo = JSON.parse(savedInfo)
      // 只有当本地存储的数据与当前用户相关时才使用
      if (parsedInfo.userId === userStore.id) {
        Object.assign(schoolInfo, parsedInfo)
      } else {
        // 不属于当前用户，清理本地存储
        localStorage.removeItem('schoolInfo')
      }
    } catch (error) {
      console.error('解析本地存储数据失败:', error)
      localStorage.removeItem('schoolInfo')
    }
  }
  
  // 获取中学信息，完成后获取消息数据
  fetchSchoolInfo().then(() => {
    fetchMessages()
  }).catch(error => {
    console.error('获取中学信息失败:', error)
    // 即使获取中学信息失败，也尝试获取消息数据
    fetchMessages()
  })
})

const getPermission = () => {
    getPermissionById(userStore.id).then(res => {
        userPermission.value = res.permission;
    }).catch(error => {
        console.error('获取认证状态失败:', error)
    })
};
getPermission();

</script>

<style scoped>

/* 页面基础样式 - 与UniversityProfile.vue完全一致 */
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

/* 操作按钮区域 */
.action-buttons {
  display: flex;
  gap: 12px;
  align-items: center;
}

.action-buttons .el-button {
  display: flex;
  align-items: center;
  gap: 6px;
  transition: all 0.3s ease;
}

.action-buttons .el-button:hover {
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
}

.action-buttons .auth-btn.el-button--success {
  background-color: #67C23A;
  border-color: #67C23A;
}

.action-buttons .auth-btn.el-button--success:hover {
  background-color: #5daf34;
  border-color: #5daf34;
}

.action-buttons .auth-btn.el-button--warning {
  background-color: #FF7800;
  border-color: #FF7800;
}

.action-buttons .auth-btn.el-button--warning:hover {
  background-color: #e66a00;
  border-color: #e66a00;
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

.school-overview {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.school-header {
  display: flex;
  align-items: center;
  gap: 32px;
  padding: 32px;
  background: #f8f9fa;
  border-bottom: 1px solid #e5e5e5;
}

.school-logo-section {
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

.school-logo {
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

.school-title-section {
  flex: 1;
}

.school-name-display {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 16px;
}

.school-name-display h2 {
  font-size: 28px;
  font-weight: 700;
  margin: 0;
  color: #333333;
}

.auth-btn {
  font-weight: 500;
}

.school-meta {
  display: flex;
  gap: 32px;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid transparent;
}

.meta-item:hover {
  background-color: #f8f9fa;
  border-color: #e9ecef;
  transform: translateY(-1px);
}

.meta-label {
  font-weight: 500;
  color: #666;
}

.meta-value {
  font-weight: 500;
  color: #333;
}

.meta-edit {
  min-width: 200px;
}

.meta-item:active {
  background-color: #e9ecef;
  transform: translateY(0);
}

.meta-label {
  font-size: 12px;
  opacity: 0.9;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  transition: color 0.3s ease;
}

.meta-value {
  font-size: 16px;
  font-weight: 600;
  min-height: 24px;
  transition: color 0.3s ease;
}

.meta-item:hover .meta-value {
  color: #FF7800;
}

/* 学校代码和地区编辑输入框样式 */
.meta-item .el-input {
  width: 100%;
}

.meta-item .el-input:hover {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

.meta-item .el-input:focus-within {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.2);
}

.school-details {
  padding: 32px;
}

.detail-section {
  margin-bottom: 32px;
}

.detail-section:last-child {
  margin-bottom: 0;
}

/* 联系信息头部样式 */
.contact-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 12px;
  border-bottom: 2px solid #f0f0f0;
}

.contact-actions {
  display: flex;
  gap: 12px;
  align-items: center;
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

/* 字段变更提示样式 - 与UniversityProfile.vue完全一致 */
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

/* 编辑输入框样式 */
.detail-edit {
  width: 100%;
  transition: all 0.3s ease;
}

.detail-edit .el-input {
  width: 50%;
  max-width: 500px;
}

.detail-edit .el-input:hover {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

.detail-edit .el-input:focus-within {
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.2);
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

.description-text {
  font-style: italic;
}

.graduates-text {
  background-color: #f0f7ff;
  border-left-color: #1890ff;
  font-style: italic;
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

/* 批量操作按钮区域 */
.batch-actions {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 16px;
  background-color: #f0f7ff;
  border: 1px solid #1890ff;
  border-radius: 8px;
}

.batch-actions .selected-count {
  font-size: 14px;
  color: #1890ff;
  font-weight: 500;
}

.single-actions {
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

.stat-value.important {
  color: #e6a23c;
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

.message-item::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.8) 0%, rgba(248, 250, 252, 0.6) 100%);
  opacity: 0;
  transition: opacity 0.3s ease;
  z-index: 0;
  pointer-events: none;
}

.message-item:hover {
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
  transform: translateY(-4px);
  border-color: #cbd5e1;
}

.message-item:hover::before {
  opacity: 1;
}

/* 消息选择框 */
.message-checkbox {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  flex-shrink: 0;
  position: relative;
  z-index: 1;
}

/* 消息项状态样式 */
.message-item.selected {
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  border-color: #1890ff;
  box-shadow: 0 4px 20px rgba(24, 144, 255, 0.1);
}

.message-item.important {
  border-left-color: #f59e0b;
  background: linear-gradient(135deg, #fff7e6 0%, #fffbeb 100%);
}

.message-item.selected.important {
  background: linear-gradient(135deg, #fff7e6 0%, #fffbeb 100%);
  border-color: #f59e0b;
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

.message-item.cooperation {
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
  z-index: 1;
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

.message-item.cooperation .message-icon {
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
  position: relative;
  z-index: 1;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
  gap: 12px;
}

/* 消息标题区域 */
.message-title-wrapper {
  display: flex;
  align-items: center;
}

.message-title {
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
  flex: 1;
  min-width: 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  line-height: 1.4;
}

.message-item.unread .message-title {
  color: #1890ff;
  font-weight: 700;
}

.message-time {
  font-size: 12px;
  color: #6b7280;
  flex-shrink: 0;
  white-space: nowrap;
  padding: 4px 8px;
  border-radius: 6px;
  font-weight: 500;
}

/* 时间容器样式 */
.message-time-container {
  display: flex;
  justify-content: flex-end;
  width: 100%;
  margin-top: 4px;
  padding-top: 4px;
  border-top: 1px solid #f0f0f0;
}

.message-body {
  font-size: 14px;
  color: #4b5563;
  line-height: 1.6;
  word-wrap: break-word;
  word-break: break-word;
  margin-bottom: 8px;
}

/* 发送方信息样式 */
.message-sender {
  font-size: 12px;
  color: #6b7280;
  margin-top: 4px;
  padding-top: 4px;
  border-top: 1px solid #f3f4f6;
}

/* 消息操作 */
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

/* 左侧区域：标记已读/未读 */
.action-left {
  display: flex;
  align-items: center;
}

/* 中间区域：审核按钮 */
.action-center {
  display: flex;
  align-items: center;
  gap: 8px;
}

/* 右侧区域：回复和删除 */
.action-right {
  display: flex;
  align-items: center;
  gap: 4px;
}

.action-buttons {
  display: flex;
  flex-direction: row;
  gap: 8px;
  align-items: center;
}

/* 回复按钮和删除按钮水平排列 */
.reply-action,
.delete-action {
  margin-top: 0;
}

.reply-btn {
  background-color: #1890ff;
  border-color: #1890ff;
  color: white;
}

.reply-btn:hover {
  background-color: #40a9ff;
  border-color: #40a9ff;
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

/* 回复对话框样式 */
.reply-dialog {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.original-message h4 {
  margin: 0 0 8px 0;
  font-size: 14px;
  color: #666;
}

.original-message p {
  margin: 0;
  padding: 12px;
  background-color: #f5f5f5;
  border-radius: 4px;
  font-size: 14px;
  line-height: 1.5;
}

.reply-input {
  margin-top: 8px;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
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

/* 分页样式 */
.pagination-nav {
  display: flex;
  justify-content: center;
  margin-top: 32px;
}

.pagination-list {
  display: inline-flex;
  align-items: center;
  list-style: none;
  margin: 0;
  padding: 0;
  gap: 8px;
}

.pagination-item {
  margin: 0;
}

.pagination-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 8px 12px;
  color: #3f3f46;
  background-color: #ffffff;
  border: none;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 400;
  text-decoration: none;
  cursor: pointer;
  transition: all 0.2s ease;
  min-height: 36px;
  min-width: 36px;
}

.pagination-button:hover:not(.disabled) {
  background-color: #e5e7eb;
}

.pagination-button.active {
  color: #ffffff;
  background-color: #ff6d00;
}

.pagination-button.disabled {
  color: #9ca3af;
  background-color: #f3f4f6;
  cursor: not-allowed;
  opacity: 0.6;
}

.pagination-ellipsis {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 8px 12px;
  color: #3f3f46;
  background: none;
  border: none;
  font-size: 14px;
  cursor: default;
  min-height: 36px;
  min-width: 36px;
}

/* 校徽相关样式 */
.logo-container {
  display: flex;
  align-items: flex-start;
  gap: 24px;
  margin-bottom: 24px;
}

.logo-preview {
  width: 120px;
  height: 120px;
  border-radius: 8px;
  border: 2px dashed #DCDFE6;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  background-color: #F8F9FA;
  flex-shrink: 0;
}

.logo-preview img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.logo-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #909399;
}

.logo-placeholder .el-icon {
  font-size: 32px;
  color: #C0C4CC;
}

.logo-placeholder span {
  font-size: 14px;
}

.logo-actions {
  display: flex;
  flex-direction: column;
  gap: 12px;
  flex: 1;
}

.logo-actions-row {
  display: flex;
  gap: 12px;
}

.logo-info {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.school-info-text {
  flex: 1;
}

/* 查看模式校徽和学校信息布局 */
.school-info-basic {
  display: flex;
  align-items: flex-start;
  gap: 24px;
  text-align: left;
}

.badge-preview-container {
  flex-shrink: 0;
}

/* 圆形预览框样式 */
.preview-circle {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  border: 2px dashed #DCDFE6;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  background-color: #F8F9FA;
  margin: 0 0 16px;
}

.preview-circle img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.preview-circle .el-icon {
  font-size: 48px;
  color: #C0C4CC;
}

/* 更多按钮样式 */
.badge-preview {
  position: relative;
  display: inline-block;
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
  transition: opacity 0.3s ease;
  pointer-events: none;
}

.badge-preview:hover .more-button-overlay {
  opacity: 1;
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
}

.more-button:hover {
  background-color: #e66a00;
  border-color: #e66a00;
}

/* 学校代码和地区信息底部样式 */
.school-meta-bottom {
  display: flex;
  justify-content: center;
  gap: 32px;
  flex-wrap: wrap;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #E5E5E5;
}

.school-meta-bottom .meta-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.school-meta-bottom .meta-label {
  font-size: 12px;
  opacity: 0.9;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  color: #666;
}

.school-meta-bottom .meta-value {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

/* 上传弹窗样式 */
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
  ine-height: 1.5;
}
  


.upload-requirements li {
  margin-bottom: 4px;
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

/* 中学资料上传样式 */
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
  border-bottom: 1px solid #f0f0f0;
}

.file-item:last-child {
  border-bottom: none;
}

.file-info {
  display: flex;
  align-items: center;
  gap: 12px;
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

/* 右下角按钮区域样式 */
.bottom-actions {
  margin-top: 32px;
  display: flex;
  justify-content: flex-end;
  gap: 16px;
  padding-top: 24px;
  border-top: 1px solid #e8e8e8;
}

.quick-import-btn,
.save-all-btn {
  padding: 12px 24px;
  font-size: 14px;
  font-weight: 600;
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

  .school-header {
    padding: 24px 20px;
  }

  .school-name {
    font-size: 24px;
  }

  .school-meta {
    gap: 20px;
  }

  .school-details {
    padding: 24px 20px;
  }

  .detail-section {
    margin-bottom: 24px;
  }

  .detail-content {
    gap: 12px;
  }

  .detail-text {
    padding: 16px;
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

  .message-actions {
    flex-direction: row;
    width: 100%;
    justify-content: flex-end;
  }

  .action-buttons {
    flex-direction: column;
    gap: 8px;
    width: 100%;
  }

  .action-buttons .el-button {
    width: 100%;
  }

  /* 移动端校徽样式适配 */
  .school-info-basic {
    flex-direction: column;
    align-items: center;
    gap: 16px;
    text-align: center;
  }

  .logo-container {
    flex-direction: column;
    align-items: center;
    gap: 16px;
  }

  .logo-preview {
    width: 100px;
    height: 100px;
  }

  .preview-circle {
    width: 100px;
    height: 100px;
  }

  .preview-circle .el-icon {
    font-size: 36px;
  }

  .logo-actions {
    width: 100%;
    align-items: center;
  }

  .logo-actions-row {
    flex-direction: column;
    width: 100%;
  }

  .logo-actions-row .el-button {
    width: 100%;
  }

  .preview-container {
    min-height: 150px;
    padding: 16px;
    max-width: 200px;
  }

  .preview-image img {
    max-width: 120px;
    max-height: 120px;
  }

  .preview-placeholder {
    min-height: 120px;
  }

  .preview-placeholder .el-icon {
    font-size: 36px;
  }

  .upload-actions {
    flex-direction: column;
    gap: 8px;
  }

  .upload-actions .el-button {
    width: 100%;
  }

  /* 移动端更多按钮样式适配 */
  .more-button-overlay {
    width: 100px;
    height: 100px;
  }
  
  .more-button {
    padding: 6px 12px;
    font-size: 11px;
  }

  .school-meta-bottom {
    flex-direction: column;
    gap: 16px;
    margin-top: 12px;
    padding-top: 12px;
  }

  .school-meta-bottom .meta-item {
    align-items: center;
  }

  .school-meta-bottom .meta-label {
    font-size: 11px;
  }

  .school-meta-bottom .meta-value {
    font-size: 14px;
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

  /* 小屏幕校徽样式适配 */
  .logo-preview {
    width: 80px;
    height: 80px;
  }

  .preview-circle {
    width: 80px;
    height: 80px;
  }

  .preview-circle .el-icon {
    font-size: 32px;
  }

  .preview-image {
    max-height: 120px;
  }

  .placeholder-text {
    font-size: 12px;
  }

  /* 小屏幕更多按钮样式适配 */
  .more-button-overlay {
    width: 80px;
    height: 80px;
  }
  
  .more-button {
    padding: 4px 8px;
    font-size: 10px;
    border-radius: 16px;
  }

  .school-meta-bottom {
    gap: 12px;
    margin-top: 8px;
    padding-top: 8px;
  }

  .school-meta-bottom .meta-label {
    font-size: 10px;
  }

  .school-meta-bottom .meta-value {
    font-size: 12px;
  }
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