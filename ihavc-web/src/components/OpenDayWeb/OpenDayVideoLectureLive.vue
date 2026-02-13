<template id="video-lecuture-live">
  <div class="live-container">
    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <el-icon class="is-loading"><Loading /></el-icon>
      <p>加载中...</p>
    </div>

    <!-- 错误状态 -->
    <div v-else-if="loadError || !collegeInfo" class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>{{ loadError || '未找到开放日信息' }}</h2>
      <p>抱歉，我们无法找到ID为 {{ collegeId }} 的开放日信息。</p>
      <el-button type="primary" @click="goBack">
        返回上一页
      </el-button>
    </div>

    <!-- 主要内容 -->
    <div v-else>
      <!-- 直播页面标题 -->
      <div class="live-page-title">
        <div class="title-content">
          <!-- <div class="back-button" @click="goBack">
            <el-icon><ArrowLeft /></el-icon>
            <span>返回宣讲详情</span>
          </div> -->
          <div class="title-info">
            <h1 class="page-title">{{ lectureData.title }}</h1>
            <!-- <span class="subtitle">{{ lectureData.universityName }}</span> -->
            <!-- <span class="viewers">{{ viewerCount }}人观看</span> -->
          </div>
          <!-- 主讲教师信息 -->
          <div class="speaker-info-inline" v-if="selectedTeacher">
            <div class="speaker-basic-info">
              <span class="speaker-label">咨询老师：</span>
              <span class="speaker-name">{{ selectedTeacher.name }}</span>
              <span class="speaker-title">{{ selectedTeacher.title }}</span>
              <span class="speaker-specialties">
                专业：{{ selectedTeacher.specialties ? selectedTeacher.specialties.join('、') : '暂无专业信息' }}
              </span>
              <!-- <span class="speaker-department">{{ selectedTeacher.department }}</span> -->
            </div>
          </div>
        </div>
      </div>

      <!-- Tab 栏 -->
      <!-- <div class="lecture-tabs">
        <div class="tabs-container">
          <button
            class="tab-btn"
            :class="{ active: activeTab === 'video' }"
            @click="setActiveTab('video')"
          >
            <el-icon><VideoPlay /></el-icon>
            <span>视频宣讲</span>
          </button>
          <button
            class="tab-btn"
            :class="{ active: activeTab === 'chat' }"
            @click="setActiveTab('chat')"
          >
            <el-icon><ChatDotRound /></el-icon>
            <span>在线对话宣讲</span>
          </button>
          <button
            class="tab-btn"
            :class="{ active: activeTab === 'voice' }"
            @click="setActiveTab('voice')"
          >
            <el-icon><Microphone /></el-icon>
            <span>语音宣讲</span>
          </button>
        </div>
      </div> -->
    </div>

    <!-- 顶部内容区域：主内容 + FAQ -->
    <div class="top-content-area">
      <!-- 主要内容区域 -->
      <div class="live-main">
        <!-- 视频宣讲内容 -->
        <div v-if="activeTab === 'video'" class="tab-content video-content">
        <!-- 视频播放区域 -->
        <div class="video-section">
          <div class="video-container">
            <!-- 分屏播放器 -->
            <div class="split-video-player">
              <!-- 用户视频播放器 -->
              <div class="video-player user-player" :class="{ 'live-active': isLive && isCameraOn }">
                <div class="video-label">我的影像</div>
                <!-- 视频背景或封面 -->
                <div class="video-background">
                  <div v-if="!isCameraOn" class="user-video-placeholder">
                    <div class="placeholder-icon">
                      <svg viewBox="0 0 1024 1024" width="32" height="32">
                        <path d="M912 352H816V240c0-70.7-57.3-128-128-128H336c-70.7 0-128 57.3-128 128v112H112c-17.7 0-32 14.3-32 32v448c0 17.7 14.3 32 32 32h800c17.7 0 32-14.3 32-32V384c0-17.7-14.3-32-32-32zM688 240c35.3 0 64 28.7 64 64v48H560v-48c0-35.3 28.7-64 64-64h64zm-352 0h64c35.3 0 64 28.7 64 64v48H272v-48c0-35.3 28.7-64 64-64z" fill="#999"/>
                        <circle cx="512" cy="640" r="80" fill="#999"/>
                      </svg>
                    </div>
                    <span>摄像头未开启</span>
                  </div>
                  <div v-else class="user-video-active">
                    <div class="placeholder-icon">
                      <svg viewBox="0 0 1024 1024" width="32" height="32">
                        <path d="M912 352H816V240c0-70.7-57.3-128-128-128H336c-70.7 0-128 57.3-128 128v112H112c-17.7 0-32 14.3-32 32v448c0 17.7 14.3 32 32 32h800c17.7 0 32-14.3 32-32V384c0-17.7-14.3-32-32-32zM688 240c35.3 0 64 28.7 64 64v48H560v-48c0-35.3 28.7-64 64-64h64zm-352 0h64c35.3 0 64 28.7 64 64v48H272v-48c0-35.3 28.7-64 64-64z" fill="#52C41A"/>
                        <circle cx="512" cy="640" r="80" fill="#52C41A"/>
                        <path d="M736 560c-8.8 0-16 7.2-16 16v160c0 8.8 7.2 16 16 16s16-7.2 16-16V576c0-8.8-7.2-16-16-16z" fill="#52C41A"/>
                      </svg>
                    </div>
                    <span>摄像头已开启</span>
                  </div>
                </div>
              </div>

              <!-- 教师视频播放器 -->
              <div class="video-player teacher-player" :class="{ 'live-active': isLive }">
                <div class="video-label" v-if="selectedTeacher">教师: {{ selectedTeacher.name }}</div>
                <!-- 视频背景或封面 -->
                <div class="video-background">
                  <div v-if="!isLive" class="teacher-video-placeholder">
                    <div class="placeholder-icon">
                      <svg viewBox="0 0 1024 1024" width="48" height="48">
                        <path d="M512 64C264.6 64 64 264.6 64 512s200.6 448 448 448 448-200.6 448-448S759.4 64 512 64zm0 820c-205.4 0-372-166.6-372-372s166.6-372 372-372 372 166.6 372 372-166.6 372-372 372z" fill="#FF7800"/>
                        <path d="M408.3 324.9c-9.9-5.9-21.8-5.9-31.7 0-9.9 5.9-16 16.6-16 28.2v316c0 11.6 6.1 22.3 16 28.2 9.9 5.9 21.8 5.9 31.7 0l264.3-157.9c9.9-5.9 16-16.6 16-28.2s-6.1-22.3-16-28.2L408.3 324.9z" fill="#FF7800"/>
                      </svg>
                    </div>
                    <span>等待教师开启摄像头</span>
                  </div>
                  <img v-else :src="lectureData.coverImage || defaultCover" :alt="lectureData.title" />
                </div>

                <!-- 观看人数浮动显示 -->
                <div class="viewer-count" v-if="isLive">
                  <el-icon><User /></el-icon>
                  <span>{{ formatNumber(viewerCount) }}</span>
                </div>
              </div>
            </div>

            <!-- 播放器控制按钮组 -->
            <div class="player-controls">
              <button class="control-btn microphone-btn" @click="toggleMicrophone" :class="{ active: isMicrophoneOn }">
                <el-icon><Microphone /></el-icon>
                <span>{{ isMicrophoneOn ? '关闭麦克风' : '开启麦克风' }}</span>
              </button>
              <button class="control-btn mute-btn" @click="toggleMute" :class="{ active: isMuted }">
                <el-icon><Mute v-if="isMuted" /><Notification v-else /></el-icon>
                <span>{{ isMuted ? '取消静音' : '静音' }}</span>
              </button>
              <button class="control-btn camera-btn" @click="toggleCamera" :class="{ active: isCameraOn }">
                <el-icon><VideoCameraFilled /></el-icon>
                <span>{{ isCameraOn ? '关闭摄像头' : '开启摄像头' }}</span>
              </button>
              <button class="control-btn message-btn" @click="toggleMessageInput" :class="{ active: showMessagePopup }">
                <el-icon><ChatDotRound /></el-icon>
                <span>{{ showMessagePopup ? '取消发送' : '发送消息' }}</span>
              </button>
              <!-- 全屏按钮 -->
              <!-- <button class="control-btn fullscreen-btn" @click="toggleFullscreen">
                <el-icon><FullScreen /></el-icon>
                <span>全屏</span>
              </button> -->
            </div>

            <!-- 弹幕发送输入框 -->
            <div v-if="showMessagePopup" class="message-popup">
              <div class="message-input-wrapper">
                <input
                  v-model="danmuMessage"
                  ref="danmuInput"
                  class="danmu-input"
                  placeholder="发送信息..."
                  @keydown.enter="sendDanmu"
                  @keydown.esc="hideMessageInput"
                  maxlength="50"
                />
                <div class="message-input-actions">
                  <span class="char-count">{{ danmuMessage.length }}/50</span>
                  <button class="danmu-send-btn" @click="sendDanmu" :disabled="!danmuMessage.trim()">
                    发送
                  </button>
                </div>
              </div>
            </div>

            <!-- 清晰度选择面板 -->
            <div v-if="showQualityPanel" class="quality-panel">
              <div class="quality-item" :class="{ active: selectedQuality === quality }"
                   v-for="quality in qualities" :key="quality" @click="selectQuality(quality)">
                <span>{{ quality }}</span>
                <el-icon v-if="selectedQuality === quality"><Check /></el-icon>
              </div>
            </div>
          </div>

          <!-- 视频下方信息栏 -->
          <div class="video-info-bar">
            <div class="info-left">
              <h3 class="video-title">{{ lectureData.title }}</h3>
              <div class="video-meta">
                <span class="speaker">主讲人：{{ lectureData.speaker }}</span>
                <span class="time">{{ lectureData.time }}</span>
              </div>
            </div>
            <!-- <div class="info-right">
              <button v-if="!isLive && !isQueued" class="queue-action-btn" @click="joinQueue">
                <el-icon><User /></el-icon>
                <span>申请主讲教师</span>
                <span class="queue-badge" v-if="queueCount > 0">{{ queueCount }}</span>
              </button>
              <button v-else-if="!isLive && isQueued" class="queue-action-btn queued" @click="leaveQueue">
                <el-icon><User /></el-icon>
                <div class="queue-info">
                  <span class="queue-status">等待中...</span>
                  <span class="queue-position" v-if="queueCount > 0">前面还有{{ queueCount }}人</span>
                </div>
              </button>
            </div> -->
          </div>
        </div>

        <!-- 互动区域 -->
        <div class="interaction-section">
          <!-- 聊天评论区 -->
          <div class="chat-section">
            <div class="chat-header">
              <h3>互动讨论</h3>
              <div class="chat-tools">
                <button class="tool-btn" @click="clearChat">
                  <el-icon><Delete /></el-icon>
                </button>
                <button class="tool-btn" @click="toggleSettings">
                  <el-icon><Setting /></el-icon>
                </button>
              </div>
            </div>

            <!-- 聊天消息列表 -->
            <div class="chat-messages" ref="chatContainer">
              <div v-for="message in chatMessages" :key="message.id" class="chat-message" :class="message.type">
                <!-- 系统消息 -->
                <div v-if="message.type === 'system'" class="system-message">
                  <span>{{ message.content }}</span>
                </div>

                <!-- 普通消息 -->
                <div v-else class="user-message">
                  <div class="user-avatar">
                    <img :src="message.avatar" :alt="message.username" />
                  </div>
                  <div class="message-content">
                    <div class="user-info">
                      <span class="username" :style="{ color: message.color }">{{ message.username }}</span>
                      <span class="timestamp">{{ formatTime(message.time) }}</span>
                    </div>
                    <div class="message-text">{{ message.content }}</div>
                  </div>
                </div>
              </div>
            </div>

            <!-- 发送消息输入框 -->
            <div class="chat-input-area">
              <div class="emoji-panel" v-if="showEmojiPanel">
                <div class="emoji-grid">
                  <span v-for="emoji in emojis" :key="emoji" class="emoji-item"
                        @click="insertEmoji(emoji)">{{ emoji }}</span>
                </div>
              </div>
              <div class="input-container">
                <button class="emoji-btn" @click="showEmojiPanel = !showEmojiPanel">
                  <span>😊</span>
                </button>
                <input
                  v-model="messageInput"
                  @keyup.enter="sendMessage"
                  placeholder="说点什么..."
                  class="message-input"
                  maxlength="200"
                />
                <button class="send-btn" :disabled="!messageInput.trim()" @click="sendMessage">
                  <el-icon><Promotion /></el-icon>
                </button>
              </div>
            </div>
          </div>

          
        </div>
      </div>

      <!-- 在线对话宣讲内容 -->
      <div v-else-if="activeTab === 'chat'" class="tab-content chat-content">
        <div class="chat-lecture-main">
          <!-- 左侧聊天区域 -->
          <div class="chat-section">
            <div class="chat-header">
              <h3>聊天室</h3>
              <div class="room-info">
                <span class="online-count">{{ onlineUsers.length }} 人在线</span>
                <span class="queue-count-chat" v-if="!isLive && queueCount > 0">
                  <el-icon><User /></el-icon>
                  {{ queueCount }} 人排队
                </span>
                <span class="lecture-status" :class="statusClass">
                  {{ lectureData.status }}
                </span>
              </div>
            </div>

            <div class="chat-messages" ref="messagesContainer">
              <!-- 系统消息 -->
              <div class="system-message">
                <span>欢迎来到 {{ lectureData.universityName }} - {{ lectureData.title }} 宣讲聊天室</span>
              </div>

              <!-- 聊天消息列表 -->
              <div
                v-for="message in chatMessages"
                :key="message.id"
                class="message-item"
                :class="{ 'own-message': message.isOwn }"
              >
                <div class="message-avatar">
                  <el-avatar :size="32" :src="message.avatar">
                    {{ message.username ? message.username.charAt(0) : '用' }}
                  </el-avatar>
                </div>
                <div class="message-content">
                  <div class="message-header">
                    <span class="username">{{ message.username }}</span>
                    <span class="timestamp">{{ formatTime(message.time) }}</span>
                  </div>
                  <div class="message-text">{{ message.content }}</div>
                </div>
              </div>
            </div>

            <!-- 输入区域 -->
            <div class="input-section">
              <div class="input-container">
                <el-input
                  v-model="messageInput"
                  type="textarea"
                  :rows="2"
                  placeholder="输入消息..."
                  @keydown.ctrl.enter="sendMessage"
                  @keydown.meta.enter="sendMessage"
                  maxlength="500"
                  show-word-limit
                />
                <div class="input-actions">
                  <el-button @click="showEmojiPanel = !showEmojiPanel" type="text">
                    😊
                  </el-button>
                  <el-button
                    @click="sendMessage"
                    type="primary"
                    :disabled="!messageInput.trim()"
                  >
                    发送 (Ctrl+Enter)
                  </el-button>
                </div>
              </div>
            </div>
          </div>

          <!-- 右侧信息区域 -->
          <div class="info-section">
            <!-- 排队状态卡片 -->
            <div class="queue-card" v-if="!isLive">
              <h4>排队状态</h4>
              <div class="queue-status-info">
                <div class="queue-display">
                  <el-icon><User /></el-icon>
                  <span class="queue-number">{{ queueCount }}</span>
                  <span class="queue-label">人正在排队</span>
                </div>
                <div class="queue-divider"></div>
                <button v-if="!isQueued" class="join-queue-btn" @click="joinQueue">
                  加入排队
                </button>
                <button v-else class="leave-queue-btn" @click="leaveQueue">
                  退出排队
                </button>
              </div>
            </div>

            <!-- 主讲人信息 -->
            <div class="speaker-card">
              <h4>主讲人信息</h4>
              <div class="speaker-info">
                <el-avatar :size="48" :src="speakerData.avatar">
                  {{ speakerData.name ? speakerData.name.charAt(0) : '讲' }}
                </el-avatar>
                <div class="speaker-details">
                  <div class="speaker-name">{{ speakerData.name }}</div>
                  <div class="speaker-title">{{ speakerData.title }}</div>
                  <div class="speaker-bio">{{ speakerData.bio }}</div>
                </div>
              </div>
            </div>

            <!-- 宣讲介绍 -->
            <div class="intro-card">
              <h4>宣讲介绍</h4>
              <p>{{ lectureData.description }}</p>
            </div>

            
            <!-- 在线用户列表 -->
            <div class="users-card">
              <h4>在线用户 ({{ onlineUsers.length }})</h4>
              <div class="users-list">
                <div
                  v-for="user in onlineUsers"
                  :key="user.id"
                  class="user-item"
                >
                  <el-avatar :size="24" :src="user.avatar">
                    {{ user.name ? user.name.charAt(0) : '用' }}
                  </el-avatar>
                  <span class="user-name">{{ user.name }}</span>
                  <el-tag v-if="user.role === 'speaker'" size="small" type="success">
                    主讲人
                  </el-tag>
                  <el-tag v-else-if="user.role === 'assistant'" size="small" type="warning">
                    助教
                  </el-tag>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- 语音宣讲内容 -->
      <div v-else-if="activeTab === 'voice'" class="tab-content voice-content">
        <div class="voice-blog-main">
          <!-- 博客头部文章区域 -->
          <div class="blog-article">
            <!-- 文章标题区域 -->
            <div class="article-header">
              <div class="university-badge">
                <img :src="lectureData.universityLogo" :alt="lectureData.universityName" class="badge-logo" />
                <span class="badge-name">{{ lectureData.universityName }}</span>
              </div>
              <h1 class="article-title">{{ lectureData.title }}</h1>
              <div class="article-meta">
                <div class="meta-item">
                  <el-icon><User /></el-icon>
                  <span>{{ lectureData.speaker }}</span>
                </div>
                <div class="meta-item">
                  <el-icon><Clock /></el-icon>
                  <span>{{ lectureData.time }}</span>
                </div>
                <div class="meta-item">
                  <el-icon><View /></el-icon>
                  <span>{{ Math.floor(Math.random() * 1000) + 500 }} 人已听</span>
                </div>
              </div>
            </div>

            <!-- 文章摘要 -->
            <div class="article-excerpt">
              <p>{{ lectureData.description }}</p>
            </div>

            <!-- 音频播放器 -->
            <div class="blog-audio-player">
              <div class="audio-player-container">
                <div class="audio-cover">
                  <img :src="lectureData.universityLogo" :alt="lectureData.universityName" />
                </div>
                <div class="audio-controls">
                  <button class="audio-play-btn" @click="toggleVoicePlay" :class="{ playing: isVoicePlaying }">
                    <el-icon><VideoPlay /></el-icon>
                  </button>
                  <div class="audio-progress">
                    <div class="progress-bar">
                      <div class="progress-fill" :style="{ width: voiceProgress + '%' }"></div>
                    </div>
                    <div class="time-display">
                      <span>{{ formatVoiceTime(currentVoiceTime) }}</span>
                      <span>{{ formatVoiceTime(totalVoiceTime) }}</span>
                    </div>
                  </div>
                  <div class="audio-actions">
                    <button class="action-btn" @click="toggleMute" :class="{ muted: isMuted }">
                      <el-icon><Microphone /></el-icon>
                    </button>
                  </div>
                </div>
              </div>
            </div>

            <!-- 文章正文 -->
            <div class="article-content">
              <h2>宣讲内容概要</h2>
              <p>本次语音宣讲将详细介绍{{ lectureData.universityName }}的招生政策、专业设置、校园生活等重要信息。主讲人{{ lectureData.speaker }}将通过语音形式为大家带来全面的解读和指导。</p>

              <h3>主要内容包含：</h3>
              <ul>
                <li>学校概况与历史沿革</li>
                <li>2025年招生计划与政策变化</li>
                <li>优势专业与学科介绍</li>
                <li>就业前景与发展方向</li>
                <li>校园文化与生活环境</li>
                <li>奖学金与资助政策</li>
              </ul>

              <p>通过本次语音宣讲，您将全面了解学校的特色和优势，为您的志愿填报提供重要参考。欢迎在讨论区留言提问，我们将及时为您解答。</p>
            </div>

            <!-- 讨论区 -->
            <div class="article-comments">
              <div class="comments-header">
                <h3>讨论区</h3>
                <div class="comments-count">{{ voiceChatMessages.length }} 条讨论</div>
              </div>

              <!-- 发表讨论 -->
              <div class="comment-form">
                <div class="comment-input-area">
                  <el-avatar :size="40" class="user-avatar">
                    {{ currentUser.name ? currentUser.name.charAt(0) : '用' }}
                  </el-avatar>
                  <div class="comment-input-container">
                    <textarea
                      v-model="voiceMessageInput"
                      placeholder="分享您的想法..."
                      class="comment-textarea"
                      rows="3"
                      maxlength="500"
                    ></textarea>
                    <div class="comment-actions">
                      <button class="emoji-btn" @click="showVoiceEmojiPanel = !showVoiceEmojiPanel">
                        <span>😊</span>
                      </button>
                      <button
                        class="submit-comment-btn"
                        :disabled="!voiceMessageInput.trim()"
                        @click="sendVoiceMessage"
                      >
                        发表讨论
                      </button>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 讨论列表 -->
              <div class="comments-list">
                <div v-for="message in voiceChatMessages" :key="message.id" class="comment-item" :class="message.type">
                  <!-- 系统消息 -->
                  <div v-if="message.type === 'system'" class="system-comment">
                    <span>{{ message.content }}</span>
                  </div>

                  <!-- 用户讨论 -->
                  <div v-else class="user-comment">
                    <el-avatar :size="36" :src="message.avatar" class="comment-avatar">
                      {{ message.username ? message.username.charAt(0) : '用' }}
                    </el-avatar>
                    <div class="comment-content">
                      <div class="comment-header">
                        <span class="comment-username" :style="{ color: message.color }">{{ message.username }}</span>
                        <span class="comment-time">{{ formatTime(message.time) }}</span>
                      </div>
                      <div class="comment-text">{{ message.content }}</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- 侧边栏 -->
          <div class="blog-sidebar">
            <!-- 排队状态 -->
            <div class="sidebar-card queue-card" v-if="!isLive">
              <div class="card-header">
                <h4>收听状态</h4>
              </div>
              <div class="card-content">
                <div class="queue-status-blog">
                  <div class="queue-display-blog">
                    <el-icon><User /></el-icon>
                    <span class="queue-number">{{ queueCount }}</span>
                    <span class="queue-label">人正在等待</span>
                  </div>
                  <button v-if="!isQueued" class="join-queue-btn" @click="joinQueue">
                    申请当前主讲教师
                  </button>
                  <button v-else class="leave-queue-btn" @click="leaveQueue">
                    退出队列
                  </button>
                </div>
              </div>
            </div>

            <!-- 宣讲信息 -->
            <div class="sidebar-card info-card">
              <div class="card-header">
                <h4>宣讲信息</h4>
              </div>
              <div class="card-content">
                <div class="info-row">
                  <span class="info-label">主讲教师：</span>
                  <span class="info-value">{{ selectedTeacher?.name || '未选择' }}</span>
                </div>
                <div class="info-row">
                  <span class="info-label">时长：</span>
                  <span class="info-value">{{ formatVoiceTime(totalVoiceTime) }}</span>
                </div>
                <div class="info-row">
                  <span class="info-label">状态：</span>
                  <span class="info-value status-badge" :class="voiceStatusClass">{{ voiceStatus }}</span>
                </div>
                <div class="info-row">
                  <span class="info-label">收听人数：</span>
                  <span class="info-value">{{ Math.floor(Math.random() * 1000) + 500 }} 人</span>
                </div>
              </div>
            </div>

            
            <!-- 热门标签 -->
            <div class="sidebar-card tags-card">
              <div class="card-header">
                <h4>相关标签</h4>
              </div>
              <div class="card-content">
                <div class="tags-list">
                  <span class="tag">#高校招生</span>
                  <span class="tag">#{{ lectureData.universityName }}</span>
                  <span class="tag">#志愿填报</span>
                  <span class="tag">#专业介绍</span>
                  <span class="tag">#校园生活</span>
                </div>
              </div>
            </div>

            <!-- 相关推荐 -->
            <div class="sidebar-card recommendations-card">
              <div class="card-header">
                <h4>相关推荐</h4>
              </div>
              <div class="card-content">
                <div class="recommendation-list">
                  <div v-for="rec in recommendedLectures" :key="rec.id" class="recommendation-item">
                    <div class="rec-cover">
                      <img :src="rec.coverImage" :alt="rec.title" />
                    </div>
                    <div class="rec-info">
                      <h5>{{ rec.title }}</h5>
                      <p>{{ rec.universityName }}</p>
                      <span class="rec-status" :class="rec.statusClass">{{ rec.status }}</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        </div>
      </div>

      <!-- 右侧边栏容器 -->
      <div class="right-sidebar">
        <!-- 教师列表板块 -->
        <div class="teacher-list-sidebar">
          <div class="teacher-list-header">
            <h4>教师列表</h4>
            <div class="teacher-count">{{ onlineTeachers.length }} 人在线</div>
          </div>
          <div class="teacher-list-content">
            <div
              v-for="teacher in onlineTeachers"
              :key="teacher.id"
              class="teacher-item"
              :class="{ active: selectedTeacher?.id === teacher.id }"
              @click="selectTeacher(teacher)"
            >
              <div class="teacher-avatar">
                <el-avatar :size="36" :src="teacher.avatar">
                  {{ teacher.name ? teacher.name.charAt(0) : '老' }}
                </el-avatar>
                <div class="teacher-status" :class="teacher.status"></div>
              </div>
              <div class="teacher-info">
                <div class="teacher-name">{{ teacher.name }}</div>
                <div class="teacher-title">{{ teacher.title }}</div>
                <div class="teacher-specialties">
                  {{ teacher.specialties ? teacher.specialties.join('、') : '暂无专业信息' }}
                </div>
                <div class="teacher-status-text" :class="teacher.status">
                  {{ getStatusText(teacher.status) }}
                </div>
              </div>
              <div class="teacher-queue-section">
                <button
                  class="teacher-queue-btn"
                  :class="{ 'in-queue': userQueues.has(teacher.id) }"
                  @click.stop="handleTeacherListApplication(teacher)"
                >
                  <el-icon><User /></el-icon>
                  <span class="queue-text">{{ getTeacherActionText(teacher) }}</span>
                </button>
                <div class="queue-count-display">
                  {{ getQueueDisplayText(teacher) }}
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 右侧常见问题板块 -->
        <div class="faq-sidebar">
        <div class="faq-header">
          <h4>常见问题</h4>
          <div class="faq-subtitle">观众可能关心的问题</div>
        </div>
        <div class="faq-list">
          <div
            v-for="(faq, index) in faqList"
            :key="index"
            class="faq-item"
            @click="toggleFaq(index)"
          >
            <div class="faq-question">
              <div class="question-text">{{ faq.question }}</div>
              <div class="question-icon" :class="{ expanded: faq.expanded }">
                <el-icon><ArrowDown /></el-icon>
              </div>
            </div>
            <div class="faq-answer" :class="{ expanded: faq.expanded }">
              {{ faq.answer }}
            </div>
          </div>
        </div>
      </div>
      </div>
    </div>
  </div>

