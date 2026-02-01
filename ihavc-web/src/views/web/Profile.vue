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
              <span>{{ getProfileTitle() }}</span>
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
                :class="{ active: activeMenu === 'reservations' }"
                @click="activeMenu = 'reservations'"
            >
              <el-icon><VideoCamera /></el-icon>
              <span>直播预约</span>
            </div>
            <div
                class="menu-item"
                :class="{ active: activeMenu === 'lectures' }"
                @click="activeMenu = 'lectures'"
            >
              <el-icon><Microphone /></el-icon>
              <span>我的宣讲</span>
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
            <!-- 个人资料 -->
            <div v-if="activeMenu === 'profile'" class="profile-info">
              <div class="section-header">
                <h2 class="section-title">个人资料</h2>
                <div class="header-actions">
                  <!-- 认证状态按钮已移动到 user-details 区域 -->
                </div>
              </div>

              <!-- 直接编辑模式 -->
              <div class="info-display">
                <div class="user-overview">
                  <!-- 头像展示和上传 -->
                  <div class="user-header">
                    <div class="user-avatar-section">
                      <div class="avatar-container">
                        <div class="avatar-preview" @mouseenter="showMoreButton = true" @mouseleave="showMoreButton = false">
                          <div class="preview-circle">
                            <img
                                v-if="userInfo.avatar"
                                :src="userInfo.avatar"
                                alt="头像"
                                class="user-avatar"
                            />
                            <div v-else class="avatar-placeholder">
                              <el-icon><User /></el-icon>
                              <span>暂无头像</span>
                            </div>
                          </div>
                          <!-- 更多按钮（悬停显示） -->
                          <div v-if="showMoreButton" class="more-button-overlay">
                            <el-button 
                              type="primary" 
                              class="more-button"
                              @click="showAvatarDialog = true"
                            >
                              <el-icon><More /></el-icon>
                              更多
                            </el-button>
                          </div>
                          <input
                              type="file"
                              ref="avatarInput"
                              @change="handleAvatarSelect"
                              accept=".jpg,.jpeg,.png,.gif"
                              style="display: none"
                          />
                        </div>
                      </div>
                    </div>
                    <div class="user-title-section">
                      <div class="user-name-display">
                        <div class="name-edit-section" :class="{ changed: changedFields.has('name') }" @click="startEditing('name')">
                          <h2 v-if="editingField !== 'name'">{{ userInfo.name || getProfileTitle() }}</h2>
                          <div class="name-edit-input" :class="{ changed: changedFields.has('name') }" v-else>
                            <el-input
                                v-model="userInfo.name"
                                placeholder="请输入用户名"
                                clearable
                                @blur="saveField('name')"
                                @keyup.enter="saveField('name')"
                                size="large"
                                style="width: 300px; font-size: 28px; font-weight: 600;"
                            />
                          </div>
                        </div>
                        <el-button
                            v-if="!isEditing"
                            :type="authStatus === 'verified' ? 'success' : 'warning'"
                            @click="handleAuthStatus"
                            class="auth-btn"
                        >
                          <el-icon v-if="authStatus === 'verified'"><SuccessFilled /></el-icon>
                          <el-icon v-else><WarningFilled /></el-icon>
                          {{ authStatus === 'verified' ? '已认证' : '未认证' }}
                        </el-button>
                      </div>
                      <div class="user-meta">
                        <div class="meta-item" :class="{ changed: changedFields.has('identity') }" @click="startEditing('identity')">
                          <span class="meta-label">身份：</span>
                          <span class="meta-value" v-if="editingField !== 'identity'">{{ getIdentityLabel(userInfo.identity) || '暂无' }}</span>
                          <div class="meta-edit" :class="{ changed: changedFields.has('identity') }" v-else>
                            <el-select
                                v-model="userInfo.identity"
                                placeholder="请选择身份"
                                style="width: 100%"
                            >
                              <el-option
                                  v-for="item in identityOptions"
                                  :key="item.value"
                                  :label="item.label"
                                  :value="item.value"
                              />
                            </el-select>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                  
                  <div class="user-details">
                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><InfoFilled /></el-icon>
                        基本信息
                      </h4>
                      <div class="detail-content">
                        <div class="detail-grid">
                          <div class="detail-item" :class="{ changed: changedFields.has('name') }" @click="startEditing('name')">
                            <label class="detail-label">用户名</label>
                            <div class="detail-value" v-if="editingField !== 'name'">{{ userInfo.name || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('name') }" v-else>
                              <el-input
                                  v-model="userInfo.name"
                                  placeholder="请输入用户名"
                                  clearable
                                  @blur="saveField('name')"
                                  @keyup.enter="saveField('name')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('email') }" @click="startEditing('email')">
                            <label class="detail-label">邮箱</label>
                            <div class="detail-value" v-if="editingField !== 'email'">{{ userInfo.email || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('email') }" v-else>
                              <el-input
                                  v-model="userInfo.email"
                                  placeholder="请输入邮箱"
                                  clearable
                                  @blur="saveField('email')"
                                  @keyup.enter="saveField('email')"
                              />
                            </div>
                          </div>
                          <div class="detail-item" :class="{ changed: changedFields.has('phone') }" @click="startEditing('phone')">
                            <label class="detail-label">手机号码</label>
                            <div class="detail-value" v-if="editingField !== 'phone'">{{ userInfo.phone || '暂无' }}</div>
                            <div class="detail-edit" :class="{ changed: changedFields.has('phone') }" v-else>
                              <el-input
                                  v-model="userInfo.phone"
                                  placeholder="请输入手机号码"
                                  clearable
                                  @blur="saveField('phone')"
                                  @keyup.enter="saveField('phone')"
                              />
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <div class="detail-section">
                      <h4 class="detail-title">
                        <el-icon><Document /></el-icon>
                        个人简介
                      </h4>
                      <div class="detail-content">
                        <div class="detail-item full-width" :class="{ changed: changedFields.has('bio') }" @click="startEditing('bio')">
                          <label class="detail-label">个人简介</label>
                          <div class="detail-value" v-if="editingField !== 'bio'">{{ userInfo.bio || '这个人很懒，什么都没有留下...' }}</div>
                          <div class="detail-edit" :class="{ changed: changedFields.has('bio') }" v-else>
                            <el-input
                                v-model="userInfo.bio"
                                type="textarea"
                                :rows="4"
                                placeholder="请输入个人简介"
                                maxlength="200"
                                show-word-limit
                                @blur="saveField('bio')"
                                @keyup.enter="saveField('bio')"
                            />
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
                          @click="saveAllChanges"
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

              <!-- 批量操作按钮区域 -->
              <div v-if="isSelecting" class="batch-actions">
                <div class="batch-info">
                  <span class="selected-count">已选择 {{ selectedMessages.length }} 条消息</span>
                </div>
                <div class="batch-buttons">
                  <el-button
                      type="primary"
                      text
                      @click="handleBatchMarkAsRead"
                      :disabled="selectedMessages.length === 0"
                  >
                    标记已读
                  </el-button>
                  <el-button
                      type="primary"
                      text
                      @click="batchMarkAsUnread"
                      :disabled="selectedMessages.length === 0"
                  >
                    标记未读
                  </el-button>
                  <el-button
                      type="primary"
                      text
                      @click="batchToggleImportant"
                      :disabled="selectedMessages.length === 0"
                  >
                    {{ getBatchImportantText }}
                  </el-button>
                  <el-button
                      type="danger"
                      text
                      @click="batchDelete"
                      :disabled="selectedMessages.length === 0"
                  >
                    批量删除
                  </el-button>
                  <el-button text @click="clearSelection">取消选择</el-button>
                </div>
              </div>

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
                <div
                    v-else
                    v-for="message in filteredMessages"
                    :key="message.id"
                    class="message-item"
                    :class="{ 
                      unread: !message.read, 
                      important: message.important,
                      selected: selectedMessages.includes(message.id),
                      [message.type]: true 
                    }"
                >
                  <!-- 选择框 -->
                  <div class="message-checkbox">
                    <el-checkbox
                        v-model="selectedMessages"
                        :label="message.id"
                        @change="toggleMessageSelect"
                    />
                  </div>
                  
                  <div class="message-icon">
                    <el-icon>
                      <ChatDotRound v-if="message.type === '邀请'" />
                      <Bell v-else-if="message.type === '通知'" />
                      <Promotion v-else-if="message.type === '预约'" />
                      <Phone v-else-if="message.type === '沟通'" />
                      <InfoFilled v-else />
                    </el-icon>
                  </div>
                  
                  <div class="message-content" @click="handleMarkAsRead(message.id)">
                    <div class="message-header">
                      <div class="message-title-wrapper">
                        <!-- 重要标记图标 -->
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
                      <span class="message-time">{{ message.time }}</span>
                    </div>
                    <div class="message-body">
                      {{ message.content }}
                    </div>
                  </div>
                  
                  <!-- 操作按钮区域 - 悬停时显示 -->
                  <div class="message-actions">
                    <!-- 单个消息操作按钮 -->
                    <div class="action-buttons">
                      <el-button
                          v-if="!message.read"
                          type="success"
                          size="small"
                          @click="markMessageAsRead(message.id)"
                          class="read-btn"
                      >
                        标记已读
                      </el-button>
                      <el-button
                          v-else
                          type="info"
                          size="small"
                          @click="markAsUnread(message.id)"
                          class="unread-btn"
                      >
                        标记未读
                      </el-button>

                      <div v-if="!message.read && message.type === '邀请'" class="review-buttons">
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
                      <el-button
                          v-if="message.type === '沟通'"
                          type="primary"
                          size="small"
                          @click="openReplyDialog(message)"
                          class="reply-btn"
                      >
                        回复
                      </el-button>

                      <el-button
                          type="danger"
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
              
              <!-- 回复对话框 -->
              <el-dialog
                  v-model="replyDialogVisible"
                  title="回复消息"
                  width="500px"
                  class="reply-dialog"
              >
                <div class="original-message">
                  <h4>原消息内容：</h4>
                  <p>{{ currentReplyMessage?.content }}</p>
                </div>
                <div class="reply-input">
                  <el-input
                      v-model="replyContent"
                      type="textarea"
                      :rows="4"
                      placeholder="请输入回复内容"
                      maxlength="500"
                      show-word-limit
                  />
                </div>
                <template #footer>
                  <div class="dialog-footer">
                    <el-button @click="cancelReply">取消</el-button>
                    <el-button type="primary" @click="submitReply">发送回复</el-button>
                  </div>
                </template>
              </el-dialog>
            </div>

            <!-- 直播预约 -->
            <div v-if="activeMenu === 'reservations'" class="reservations-section">
              <h2 class="section-title">直播预约</h2>
              <div class="reservations-list">
                <div v-if="reservations.length === 0" class="empty-state">
                  <el-icon><VideoCamera /></el-icon>
                  <p>暂无直播预约</p>
                </div>
                <div
                    v-else
                    v-for="reservation in reservations"
                    :key="reservation.id"
                    class="reservation-card"
                >
                  <div class="reservation-info">
                    <h3 class="reservation-title">{{ reservation.title }}</h3>
                    <p class="reservation-time">
                      <el-icon><Clock /></el-icon>
                      {{ reservation.time }}
                    </p>
                    <p class="reservation-university">
                      <el-icon><School /></el-icon>
                      {{ reservation.university }}
                    </p>
                  </div>
                  <div class="reservation-actions">
                    <el-button type="primary" @click="enterLive(reservation.id)">进入直播</el-button>
                    <el-button @click="cancelReservation(reservation.id)">取消预约</el-button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 我的宣讲 -->
            <div v-if="activeMenu === 'lectures'" class="lectures-section">
              <h2 class="section-title">我的宣讲</h2>
              <div class="lectures-list">
                <div v-if="lectures.length === 0" class="empty-state">
                  <el-icon><Microphone /></el-icon>
                  <p>暂无宣讲记录</p>
                </div>
                <div
                    v-else
                    v-for="lecture in lectures"
                    :key="lecture.id"
                    class="lecture-card"
                >
                  <div class="lecture-info">
                    <h3 class="lecture-title">{{ lecture.title }}</h3>
                    <p class="lecture-time">
                      <el-icon><Clock /></el-icon>
                      {{ lecture.time }}
                    </p>
                    <p class="lecture-status" :class="lecture.status">
                      {{ getStatusText(lecture.status) }}
                    </p>
                  </div>
                  <div class="lecture-actions">
                    <el-button
                        v-if="lecture.status === 'upcoming'"
                        type="primary"
                        @click="editLecture(lecture.id)"
                    >
                      编辑
                    </el-button>
                    <el-button
                        v-if="lecture.status === 'upcoming'"
                        @click="cancelLecture(lecture.id)"
                    >
                      取消
                    </el-button>
                    <el-button
                        v-if="lecture.status === 'completed'"
                        @click="viewRecord(lecture.id)"
                    >
                      查看回放
                    </el-button>
                  </div>
                </div>
              </div>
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
                    <span v-if="userInfo.phone" class="phone-number">{{ userInfo.phone }}</span>
                    <span v-else class="not-bound">未绑定</span>
                    <el-button type="primary" @click="showChangePhone = true">{{ userInfo.phone ? '更换' : '绑定' }}</el-button>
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

              <!-- 贡献与动态 -->
              <div class="setting-card">
                <div class="setting-header">
                  <div class="setting-title">
                    <el-icon><Trophy /></el-icon>
                    <span>贡献与动态</span>
                  </div>
                </div>
                <div class="contribution-stats">
                  <div class="stat-item">
                    <div class="stat-value">{{ userStats.totalContributions || 0 }}</div>
                    <div class="stat-label">总贡献</div>
                  </div>
                  <div class="stat-item">
                    <div class="stat-value">{{ userStats.activeDays || 0 }}</div>
                    <div class="stat-label">活跃天数</div>
                  </div>
                  <div class="stat-item">
                    <div class="stat-value">{{ userStats.reputation || 0 }}</div>
                    <div class="stat-label">声望值</div>
                  </div>
                </div>
                <div class="activity-timeline">
                  <div class="timeline-title">最近动态</div>
                  <div v-if="userActivities.length === 0" class="empty-activities">
                    <el-icon><Refresh /></el-icon>
                    <span>暂无动态记录</span>
                  </div>
                  <div v-else class="activities-list">
                    <div 
                      v-for="activity in userActivities" 
                      :key="activity.id" 
                      class="activity-item"
                    >
                      <div class="activity-icon">
                        <el-icon>
                          <Trophy v-if="activity.type === 'contribution'" />
                          <Key v-else-if="activity.type === 'login'" />
                          <Refresh v-else />
                        </el-icon>
                      </div>
                      <div class="activity-content">
                        <div class="activity-title">{{ activity.title }}</div>
                        <div class="activity-time">{{ activity.time }}</div>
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

    <!-- 头像上传弹窗 -->
    <el-dialog
        v-model="showAvatarDialog"
        title="上传头像"
        width="500px"
        :close-on-click-modal="false"
    >
      <div class="avatar-upload-dialog">
        <!-- 图片预览区域 -->
        <div class="preview-section">
          <div class="preview-title">图片预览</div>
          <div class="preview-container">
            <div v-if="dialogPreviewUrl" class="preview-image">
              <img :src="dialogPreviewUrl" alt="头像预览" />
            </div>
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
              @click="triggerAvatarUpload"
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
          <el-button @click="closeAvatarDialog">取消</el-button>
          <el-button 
            type="primary" 
            @click="submitAvatarUpload" 
            :disabled="!dialogTempFile"
          >
            确认上传
          </el-button>
        </span>
      </template>
    </el-dialog>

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
        :title="userInfo.phone ? '更换手机号' : '绑定手机号'"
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
          <el-button type="primary" @click="submitPhoneChange">确认{{ userInfo.phone ? '更换' : '绑定' }}</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed, watch } from 'vue'