</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  ArrowLeft, VideoPlay, User, FullScreen, Check, ArrowDown,
  Star, Share, Delete, Setting, Promotion, Close, Warning,
  ChatDotRound, Microphone, Clock, View, VideoCameraFilled, Mute, Notification, Loading
} from '@element-plus/icons-vue'
import { getLiveRoomDetail } from '@/api/system/openDay'

const router = useRouter()
const route = useRoute()

// 响应式数据
const activeTab = ref('video')
const isLive = ref(false)
const isFullscreen = ref(false)
const isMicrophoneOn = ref(false)
const isCameraOn = ref(false)
const showMessagePopup = ref(false)
const danmuMessage = ref('')
const danmuInput = ref(null)
const viewerCount = ref(1285)
const likeCount = ref(3421)
const isFollowing = ref(false)
const messageInput = ref('')
const voiceMessageInput = ref('')
const showEmojiPanel = ref(false)
const showVoiceEmojiPanel = ref(false)
const showQualityPanel = ref(false)
const selectedQuality = ref('超清')
const chatContainer = ref(null)
const messagesContainer = ref(null)
const voiceChatContainer = ref(null)

// 语音宣讲相关
const isVoicePlaying = ref(false)
const isMuted = ref(false)
const voiceProgress = ref(0)
const currentVoiceTime = ref(0)
const totalVoiceTime = ref(3600) // 1小时
const voiceStatus = ref('未开始')

// 清晰度选项
const qualities = ['4K', '超清', '高清', '标清']

// 表情符号
const emojis = ['😊', '😂', '❤️', '👍', '🎉', '🔥', '💪', '🎓', '📚', '✨']

// Props - 与旧组件保持一致
const collegeId = computed(() => route.params.collegeId)

// 加载状态
const loading = ref(true)
const loadError = ref(null)

// 从API获取直播间数据
const data = ref(null)

const loadLiveData = async () => {
  try {
    loading.value = true
    loadError.value = null

    const response = await getLiveRoomDetail(collegeId.value)

    if (response.code === 200 && response.data) {
      const liveRoom = response.data

      // 映射数据到组件需要的格式
      data.value = {
        collegeInfo: {
          id: liveRoom.collegeId,
          name: liveRoom.collegeName || '未知学院',
          dean: liveRoom.leader || '暂无',
          description: liveRoom.description || '暂无描述',
          logo: liveRoom.coverUrl || ''
        },
        sessionInfo: {
          id: liveRoom.id,
          title: liveRoom.title || `${liveRoom.collegeName}开放日`,
          time: liveRoom.startTime ? formatDate(liveRoom.startTime) : '即将开始',
          speaker: liveRoom.leader || liveRoom.userName || '未知主讲人',
          status: getLiveStatus(liveRoom.status),
          statusClass: getStatusClass(liveRoom.status),
          description: liveRoom.description,
          viewerCount: liveRoom.viewCount || 0,
          likeCount: liveRoom.likeCount || 0,
          hlsUrl: liveRoom.hlsUrl,
          flvUrl: liveRoom.flvUrl,
          coverUrl: liveRoom.coverUrl,
          // 添加用于排队计算的字段
          queueCount: Math.floor(Math.random() * 100) + 50,
          registeredCount: Math.floor(Math.random() * 100) + 50
        },
        universityInfo: {
          id: liveRoom.universityId,
          name: liveRoom.universityName || '未知大学',
          logo: liveRoom.coverUrl || ''
        }
      }

      // 更新观看和点赞数
      viewerCount.value = liveRoom.viewCount || 1285
      likeCount.value = liveRoom.likeCount || 3421

      // 更新直播状态
      isLive.value = liveRoom.status === 1

      console.log('直播间数据加载成功:', data.value)
    } else {
      loadError.value = '未找到直播间信息'
      ElMessage.error('未找到直播间信息')
    }
  } catch (error) {
    console.error('加载直播间数据失败:', error)
    loadError.value = '加载直播间数据失败'
    ElMessage.error('加载直播间数据失败: ' + (error.message || '未知错误'))
  } finally {
    loading.value = false
  }
}

// 格式化日期
const formatDate = (dateStr) => {
  if (!dateStr) return '即将开始'
  const date = new Date(dateStr)
  return `${date.getFullYear()}年${date.getMonth() + 1}月${date.getDate()}日`
}

// 获取直播状态文字
const getLiveStatus = (status) => {
  const statusMap = {
    0: '未开播',
    1: '直播中',
    2: '已结束'
  }
  return statusMap[status] || '未知状态'
}

// 获取状态样式类
const getStatusClass = (status) => {
  const classMap = {
    0: 'upcoming',
    1: 'live',
    2: 'finished'
  }
  return classMap[status] || 'upcoming'
}

// 学院数据
const collegeInfo = computed(() => {
  if (data.value) {
    return data.value.collegeInfo
  }
  return null
})

// 开放日数据 - 改为computed属性以便随data更新
const lectureData = computed(() => ({
  id: collegeId.value,
  title: data.value?.sessionInfo?.title || '未知开放日',
  collegeName: data.value?.collegeInfo?.name || '未知学院',
  universityLogo: data.value?.universityInfo?.logo || '',
  speaker: data.value?.sessionInfo?.speaker || data.value?.collegeInfo?.dean || '未知主讲人',
  description: data.value?.sessionInfo?.description || data.value?.collegeInfo?.description || data.value?.collegeInfo?.fullDescription || '暂无描述',
  time: data.value?.sessionInfo?.time || '',
  coverImage: data.value?.sessionInfo?.coverUrl || `https://via.placeholder.com/800x450/FF7800/FFFFFF?text=${data.value?.collegeInfo?.name || '开放日'}`,
  status: data.value?.sessionInfo?.status || '未开始',
  hlsUrl: data.value?.sessionInfo?.hlsUrl || '',
  flvUrl: data.value?.sessionInfo?.flvUrl || ''
}))

// 动态生成聊天消息
const chatMessages = ref([])
const teacherChatRooms = ref({}) // 存储每个老师的聊天室内容
const voiceChatMessages = ref([])
const recommendedLectures = ref([])

// 在线对话宣讲相关数据
const onlineUsers = ref([])
const speakerData = ref({
  name: '',
  title: '',
  bio: '',
  avatar: ''
})

// 老师列表相关数据
const onlineTeachers = ref([])
const selectedTeacher = ref(null)

// 排队相关数据
const teacherQueues = ref({}) // 存储每个老师的排队队列（用户ID数组）
const userQueues = ref(new Set()) // 存储用户参与的排队老师ID
const userQueuePositions = ref({}) // 存储用户在每个老师队列中的位置

// 语音宣讲参与者
const voiceParticipants = ref([])

// 当前用户信息
const currentUser = ref({
  name: '当前用户',
  avatar: ''
})

// 常见问题数据
const faqList = ref([
  {
    question: '如何报名参加这次宣讲？',
    answer: '本次宣讲为线上形式，无需提前报名。您可以在宣讲开始时直接进入直播间观看。如有特殊问题，可以在聊天区留言咨询。',
    expanded: false
  },
  {
    question: '宣讲结束后有回放吗？',
    answer: '是的，宣讲结束后会提供回放视频。您可以在宣讲页面查看往期录播，也可以关注我们的官方账号获取最新宣讲信息。',
    expanded: false
  },
  {
    question: '如何与主讲人互动提问？',
    answer: '您可以在聊天区输入问题，我们的工作人员会筛选问题并转达给主讲人。在Q&A环节，主讲人会优先回答热门问题。',
    expanded: false
  },
  {
    question: '宣讲资料如何获取？',
    answer: '宣讲过程中展示的PPT和重要资料会在宣讲结束后分享。请关注聊天区的通知，我们会提供下载链接。',
    expanded: false
  },
  {
    question: '如何了解更多招生信息？',
    answer: '您可以访问学校官网的招生页面，或关注招生办公室的官方微信公众号。宣讲结束后也会提供详细的招生咨询联系方式。',
    expanded: false
  }
])

// 初始化聊天消息和推荐列表
const initializeData = () => {
  if (!data.value) {
    chatMessages.value = []
    recommendedLectures.value = []
    return
  }

  // 确保基础数据存在
  const universityName = data.value?.universityInfo?.name || '未知大学'

  // 注意：聊天消息现在由老师聊天室管理，不再在这里初始化
  // chatMessages.value = [] // 将在initializeTeacherData中初始化

  // 推荐列表暂时留空，后续可以通过API实现
  recommendedLectures.value = []
}

// 默认封面图
const defaultCover = 'https://via.placeholder.com/800x450/CCCCCC/666666?text=直播封面'

// 计算属性
const liveStatus = computed(() => isLive.value ? '直播中' : '未开始')
const liveStatusClass = computed(() => isLive.value ? 'live' : 'offline')
const statusClass = computed(() => {
  switch (lectureData.value.status) {
    case '直播中': return 'live'
    case '即将开始': return 'upcoming'
    case '已结束': return 'finished'
    default: return 'offline'
  }
})
const voiceStatusClass = computed(() => {
  switch (voiceStatus.value) {
    case '播放中': return 'live'
    case '已暂停': return 'paused'
    case '未开始': return 'offline'
    default: return 'offline'
  }
})

// 当前主讲老师的排队状态
const isQueued = computed(() => {
  return selectedTeacher.value ? userQueues.value.has(selectedTeacher.value.id) : false
})

// 当前主讲老师的排队人数
const queueCount = computed(() => {
  return selectedTeacher.value ? (teacherQueues.value[selectedTeacher.value.id] || 0) : 0
})

// 方法
const goBack = () => {
  router.go(-1)
}

const setActiveTab = (tab) => {
  activeTab.value = tab
  // 切换tab时初始化对应的数据
  if (tab === 'chat') {
    initializeChatData()
  } else if (tab === 'voice') {
    initializeVoiceData()
  }
}

const startLive = () => {
  isLive.value = true
  // 如果已经在排队，移除排队
  if (isQueued.value) {
    queueCount.value = Math.max(0, queueCount.value - 1)
    isQueued.value = false
  }
  ElMessage.success('已进入直播间')
  // 模拟观看人数增长
  startViewerCountSimulation()
}

const joinQueue = () => {
  // 这个函数现在调用当前主讲老师的排队功能
  if (selectedTeacher.value) {
    toggleTeacherQueue(selectedTeacher.value)
  } else {
    ElMessage.warning('请先选择主讲老师')
  }
}

const leaveQueue = () => {
  // 这个函数现在调用当前主讲老师的退出排队功能
  if (selectedTeacher.value && isQueued.value) {
    leaveTeacherQueue(selectedTeacher.value)
    // 更新全局状态
    isQueued.value = false
  }
}

const toggleFullscreen = () => {
  const videoContainer = document.querySelector('.video-container')

  if (!isFullscreen.value) {
    // 进入全屏
    if (videoContainer?.requestFullscreen) {
      videoContainer.requestFullscreen()
    } else if (videoContainer?.webkitRequestFullscreen) {
      videoContainer.webkitRequestFullscreen()
    } else if (videoContainer?.mozRequestFullScreen) {
      videoContainer.mozRequestFullScreen()
    } else if (videoContainer?.msRequestFullscreen) {
      videoContainer.msRequestFullscreen()
    }
  } else {
    // 退出全屏
    if (document.exitFullscreen) {
      document.exitFullscreen()
    } else if (document.webkitExitFullscreen) {
      document.webkitExitFullscreen()
    } else if (document.mozCancelFullScreen) {
      document.mozCancelFullScreen()
    } else if (document.msExitFullscreen) {
      document.msExitFullscreen()
    }
  }
}

// 切换麦克风状态
const toggleMicrophone = async () => {
  try {
    if (!isMicrophoneOn.value) {
      // 请求麦克风权限
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true })
      isMicrophoneOn.value = true
      ElMessage.success('麦克风已开启')

      // 这里可以保存stream引用用于后续处理
      // microphoneStream.value = stream
    } else {
      // 关闭麦克风
      // if (microphoneStream.value) {
      //   microphoneStream.value.getTracks().forEach(track => track.stop())
      // }
      isMicrophoneOn.value = false
      ElMessage.info('麦克风已关闭')
    }
  } catch (error) {
    console.error('麦克风操作失败:', error)
    ElMessage.error('无法访问麦克风，请检查权限设置')
  }
}

// 切换摄像头状态
const toggleCamera = async () => {
  try {
    if (!isCameraOn.value) {
      // 请求摄像头权限
      const stream = await navigator.mediaDevices.getUserMedia({ video: true })
      isCameraOn.value = true
      ElMessage.success('摄像头已开启')

      // 这里可以保存stream引用用于后续处理
      // cameraStream.value = stream
    } else {
      // 关闭摄像头
      // if (cameraStream.value) {
      //   cameraStream.value.getTracks().forEach(track => track.stop())
      // }
      isCameraOn.value = false
      ElMessage.info('摄像头已关闭')
    }
  } catch (error) {
    console.error('摄像头操作失败:', error)
    ElMessage.error('无法访问摄像头，请检查权限设置')
  }
}

// 切换消息输入框显示
const toggleMessageInput = () => {
  showMessagePopup.value = !showMessagePopup.value
  if (showMessagePopup.value) {
    nextTick(() => {
      danmuInput.value?.focus()
      // 添加点击外部关闭的事件监听
      document.addEventListener('click', handleClickOutside)
    })
  } else {
    // 移除事件监听
    document.removeEventListener('click', handleClickOutside)
  }
}

// 处理点击外部关闭
const handleClickOutside = (event) => {
  const messagePopup = document.querySelector('.message-popup')
  const messageBtn = document.querySelector('.message-btn')

  if (messagePopup && !messagePopup.contains(event.target) &&
      messageBtn && !messageBtn.contains(event.target)) {
    hideMessageInput()
  }
}

// 隐藏消息输入框
const hideMessageInput = () => {
  showMessagePopup.value = false
  danmuMessage.value = ''
  // 移除事件监听
  document.removeEventListener('click', handleClickOutside)
}

// 发送弹幕消息
const sendDanmu = () => {
  const message = danmuMessage.value.trim()
  if (!message) return

  // 这里可以添加发送弹幕的逻辑，比如发送到后端或添加到聊天消息列表
  // 暂时显示成功消息
  ElMessage.success('弹幕发送成功！')

  // 模拟添加到聊天区域
  const newMessage = {
    id: Date.now(),
    type: 'user',
    username: '我',
    content: message,
    avatar: '/default-avatar.png', // 这里应该是用户的真实头像
    color: '#3B82F6',
    time: new Date()
  }

  // 如果有chatMessages数组，添加到数组中
  if (typeof chatMessages !== 'undefined') {
    chatMessages.value.push(newMessage)
  }

  // 清空输入框并隐藏
  hideMessageInput()
}

// 监听全屏状态变化
const handleFullscreenChange = () => {
  isFullscreen.value = !!(
    document.fullscreenElement ||
    document.webkitFullscreenElement ||
    document.mozFullScreenElement ||
    document.msFullscreenElement
  )
}

// 监听ESC键退出全屏
const handleEscapeKey = (event) => {
  if (event.key === 'Escape' && isFullscreen.value) {
    // ESC键自动退出全屏，只需要清理状态
    isFullscreen.value = false
  }
}

const toggleFollow = () => {
  isFollowing.value = !isFollowing.value
  ElMessage.success(isFollowing.value ? '已关注' : '已取消关注')
}

const shareLive = () => {
  const url = window.location.href
  navigator.clipboard.writeText(url)
  ElMessage.success('链接已复制到剪贴板')
}

const selectQuality = (quality) => {
  selectedQuality.value = quality
  showQualityPanel.value = false
  ElMessage.success(`已切换到${quality}`)
}

const sendMessage = () => {
  if (!messageInput.value.trim()) return

  const message = {
    id: Date.now(),
    type: 'user',
    username: '我',
    avatar: 'https://via.placeholder.com/40x40/2196F3/FFFFFF?text=我',
    content: messageInput.value,
    color: '#2196F3',
    time: Date.now()
  }

  chatMessages.value.push(message)
  messageInput.value = ''
  showEmojiPanel.value = false

  // 滚动到底部
  nextTick(() => {
    if (chatContainer.value) {
      chatContainer.value.scrollTop = chatContainer.value.scrollHeight
    }
  })
}