import { useRoute } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  User,
  ChatDotRound,
  VideoCamera,
  Microphone,
  Clock,
  School,
  InfoFilled,
  Bell,
  Edit,
  Star,
  Delete,
  More,
  SuccessFilled,
  WarningFilled,
  Document,
  Check,
  Upload,
  Setting,
  Lock,
  Phone,
  Link,
  Trophy,
  Refresh,
  Key,
  Message,
  Coin,
  Monitor
} from '@element-plus/icons-vue'

import useUserStore from '@/store/modules/user'
import { getUserProfile, updateUserProfile, uploadAvatar } from '@/api/system/profile.js'
import { listMessage, updateMessage, delMessage, batchDelMessage } from '@/api/system/message.js'
import { updateUserPwd } from '@/api/system/user.js'
import { getToken } from '@/utils/auth'

// 用户存储
const userStore = useUserStore()

// 当前激活的菜单
const activeMenu = ref('profile')

// 编辑状态管理
const editingField = ref('')

// 认证状态 - 默认为未认证
const authStatus = ref('unverified')

// 更多按钮显示状态
const showMoreButton = ref(false)

// 头像上传相关
const avatarInput = ref(null)
const showAvatarDialog = ref(false)
const dialogTempFile = ref(null)
const dialogPreviewUrl = ref('')
const dialogFileInput = ref(null)