const insertEmoji = (emoji) => {
  messageInput.value += emoji
}

const clearChat = () => {
  chatMessages.value = [chatMessages.value[0]] // 保留欢迎消息
  ElMessage.success('已清空聊天记录')
}

const toggleSettings = () => {
  ElMessage.info('设置功能开发中...')
}

const goToLecture = (lectureId) => {
  router.push(`/lecture/detail/${lectureId}`)
}

// FAQ切换方法
const toggleFaq = (index) => {
  faqList.value[index].expanded = !faqList.value[index].expanded
}

// 语音宣讲相关方法
const toggleVoicePlay = () => {
  isVoicePlaying.value = !isVoicePlaying.value
  voiceStatus.value = isVoicePlaying.value ? '播放中' : '已暂停'
  if (isVoicePlaying.value) {
    startVoiceProgress()
  } else {
    stopVoiceProgress()
  }
  ElMessage.success(isVoicePlaying.value ? '开始播放' : '已暂停')
}

const toggleMute = () => {
  isMuted.value = !isMuted.value
  ElMessage.success(isMuted.value ? '已静音' : '已取消静音')
}

const sendVoiceMessage = () => {
  if (!voiceMessageInput.value.trim()) return

  const message = {
    id: Date.now(),
    type: 'user',
    username: '我',
    avatar: 'https://via.placeholder.com/40x40/2196F3/FFFFFF?text=我',
    content: voiceMessageInput.value,
    color: '#2196F3',
    time: Date.now()
  }

  voiceChatMessages.value.push(message)
  voiceMessageInput.value = ''
  showVoiceEmojiPanel.value = false

  nextTick(() => {
    if (voiceChatContainer.value) {
      voiceChatContainer.value.scrollTop = voiceChatContainer.value.scrollHeight
    }
  })
}

const formatVoiceTime = (seconds) => {
  const hours = Math.floor(seconds / 3600)
  const minutes = Math.floor((seconds % 3600) / 60)
  const secs = Math.floor(seconds % 60)
  return `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`
}

// 初始化语音宣讲数据
const initializeVoiceData = () => {
  // 确保基础数据存在
  const universityLogo = lectureData.value.universityLogo || 'https://via.placeholder.com/40x40/FF7800/FFFFFF?text=校'
  const speakerName = lectureData.value.speaker || '主讲人'

  // 初始化语音聊天消息
  voiceChatMessages.value = [
    {
      id: 1,
      type: 'system',
      content: `欢迎来到${lectureData.value.universityName || '高校'}语音宣讲室！`,
      time: Date.now()
    }
  ]

  // 初始化参与者
  voiceParticipants.value = [
    {
      id: 1,
      name: speakerName,
      avatar: universityLogo,
      role: 'speaker',
      speaking: false,
      muted: false
    },
    {
      id: 2,
      name: '我',
      avatar: 'https://via.placeholder.com/40x40/2196F3/FFFFFF?text=我',
      role: 'user',
      speaking: false,
      muted: isMuted.value
    }
  ]
}

// 语音进度条模拟
let voiceProgressInterval = null
const startVoiceProgress = () => {
  voiceProgressInterval = setInterval(() => {
    if (currentVoiceTime.value < totalVoiceTime.value) {
      currentVoiceTime.value += 1
      voiceProgress.value = (currentVoiceTime.value / totalVoiceTime.value) * 100
    } else {
      stopVoiceProgress()
      isVoicePlaying.value = false
      voiceStatus.value = '已结束'
    }
  }, 1000)
}

const stopVoiceProgress = () => {
  if (voiceProgressInterval) {
    clearInterval(voiceProgressInterval)
    voiceProgressInterval = null
  }
}

// 初始化在线老师列表数据
const initializeTeacherData = () => {
  // 初始化老师列表
  onlineTeachers.value = [
    {
      id: 1,
      name: lectureData.value.speaker || '张教授',
      title: '招生办主任',
      status: 'online',
      avatar: lectureData.value.universityLogo || 'https://via.placeholder.com/40x40/FF7800/FFFFFF?text=张',
      department: '招生办公室',
      specialties: ['招生政策', '专业咨询', '就业指导']
    },
    {
      id: 2,
      name: '李老师',
      title: '副教授',
      status: 'online',
      avatar: 'https://via.placeholder.com/40x40/4CAF50/FFFFFF?text=李',
      department: '计算机科学系',
      specialties: ['计算机科学', '人工智能', '软件开发']
    },
    {
      id: 3,
      name: '王教授',
      title: '教授',
      status: 'busy',
      avatar: 'https://via.placeholder.com/40x40/2196F3/FFFFFF?text=王',
      department: '经济管理学院',
      specialties: ['经济学', '管理学', '金融']
    },
    {
      id: 4,
      name: '陈老师',
      title: '讲师',
      status: 'offline',
      avatar: 'https://via.placeholder.com/40x40/FF9800/FFFFFF?text=陈',
      department: '外国语学院',
      specialties: ['英语', '翻译', '跨文化交际']
    },
    {
      id: 5,
      name: '刘教授',
      title: '教授',
      status: 'online',
      avatar: 'https://via.placeholder.com/40x40/9C27B0/FFFFFF?text=刘',
      department: '工程学院',
      specialties: ['机械工程', '电子工程', '自动化']
    }
  ]

  // 为每个老师初始化排队队列
  onlineTeachers.value.forEach(teacher => {
    const queueSize = Math.floor(Math.random() * 100) + 50
    teacherQueues.value[teacher.id] = Array.from({ length: queueSize }, (_, i) => `user_${i}`)
  })

  // 默认选择第一个在线老师作为主讲老师
  const firstOnlineTeacher = onlineTeachers.value.find(teacher => teacher.status === 'online')
  if (firstOnlineTeacher) {
    selectedTeacher.value = firstOnlineTeacher
    // 为默认选择的老师初始化聊天室
    initializeTeacherChatRoom(firstOnlineTeacher)
  }
}

// 老师列表相关方法
const selectTeacher = (teacher) => {
  const previousTeacher = selectedTeacher.value
  selectedTeacher.value = teacher

  // 切换提示信息
  ElMessage.success(`已切换至${teacher.name}老师的宣讲`)

  // 保存当前聊天室内容（如果有的话）
  if (previousTeacher && chatMessages.value.length > 0) {
    teacherChatRooms.value[previousTeacher.id] = [...chatMessages.value]
  }

  // 切换到新老师的聊天室
  if (teacherChatRooms.value[teacher.id]) {
    // 如果该老师已有聊天室，加载之前的聊天内容
    chatMessages.value = [...teacherChatRooms.value[teacher.id]]
  } else {
    // 如果该老师还没有聊天室，创建新的聊天室
    initializeTeacherChatRoom(teacher)
  }

  // 添加切换系统消息
  const systemMessage = {
    id: Date.now(),
    type: 'system',
    content: `已切换至${teacher.name}老师的宣讲`,
    time: Date.now()
  }
  chatMessages.value.push(systemMessage)

  // 滚动到底部
  nextTick(() => {
    if (chatContainer.value) {
      chatContainer.value.scrollTop = chatContainer.value.scrollHeight
    }
  })
}

// 老师排队功能
const toggleTeacherQueue = (teacher) => {
  if (userQueues.value.has(teacher.id)) {
    // 退出排队
    leaveTeacherQueue(teacher)
  } else {
    // 加入排队
    joinTeacherQueue(teacher)
  }
}

// 处理教师列表中的申请逻辑
const handleTeacherListApplication = (teacher) => {
  // 如果点击的是当前选中的主讲教师，使用正常的排队逻辑
  if (selectedTeacher.value?.id === teacher.id) {
    toggleTeacherQueue(teacher)
    return
  }

  // 如果点击的是其他教师，在当前页面内切换到该教师
  ElMessage.info(`已切换至${teacher.name}老师的宣讲`)
  selectTeacher(teacher)
}

// 获取教师操作按钮文本
const getTeacherActionText = (teacher) => {
  if (selectedTeacher.value?.id === teacher.id) {
    // 当前选中的主讲教师，显示申请状态
    return userQueues.value.has(teacher.id) ? '退出排队' : '申请'
  } else {
    // 其他教师，显示跳转
    return '查看详情'
  }
}

const joinTeacherQueue = (teacher) => {
  // 检查用户是否已经在其他老师的队列中
  if (userQueues.value.size > 0 && !userQueues.value.has(teacher.id)) {
    // 用户已经在其他老师的队列中，不允许排队
    ElMessage.warning('您只能申请一位主讲教师，如需申请其他教师，请先退出当前排队')
    return
  }

  // 初始化排队队列（如果还没有）
  if (!teacherQueues.value[teacher.id]) {
    teacherQueues.value[teacher.id] = []
  }

  // 加入排队
  userQueues.value.add(teacher.id)
  teacherQueues.value[teacher.id].push('current_user') // 添加当前用户到队列末尾
  const userPosition = teacherQueues.value[teacher.id].length
  userQueuePositions.value[teacher.id] = userPosition

  const queueCount = teacherQueues.value[teacher.id].length
  ElMessage.success(`已加入${teacher.name}老师的排队，当前排队人数：${queueCount}人`)

  // 添加系统消息到对应老师的聊天室
  const queueMessage = {
    id: Date.now(),
    type: 'system',
    content: `您已加入${teacher.name}老师的排队，当前排队第${userPosition}位`,
    time: Date.now()
  }

  // 如果当前正在该老师的聊天室，则添加消息
  if (selectedTeacher.value?.id === teacher.id) {
    chatMessages.value.push(queueMessage)
  } else {
    // 如果不在该老师的聊天室，保存到对应的聊天室
    if (!teacherChatRooms.value[teacher.id]) {
      teacherChatRooms.value[teacher.id] = []
    }
    teacherChatRooms.value[teacher.id].push(queueMessage)
  }
}

const leaveTeacherQueue = (teacher) => {
  if (userQueues.value.has(teacher.id)) {
    userQueues.value.delete(teacher.id)

    // 从队列中移除当前用户
    const queue = teacherQueues.value[teacher.id] || []
    const userIndex = queue.indexOf('current_user')
    if (userIndex > -1) {
      queue.splice(userIndex, 1)
    }

    // 清除用户位置记录
    delete userQueuePositions.value[teacher.id]

    ElMessage.success(`已退出${teacher.name}老师的排队`)

    // 添加系统消息
    const queueMessage = {
      id: Date.now(),
      type: 'system',
      content: `您已退出${teacher.name}老师的排队`,
      time: Date.now()
    }

    // 如果当前正在该老师的聊天室，则添加消息
    if (selectedTeacher.value?.id === teacher.id) {
      chatMessages.value.push(queueMessage)
    } else {
      // 如果不在该老师的聊天室，保存到对应的聊天室
      if (!teacherChatRooms.value[teacher.id]) {
        teacherChatRooms.value[teacher.id] = []
      }
      teacherChatRooms.value[teacher.id].push(queueMessage)
    }
  }
}

// 私聊功能已移除，因为不再需要
// const startPrivateChat = (teacher) => {
//   ElMessage.success(`开始与 ${teacher.name} 私聊`)
//   // 这里可以打开私聊窗口或跳转到私聊页面
// }

// 查看资料功能已移除，因为不再需要
// const viewTeacherProfile = (teacher) => {
//   ElMessage.info(`查看 ${teacher.name} 的详细资料`)
//   // 这里可以显示老师详细资料弹窗或跳转到资料页面
// }

const getStatusText = (status) => {
  const statusMap = {
    online: '在线',
    busy: '忙碌',
    offline: '离线'
  }
  return statusMap[status] || '未知'
}

// 获取排队显示文本
const getQueueDisplayText = (teacher) => {
  const queue = teacherQueues.value[teacher.id] || []
  const queueCount = queue.length
  const isInQueue = userQueues.value.has(teacher.id)

  if (isInQueue) {
    // 用户已参与排队，显示前面还有多少人
    const userPosition = userQueuePositions.value[teacher.id] || 1
    const peopleAhead = userPosition - 1
    return peopleAhead > 0 ? `前面还有${peopleAhead}人` : '即将轮到'
  } else {
    // 用户未参与排队，显示总排队人数
    return `排队人数：${queueCount}人`
  }
}

// 初始化老师的聊天室
const initializeTeacherChatRoom = (teacher) => {
  const universityName = lectureData.value.universityName || '未知大学'

  // 为每个老师创建独特的欢迎消息
  let welcomeMessage = ''
  if (teacher.status === 'online') {
    welcomeMessage = `欢迎来到${teacher.name}老师的宣讲聊天室！${teacher.name}老师（${teacher.title}）目前在线，可以为您解答关于${teacher.specialties?.join('、') || '专业'}的问题。`
  } else if (teacher.status === 'busy') {
    welcomeMessage = `欢迎来到${teacher.name}老师的宣讲聊天室！${teacher.name}老师当前忙碌，会尽快回复您的消息。您可以先了解${teacher.specialties?.join('、') || '专业'}相关内容。`
  } else {
    welcomeMessage = `欢迎来到${teacher.name}老师的宣讲聊天室！${teacher.name}老师当前离线，您可以先留言或了解${teacher.specialties?.join('、') || '专业'}相关内容。`
  }

  chatMessages.value = [
    {
      id: Date.now(),
      type: 'system',
      content: welcomeMessage,
      time: Date.now()
    }
  ]

  // 保存到老师的聊天室
  teacherChatRooms.value[teacher.id] = [...chatMessages.value]
}

// 初始化在线对话宣讲数据
const initializeChatData = () => {
  // 确保基础数据存在
  const universityLogo = lectureData.value.universityLogo || 'https://via.placeholder.com/40x40/FF7800/FFFFFF?text=校'
  const speakerName = lectureData.value.speaker || '主讲人'

  // 初始化主讲人数据
  speakerData.value = {
    name: speakerName,
    title: '招生办主任',
    bio: '负责招生政策解读和咨询工作',
    avatar: universityLogo
  }

  // 初始化在线用户
  onlineUsers.value = [
    {
      id: 1,
      name: speakerName,
      avatar: universityLogo,
      role: 'speaker'
    },
    {
      id: 2,
      name: '我',
      avatar: 'https://via.placeholder.com/40x40/2196F3/FFFFFF?text=我',
      role: 'user'
    },
    {
      id: 3,
      name: '李同学',
      avatar: 'https://via.placeholder.com/40x40/4CAF50/FFFFFF?text=李',
      role: 'user'
    },
    {
      id: 4,
      name: '王家长',
      avatar: 'https://via.placeholder.com/40x40/FF9800/FFFFFF?text=王',
      role: 'user'
    }
  ]

  // 初始化聊天消息
  chatMessages.value = [
    {
      id: 1,
      type: 'system',
      content: `欢迎来到${lectureData.value.universityName || '高校'} - ${lectureData.value.title || '宣讲'} 宣讲聊天室`,
      time: Date.now()
    }
  ]
}

// 工具函数
const formatNumber = (num) => {
  if (num >= 10000) {
    return (num / 10000).toFixed(1) + 'w'
  }
  return num.toString()
}

const formatTime = (timestamp) => {
  const date = new Date(timestamp)
  const hours = date.getHours().toString().padStart(2, '0')
  const minutes = date.getMinutes().toString().padStart(2, '0')
  return `${hours}:${minutes}`
}

// 模拟数据更新
const startViewerCountSimulation = () => {
  const interval = setInterval(() => {
    const change = Math.floor(Math.random() * 20) - 10
    viewerCount.value = Math.max(100, viewerCount.value + change)
  }, 5000)

  onUnmounted(() => clearInterval(interval))
}

// 模拟排队人数变化
const startQueueSimulation = () => {
  const interval = setInterval(() => {
    if (!isLive.value) {
      // 为每个老师随机模拟排队人数变化
      Object.keys(teacherQueues.value).forEach(teacherId => {
        const queue = teacherQueues.value[teacherId] || []
        const change = Math.floor(Math.random() * 5) - 2 // -2, -1, 0, 1, 2

        if (change > 0) {
          // 添加模拟用户到队列
          for (let i = 0; i < change; i++) {
            queue.push(`sim_user_${Date.now()}_${i}`)
          }
        } else if (change < 0) {
          // 从队列中移除模拟用户（保留当前用户）
          const simUsers = queue.filter(user => user.startsWith('sim_user_'))
          const removeCount = Math.min(Math.abs(change), simUsers.length)

          for (let i = 0; i < removeCount; i++) {
            const index = queue.indexOf(simUsers[i])
            if (index > -1) {
              queue.splice(index, 1)
            }
          }
        }

        // 更新用户位置信息
        if (userQueues.value.has(teacherId)) {
          const userIndex = queue.indexOf('current_user')
          if (userIndex > -1) {
            userQueuePositions.value[teacherId] = userIndex + 1
          }
        }
      })
    }
  }, 8000) // 每8秒更新一次

  onUnmounted(() => clearInterval(interval))
}


// 生命周期
onMounted(async () => {
  // 先加载直播间数据
  await loadLiveData()

  // 初始化数据
  initializeData()

  // 初始化老师列表数据
  initializeTeacherData()

  // 启动排队人数模拟
  startQueueSimulation()

  // 初始化页面
  console.log('直播间已加载:', lectureData.value.title)

  // 添加全屏事件监听
  document.addEventListener('fullscreenchange', handleFullscreenChange)
  document.addEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.addEventListener('mozfullscreenchange', handleFullscreenChange)
  document.addEventListener('MSFullscreenChange', handleFullscreenChange)

  // 添加键盘事件监听
  document.addEventListener('keydown', handleEscapeKey)
})

onUnmounted(() => {
  // 清理事件监听
  document.removeEventListener('fullscreenchange', handleFullscreenChange)
  document.removeEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.removeEventListener('mozfullscreenchange', handleFullscreenChange)
  document.removeEventListener('MSFullscreenChange', handleFullscreenChange)
  document.removeEventListener('keydown', handleEscapeKey)
  document.removeEventListener('click', handleClickOutside)

  // 清理语音进度
  stopVoiceProgress()
})
</script>

<style scoped>
.live-container {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  max-width: 1000px;
  margin: 0 auto;
  /* background: #F5F5F7; */
}

/* 直播页面标题 */
.live-page-title {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  padding: 16px 32px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  box-shadow: 0 2px 12px rgba(255, 120, 0, 0.15);
}

.title-content {
  display: flex;
  align-items: center;
  gap: 32px;
  flex: 1;
}

.speaker-info-inline {
  display: flex;
  align-items: center;
  justify-content: center;
}

.speaker-basic-info {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  font-size: 14px;
}

.speaker-label {
  opacity: 0.9;
  font-weight: 500;
}

.speaker-name {
  font-weight: 600;
  font-size: 15px;
}

.speaker-title {
  opacity: 0.95;
  font-size: 13px;
}

.speaker-department {
  opacity: 0.9;
  font-size: 13px;
}

.speaker-specialties {
  opacity: 0.9;
  font-size: 13px;
  color: #ffffff;
  font-weight: 500;
}

/* Tab栏样式 */
.lecture-tabs {
  background: white;
  border-bottom: 2px solid #F0F0F0;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.tabs-container {
  display: flex;
  align-items: center;
}

.tab-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 16px 24px;
  background: none;
  border: none;
  border-bottom: 3px solid transparent;
  color: #666666;
  font-weight: 500;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
}

.tab-btn:hover {
  color: #FF7800;
  background: rgba(255, 120, 0, 0.05);
}

.tab-btn.active {
  color: #FF7800;
  border-bottom-color: #FF7800;
  background: rgba(255, 120, 0, 0.1);
}

.tab-btn .el-icon {
  font-size: 16px;
}

.title-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
  flex: 1;
}

.back-button {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: rgba(255,255,255,0.2);
  border: none;
  cursor: pointer;
  border-radius: 6px;
  transition: all 0.2s;
  color: white;
}

.back-button:hover {
  background: rgba(255,255,255,0.3);
  transform: translateX(-2px);
}

.title-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.page-title {
  font-size: 20px;
  font-weight: 700;
  margin: 0;
  color: white;
}

.subtitle {
  font-size: 14px;
  opacity: 0.9;
  font-weight: 500;
}

.viewers {
  background: rgba(255,255,255,0.2);
  padding: 4px 12px;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
}

.back-button {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: transparent;
  border: none;
  cursor: pointer;
  border-radius: 6px;
  transition: background 0.2s;
}

.back-button:hover {
  background: #F5F5F7;
}

.live-info {
  display: flex;
  align-items: center;
  gap: 16px;
}

.university-logo img {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #FF7800;
}

.lecture-info h2 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
}

.lecture-meta {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #666;
}

.separator {
  color: #DDD;
}

.status.live {
  color: #FF4D4F;
  font-weight: 600;
}

.status.offline {
  color: #999;
}

/* 主要内容 */
.live-main {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 20px;
  min-height: 0;
  transition: margin-top 0.3s ease;
}

/* Tab内容样式 */
.tab-content {
  width: 100%;
  display: flex;
  flex-direction: column;
  gap: 20px;
  flex: 1;
  min-height: 0;
}

.video-content {
  display: flex;
  gap: 20px;
  width: 100%;
  height: 100%;
  min-height: 0; /* 允许flex收缩 */
  align-items: stretch; /* 子元素拉伸到相同高度 */
  justify-content: start;
}

/* 在线对话宣讲样式 */
.chat-lecture-main {
  display: flex;
  gap: 20px;
  height: calc(100vh - 200px);
}

.chat-lecture-main .chat-section {
  flex: 1;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  display: flex;
  flex-direction: column;
}