// 用户信息
const userInfo = reactive({
  name: '',
  email: '',
  phone: '',
  identity: 'high_school_student',
  bio: '',
  avatar: ''
})

// 字段变更状态跟踪
const hasUnsavedChanges = ref(false)
const originalFieldValues = ref({})
const changedFields = ref(new Set())

// 身份选项
const identityOptions = [
  { value: 'high_school_student', label: '高中学生' },
  { value: 'junior_high_student', label: '初中学生' },
  { value: 'parent', label: '家长' },
  { value: 'teacher', label: '老师' }
]

// 开始编辑字段
const startEditing = (fieldName) => {
  editingField.value = fieldName
  // 记录字段的原始值
  if (!originalFieldValues.value[fieldName]) {
    originalFieldValues.value[fieldName] = userInfo[fieldName] || ''
  }
}

// 检查字段是否有变更
const isFieldChanged = (fieldName) => {
  const currentValue = userInfo[fieldName] || ''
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

// 获取用户信息
const fetchUserProfile = async () => {
  try {
    const response = await getUserProfile()
    console.log('用户信息API响应:', response)
    
    // 处理响应数据
    if (response && response.data) {
      // 将API返回的数据合并到userInfo中
      Object.assign(userInfo, response.data)
      console.log('成功获取用户信息:', userInfo.name)
    } else {
      console.log('未获取到用户信息，使用默认值')
    }
  } catch (error) {
    console.error('获取用户信息失败:', error)
    // 使用默认值
    userInfo.name = userStore.username || '用户昵称'
    userInfo.email = userStore.email || 'user@example.com'
    userInfo.phone = userStore.phone || '138****8888'
    userInfo.bio = '这个人很懒，什么都没有留下...'
    userInfo.avatar = 'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png'
  }
}

// 一键导入功能
const handleQuickImport = () => {
  ElMessage.info('一键导入功能开发中...')
  // 这里可以添加从外部系统导入用户信息的逻辑
}

// 提交所有更改
const saveAllChanges = async () => {
  try {
    console.log('开始保存用户资料...')
    
    // 保存到本地存储
    const savedData = {
      ...userInfo,
      userId: userStore.id, // 添加用户ID标识
      saveTime: new Date().toISOString() // 添加保存时间
    }
    localStorage.setItem('userInfo', JSON.stringify(savedData))
    
    // 调用API更新用户信息
    const response = await updateUserProfile(userInfo)
    
    // 检查响应结果
    const isSuccess = 
      (response.data && (response.data.code === 200 || response.data.success)) ||
      (response.code === 200 || response.success) ||
      response.status === 200
    
    if (isSuccess) {
      // 清除变更状态
      changedFields.value.clear()
      hasUnsavedChanges.value = false
      // 更新原始值记录
      Object.keys(userInfo).forEach(field => {
        originalFieldValues.value[field] = userInfo[field] || ''
      })
      
      ElMessage.success('用户资料已成功保存')
    } else {
      ElMessage.warning('用户资料已保存到本地，但服务器同步可能失败')
    }
  } catch (error) {
    console.error('保存用户资料失败:', error)
    ElMessage.success('用户资料已成功保存（本地模式）')
    // 即使服务器同步失败，也清除本地变更状态
    changedFields.value.clear()
    hasUnsavedChanges.value = false
    Object.keys(userInfo).forEach(field => {
      originalFieldValues.value[field] = userInfo[field] || ''
    })
  }
}

// 处理认证状态
const handleAuthStatus = () => {
  if (authStatus.value === 'unverified') {
    ElMessageBox.confirm('确定要申请认证吗？', '认证申请', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    }).then(() => {
      authStatus.value = 'pending'
      ElMessage.success('认证申请已提交，请等待审核')
    })
  } else if (authStatus.value === 'pending') {
    ElMessage.info('认证申请已提交，请等待审核')
  } else {
    ElMessage.info('您已通过认证')
  }
}