.chat-lecture-main .info-section {
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.queue-card, .speaker-card, .intro-card, .users-card {
  background: white;
  border-radius: 8px;
  padding: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.speaker-info {
  display: flex;
  gap: 12px;
  margin-bottom: 12px;
}

.speaker-details {
  flex: 1;
}

.speaker-name {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.speaker-title {
  font-size: 14px;
  color: #666;
}

.speaker-bio {
  font-size: 13px;
  color: #666;
  line-height: 1.4;
}

.queue-card h4,
.speaker-card h4,
.intro-card h4,
.users-card h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 12px 0;
}

/* 在线对话宣讲排队样式 */
.queue-status-info {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.queue-display {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 16px;
  background: #FFF4E6;
  border-radius: 8px;
  border: 1px solid #FFE4CC;
}

.queue-number {
  font-size: 24px;
  font-weight: 700;
  color: #FF7800;
}

.queue-label {
  font-size: 14px;
  color: #666;
}

.queue-divider {
  height: 1px;
  background: #F0F0F0;
  margin: 4px 0;
}

.join-queue-btn,
.leave-queue-btn {
  width: 100%;
  padding: 10px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.join-queue-btn {
  background: #FF7800;
  color: white;
}

.join-queue-btn:hover {
  background: #e55a00;
}

.leave-queue-btn {
  background: #999;
  color: white;
}

.leave-queue-btn:hover {
  background: #666;
}

.queue-count-chat {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 4px 8px;
  background: #FFF4E6;
  color: #FF7800;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.intro-card p {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
  margin: 0;
}

.users-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.user-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 4px 0;
}

.user-name {
  flex: 1;
  font-size: 14px;
  color: #333;
}

.room-info {
  display: flex;
  gap: 16px;
  align-items: center;
}

.online-count {
  font-size: 14px;
  color: #666;
}

.lecture-status {
  font-size: 12px;
  padding: 2px 8px;
  border-radius: 12px;
  font-weight: 600;
}

.lecture-status.live {
  background: #FFF1F0;
  color: #FF4D4F;
}

.lecture-status.upcoming {
  background: #FFF7E6;
  color: #FF7800;
}

.lecture-status.finished {
  background: #F5F5F5;
  color: #999;
}

.message-item {
  display: flex;
  gap: 8px;
  margin-bottom: 16px;
}

.message-item.own-message {
  flex-direction: row-reverse;
}

.message-item.own-message .message-content {
  background: #E6F7FF;
  border-radius: 8px 8px 0 8px;
}

.message-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.message-item .username {
  font-size: 12px;
  font-weight: 600;
  color: #333;
}

.message-item .timestamp {
  font-size: 11px;
  color: #999;
}

.message-text {
  font-size: 14px;
  color: #333;
  line-height: 1.4;
  word-wrap: break-word;
}

.system-message {
  text-align: center;
  color: #999;
  font-size: 12px;
  padding: 8px 0;
  margin-bottom: 16px;
}

.input-section {
  padding: 16px;
  border-top: 1px solid #F0F0F0;
}

.input-section .input-container {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.input-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

/* 语音宣讲样式 */
.voice-lecture-main {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.voice-player-section {
  background: white;
  border-radius: 8px;
  padding: 24px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.voice-player-card {
  display: flex;
  gap: 20px;
  align-items: center;
}

.voice-cover {
  position: relative;
  width: 120px;
  height: 120px;
  border-radius: 8px;
  overflow: hidden;
}

.voice-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.voice-controls {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
}

.voice-play-btn {
  width: 64px;
  height: 64px;
  background: rgba(0,0,0,0.7);
  border: none;
  border-radius: 50%;
  color: white;
  cursor: pointer;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  transition: all 0.3s ease;
  font-size: 10px;
}

.voice-play-btn .el-icon {
  font-size: 20px;
  margin-bottom: 2px;
}

.play-text,
.pause-text {
  font-size: 10px;
  line-height: 1;
}

.voice-play-btn:hover {
  background: rgba(0,0,0,0.9);
  transform: scale(1.1);
}

.voice-play-btn.playing {
  background: #FF7800;
}

.voice-info {
  flex: 1;
}

.voice-info h3 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 8px 0;
}

.voice-info p {
  font-size: 14px;
  color: #666;
  margin: 0 0 16px 0;
}

.voice-progress {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.progress-bar {
  height: 4px;
  background: #F0F0F0;
  border-radius: 2px;
  overflow: hidden;
}

.progress-fill {
  height: 100%;
  background: #FF7800;
  transition: width 0.3s ease;
}

.time-display {
  display: flex;
  justify-content: space-between;
  font-size: 12px;
  color: #666;
}

.voice-interaction {
  display: flex;
  gap: 20px;
}

.voice-chat-section {
  flex: 1;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  display: flex;
  flex-direction: column;
  height: 400px;
}

.voice-sidebar {
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.participants-card,
.voice-info-card,
.voice-queue-card {
  background: white;
  border-radius: 8px;
  padding: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.participants-card h4,
.voice-info-card h4,
.voice-queue-card h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 12px 0;
}

.participants-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.participant-item {
  display: flex;
  align-items: center;
  gap: 8px;
}

.participant-info {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.participant-name {
  font-size: 14px;
  color: #333;
}

.participant-status .el-icon {
  font-size: 16px;
}

.speaking-icon {
  color: #52C41A;
}

.muted-icon {
  color: #999;
}

.silent-icon {
  color: #CCC;
}

.voice-tools {
  display: flex;
  gap: 8px;
  align-items: center;
}

.voice-tools .tool-btn {
  display: flex;
  align-items: center;
  gap: 4px;
}

.voice-tools .tool-btn.muted {
  color: #999;
  background: #F5F5F5;
}

.mute-text {
  font-size: 10px;
}

.mute-indicator {
  font-size: 10px;
  color: #999;
  margin-left: 4px;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 4px 0;
}

.info-item .label {
  font-size: 14px;
  color: #666;
}

.info-item .value {
  font-size: 14px;
  color: #333;
}

.info-item .status {
  font-size: 12px;
  padding: 2px 8px;
  border-radius: 12px;
  font-weight: 600;
}

.info-item .status.live {
  background: #FFF1F0;
  color: #FF4D4F;
}

.info-item .status.paused {
  background: #FFF7E6;
  color: #FF7800;
}

.info-item .status.offline {
  background: #F5F5F5;
  color: #999;
}

/* 语音宣讲排队样式 */
.queue-status-voice {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.queue-display-voice {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 16px;
  background: #FFF4E6;
  border-radius: 8px;
  border: 1px solid #FFE4CC;
}

.join-queue-voice,
.leave-queue-voice {
  width: 100%;
  padding: 10px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.join-queue-voice {
  background: #FF7800;
  color: white;
}

.join-queue-voice:hover {
  background: #e55a00;
}

.leave-queue-voice {
  background: #999;
  color: white;
}

.leave-queue-voice:hover {
  background: #666;
}

/* 全屏模式下的样式调整 */
.live-container:fullscreen .live-main {
  margin-top: 0;
  padding: 0;
  max-width: 100%;
  height: 100vh;
  gap: 0;
}

.live-container:fullscreen .live-page-title {
  display: none;
}

.live-container:fullscreen .video-section {
  height: 100vh;
}

.live-container:fullscreen .video-player {
  height: 100vh;
  padding-bottom: 0;
}

.live-container:fullscreen .video-background {
  background: #000;
}

.live-container:fullscreen .interaction-section {
  position: fixed;
  bottom: 0;
  right: 0;
  width: 320px;
  height: 60vh;
  background: rgba(255,255,255,0.95);
  backdrop-filter: blur(10px);
}

.live-container:fullscreen .sidebar {
  position: fixed;
  bottom: 0;
  right: 0;
  width: 320px;
  height: 60vh;
  background: rgba(255,255,255,0.95);
  backdrop-filter: blur(10px);
}

.live-container:-webkit-full-screen .live-main,
.live-container:-moz-full-screen .live-main,
.live-container:-ms-fullscreen .live-main {
  margin-top: 0;
  padding: 0;
  max-width: 100%;
  height: 100vh;
}

.live-container:-webkit-full-screen .page-title-bar,
.live-container:-moz-full-screen .page-title-bar,
.live-container:-ms-fullscreen .page-title-bar {
  display: none;
}

.live-container:-webkit-full-screen .live-header,
.live-container:-moz-full-screen .live-header,
.live-container:-ms-fullscreen .live-header {
  position: fixed;
  top: 0;
  background: rgba(0,0,0,0.9);
}

/* 视频区域 */
.video-section {
  min-width: 0;
  max-width: 100%;
  min-height: 0; /* 允许收缩 */
  display: flex;
  flex-direction: column;
}

.video-container {
  position: relative;
  background: black;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 8px 32px rgba(0,0,0,0.12);
}

/* 分屏播放器样式 */
.split-video-player {
  display: flex;
  gap: 8px;
  width: 100%;
  height: 240px; /* 固定高度 */
  min-height: 0;
}

.video-player {
  position: relative;
  flex: 1;
  background: #000;
  border-radius: 8px;
  overflow: hidden;
  height: 100%;
}

/* 教师播放器 */
.teacher-player {
  flex: 1.5; /* 教师播放器稍大一些 */
}

/* 用户播放器 */
.user-player {
  flex: 1;
}

.video-label {
  position: absolute;
  top: 8px;
  left: 8px;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  z-index: 10;
  pointer-events: none;
}

.user-video-placeholder,
.teacher-video-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 8px;
}

.teacher-video-placeholder {
  color: #FF7800;
  font-size: 14px;
  /* background: linear-gradient(135deg, #FFF7E6, #FFE4CC); */
}

.teacher-video-placeholder .placeholder-icon {
  margin-bottom: 8px;
}

.user-video-placeholder {
  color: #666;
  font-size: 14px;
  /* background: linear-gradient(135deg, #F8F9FA, #E9ECEF); */
}

.user-video-placeholder .placeholder-icon {
  margin-bottom: 8px;
}

.user-video-active {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 8px;
  color: #52C41A;
  font-size: 14px;
  background: linear-gradient(135deg, #F6FFED, #D9F7BE);
}

.user-video-active .placeholder-icon {
  margin-bottom: 8px;
}

.video-background {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  display: flex;
  align-items: center;
  justify-content: center;
}

.video-background img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  opacity: 0.8;
}

.video-controls {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  text-align: center;
}

.play-button {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px 32px;
  background: rgba(0,0,0,0.8);
  color: white;
  border: none;
  border-radius: 50px;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.3s;
}

.play-button:hover {
  background: rgba(255,120,0,0.9);
  transform: scale(1.05);
}

.live-indicator {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: rgba(255,255,255,0.9);
  border-radius: 20px;
  font-size: 14px;
  font-weight: 600;
}

.live-dot {
  width: 8px;
  height: 8px;
  background: #FF4D4F;
  border-radius: 50%;
  animation: pulse 1.5s infinite;
}

@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

.quality-btn {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 4px 8px;
  background: #FF7800;
  color: white;
  border: none;
  border-radius: 12px;
  font-size: 12px;
  cursor: pointer;
  margin-left: 12px;
}

.viewer-count {
  position: absolute;
  top: 20px;
  right: 20px;
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  background: rgba(0,0,0,0.6);
  color: white;
  border-radius: 16px;
  font-size: 12px;
}

/* 播放器控制按钮组 */
.player-controls {
  display: flex;
  gap: 12px;
  padding: 16px;
  background: rgba(0, 0, 0, 0.8);
  z-index: 10;
  flex-wrap: wrap;
}

.control-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 16px;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 8px;
  cursor: pointer;
  font-size: 14px;
  backdrop-filter: blur(10px);
  transition: all 0.3s ease;
  white-space: nowrap;
}

.control-btn:hover {
  background: rgba(0, 0, 0, 0.85);
  border-color: rgba(255, 255, 255, 0.4);
  transform: translateY(-2px);
}

/* 麦克风按钮状态 */
.control-btn.microphone-btn {
  border-color: rgba(239, 68, 68, 0.3);
  position: relative;
}

.control-btn.microphone-btn.active {
  background: rgba(239, 68, 68, 0.8);
  border-color: rgba(239, 68, 68, 1);
  box-shadow: 0 0 10px rgba(239, 68, 68, 0.4);
}

.control-btn.microphone-btn.active::after {
  content: '';
  position: absolute;
  top: -2px;
  right: -2px;
  width: 8px;
  height: 8px;
  background: #ef4444;
  border-radius: 50%;
  border: 2px solid white;
  animation: pulse 2s infinite;
}

.control-btn.microphone-btn:hover {
  background: rgba(239, 68, 68, 0.2);
  border-color: rgba(239, 68, 68, 0.6);
}

.control-btn.microphone-btn.active:hover {
  background: rgba(239, 68, 68, 0.95);
  box-shadow: 0 0 15px rgba(239, 68, 68, 0.6);
}

/* 摄像头按钮状态 */
.control-btn.camera-btn {
  border-color: rgba(34, 197, 94, 0.3);
  position: relative;
}

.control-btn.camera-btn.active {
  background: rgba(34, 197, 94, 0.8);
  border-color: rgba(34, 197, 94, 1);
  box-shadow: 0 0 10px rgba(34, 197, 94, 0.4);
}

.control-btn.camera-btn.active::after {
  content: '';
  position: absolute;
  top: -2px;
  right: -2px;
  width: 8px;
  height: 8px;
  background: #22c55e;
  border-radius: 50%;
  border: 2px solid white;
  animation: pulse 2s infinite;
}

.control-btn.camera-btn:hover {
  background: rgba(34, 197, 94, 0.2);
  border-color: rgba(34, 197, 94, 0.6);
}

.control-btn.camera-btn.active:hover {
  background: rgba(34, 197, 94, 0.95);
  box-shadow: 0 0 15px rgba(34, 197, 94, 0.6);
}

/* 发送消息按钮状态 */
.control-btn.message-btn {
  border-color: rgba(251, 146, 60, 0.3);
}

.control-btn.message-btn:hover {
  background: rgba(251, 146, 60, 0.2);
  border-color: rgba(251, 146, 60, 0.6);
}

.control-btn.message-btn.active {
  background: rgba(251, 146, 60, 0.8);
  border-color: rgba(251, 146, 60, 1);
  box-shadow: 0 0 10px rgba(251, 146, 60, 0.4);
}

.control-btn.message-btn.active:hover {
  background: rgba(251, 146, 60, 0.95);
  box-shadow: 0 0 15px rgba(251, 146, 60, 0.6);
}

/* 弹幕输入框样式 */
.message-popup {
  position: absolute;
  bottom: 80px;
  left: 20px;
  right: 20px;
  z-index: 100;
  animation: slideUp 0.3s ease-out;
}

.message-input-wrapper {
  background: rgba(0, 0, 0, 0.85);
  backdrop-filter: blur(15px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 12px;
  padding: 16px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
}

.danmu-input {
  width: 100%;
  background: rgba(255, 255, 255, 0.1);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 8px;
  padding: 12px 16px;
  color: white;
  font-size: 14px;
  outline: none;
  transition: all 0.3s ease;
  margin-bottom: 12px;
}

.danmu-input::placeholder {
  color: rgba(255, 255, 255, 0.6);
}

.danmu-input:focus {
  background: rgba(255, 255, 255, 0.15);
  border-color: rgba(59, 130, 246, 0.8);
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
}

.message-input-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.char-count {
  color: rgba(255, 255, 255, 0.6);
  font-size: 12px;
}

.danmu-send-btn {
  background: rgba(251, 146, 60, 0.9) !important;
  color: white !important;
  border: 1px solid rgba(251, 146, 60, 1) !important;
  border-radius: 2px !important;
  padding: 8px 20px;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: 500;
  min-width: 60px;
  outline: none;
  box-sizing: border-box;
  white-space: nowrap;
  line-height: 1.2;
}

.danmu-send-btn:hover:not(:disabled) {
  background: rgba(251, 146, 60, 1) !important;
  border-color: rgba(251, 146, 60, 1) !important;
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(251, 146, 60, 0.4) !important;
}

.danmu-send-btn:disabled {
  background: transparent !important;
  color: rgba(255, 255, 255, 0.3) !important;
  border-color: rgba(255, 255, 255, 0.2) !important;
  cursor: not-allowed;
  transform: none !important;
  box-shadow: none !important;
}

@keyframes slideUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes pulse {
  0% {
    transform: scale(0.95);
    box-shadow: 0 0 0 0 rgba(255, 255, 255, 0.7);
  }

  70% {
    transform: scale(1);
    box-shadow: 0 0 0 10px rgba(255, 255, 255, 0);
  }

  100% {
    transform: scale(0.95);
    box-shadow: 0 0 0 0 rgba(255, 255, 255, 0);
  }
}

/* 响应式调整 */
@media (max-width: 768px) {
  .message-popup {
    bottom: 120px;
    left: 10px;
    right: 10px;
  }

  .message-input-wrapper {
    padding: 12px;
  }

  .danmu-input {
    padding: 10px 12px;
    font-size: 13px;
  }

  .danmu-send-btn {
    padding: 6px 16px;
    font-size: 13px;
    min-width: 50px;
  }
}

.control-btn .el-icon {
  font-size: 16px;
}

.control-btn span {
  font-size: 13px;
  font-weight: 500;
}

/* 响应式调整 */
@media (max-width: 768px) {
  .player-controls {
    flex-direction: column;
    gap: 8px;
    bottom: 70px;
    left: 10px;
  }

  .control-btn {
    padding: 8px 12px;
    font-size: 12px;
  }

  .control-btn span {
    display: none;
  }

  .control-btn .el-icon {
    font-size: 18px;
    margin: 0;
  }
}

.fullscreen-btn {
  position: absolute;
  bottom: 20px;
  right: 20px;
  width: 40px;
  height: 40px;
  background: rgba(0,0,0,0.6);
  color: white;
  border: none;
  border-radius: 50%;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
}

.quality-panel {
  position: absolute;
  top: 50%;
  right: 20px;
  transform: translateY(-50%);
  background: white;
  border-radius: 8px;
  box-shadow: 0 4px 16px rgba(0,0,0,0.15);
  z-index: 100;
}

.quality-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 16px;
  cursor: pointer;
  transition: background 0.2s;
}

.quality-item:hover {
  background: #F5F5F7;
}

.quality-item.active {
  background: #FFF4E6;
  color: #FF7800;
}

/* 排队功能样式 */
.queue-count {
  position: absolute;
  top: 20px;
  left: 20px;
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  background: rgba(255, 120, 0, 0.9);
  color: white;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 600;
}

.queue-button {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  padding: 20px 32px;
  background: rgba(255, 120, 0, 0.9);
  color: white;
  border: none;
  border-radius: 50px;
  font-size: 16px;
  cursor: pointer;
  transition: all 0.3s;
}

.queue-button:hover {
  background: rgba(255, 120, 0, 1);
  transform: scale(1.05);
}

.queue-info {
  text-align: center;
}

.queue-text {
  font-size: 18px;
  font-weight: 600;
  display: block;
}

.queue-position {
  font-size: 14px;
  opacity: 0.9;
  display: block;
}

.leave-queue-btn {
  margin-top: 8px;
  padding: 6px 16px;
  background: rgba(255, 255, 255, 0.2);
  border: 1px solid rgba(255, 255, 255, 0.5);
  border-radius: 20px;
  color: white;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.2s;
}

.leave-queue-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

.queue-action-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: #FF7800;
  border: none;
  border-radius: 20px;
  color: white;
  cursor: pointer;
  transition: all 0.3s;
  position: relative;
  font-weight: 500;
}

.queue-action-btn:hover {
  background: #e55a00;
  transform: translateY(-1px);
}

.queue-action-btn.queued {
  background: #FF7800;
}

.queue-action-btn.queued:hover {
  background: #e55a00;
  transform: translateY(-1px);
}

.queue-info {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  text-align: left;
}

.queue-status {
  font-size: 14px;
  font-weight: 500;
  margin-bottom: 2px;
}

.queue-position {
  font-size: 11px;
  opacity: 0.9;
  font-weight: 400;
}

.queue-badge {
  background: rgba(255, 255, 255, 0.3);
  color: white;
  font-size: 12px;
  padding: 2px 6px;
  border-radius: 10px;
  margin-left: 4px;
  font-weight: 600;
}

/* 视频信息栏 */
.video-info-bar {
  background: white;
  padding: 16px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 12px;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.info-left h3 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
}

.video-meta {
  font-size: 14px;
  color: #666;
}

.info-right {
  display: flex;
  gap: 12px;
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: white;
  border: 1px solid #E5E5E5;
  border-radius: 20px;
  color: #666;
  cursor: pointer;
  transition: all 0.3s;
}

.action-btn:hover {
  border-color: #FF7800;
  color: #FF7800;
}

.action-btn.active {
  background: #FF7800;
  color: white;
  border-color: #FF7800;
}

/* 互动区域 */
.interaction-section {
  width: 100%; /* 宽度占父容器100% */
  flex: 1; /* 允许拉伸填充剩余空间 */
  display: flex;
  flex-direction: column;
  min-height: 0; /* 允许flex收缩 */
  overflow: hidden; /* 防止内容溢出 */
}

.interaction-section .chat-section {
  height: 100%;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  display: flex;
  flex-direction: column;
  overflow: hidden; /* 防止内容溢出 */
}

/* 老师列表样式 */
.teacher-list {
  width: 280px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  display: flex;
  flex-direction: column;
  height: 600px;
  flex-shrink: 0;
}

.teacher-list-header {
  padding: 16px;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: #FAFAFA;
  border-radius: 8px 8px 0 0;
}

.teacher-list-header h3 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.teacher-count {
  font-size: 12px;
  color: #666;
  background: #F0F0F0;
  padding: 2px 8px;
  border-radius: 10px;
  font-weight: 500;
}

.teacher-list-content {
  flex: 1;
  overflow-y: auto;
  padding: 8px;
}

.teacher-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.2s ease;
  border: 1px solid transparent;
  margin-bottom: 4px;
  background: #FAFAFA;
}

.teacher-item:hover {
  background: #F5F5F7;
  border-color: #E0E0E0;
  transform: translateX(2px);
}

.teacher-item.active {
  background: linear-gradient(135deg, #FFF4E6, #FFF9F5);
  border-color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.15);
}

.teacher-avatar {
  position: relative;
  flex-shrink: 0;
}

.teacher-status {
  position: absolute;
  bottom: -2px;
  right: -2px;
  width: 12px;
  height: 12px;
  border-radius: 50%;
  border: 2px solid white;
  box-shadow: 0 2px 4px rgba(0,0,0,0.2);
}

.teacher-status.online {
  background: #52C41A;
  animation: pulse-green 2s infinite;
}

.teacher-status.busy {
  background: #FF9800;
  animation: pulse-orange 2s infinite;
}

.teacher-status.offline {
  background: #999;
}

@keyframes pulse-green {
  0%, 100% {
    transform: scale(1);
    opacity: 1;
  }
  50% {
    transform: scale(1.1);
    opacity: 0.8;
  }
}

@keyframes pulse-orange {
  0%, 100% {
    transform: scale(1);
    opacity: 1;
  }
  50% {
    transform: scale(1.1);
    opacity: 0.8;
  }
}

.teacher-info {
  flex: 1;
  min-width: 0;
}

.teacher-name {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.teacher-title {
  font-size: 12px;
  color: #666;
  margin-bottom: 4px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.teacher-specialties {
  font-size: 11px;
  color: #FF7800;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  font-weight: 500;
}

.teacher-status-text {
  font-size: 11px;
  font-weight: 500;
  padding: 2px 6px;
  border-radius: 4px;
  display: inline-block;
}

.teacher-status-text.online {
  color: #52C41A;
  background: #F6FFED;
}

.teacher-status-text.busy {
  color: #FF9800;
  background: #FFF7E6;
}

.teacher-status-text.offline {
  color: #999;
  background: #F5F5F5;
}

.teacher-queue-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  gap: 4px;
}

.teacher-queue-btn {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 6px 12px;
  border: none;
  border-radius: 16px;
  cursor: pointer;
  transition: all 0.2s ease;
  background: #FF7800;
  color: white;
  font-size: 12px;
  font-weight: 500;
  min-width: 60px;
  justify-content: center;
}

.teacher-queue-btn:hover {
  background: #e55a00;
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.3);
}

.teacher-queue-btn.in-queue {
  background: #52C41A;
}

.teacher-queue-btn.in-queue:hover {
  background: #389e0d;
  box-shadow: 0 2px 8px rgba(82, 196, 26, 0.3);
}

.queue-text {
  font-size: 12px;
  font-weight: 500;
}

.queue-count-display {
  font-size: 10px;
  color: #666;
  font-weight: 600;
  text-align: center;
  padding: 2px 6px;
  background: #F5F5F7;
  border-radius: 8px;
  min-width: 36px;
  white-space: nowrap;
}

/* 侧边栏教师列表样式 */
.teacher-list-sidebar {
  width: 100%;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  display: flex;
  flex-direction: column;
  max-height: 400px;
  margin-bottom: 16px;
}

.teacher-list-sidebar .teacher-list-header {
  padding: 12px 16px;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: #FAFAFA;
  border-radius: 8px 8px 0 0;
}

.teacher-list-sidebar .teacher-list-header h4 {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.teacher-list-sidebar .teacher-list-content {
  flex: 1;
  overflow-y: auto;
  padding: 8px;
}

.teacher-list-sidebar .teacher-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.2s ease;
  margin-bottom: 4px;
}

.teacher-list-sidebar .teacher-item:hover {
  background: #F5F5F7;
}

.teacher-list-sidebar .teacher-item.active {
  background: #FFF7E6;
  border: 1px solid #FFB366;
}

.teacher-list-sidebar .teacher-avatar {
  position: relative;
  flex-shrink: 0;
}

.teacher-list-sidebar .teacher-avatar .el-avatar {
  border: 2px solid #F0F0F0;
  transition: border-color 0.2s ease;
}

.teacher-list-sidebar .teacher-item.active .teacher-avatar .el-avatar {
  border-color: #FF7800;
}

.teacher-list-sidebar .teacher-info {
  flex: 1;
  min-width: 0;
}

.teacher-list-sidebar .teacher-name {
  font-size: 12px;
  font-weight: 600;
  color: #333;
  margin-bottom: 1px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.teacher-list-sidebar .teacher-title {
  font-size: 11px;
  color: #666;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.teacher-list-sidebar .teacher-status-text {
  font-size: 10px;
  font-weight: 500;
  padding: 1px 4px;
  border-radius: 3px;
  display: inline-block;
}

.teacher-list-sidebar .teacher-queue-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  gap: 2px;
}

.teacher-list-sidebar .teacher-queue-btn {
  display: flex;
  align-items: center;
  gap: 2px;
  padding: 4px 8px;
  border: none;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.2s ease;
  background: #FF7800;
  color: white;
  font-size: 10px;
  font-weight: 500;
  min-width: 40px;
  justify-content: center;
}

.teacher-list-sidebar .teacher-queue-btn:hover {
  background: #e55a00;
  transform: translateY(-1px);
  box-shadow: 0 1px 4px rgba(255, 120, 0, 0.3);
}

.teacher-list-sidebar .teacher-queue-btn.in-queue {
  background: #52C41A;
}

.teacher-list-sidebar .teacher-queue-btn.in-queue:hover {
  background: #389e0d;
  box-shadow: 0 1px 4px rgba(82, 196, 26, 0.3);
}

.teacher-list-sidebar .queue-count-display {
  font-size: 10px;
  color: #666;
  white-space: nowrap;
}

.chat-section {
  width: 100%;
  height: 500px; /* 简单固定高度 */
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  display: flex;
  flex-direction: column;
}

.chat-header {
  flex-shrink: 0; /* 不缩放，保持固定高度 */
  min-height: 45px; /* 最小高度 */
  max-height: 55px; /* 最大高度，允许小幅缩放 */
  padding: 12px 16px; /* 稍微减少padding */
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.chat-header h3 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.chat-tools {
  display: flex;
  gap: 8px;
}

.tool-btn {
  width: 32px;
  height: 32px;
  background: transparent;
  border: none;
  color: #666;
  cursor: pointer;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s;
}

.tool-btn:hover {
  background: #F5F5F7;
  color: #333;
}

.chat-messages {
  flex: 1; /* 使用flex布局，自适应高度 */
  min-height: 200px; /* 设置较小的最小高度以适应缩放 */
  max-height: none; /* 移除固定最大高度限制 */
  padding: 16px;
  overflow-y: auto; /* 自动滚动 */
  border-bottom: 1px solid #F0F0F0;
}

.chat-message {
  margin-bottom: 12px;
}

.system-message {
  text-align: center;
  color: #999;
  font-size: 12px;
  padding: 4px 0;
}

.user-message {
  display: flex;
  gap: 8px;
}

.user-avatar img {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  object-fit: cover;
}

.message-content {
  flex: 1;
  min-width: 0;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.username {
  font-size: 12px;
  font-weight: 600;
}

.timestamp {
  font-size: 11px;
  color: #999;
}

.message-text {
  font-size: 14px;
  color: #333;
  line-height: 1.4;
  word-wrap: break-word;
}

/* 输入区域 */
.chat-input-area {
  flex-shrink: 0; /* 不缩放，保持固定高度 */
  height: auto; /* 自适应高度 */
  min-height: 60px; /* 较小的最小高度以适应缩放 */
  max-height: 100px; /* 合理的最大高度 */
  padding: 12px; /* 稍微减少padding */
  background: white;
  border-radius: 8px;
}

.emoji-panel {
  margin-bottom: 8px;
  padding: 8px;
  background: #F8F8F8;
  border-radius: 8px;
}

.emoji-grid {
  display: grid;
  grid-template-columns: repeat(10, 1fr);
  gap: 4px;
}

.emoji-item {
  text-align: center;
  padding: 4px;
  cursor: pointer;
  border-radius: 4px;
  transition: background 0.2s;
}

.emoji-item:hover {
  background: #E8E8E8;
}

.input-container {
  display: flex;
  align-items: center;
  gap: 8px;
}

.emoji-btn {
  width: 32px;
  height: 32px;
  background: #F5F5F7;
  border: none;
  border-radius: 50%;
  font-size: 16px;
  cursor: pointer;
}

.message-input {
  flex: 1;
  padding: 8px 12px;
  border: 1px solid #E5E5E5;
  border-radius: 16px;
  outline: none;
  font-size: 14px;
  transition: border-color 0.3s;
}

.message-input:focus {
  border-color: #FF7800;
}

.send-btn {
  width: 32px;
  height: 32px;
  background: #FF7800;
  border: none;
  border-radius: 50%;
  color: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s;
}

.send-btn:disabled {
  background: #CCC;
  cursor: not-allowed;
}

/* 侧栏 */
.sidebar {
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.host-card, .stats-card, .recommend-card, .faq-card {
  background: white;
  border-radius: 8px;
  padding: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.host-avatar img {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  object-fit: cover;
  margin-bottom: 12px;
  border: 2px solid #FF7800;
}

.host-info h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 8px 0;
}

.host-desc {
  font-size: 13px;
  color: #666;
  line-height: 1.4;
  margin: 0 0 12px 0;
}

.follow-btn {
  width: 100%;
  padding: 8px;
  background: white;
  border: 1px solid #FF7800;
  color: #FF7800;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 600;
  transition: all 0.3s;
}

.follow-btn.active {
  background: #FF7800;
  color: white;
}

/* 侧边栏排队信息样式 */
.queue-info-section {
  margin: 12px 0;
  padding: 12px;
  background: #FFF4E6;
  border-radius: 6px;
  border: 1px solid #FFE4CC;
}

.queue-status {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.queue-count-info {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #FF7800;
  font-weight: 600;
}

.queue-action-small {
  display: flex;
  justify-content: center;
}

.join-queue-small,
.leave-queue-small {
  padding: 6px 12px;
  border: none;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.join-queue-small {
  background: #FF7800;
  color: white;
}

.join-queue-small:hover {
  background: #e55a00;
}

.leave-queue-small {
  background: #999;
  color: white;
}

.leave-queue-small:hover {
  background: #666;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
  margin-top: 12px;
}

.stat-item {
  text-align: center;
}

.stat-number {
  font-size: 18px;
  font-weight: 700;
  color: #333;
}

.stat-label {
  font-size: 12px;
  color: #666;
  margin-top: 2px;
}

.recommend-item {
  display: flex;
  gap: 8px;
  padding: 8px 0;
  cursor: pointer;
  transition: background 0.2s;
  border-radius: 4px;
}

.recommend-item:hover {
  background: #F5F5F7;
}

.recommend-cover {
  width: 80px;
  height: 60px;
  border-radius: 6px;
  object-fit: cover;
}

.recommend-info {
  flex: 1;
  min-width: 0;
}

.recommend-info h5 {
  font-size: 13px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
  line-height: 1.3;
}

.recommend-info p {
  font-size: 12px;
  color: #666;
  margin: 0 0 4px 0;
}

.recommend-status {
  font-size: 11px;
  padding: 2px 6px;
  border-radius: 10px;
}

.recommend-status.upcoming {
  background: #FFF1F0;
  color: #FF4D4F;
}

.recommend-status.registering {
  background: #F6FFED;
  color: #52C41A;
}

/* 顶部内容区域布局 */
.top-content-area {
  display: flex;
  gap: 24px;
  width: 100%;
  margin: 24px auto;
  height: calc(100vh - 180px);
  min-height: 600px;
  align-items: stretch;
}

/* 主要内容区域 */
.live-main {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-width: 0;
  height: 100%;
}

/* 右侧边栏容器 */
.right-sidebar {
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex-shrink: 0;
  height: 100%;
  overflow-y: auto;
}

/* 主讲老师板块样式 */
.speaker-card {
  background: white;
  border-radius: 8px;
  padding: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  flex-shrink: 0;
}

.speaker-card .speaker-header {
  margin-bottom: 12px;
  padding-bottom: 8px;
  border-bottom: 1px solid #F0F0F0;
}

.speaker-card .speaker-header h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.speaker-content {
  display: flex;
  align-items: center;
}

.speaker-compact {
  display: flex;
  align-items: center;
  gap: 12px;
  width: 100%;
}

.speaker-avatar-small {
  position: relative;
  flex-shrink: 0;
}

.speaker-status-small {
  position: absolute;
  bottom: -2px;
  right: -2px;
  width: 12px;
  height: 12px;
  border-radius: 50%;
  border: 2px solid white;
  box-shadow: 0 2px 4px rgba(0,0,0,0.2);
}

.speaker-status-small.online {
  background: #52C41A;
  animation: pulse-green 2s infinite;
}

.speaker-status-small.busy {
  background: #FF9800;
  animation: pulse-orange 2s infinite;
}

.speaker-status-small.offline {
  background: #999;
}

.speaker-info-compact {
  flex: 1;
  min-width: 0;
}

.speaker-name-small {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.speaker-title-small {
  font-size: 12px;
  color: #666;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.speaker-department-small {
  font-size: 11px;
  color: #999;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.speaker-actions-compact {
  display: flex;
  flex-direction: column;
  gap: 4px;
  flex-shrink: 0;
}

.action-btn-small {
  width: 28px;
  height: 28px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s ease;
  background: #F0F0F0;
  color: #666;
}

.action-btn-small:hover {
  background: #E0E0E0;
  color: #333;
  transform: scale(1.1);
}

.action-btn-small:hover {
  background: #FFF4E6;
  color: #FF7800;
}

.no-speaker-compact {
  text-align: center;
  padding: 20px 0;
}

.no-speaker-text {
  color: #999;
  font-size: 13px;
  font-style: italic;
}

/* 右侧常见问题板块 */
.faq-sidebar {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  flex: 1;
  display: flex;
  flex-direction: column;
  /* min-height: 100%; */
  overflow-y: auto;
}

.faq-sidebar .faq-header {
  margin-bottom: 20px;
  padding-bottom: 16px;
  border-bottom: 1px solid #E5E5E5;
}

.faq-sidebar .faq-header h4 {
  margin: 0 0 6px 0;
  color: #333333;
  font-size: 18px;
  font-weight: 600;
}

.faq-sidebar .faq-subtitle {
  color: #666666;
  font-size: 13px;
  line-height: 1.4;
}

.faq-sidebar .faq-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.faq-sidebar .faq-item {
  background: #FAFAFA;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  overflow: hidden;
  transition: all 0.3s ease;
  cursor: pointer;
}

.faq-sidebar .faq-item:hover {
  border-color: #FF7800;
  box-shadow: 0 2px 8px rgba(255, 120, 0, 0.1);
}

.faq-sidebar .faq-question {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 14px 16px;
  background: white;
  transition: background 0.3s ease;
}

.faq-sidebar .faq-item:hover .faq-question {
  background: #FFF9F5;
}

.faq-sidebar .question-text {
  flex: 1;
  color: #333333;
  font-size: 14px;
  font-weight: 500;
  line-height: 1.4;
  margin-right: 10px;
}

.faq-sidebar .question-icon {
  width: 20px;
  height: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #999999;
  transition: transform 0.3s ease, color 0.3s ease;
  flex-shrink: 0;
}

.faq-sidebar .question-icon.expanded {
  transform: rotate(180deg);
  color: #FF7800;
}

.faq-sidebar .faq-answer {
  padding: 0 16px;
  max-height: 0;
  overflow: hidden;
  transition: all 0.3s ease;
  background: white;
  border-top: 1px solid transparent;
}

.faq-sidebar .faq-answer.expanded {
  padding: 12px 16px 16px;
  max-height: 250px;
  border-top-color: #F0F0F0;
  color: #666666;
  font-size: 13px;
  line-height: 1.6;
}


/* 响应式设计 */
@media (max-width: 1200px) {
  .top-content-area {
    flex-direction: column;
    gap: 16px;
    padding: 0 16px;
  }

  .interaction-section {
    flex-direction: column;
    gap: 16px;
  }

  .teacher-list {
    width: 100%;
    height: 200px;
  }

  .teacher-list-content {
    display: flex;
    flex-direction: row;
    overflow-x: auto;
    overflow-y: hidden;
    gap: 8px;
    padding: 12px;
  }

  .teacher-item {
    flex-shrink: 0;
    width: 200px;
    margin-bottom: 0;
    margin-right: 8px;
  }

  .faq-sidebar {
    width: 100%;
    max-height: 400px;
    padding: 20px;
  }

  .faq-sidebar .faq-header h4 {
    font-size: 16px;
  }

  .faq-sidebar .question-text {
    font-size: 13px;
  }

  .faq-sidebar .faq-answer.expanded {
    font-size: 12px;
  }

  .sidebar {
    width: 100%;
    flex-direction: row;
    overflow-x: auto;
  }

  .host-card, .stats-card, .recommend-card {
    min-width: 280px;
  }
}

@media (max-width: 768px) {
  .top-content-area {
    flex-direction: column;
    gap: 16px;
    padding: 0 12px;
  }

  .interaction-section {
    flex-direction: column;
    gap: 12px;
  }

  .teacher-list {
    width: 100%;
    height: 180px;
  }

  .teacher-list-content {
    padding: 8px;
    gap: 6px;
  }

  .teacher-item {
    width: 160px;
    padding: 8px;
  }

  .teacher-avatar {
    width: 32px;
    height: 32px;
  }

  .teacher-name {
    font-size: 13px;
  }

  .teacher-title {
    font-size: 11px;
  }

  .teacher-actions {
    opacity: 1; /* 在移动端始终显示操作按钮 */
    flex-direction: row;
    gap: 2px;
  }

  .action-btn {
    width: 24px;
    height: 24px;
  }

  .chat-section {
    height: 400px;
  }

  .faq-sidebar {
    width: 100%;
    max-height: 350px;
    padding: 16px;
  }

  .faq-sidebar .faq-header h4 {
    font-size: 16px;
  }

  .faq-sidebar .question-text {
    font-size: 13px;
  }

  .faq-sidebar .faq-answer.expanded {
    font-size: 12px;
  }

  .header-content {
    padding: 0 12px;
  }

  .live-main {
    padding: 0;
    gap: 12px;
  }

  .interaction-section {
    flex-direction: column;
  }

  .chat-section {
    height: 400px;
  }

  .sidebar {
    width: 100%;
    flex-direction: column;
  }

  .lecture-info h2 {
    font-size: 16px;
  }

  .emoji-grid {
    grid-template-columns: repeat(6, 1fr);
  }
}

/* 错误状态样式 */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
  min-height: 400px;
  background-color: #f5f5f7;
}

.error-icon {
  font-size: 64px;
  color: #FF7800;
  margin-bottom: 20px;
}

.error-container h2 {
  color: #333333;
  margin: 0 0 12px 0;
  font-size: 24px;
  font-weight: 600;
}

.error-container p {
  color: #666666;
  margin: 0 0 24px 0;
  font-size: 16px;
  line-height: 1.5;
}

/* 语音宣讲博客样式 */
.voice-blog-main {
  display: flex;
  max-width: 1200px;
  margin: 0 auto;
  gap: 32px;
  padding: 32px 24px;
}

/* 博客文章区域 */
.blog-article {
  flex: 1;
  background: white;
  border-radius: 12px;
  padding: 32px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

/* 文章标题区域 */
.article-header {
  margin-bottom: 32px;
  padding-bottom: 24px;
  border-bottom: 1px solid #F0F0F0;
}

.university-badge {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
}

.badge-logo {
  width: 40px;
  height: 40px;
  border-radius: 8px;
  object-fit: cover;
}

.badge-name {
  font-size: 16px;
  font-weight: 600;
  color: #FF7800;
}

.article-title {
  font-size: 28px;
  font-weight: 700;
  color: #333333;
  margin: 0 0 20px 0;
  line-height: 1.3;
}

.article-meta {
  display: flex;
  gap: 24px;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #666666;
  font-size: 14px;
}

.meta-item .el-icon {
  font-size: 16px;
  color: #999999;
}

/* 文章摘要 */
.article-excerpt {
  margin-bottom: 32px;
  padding: 20px;
  background: #F8F9FA;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
}

.article-excerpt p {
  margin: 0;
  color: #555555;
  font-size: 16px;
  line-height: 1.6;
}

/* 音频播放器 */
.blog-audio-player {
  margin-bottom: 32px;
}

.audio-player-container {
  display: flex;
  align-items: center;
  gap: 20px;
  padding: 20px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border-radius: 12px;
  color: white;
}

.audio-cover {
  width: 80px;
  height: 80px;
  border-radius: 8px;
  overflow: hidden;
  flex-shrink: 0;
}

.audio-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.audio-controls {
  flex: 1;
  display: flex;
  align-items: center;
  gap: 16px;
}

.audio-play-btn {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  border: 2px solid white;
  background: rgba(255, 255, 255, 0.2);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
}

.audio-play-btn:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: scale(1.05);
}

.audio-play-btn .el-icon {
  font-size: 20px;
}

.audio-progress {
  flex: 1;
}

.progress-bar {
  height: 4px;
  background: rgba(255, 255, 255, 0.3);
  border-radius: 2px;
  margin-bottom: 8px;
  overflow: hidden;
}

.progress-fill {
  height: 100%;
  background: white;
  border-radius: 2px;
  transition: width 0.3s ease;
}

.time-display {
  display: flex;
  justify-content: space-between;
  font-size: 12px;
  opacity: 0.8;
}

.audio-actions {
  display: flex;
  gap: 8px;
}

.action-btn {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  border: 1px solid rgba(255, 255, 255, 0.3);
  background: rgba(255, 255, 255, 0.1);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-btn:hover {
  background: rgba(255, 255, 255, 0.2);
}

.action-btn.muted {
  background: rgba(255, 255, 255, 0.3);
}

/* 文章内容 */
.article-content {
  margin-bottom: 40px;
}

.article-content h2 {
  font-size: 22px;
  font-weight: 600;
  color: #333333;
  margin: 0 0 16px 0;
}

.article-content h3 {
  font-size: 18px;
  font-weight: 600;
  color: #444444;
  margin: 24px 0 12px 0;
}

.article-content p {
  color: #555555;
  font-size: 16px;
  line-height: 1.7;
  margin: 0 0 16px 0;
}

.article-content ul {
  margin: 16px 0;
  padding-left: 20px;
}

.article-content li {
  color: #555555;
  font-size: 16px;
  line-height: 1.6;
  margin-bottom: 8px;
}

/* 讨论区 */
.article-comments {
  border-top: 2px solid #F0F0F0;
  padding-top: 32px;
}

.comments-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.comments-header h3 {
  font-size: 20px;
  font-weight: 600;
  color: #333333;
  margin: 0;
}

.comments-count {
  color: #666666;
  font-size: 14px;
}

/* 评论表单 */
.comment-form {
  margin-bottom: 32px;
}

.comment-input-area {
  display: flex;
  gap: 16px;
  align-items: flex-start;
}

.comment-input-container {
  flex: 1;
}

.comment-textarea {
  width: 100%;
  padding: 12px 16px;
  border: 2px solid #E0E0E0;
  border-radius: 8px;
  font-size: 14px;
  line-height: 1.5;
  resize: vertical;
  transition: border-color 0.3s ease;
}

.comment-textarea:focus {
  outline: none;
  border-color: #FF7800;
}

.comment-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 12px;
}

.emoji-btn {
  background: none;
  border: none;
  font-size: 18px;
  cursor: pointer;
  padding: 4px;
  border-radius: 4px;
  transition: background-color 0.3s ease;
}

.emoji-btn:hover {
  background: #F0F0F0;
}

.submit-comment-btn {
  background: #FF7800;
  color: white;
  border: none;
  padding: 8px 20px;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
}

.submit-comment-btn:hover:not(:disabled) {
  background: #E56A00;
  transform: translateY(-1px);
}

.submit-comment-btn:disabled {
  background: #CCCCCC;
  cursor: not-allowed;
}

/* 评论列表 */
.comments-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.comment-item {
  padding: 20px;
  background: #F8F9FA;
  border-radius: 8px;
}

.system-comment {
  text-align: center;
  color: #666666;
  font-style: italic;
  font-size: 14px;
}

.user-comment {
  display: flex;
  gap: 12px;
}

.comment-avatar {
  flex-shrink: 0;
}

.comment-content {
  flex: 1;
}

.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.comment-username {
  font-weight: 600;
  font-size: 14px;
}

.comment-time {
  color: #999999;
  font-size: 12px;
}

.comment-text {
  color: #555555;
  font-size: 14px;
  line-height: 1.5;
}

/* 侧边栏 */
.blog-sidebar {
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.sidebar-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.card-header {
  padding: 20px 24px 16px;
  border-bottom: 1px solid #F0F0F0;
}

.card-header h4 {
  margin: 0;
  font-size: 18px;
  font-weight: 600;
  color: #333333;
}

.card-content {
  padding: 20px 24px;
}

/* 排队状态卡片 */
.queue-status-blog {
  text-align: center;
}

.queue-display-blog {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  margin-bottom: 20px;
  color: #FF7800;
  font-weight: 600;
}

.queue-number {
  font-size: 24px;
  font-weight: 700;
}

.join-queue-btn, .leave-queue-btn {
  width: 100%;
  padding: 12px 20px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.join-queue-btn {
  background: #FF7800;
  color: white;
}

.join-queue-btn:hover {
  background: #E56A00;
  transform: translateY(-1px);
}

.leave-queue-btn {
  background: #F44336;
  color: white;
}

.leave-queue-btn:hover {
  background: #D32F2F;
}

/* 信息卡片 */
.info-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 8px 0;
  border-bottom: 1px solid #F0F0F0;
}

.info-row:last-child {
  border-bottom: none;
}

.info-label {
  color: #666666;
  font-size: 14px;
}

.info-value {
  color: #333333;
  font-size: 14px;
  font-weight: 500;
}

.status-badge {
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 600;
}

.status-badge.live {
  background: #E8F5E8;
  color: #4CAF50;
}

.status-badge.paused {
  background: #FFF3E0;
  color: #FF9800;
}

.status-badge.offline {
  background: #F5F5F5;
  color: #666666;
}

/* 标签卡片 */
.tags-list {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  background: #F0F7FF;
  color: #1976D2;
  padding: 6px 12px;
  border-radius: 16px;
  font-size: 12px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
}

.tag:hover {
  background: #E3F2FD;
  transform: translateY(-1px);
}

/* 推荐卡片 */
.recommendation-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.recommendation-item {
  display: flex;
  gap: 12px;
  padding: 12px;
  background: #F8F9FA;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.recommendation-item:hover {
  background: #F0F1F3;
  transform: translateX(4px);
}

.rec-cover {
  width: 60px;
  height: 40px;
  border-radius: 4px;
  overflow: hidden;
  flex-shrink: 0;
}

.rec-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.rec-info {
  flex: 1;
}

.rec-info h5 {
  margin: 0 0 4px 0;
  font-size: 14px;
  font-weight: 600;
  color: #333333;
  line-height: 1.3;
}

.rec-info p {
  margin: 0 0 8px 0;
  font-size: 12px;
  color: #666666;
}

.rec-status {
  font-size: 11px;
  padding: 2px 6px;
  border-radius: 3px;
  font-weight: 600;
}

.rec-status.registering {
  background: #E8F5E8;
  color: #4CAF50;
}

.rec-status.upcoming {
  background: #FFF3E0;
  color: #FF9800;
}

.rec-status.live {
  background: #FFEBEE;
  color: #F44336;
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .voice-blog-main {
    flex-direction: column;
    gap: 24px;
  }

  .blog-sidebar {
    width: 100%;
  }

  .article-title {
    font-size: 24px;
  }
}

@media (max-width: 768px) {
  .voice-blog-main {
    padding: 16px;
  }

  .blog-article {
    padding: 20px;
  }

  .article-header {
    margin-bottom: 24px;
  }

  .article-title {
    font-size: 20px;
  }

  .audio-player-container {
    flex-direction: column;
    text-align: center;
    gap: 16px;
  }

  .audio-controls {
    width: 100%;
  }

  .comment-input-area {
    flex-direction: column;
    gap: 12px;
  }

  .article-meta {
    gap: 16px;
  }

  .meta-item {
    font-size: 13px;
  }
}

/* 响应式布局优化 - 超宽屏幕适配 */
@media (min-width: 1600px) {
  .live-container {
    max-width: 1100px;
  }
}

@media (min-width: 1920px) {
  .live-container {
    max-width: 1200px;
  }
}

/* 页面标题padding调整 */
@media (max-width: 768px) {
  .live-page-title {
    padding: 16px 20px;
  }
}

@media (max-width: 480px) {
  .live-page-title {
    padding: 12px 16px;
  }
}
</style>