// 处理头像选择
const handleAvatarSelect = (event) => {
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

    // 创建预览URL
    const blobUrl = URL.createObjectURL(file)
    userInfo.avatar = blobUrl

    // 提供明确的用户反馈
    ElMessage.success('图片已选择并显示预览')
    console.log('预览URL生成:', blobUrl)
  } catch (error) {
    console.error('图片预览生成失败:', error)
    ElMessage.error('图片预览失败，请重试')
  }
}

// 头像上传对话框相关函数
const triggerAvatarUpload = () => {
  try {
    if (!dialogFileInput.value) {
      ElMessage.warning('上传组件尚未初始化，请稍后再试')
      return
    }

    dialogFileInput.value.click()
    console.log('已触发文件选择对话框')
  } catch (error) {
    console.error('触发文件上传失败:', error)
    ElMessage.error('文件选择功能暂不可用，请稍后重试')
  }
}

const handleDialogFileSelect = (event) => {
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
    dialogTempFile.value = file

    // 创建预览URL
    const blobUrl = URL.createObjectURL(file)
    dialogPreviewUrl.value = blobUrl

    // 提供明确的用户反馈
    ElMessage.success('图片已选择并显示预览')
    console.log('预览URL生成:', blobUrl)
  } catch (error) {
    console.error('图片预览生成失败:', error)
    ElMessage.error('图片预览失败，请重试')
  }
}

const submitAvatarUpload = async () => {
  if (!dialogTempFile.value) {
    ElMessage.warning('请先选择图片')
    return
  }

  try {
    // 显示上传中状态
    ElMessage.info('正在保存头像，请稍候...')

    console.log('开始保存头像文件:', dialogTempFile.value.name)

    // 调用API上传头像
    const formData = new FormData()
    formData.append('avatarfile', dialogTempFile.value)
    
    const response = await uploadAvatar(formData)
    console.log('头像上传API响应:', response)

    // 检查响应结果
    const isSuccess = 
      (response.data && (response.data.code === 200 || response.data.success)) ||
      (response.code === 200 || response.success) ||
      response.status === 200
    
    if (isSuccess) {
      // 更新用户头像
      const blobUrl = URL.createObjectURL(dialogTempFile.value)
      userInfo.avatar = blobUrl

      // 成功提示
      ElMessage.success('头像已成功保存')
    } else {
      // 如果API调用失败，使用本地模式
      const blobUrl = URL.createObjectURL(dialogTempFile.value)
      userInfo.avatar = blobUrl
      ElMessage.warning('头像已保存到本地，但服务器同步可能失败')
    }

    // 关闭弹窗
    closeAvatarDialog()
  } catch (error) {
    console.error('头像上传失败:', error)
    // 使用本地模式
    const blobUrl = URL.createObjectURL(dialogTempFile.value)
    userInfo.avatar = blobUrl
    ElMessage.success('头像已成功保存（本地模式）')
    
    // 关闭弹窗
    closeAvatarDialog()
  }
}

const closeAvatarDialog = () => {
  showAvatarDialog.value = false
  
  // 清理临时文件和预览URL
  if (dialogPreviewUrl.value) {
    URL.revokeObjectURL(dialogPreviewUrl.value)
    dialogPreviewUrl.value = ''
  }
  
  dialogTempFile.value = null
  
  // 重置文件输入
  if (dialogFileInput.value) {
    dialogFileInput.value.value = ''
  }
}

// 预约数据
const reservations = ref([])

// 宣讲数据
const lectures = ref([])

// 账户设置相关状态
const showChangePassword = ref(false)
const showChangePhone = ref(false)
const codeCountdown = ref(0)

// 第三方绑定状态
const isWechatBound = ref(false)
const isAlipayBound = ref(false)
const isGithubBound = ref(false)

// 用户统计和动态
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

// 消息数据 - 从API获取，初始为空
const messages = ref([])

// 获取消息数据
const fetchMessages = async () => {
  try {
    console.log('开始获取消息数据...')
    
    // 获取当前用户信息
    const currentUser = userStore.username || userStore.name
    
    console.log('当前用户信息:', {
      username: currentUser,
      userId: userStore.id,
      userStoreUsername: userStore.username
    })
    
    // 构建查询参数 - 添加用户名过滤
    const queryParams = {
      userId: userStore.id,
      userName: currentUser,
      toDept: '2', // 接收用户类型：2普通用户
      toId: userStore.id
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
        toName: message.toName
      }))
      
      console.log('成功获取消息数量:', messages.value.length)
      console.log('消息列表:', messages.value)
    } else {
      messages.value = []
      console.log('未获取到消息数据, response:', response)
    }
  } catch (error) {
    console.error('获取消息失败:', error)
    ElMessage.error('获取消息失败，请稍后重试')
    messages.value = []
  }
}

// 计算未读消息数量
const unreadCount = computed(() => {
  return messages.value.filter(msg => !msg.read).length
})

// 批量操作相关状态
const selectedMessages = ref([])
const isSelecting = computed(() => selectedMessages.value.length > 0)
const replyDialogVisible = ref(false)
const currentReplyMessage = ref(null)
const replyContent = ref('')

// 消息过滤状态
const messageFilter = ref('all') // 'all', 'unread', 'important'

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

// 批量操作按钮文本
const getBatchImportantText = computed(() => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  return selectedImportantCount > 0 ? '取消重要标记' : '标记为重要'
})

// 标记单条消息为已读
const handleMarkAsRead = async (messageId) => {
  try {
    // 调用API更新消息状态为已读
    await updateMessage({
      messageId: messageId,
      status: '1' // 已读状态
    })
    // 更新本地消息状态
    const message = messages.value.find(msg => msg.id === messageId)
    if (message) {
      message.read = true
      message.status = 'processed'
    }
    ElMessage.success('消息已标记为已读')
  } catch (error) {
    console.error('标记消息为已读失败:', error)
    ElMessage.error('标记失败，请重试')
  }
}

// 标记消息为已读（与UniversityProfile.vue保持一致）
const markMessageAsRead = async (messageId) => {
  try {
    // 调用API更新消息状态为已读
    await updateMessage({
      messageId: messageId,
      status: '1' // 已读状态
    })
    // 更新本地消息状态
    const message = messages.value.find(msg => msg.id === messageId)
    if (message) {
      message.read = true
      message.status = 'processed'
    }
    ElMessage.success('消息已标记为已读')
  } catch (error) {
    console.error('标记消息为已读失败:', error)
    ElMessage.error('标记失败，请重试')
  }
}

// 标记所有消息为已读
const markAllAsRead = () => {
  userStore.markAllMessagesAsRead()
  ElMessage.success('所有消息已标记为已读')
}

// 删除单条消息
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

// 清空所有消息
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

// 标记单条消息为未读
const markAsUnread = (messageId) => {
  userStore.markMessageAsUnread(messageId)
  ElMessage.success('消息已标记为未读')
}

// 标记所有消息为未读
const markAllAsUnread = () => {
  userStore.markAllMessagesAsUnread()
  ElMessage.success('所有消息已标记为未读')
}

// 切换消息选择状态
const toggleMessageSelect = () => {
  // 当有选中消息时，自动进入选择模式
}

// 清除选择
const clearSelection = () => {
  selectedMessages.value = []
}

// 批量标记已读
const handleBatchMarkAsRead = async () => {
  try {
    // 批量调用API更新消息状态
    const updatePromises = selectedMessages.value.map(async (messageId) => {
      const message = messages.value.find(msg => msg.id === messageId)
      if (message) {
        // 调用API更新消息状态为已读
        await updateMessage({
          messageId: messageId,
          status: '1' // 已读状态
        })
        // 更新本地消息状态
        message.read = true
        message.status = 'processed'
      }
    })
    
    await Promise.all(updatePromises)
    ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为已读`)
    clearSelection()
  } catch (error) {
    console.error('批量标记消息为已读失败:', error)
    ElMessage.error('批量标记失败，请重试')
  }
}

// 批量标记未读
const batchMarkAsUnread = () => {
  selectedMessages.value.forEach(id => {
    userStore.markMessageAsUnread(id)
  })
  ElMessage.success(`已标记 ${selectedMessages.value.length} 条消息为未读`)
  clearSelection()
}

// 批量切换重要标记
const batchToggleImportant = () => {
  const selectedImportantCount = messages.value
    .filter(msg => selectedMessages.value.includes(msg.id) && msg.important)
    .length
  
  const shouldMarkImportant = selectedImportantCount === 0
  
  selectedMessages.value.forEach(id => {
    userStore.toggleMessageImportant(id)
  })
  
  ElMessage.success(`已${shouldMarkImportant ? '标记' : '取消'} ${selectedMessages.value.length} 条消息为重要`)
  clearSelection()
}

// 批量删除
const batchDelete = async () => {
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

// 切换重要标记
const toggleImportant = (messageId) => {
  userStore.toggleMessageImportant(messageId)
  const message = messages.value.find(msg => msg.id === messageId)
  if (message) {
    ElMessage.success(`已${message.important ? '取消' : '标记'}重要标记`)
  }
}

// 同意参加邀请
const approveMessage = (messageId) => {
  userStore.approveMessage(messageId)
  ElMessage.success('已同意参加邀请')
}

// 拒绝参加邀请
const rejectMessage = (messageId) => {
  userStore.rejectMessage(messageId)
  ElMessage.success('已拒绝参加邀请')
}

// 打开回复对话框
const openReplyDialog = (message) => {
  currentReplyMessage.value = message
  replyContent.value = ''
  replyDialogVisible.value = true
}

// 提交回复
const submitReply = async () => {
  if (!replyContent.value.trim()) {
    ElMessage.warning('请输入回复内容')
    return
  }
  
  try {
    // 模拟API调用发送回复
    // 在实际项目中，这里应该调用真实的API接口
    // await api.sendReply({
    //   messageId: currentReplyMessage.value.id,
    //   content: replyContent.value.trim()
    // })
    
    // 模拟发送回复到用户存储
    if (currentReplyMessage.value) {
      userStore.replyToMessage(currentReplyMessage.value.id, replyContent.value.trim())
    }
    
    ElMessage.success('回复已发送')
    replyDialogVisible.value = false
    replyContent.value = ''
    currentReplyMessage.value = null
  } catch (error) {
    console.error('发送回复失败:', error)
    ElMessage.error('回复发送失败，请稍后重试')
  }
}

// 取消回复
const cancelReply = () => {
  replyDialogVisible.value = false
  replyContent.value = ''
}



// 重置表单
const resetForm = () => {
  // 重置为备份数据
  if (Object.keys(userInfoBackup.value).length > 0) {
    Object.assign(userInfo, userInfoBackup.value)
    ElMessage.info('已重置表单')
  }
}

// 获取资料页面标题
const getProfileTitle = () => {
  // 优先使用userInfo中的用户名，如果为空则使用userStore中的用户名
  return userInfo.name || userStore.username || userStore.name || '用户昵称'
}

// 获取身份标签
const getIdentityLabel = (identity) => {
  const option = identityOptions.find(item => item.value === identity)
  return option ? option.label : '未知身份'
}

// 获取身份标签类型
const getIdentityTagType = (identity) => {
  const typeMap = {
    'high_school_student': 'primary',
    'junior_high_student': 'success',
    'parent': 'warning',
    'teacher': 'info'
  }
  return typeMap[identity] || 'info'
}

// 进入直播
const enterLive = (id) => {
  ElMessage.info(`进入直播 ${id}`)
}

// 取消预约
const cancelReservation = (id) => {
  ElMessageBox.confirm('确定要取消预约吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    reservations.value = reservations.value.filter(item => item.id !== id)
    ElMessage.success('取消预约成功')
  })
}

// 编辑宣讲
const editLecture = (id) => {
  ElMessage.info(`编辑宣讲 ${id}`)
}

// 取消宣讲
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

// 查看回放
const viewRecord = (id) => {
  ElMessage.info(`查看回放 ${id}`)
}

// 获取状态文本
const getStatusText = (status) => {
  const statusMap = {
    'upcoming': '即将开始',
    'ongoing': '进行中',
    'completed': '已结束'
  }
  return statusMap[status] || '未知状态'
}

// 路由实例
const route = useRoute()

// 监听路由查询参数变化，自动切换到对应的tab
watch(
  () => route.query.activeMenu,
  (newActiveMenu) => {
    if (newActiveMenu && ['profile', 'messages', 'reservations', 'lectures'].includes(newActiveMenu)) {
      activeMenu.value = newActiveMenu
    }
  }
)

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
    userInfo.phone = phoneForm.phone
    ElMessage.success(userInfo.phone ? '手机号更换成功' : '手机号绑定成功')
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

// 监听用户状态变化
watch(() => userStore.id, (newId, oldId) => {
  // 当用户ID发生变化时（用户切换），清理数据并重新获取
  if (newId && oldId && newId !== oldId) {
    console.log('检测到用户切换，清理数据并重新获取')
    
    // 清理本地存储的用户信息
    localStorage.removeItem('userInfo')
    
    // 重置用户信息
    Object.assign(userInfo, {
      name: '',
      email: '',
      phone: '',
      identity: '',
      bio: '',
      avatar: ''
    })
    
    // 清空消息数据
    messages.value = []
    
    // 重新获取数据
    fetchUserProfile()
    fetchMessages()
  }
})

// 模拟数据加载
onMounted(() => {
  // 检查本地存储的数据是否属于当前用户
  const savedUserInfo = localStorage.getItem('userInfo')
  if (savedUserInfo) {
    try {
      const parsedInfo = JSON.parse(savedUserInfo)
      // 只有当本地存储的数据与当前用户相关时才使用
      if (parsedInfo.userId === userStore.id) {
        Object.assign(userInfo, parsedInfo)
      } else {
        // 不属于当前用户，清理本地存储
        localStorage.removeItem('userInfo')
      }
    } catch (error) {
      console.error('解析本地存储数据失败:', error)
      localStorage.removeItem('userInfo')
    }
  }

  // 初始化时检查路由参数，设置正确的activeMenu
  if (route.query.activeMenu && ['profile', 'messages', 'reservations', 'lectures', 'settings'].includes(route.query.activeMenu)) {
    activeMenu.value = route.query.activeMenu
  }
  
  // 从API获取用户信息
  fetchUserProfile()
  
  // 获取消息数据
  fetchMessages()
  
  // 加载用户统计和动态数据
  loadUserStatsAndActivities()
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
  max-width: 800px;
}

.profile-overview {
  display: flex;
  gap: 40px;
  align-items: flex-start;
}

.avatar-section {
  flex-shrink: 0;
}

.avatar-container {
  position: relative;
  width: 120px;
  height: 120px;
}

.avatar {
  width: 100%;
  height: 100%;
  border-radius: 50%;
  object-fit: cover;
  border: 4px solid #fff;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.avatar-status {
  position: absolute;
  bottom: 8px;
  right: 8px;
  width: 20px;
  height: 20px;
  background-color: #67C23A;
  border-radius: 50%;
  border: 3px solid #fff;
}

.basic-info {
  flex: 1;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 24px;
  align-items: start;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.info-item.full-width {
  grid-column: 1 / -1;
}

.info-label {
  font-size: 14px;
  font-weight: 600;
  color: #666;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.info-value {
  font-size: 16px;
  color: #333;
  line-height: 1.5;
}

.bio-text {
  line-height: 1.6;
  padding: 12px 16px;
  background-color: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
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

.messages-actions :deep(.el-button--primary) {
  color: #333333 !important;
}

.messages-actions :deep(.el-button--primary:hover) {
  color: #000000 !important;
}

.messages-actions :deep(.el-button--primary.is-disabled) {
  color: #C0C4CC !important;
}

/* 右下角按钮区域 */
.bottom-actions {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  gap: 16px;
  margin-top: 32px;
  padding-top: 24px;
  border-top: 1px solid #E5E5E5;
}

.quick-import-btn,
.save-all-btn {
  padding: 12px 24px;
  font-size: 16px;
  font-weight: 500;
}

.quick-import-btn .el-icon,
.save-all-btn .el-icon {
  margin-right: 8px;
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
  position: relative;
  overflow: hidden;
}

.batch-actions::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(90deg, #1890ff 0%, #36cfc9 100%);
}

.batch-info {
  display: flex;
  align-items: center;
  gap: 12px;
}

.selected-count {
  font-size: 16px;
  color: #1890ff;
  font-weight: 600;
  padding: 8px 16px;
  background: rgba(24, 144, 255, 0.1);
  border-radius: 12px;
  border: 1px solid rgba(24, 144, 255, 0.2);
}

.batch-buttons {
  display: flex;
  gap: 12px;
  align-items: center;
}

/* 批量按钮样式 */
.batch-buttons .el-button {
  font-size: 14px;
  padding: 10px 20px;
  border-radius: 10px;
  font-weight: 500;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.batch-buttons .el-button::before {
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

.batch-buttons .el-button:hover::before {
  opacity: 1;
}

.batch-buttons .el-button--primary {
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  border-color: transparent;
  box-shadow: 0 2px 8px rgba(24, 144, 255, 0.3);
}

.batch-buttons .el-button--primary:hover {
  background: linear-gradient(135deg, #40a9ff 0%, #5cdbd3 100%);
  border-color: transparent;
  box-shadow: 0 4px 16px rgba(24, 144, 255, 0.4);
  transform: translateY(-2px);
}

.batch-buttons .el-button--warning {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
  border-color: transparent;
  box-shadow: 0 2px 8px rgba(245, 158, 11, 0.3);
}

.batch-buttons .el-button--warning:hover {
  background: linear-gradient(135deg, #fbbf24 0%, #ea580c 100%);
  border-color: transparent;
  box-shadow: 0 4px 16px rgba(245, 158, 11, 0.4);
  transform: translateY(-2px);
}

.batch-buttons .el-button--danger {
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  border-color: transparent;
  box-shadow: 0 2px 8px rgba(239, 68, 68, 0.3);
}

.batch-buttons .el-button--danger:hover {
  background: linear-gradient(135deg, #f87171 0%, #ef4444 100%);
  border-color: transparent;
  box-shadow: 0 4px 16px rgba(239, 68, 68, 0.4);
  transform: translateY(-2px);
}

/* 修改标记按钮的字体颜色为白色，确保在所有状态下都可见 */
.message-actions :deep(.el-button--primary) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--primary:hover) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--primary.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
}

/* 确保批量操作按钮中的主要按钮也有正确的字体颜色 */
.batch-buttons :deep(.el-button--primary) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--primary:hover) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--primary.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
}

/* 确保批量操作按钮中的危险按钮也有正确的字体颜色 */
.batch-buttons :deep(.el-button--danger) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--danger:hover) {
  color: #ffffff !important;
}

.batch-buttons :deep(.el-button--danger.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
}

/* 确保消息操作区域中的危险按钮也有正确的字体颜色 */
.message-actions :deep(.el-button--danger) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--danger:hover) {
  color: #ffffff !important;
}

.message-actions :deep(.el-button--danger.is-disabled) {
  color: #ffffff !important;
  opacity: 0.6;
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

/* 账户设置页面样式 */
.settings-section {
  max-width: 800px;
}

.setting-card {
  background: #f8f9fa;
  border-radius: 8px;
  padding: 24px;
  margin-bottom: 20px;
  border: 1px solid #e9ecef;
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

.stat-value.total {
  color: #1890ff;
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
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
}

.message-item:hover {
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
  transform: translateY(-4px);
  border-color: #cbd5e1;
}

.message-item:hover::before {
  opacity: 1;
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

/* 消息选择框 */
.message-checkbox {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  flex-shrink: 0;
}

/* 消息项状态样式 */
.message-item.selected {
  background-color: #f0f7ff;
  border-color: #1890ff;
}

.message-item.important {
  border-color: #FF7800;
}

.message-item.selected.important {
  background-color: #fff7e6;
  border-color: #FF7800;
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

.message-item:hover .message-title {
  color: #0f172a;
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
  color: #475569;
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
  color: #334155;
  border-bottom-color: #e2e8f0;
}

/* 重要标记图标 */
.important-icon {
  color: #f59e0b !important;
  font-size: 18px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.important-icon:hover {
  color: #d97706 !important;
  transform: scale(1.2);
}

.not-important-icon {
  color: #cbd5e1 !important;
  font-size: 18px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.not-important-icon:hover {
  color: #94a3b8 !important;
  transform: scale(1.2);
}

/* 消息操作 */
.message-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex-shrink: 0;
  align-items: flex-end;
  opacity: 0;
  transition: all 0.3s ease;
}

.message-item:hover .message-actions {
  opacity: 1;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

/* 回复按钮样式 */
.reply-action {
  margin-top: 4px;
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

/* 删除按钮样式 */
.delete-action {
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
  gap: 24px;
}

.reply-dialog :deep(.el-dialog) {
  border-radius: 20px;
  box-shadow: 0 8px 40px rgba(0, 0, 0, 0.15);
  border: 1px solid #e2e8f0;
}

.reply-dialog :deep(.el-dialog__header) {
  padding: 24px 24px 0;
  border-bottom: 1px solid #f1f5f9;
}

.reply-dialog :deep(.el-dialog__title) {
  font-size: 20px;
  font-weight: 700;
  color: #1e293b;
}

.reply-dialog :deep(.el-dialog__body) {
  padding: 24px;
}

.original-message h4 {
  margin: 0 0 12px 0;
  font-size: 16px;
  font-weight: 600;
  color: #475569;
  display: flex;
  align-items: center;
  gap: 8px;
}

.original-message h4::before {
  content: '';
  width: 4px;
  height: 16px;
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  border-radius: 2px;
}

.original-message p {
  margin: 0;
  padding: 16px;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  border-radius: 12px;
  font-size: 15px;
  line-height: 1.6;
  color: #475569;
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
}

.original-message p:hover {
  background: linear-gradient(135deg, #f1f5f9 0%, #e2e8f0 100%);
  border-color: #cbd5e1;
}

.reply-input {
  margin-top: 16px;
}

.reply-input :deep(.el-textarea__inner) {
  border-radius: 12px;
  border: 2px solid #e2e8f0;
  padding: 16px;
  font-size: 15px;
  line-height: 1.6;
  transition: all 0.3s ease;
  background: #f8fafc;
}

.reply-input :deep(.el-textarea__inner:focus) {
  border-color: #1890ff;
  box-shadow: 0 0 0 3px rgba(24, 144, 255, 0.1);
  background: white;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 16px;
  padding: 24px 0 0;
  border-top: 1px solid #f1f5f9;
}

.dialog-footer .el-button {
  padding: 12px 24px;
  border-radius: 10px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.dialog-footer .el-button--primary {
  background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  border-color: transparent;
  box-shadow: 0 2px 8px rgba(24, 144, 255, 0.3);
}

.dialog-footer .el-button--primary:hover {
  background: linear-gradient(135deg, #40a9ff 0%, #5cdbd3 100%);
  border-color: transparent;
  box-shadow: 0 4px 16px rgba(24, 144, 255, 0.4);
  transform: translateY(-2px);
}

/* 预约卡片 */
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

.reservation-title,
.lecture-title {
  font-size: 18px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 8px 0;
}

.reservation-time,
.reservation-university,
.lecture-time {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #666666;
  margin: 4px 0;
}

.reservation-time .el-icon,
.reservation-university .el-icon,
.lecture-time .el-icon {
  font-size: 14px;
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

  .profile-overview {
    flex-direction: column;
    gap: 24px;
  }

  .avatar-container {
    width: 100px;
    height: 100px;
    margin: 0 auto;
  }

  .basic-info {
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

  .message-item {
    flex-direction: column;
    gap: 12px;
  }

  .message-actions {
    flex-direction: row;
    width: 100%;
    justify-content: flex-end;
  }

  .reservation-card,
  .lecture-card {
    flex-direction: column;
    align-items: flex-start;
    gap: 16px;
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

/* 与UniversityProfile.vue完全一致的profile-info样式 */
.info-display {
  max-width: 1200px;
}

.user-overview {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.user-header {
  display: flex;
  align-items: center;
  gap: 32px;
  padding: 32px;
  background: #f8f9fa;
  border-bottom: 1px solid #e5e5e5;
}

.user-avatar-section {
  flex-shrink: 0;
}

.avatar-container {
  position: relative;
}

.avatar-preview {
  position: relative;
  display: inline-block;
  transition: transform 0.3s ease;
}

.avatar-preview:hover {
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

.avatar-preview:hover .preview-circle {
  border-color: #FF7800;
  box-shadow: 0 4px 16px rgba(255, 120, 0, 0.2);
}

.user-avatar {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.avatar-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #999;
}

.avatar-placeholder .el-icon {
  font-size: 32px;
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

.more-button {
  color: white !important;
  border-color: white !important;
}

.avatar-preview:hover .more-button-overlay {
  opacity: 1;
  transform: scale(1);
  pointer-events: auto;
}

.user-title-section {
  flex: 1;
}

.user-name-display {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 16px;
}

.user-name-display h2 {
  font-size: 32px;
  font-weight: 700;
  color: #1a1a1a;
  margin: 0;
  transition: all 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94);
  cursor: pointer;
  padding: 12px 24px;
  border-radius: 12px;
  border: 2px solid transparent;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  position: relative;
  overflow: hidden;
}

.user-name-display h2::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(64, 158, 255, 0.1), transparent);
  transition: left 0.6s ease;
}

.user-name-display h2:hover {
  background: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
  border-color: #409eff;
  color: #1976d2;
  transform: translateY(-3px) scale(1.02);
  box-shadow: 0 8px 25px rgba(64, 158, 255, 0.3);
}

.user-name-display h2:hover::before {
  left: 100%;
}

.name-edit-section {
  cursor: pointer;
  position: relative;
  display: inline-block;
}

.name-edit-section::after {
  content: '✏️ 点击编辑';
  position: absolute;
  top: -30px;
  left: 50%;
  transform: translateX(-50%);
  background: linear-gradient(135deg, #409eff, #1976d2);
  color: white;
  padding: 6px 12px;
  border-radius: 8px;
  font-size: 12px;
  font-weight: 500;
  opacity: 0;
  transition: all 0.3s ease;
  pointer-events: none;
  white-space: nowrap;
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.3);
}

.name-edit-section:hover::after {
  opacity: 1;
  top: -35px;
}

.name-edit-input {
  display: flex;
  align-items: center;
  position: relative;
}

.name-edit-input .el-input {
  font-size: 32px !important;
  font-weight: 700 !important;
}

.name-edit-input .el-input__inner {
  font-size: 32px !important;
  font-weight: 700 !important;
  color: #1a1a1a !important;
  background: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
  border: 2px solid #409eff;
  border-radius: 12px;
  padding: 12px 20px;
  box-shadow: 0 4px 15px rgba(64, 158, 255, 0.2);
  transition: all 0.3s ease;
}

.name-edit-input .el-input__inner:focus {
  box-shadow: 0 6px 20px rgba(64, 158, 255, 0.4);
  border-color: #1976d2;
}

.auth-btn {
  font-size: 14px;
  padding: 6px 12px;
}

.user-meta {
  display: flex;
  flex-direction: column;
  gap: 12px;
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
  font-weight: 600;
  color: #666;
  min-width: 60px;
}

.meta-value {
  color: #333;
  flex: 1;
}

.meta-edit {
  flex: 1;
}

.user-details {
  padding: 24px 32px;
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
  margin-top: 16px;
}

.detail-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 20px;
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

.detail-item.full-width {
  grid-column: 1 / -1;
}

/* 字段变更提示样式 */
.name-edit-section.changed {
  border-left: 4px solid #ff4d4f !important;
  background-color: #fff2f0 !important;
  padding-left: 12px;
  margin-left: -4px;
}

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
.name-edit-input.changed .el-input__wrapper {
  border-color: #ff4d4f !important;
  box-shadow: 0 0 0 1px #ff4d4f inset !important;
}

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

.detail-edit {
  width: 100%;
}

.detail-edit .el-input,
.detail-edit .el-textarea {
  width: 100%;
}

.detail-edit .el-textarea .el-textarea__inner {
  min-height: 80px;
}

/* 响应式样式 */
@media (max-width: 768px) {
  .user-header {
    flex-direction: column;
    gap: 20px;
    padding: 24px 20px;
    text-align: center;
  }

  .user-details {
    padding: 24px 20px;
  }

  .detail-section {
    margin-bottom: 24px;
  }

  .detail-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
}

/* 头像上传对话框样式 */
.avatar-upload-dialog {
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

.preview-image {
  width: 190px;
  height: 190px;
  border-radius: 50%;
  overflow: hidden;
  border: 3px solid #FF7800;
}

.preview-image img {
  width: 100%;
  height: 100%;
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
}</style>