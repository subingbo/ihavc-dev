<template id="video-lecuture-live">
  <div class="live-container">
    <!-- 错误状态 -->
    <div v-if="!collegeInfo" class="error-container">
      <el-icon class="error-icon"><Warning /></el-icon>
      <h2>未找到开放日信息</h2>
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
          <div class="title-info">
            <div class="title-row">
              <h1 class="page-title">{{ lectureData.title }}</h1>
              <div class="teacher-info-title" v-if="selectedTeacher">
                <span class="teacher-label">主讲老师：</span>
                <span class="teacher-name">{{ selectedTeacher.name }}</span>
              </div>
            </div>
          </div>
        </div>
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
                <!-- 双分屏视频播放器 -->
                <div class="video-player-split" :class="{ 'live-active': isLive }">
                  <!-- 教师影像区域 -->
                  <div class="video-area teacher-area">
                    <div class="video-label">教师影像</div>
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
                      <div v-else class="live-indicator">
                        <div class="live-dot"></div>
                        <span>{{ selectedTeacher?.name || '教师' }}直播中</span>
                      </div>
                    </div>
                  </div>

                  <!-- 用户影像区域 -->
                  <div class="video-area user-area">
                    <div class="video-label">我的影像</div>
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

                  <!-- 观看人数浮动显示 -->
                  <div class="viewer-count" v-if="isLive">
                    <el-icon><User /></el-icon>
                    <span>{{ formatNumber(viewerCount) }}</span>
                  </div>

                  <!-- 播放器控制按钮组 -->
                  <div class="player-controls">
                    <button class="control-btn microphone-btn" @click="toggleMicrophone" :class="{ active: isMicrophoneOn }">
                      <el-icon><Microphone /></el-icon>
                      <span>{{ isMicrophoneOn ? '关闭麦克风' : '开启麦克风' }}</span>
                    </button>
                    <button class="control-btn camera-btn" @click="toggleCamera" :class="{ active: isCameraOn }">
                      <el-icon><VideoCameraFilled /></el-icon>
                      <span>{{ isCameraOn ? '关闭摄像头' : '开启摄像头' }}</span>
                    </button>
                    <button class="control-btn message-btn" @click="toggleMessageInput" :class="{ active: showMessagePopup }">
                      <el-icon><ChatDotRound /></el-icon>
                      <span>{{ showMessagePopup ? '取消发送' : '发送消息' }}</span>
                    </button>
                    <button class="control-btn fullscreen-btn" @click="toggleFullscreen">
                      <el-icon><FullScreen /></el-icon>
                      <span>全屏观看</span>
                    </button>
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
                    <span class="speaker">学院：{{ lectureData.collegeName }}</span>
                    <span class="time">{{ lectureData.time }}</span>
                  </div>
                </div>
                <div class="info-right">
                  <button v-if="!isLive && !isQueued" class="queue-action-btn" @click="joinQueue">
                    <el-icon><User /></el-icon>
                    <span>加入排队</span>
                    <span class="queue-badge" v-if="queueCount > 0">{{ queueCount }}</span>
                  </button>
                  <button v-else-if="!isLive && isQueued" class="queue-action-btn queued" @click="leaveQueue">
                    <el-icon><User /></el-icon>
                    <div class="queue-info">
                      <span class="queue-status">排队中...</span>
                      <span class="queue-position" v-if="queueCount > 0">前面还有{{ queueCount }}人</span>
                    </div>
                  </button>
                </div>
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
                    <span>欢迎来到 {{ lectureData.collegeName }} - {{ lectureData.title }} 开放日聊天室</span>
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

                <!-- 开放日介绍 -->
                <div class="intro-card">
                  <h4>开放日介绍</h4>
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
                    <img :src="lectureData.universityLogo" :alt="lectureData.collegeName" class="badge-logo" />
                    <span class="badge-name">{{ lectureData.collegeName }}</span>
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
                      <img :src="lectureData.universityLogo" :alt="lectureData.collegeName" />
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
                  <h2>开放日内容概要</h2>
                  <p>本次语音开放日将详细介绍{{ lectureData.collegeName }}的招生政策、专业设置、校园生活等重要信息。主讲人{{ lectureData.speaker }}将通过语音形式为大家带来全面的解读和指导。</p>

                  <h3>主要内容包含：</h3>
                  <ul>
                    <li>学院概况与发展历史</li>
                    <li>2025年招生计划与政策变化</li>
                    <li>优势专业与学科介绍</li>
                    <li>就业前景与发展方向</li>
                    <li>校园文化与生活环境</li>
                    <li>奖学金与资助政策</li>
                  </ul>

                  <p>通过本次语音开放日，您将全面了解学院的特色和优势，为您的志愿填报提供重要参考。欢迎在讨论区留言提问，我们将及时为您解答。</p>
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
                        加入收听队列
                      </button>
                      <button v-else class="leave-queue-btn" @click="leaveQueue">
                        退出队列
                      </button>
                    </div>
                  </div>
                </div>

                <!-- 开放日信息 -->
                <div class="sidebar-card info-card">
                  <div class="card-header">
                    <h4>开放日信息</h4>
                  </div>
                  <div class="card-content">
                    <div class="info-row">
                      <span class="info-label">主讲人：</span>
                      <span class="info-value">{{ lectureData.speaker }}</span>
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
                      <span class="tag">#{{ lectureData.collegeName }}</span>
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
                          <p>{{ rec.collegeName }}</p>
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
          <!-- 主讲老师板块 -->
          <!-- <div class="speaker-card">
            <div class="speaker-header">
              <h4>当前主讲老师</h4>
            </div>
            <div class="speaker-content" v-if="selectedTeacher">
              <div class="speaker-compact">
                <div class="speaker-avatar-small">
                  <el-avatar :size="48" :src="selectedTeacher.avatar">
                    {{ selectedTeacher.name ? selectedTeacher.name.charAt(0) : '老' }}
                  </el-avatar>
                  <div class="speaker-status-small" :class="selectedTeacher.status"></div>
                </div>
                <div class="speaker-info-compact">
                  <div class="speaker-name-small">{{ selectedTeacher.name }}</div>
                  <div class="speaker-title-small">{{ selectedTeacher.title }}</div>
                  <div class="speaker-department-small">{{ selectedTeacher.department }}</div>
                </div>
                <div class="speaker-actions-compact">
                  <button class="action-btn-small" @click="toggleTeacherQueue(selectedTeacher)" title="排队">
                    <el-icon><User /></el-icon>
                  </button>
                </div>
              </div>
            </div>
            <div class="no-speaker-compact" v-else>
              <div class="no-speaker-text">请从左侧选择主讲老师</div>
            </div>
          </div> -->

          <!-- 老师列表板块 -->
          <div class="teacher-list-sidebar">
            <div class="teacher-list-header">
              <h4>老师列表</h4>
              <div class="teacher-count">{{ onlineTeachers.length }} 人在线</div>
            </div>
            <div class="teacher-list-content">
              <div
                v-for="teacher in onlineTeachers"
                :key="teacher.id"
                class="teacher-item-sidebar"
                :class="{ active: selectedTeacher?.id === teacher.id }"
                @click="selectTeacher(teacher)"
              >
                <div class="teacher-avatar-sidebar">
                  <el-avatar :size="32" :src="teacher.avatar">
                    {{ teacher.name ? teacher.name.charAt(0) : '老' }}
                  </el-avatar>
                  <div class="teacher-status-sidebar" :class="teacher.status"></div>
                </div>
                <div class="teacher-info-sidebar">
                  <div class="teacher-name-sidebar">{{ teacher.name }}</div>
                  <div class="teacher-title-sidebar">{{ teacher.title }}</div>
                </div>
                <div class="teacher-queue-section-sidebar">
                  <button
                    class="teacher-queue-btn-sidebar"
                    :class="{ 'in-queue': userQueues.has(teacher.id) }"
                    @click.stop="toggleTeacherQueue(teacher)"
                  >
                    <el-icon><User /></el-icon>
                  </button>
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
    </div>


</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  ArrowLeft, VideoPlay, User, FullScreen, Check, ArrowDown,
  Star, Share, Delete, Setting, Promotion, Close, Warning,
  ChatDotRound, Microphone, Clock, View, VideoCameraFilled
} from '@element-plus/icons-vue'
import lectureDataJson from '@/data/lectureData.json'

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

// Props
const collegeId = computed(() => route.params.collegeId)

// 从JSON获取学院和直播数据
const findCollegeAndSession = () => {
  for (const university of lectureDataJson.universities) {
    for (const college of university.colleges || []) {
      for (const session of college.openDaySessions || []) {
        if (session.id == collegeId.value) {
          return {
            collegeInfo: college,
            sessionInfo: session,
            universityInfo: university
          }
        }
      }

      // 也检查 liveSessions
      for (const session of college.liveSessions || []) {
        if (session.id == collegeId.value) {
          return {
            collegeInfo: college,
            sessionInfo: session,
            universityInfo: university
          }
        }
      }

      // 备用方案：如果学院ID直接匹配
      if (college.id == collegeId.value) {
        return {
          collegeInfo: college,
          sessionInfo: {
            id: college.id,
            title: `${college.name}开放日`,
            time: '即将开始',
            speaker: college.dean,
            status: '即将开始'
          },
          universityInfo: university
        }
      }
    }
  }
  return null
}

const data = ref(findCollegeAndSession())

// 学院数据
const collegeInfo = computed(() => {
  if (data.value) {
    return data.value.collegeInfo
  }
  return null
})

// 讲座数据
const lectureData = ref({
  id: collegeId.value,
  title: data.value?.sessionInfo?.title || '未知开放日',
  collegeName: data.value?.collegeInfo?.name || '未知学院',
  universityLogo: data.value?.universityInfo?.logo || '',
  speaker: data.value?.sessionInfo?.speaker || data.value?.collegeInfo?.dean || '未知主讲人',
  description: data.value?.collegeInfo?.description || data.value?.collegeInfo?.fullDescription || '暂无描述',
  time: data.value?.sessionInfo?.time || '',
  coverImage: `https://via.placeholder.com/800x450/FF7800/FFFFFF?text=${data.value?.collegeInfo?.name || '开放日'}`,
  status: data.value?.sessionInfo?.status || '未开始'
})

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
    question: '如何报名参加这次开放日？',
    answer: '本次开放日为线上形式，无需提前报名。您可以在开放日开始时直接进入直播间观看。如有特殊问题，可以在聊天区留言咨询。',
    expanded: false
  },
  {
    question: '开放日结束后有回放吗？',
    answer: '是的，开放日结束后会提供回放视频。您可以在开放日页面查看往期录播，也可以关注我们的官方账号获取最新开放日信息。',
    expanded: false
  },
  {
    question: '如何与主讲人互动提问？',
    answer: '您可以在聊天区输入问题，我们的工作人员会筛选问题并转达给主讲人。在Q&A环节，主讲人会优先回答热门问题。',
    expanded: false
  },
  {
    question: '开放日资料如何获取？',
    answer: '开放日过程中展示的PPT和重要资料会在结束后分享。请关注聊天区的通知，我们会提供下载链接。',
    expanded: false
  },
  {
    question: '如何了解更多招生信息？',
    answer: '您可以访问学校官网的招生页面，或关注招生办公室的官方微信公众号。开放日结束后也会提供详细的招生咨询联系方式。',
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
  const collegeName = data.value?.collegeInfo?.name || '未知学院'

  // 生成相关推荐开放日
  const recommendations = []
  const usedIds = new Set([collegeId.value])

  // 从JSON中获取其他开放日作为推荐
  for (const university of lectureDataJson.universities) {
    for (const college of university.colleges || []) {
      for (const session of college.openDaySessions || []) {
        if (!usedIds.has(session.id) && recommendations.length < 3) {
          recommendations.push({
            id: session.id,
            title: session.title,
            collegeName: college.name,
            coverImage: `https://via.placeholder.com/160x90/FF7800/FFFFFF?text=${college.name.slice(0, 2)}`,
            status: session.status,
            statusClass: session.statusClass
          })
          usedIds.add(session.id)
        }
      }
    }
  }

  recommendedLectures.value = recommendations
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
  ElMessage.success('开放日开始')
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
    } else {
      // 关闭麦克风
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
    } else {
      // 关闭摄像头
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

  // 模拟添加到聊天区域
  const newMessage = {
    id: Date.now(),
    type: 'user',
    username: '我',
    content: message,
    avatar: '/default-avatar.png',
    color: '#3B82F6',
    time: new Date()
  }

  chatMessages.value.push(newMessage)

  // 清空输入框并隐藏
  hideMessageInput()
  ElMessage.success('消息已发送')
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

const joinTeacherQueue = (teacher) => {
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

// 初始化老师聊天室
const initializeTeacherChatRoom = (teacher) => {
  const welcomeMessage = {
    id: Date.now(),
    type: 'system',
    content: `欢迎来到${teacher.name}老师的宣讲室！${teacher.name}老师是${teacher.department}的${teacher.title}，擅长${teacher.specialties.join('、')}。`,
    time: Date.now()
  }

  chatMessages.value = [welcomeMessage]
}

// 获取状态文本
const getStatusText = (status) => {
  const statusMap = {
    'online': '在线',
    'busy': '忙碌',
    'offline': '离线'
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

// 初始化聊天数据
const initializeChatData = () => {
  // 确保基础数据存在
  const collegeName = lectureData.value.collegeName || '未知学院'

  // 初始化在线用户
  onlineUsers.value = [
    {
      id: 1,
      name: lectureData.value.speaker || '主讲人',
      avatar: lectureData.value.universityLogo || 'https://via.placeholder.com/40x40/FF7800/FFFFFF?text=主',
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
      name: '助教小王',
      avatar: 'https://via.placeholder.com/40x40/4CAF50/FFFFFF?text=助',
      role: 'assistant'
    }
  ]

  // 初始化聊天消息
  chatMessages.value = [
    {
      id: 1,
      type: 'system',
      content: `欢迎来到${collegeName}开放日聊天室！`,
      time: Date.now()
    }
  ]

  // 初始化主讲人数据
  speakerData.value = {
    name: lectureData.value.speaker || '主讲人',
    title: '招生办主任',
    bio: lectureData.value.description || '负责讲解学院的招生政策、专业设置、校园生活等重要信息。',
    avatar: lectureData.value.universityLogo || 'https://via.placeholder.com/48x48/FF7800/FFFFFF?text=主'
  }
}

// 初始化语音数据
const initializeVoiceData = () => {
  // 确保基础数据存在
  const collegeName = lectureData.value.collegeName || '未知学院'

  // 初始化语音聊天消息
  voiceChatMessages.value = [
    {
      id: 1,
      type: 'system',
      content: `欢迎来到${collegeName}语音开放日！`,
      time: Date.now()
    }
  ]

  // 初始化参与者
  voiceParticipants.value = [
    {
      id: 1,
      name: lectureData.value.speaker || '主讲人',
      avatar: lectureData.value.universityLogo || 'https://via.placeholder.com/40x40/FF7800/FFFFFF?text=主',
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

// 模拟观看人数增长
let viewerCountInterval = null
const startViewerCountSimulation = () => {
  viewerCountInterval = setInterval(() => {
    if (isLive.value) {
      const change = Math.floor(Math.random() * 20) - 5 // -5 到 15 的随机数
      viewerCount.value = Math.max(100, viewerCount.value + change)
    }
  }, 3000)
}

const stopViewerCountSimulation = () => {
  if (viewerCountInterval) {
    clearInterval(viewerCountInterval)
    viewerCountInterval = null
  }
}

// 格式化数字
const formatNumber = (num) => {
  if (num >= 10000) {
    return (num / 10000).toFixed(1) + 'w'
  }
  return num.toString()
}

// 格式化时间
const formatTime = (timestamp) => {
  const date = new Date(timestamp)
  const hours = date.getHours().toString().padStart(2, '0')
  const minutes = date.getMinutes().toString().padStart(2, '0')
  return `${hours}:${minutes}`
}

// 初始化数据
const initializeAllData = () => {
  initializeData()
  initializeTeacherData()
  initializeChatData()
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

// 生命周期
onMounted(() => {
  initializeAllData()

  // 添加全屏相关事件监听
  document.addEventListener('fullscreenchange', handleFullscreenChange)
  document.addEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.addEventListener('mozfullscreenchange', handleFullscreenChange)
  document.addEventListener('MSFullscreenChange', handleFullscreenChange)
  document.addEventListener('keydown', handleEscapeKey)
})

onUnmounted(() => {
  // 清理定时器
  stopViewerCountSimulation()
  stopVoiceProgress()

  // 移除事件监听
  document.removeEventListener('click', handleClickOutside)
  document.removeEventListener('fullscreenchange', handleFullscreenChange)
  document.removeEventListener('webkitfullscreenchange', handleFullscreenChange)
  document.removeEventListener('mozfullscreenchange', handleFullscreenChange)
  document.removeEventListener('MSFullscreenChange', handleFullscreenChange)
  document.removeEventListener('keydown', handleEscapeKey)
})

// 监听直播状态变化
watch(isLive, (newValue) => {
  if (newValue) {
    startViewerCountSimulation()
  } else {
    stopViewerCountSimulation()
  }
})
</script>

<style scoped>
/* 顶部内容区域 */
.top-content-area {
  max-width: 1200px;
  margin: 20px auto;
  display: flex;
  gap: 24px;
}

/* 主要内容区域 */
.live-main {
  flex: 3;
  min-width: 0;
}

/* 右侧边栏容器 */
.right-sidebar {
  flex: 1;
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 16px;
  flex-shrink: 0;
}

/* 错误状态 */
.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 50vh;
  text-align: center;
}

.error-icon {
  font-size: 64px;
  color: #FF7800;
  margin-bottom: 16px;
}

.error-container h2 {
  color: #333333;
  font-size: 24px;
  margin-bottom: 12px;
}

.error-container p {
  color: #666666;
  font-size: 16px;
  margin-bottom: 24px;
}

/* 直播页面标题 */
.live-page-title {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  padding: 20px 0;
  color: white;
}

.title-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.title-info {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.title-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
}

.page-title {
  font-size: 24px;
  font-weight: bold;
  margin: 0;
}

/* 顶部内容区域 */
.top-content-area {
  max-width: 1200px;
  margin: 20px auto;
}

/* 主要内容区域 */
.live-main {
  display: grid;
  gap: 24px;
  margin-bottom: 40px;
}

/* 视频播放区域 */
.video-section {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.video-container {
  position: relative;
}

.video-player {
  position: relative;
  width: 100%;
  aspect-ratio: 16/9;
  background: #000;
  overflow: hidden;
}

.video-player-split {
  position: relative;
  width: 100%;
  aspect-ratio: 16/4.5; /* 原先高度的一半 */
  background: #000;
  overflow: hidden;
  display: flex;
  gap: 2px;
}

.video-area {
  flex: 1;
  position: relative;
  background: #222;
  border-radius: 4px;
  overflow: hidden;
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
  z-index: 2;
}

.video-area .video-background {
  width: 100%;
  height: 100%;
  position: relative;
}

.video-area .video-background img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.camera-off-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #666;
  font-size: 14px;
}

.camera-off-placeholder .el-icon {
  font-size: 32px;
  margin-bottom: 8px;
}

.teacher-video-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #FF7800;
  font-size: 14px;
}

.teacher-video-placeholder .placeholder-icon {
  margin-bottom: 8px;
}

.user-video-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #999;
  font-size: 14px;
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
  color: #52C41A;
  font-size: 14px;
}

.user-video-active .placeholder-icon {
  margin-bottom: 8px;
}

.live-indicator {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: white;
  font-size: 14px;
  font-weight: 600;
}

.live-dot {
  width: 8px;
  height: 8px;
  background: #FF4D4F;
  border-radius: 50%;
  margin-right: 8px;
  animation: pulse 2s infinite;
}

.video-background {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.video-background img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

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
  font-weight: 600;
}


.player-controls {
  position: absolute;
  bottom: 20px;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 12px;
}

.control-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: rgba(0,0,0,0.6);
  color: white;
  border: none;
  border-radius: 20px;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.control-btn:hover {
  background: rgba(0,0,0,0.8);
}

.control-btn.active {
  background: rgba(255, 120, 0, 0.8);
}

.message-popup {
  position: absolute;
  bottom: 80px;
  left: 50%;
  transform: translateX(-50%);
  background: rgba(0,0,0,0.8);
  border-radius: 24px;
  padding: 16px 20px;
  min-width: 300px;
}

.message-input-wrapper {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.danmu-input {
  background: rgba(255,255,255,0.1);
  border: 1px solid rgba(255,255,255,0.3);
  border-radius: 16px;
  padding: 10px 16px;
  color: white;
  font-size: 14px;
  outline: none;
}

.danmu-input::placeholder {
  color: rgba(255,255,255,0.6);
}

.message-input-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.char-count {
  font-size: 12px;
  color: rgba(255,255,255,0.6);
}

.danmu-send-btn {
  background: #FF7800;
  color: white;
  border: none;
  border-radius: 12px;
  padding: 6px 16px;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.danmu-send-btn:hover:not(:disabled) {
  background: #e55a00;
}

.danmu-send-btn:disabled {
  background: #666;
  cursor: not-allowed;
}

/* 视频信息栏 */
.video-info-bar {
  padding: 20px;
  border-top: 1px solid #F0F0F0;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.info-left {
  flex: 1;
}

.video-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
}

.video-meta {
  display: flex;
  gap: 16px;
  font-size: 14px;
  color: #666;
}

.info-right {
  display: flex;
  gap: 12px;
}

.queue-action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.queue-action-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255, 120, 0, 0.3);
}

.queue-badge {
  background: rgba(255, 255, 255, 0.3);
  color: white;
  font-size: 12px;
  padding: 2px 6px;
  border-radius: 8px;
  margin-left: 4px;
}

.queue-action-btn.queued {
  background: #999;
}

.queue-info {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
}

.queue-status {
  font-size: 14px;
}

.queue-position {
  font-size: 12px;
  opacity: 0.9;
}

/* 互动区域 */
.interaction-section {
  background: white;
  border-radius: 12px;
  /* padding: 24px; */
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.teacher-list-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.teacher-list-header h3 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.teacher-count {
  background: #F0F8FF;
  color: #4A90E2;
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.teacher-list-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.teacher-item {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px;
  border: 1px solid #E5E5E5;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.teacher-item:hover {
  border-color: #FF7800;
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.15);
}

.teacher-item.available {
  border-left: 4px solid #52C41A;
}

.teacher-item.in-queue {
  border-left: 4px solid #FF7800;
}

.teacher-avatar {
  position: relative;
  flex-shrink: 0;
}

.status-dot {
  position: absolute;
  bottom: 0;
  right: 0;
  width: 12px;
  height: 12px;
  border: 2px solid white;
  border-radius: 50%;
  background: #D9D9D9;
}

.status-dot.active {
  background: #52C41A;
}

.teacher-info {
  flex: 1;
  min-width: 0;
}

.teacher-name {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
}

.teacher-title {
  font-size: 14px;
  color: #666;
  margin: 0 0 2px 0;
}

.teacher-majors {
  font-size: 12px;
  color: #999;
  margin: 0;
}

.teacher-status {
  text-align: right;
  flex-shrink: 0;
}

.queue-info {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
}

.queue-number {
  font-size: 20px;
  font-weight: 700;
  color: #FF7800;
}

.queue-text {
  font-size: 12px;
  color: #666;
}

.available-status {
  padding: 6px 12px;
  background: #F6FFED;
  border-radius: 12px;
}

.status-text {
  font-size: 12px;
  color: #52C41A;
  font-weight: 600;
}

/* 学院信息展示 */
.college-info-section {
  margin-top: 40px;
  padding: 40px 20px;
  background: white;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-bottom: 40px;
}

.info-card {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 20px;
  background: #FAFAFA;
  border-radius: 8px;
  border-left: 4px solid #FF7800;
}

.info-icon {
  width: 48px;
  height: 48px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 20px;
  flex-shrink: 0;
}

.info-content h4 {
  margin: 0 0 4px 0;
  color: #333;
  font-size: 14px;
  font-weight: 600;
}

.info-content p {
  margin: 0;
  color: #666;
  font-size: 13px;
  line-height: 1.4;
}

.description-card {
  background: #FAFAFA;
  padding: 24px;
  border-radius: 8px;
}

.description-card h3 {
  margin: 0 0 16px 0;
  color: #333;
  font-size: 18px;
  font-weight: 600;
}

.description-card p {
  margin: 0;
  color: #666;
  font-size: 14px;
  line-height: 1.8;
}

.control-btn span {
  text-align: center;
  white-space: nowrap;
}

/* 弹幕样式 */
@keyframes danmu-scroll {
  from {
    transform: translateX(100%);
  }
  to {
    transform: translateX(-100%);
  }
}

.danmu-item {
  position: absolute;
  font-size: 16px;
  font-weight: 600;
  white-space: nowrap;
  text-shadow: 0 1px 2px rgba(0,0,0,0.5);
  pointer-events: none;
  z-index: 10;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .top-content-area {
    flex-direction: column;
  }

  .live-main {
    gap: 16px;
  }

  .video-info-bar {
    flex-direction: column;
    gap: 16px;
    align-items: flex-start;
  }

  .info-grid {
    grid-template-columns: 1fr;
  }

  .college-info-section {
    padding: 20px 16px;
  }
}

/* 主要布局样式 */
.live-container {
  background-color: #F8F8F8;
  min-height: 100vh;
}

/* 直播页面标题 */
.live-page-title {
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  padding: 16px 24px;
}

.title-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.title-info {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.title-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
}

.page-title {
  font-size: 24px;
  font-weight: bold;
  margin: 0;
}

/* Tab内容样式 */
.tab-content {
  width: 100%;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

/* 视频播放区域 */
.video-section {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.video-container {
  position: relative;
}

.video-player {
  position: relative;
  width: 100%;
  aspect-ratio: 16/9;
  background: #000;
  overflow: hidden;
}

.video-player-split {
  position: relative;
  width: 100%;
  aspect-ratio: 16/4.5; /* 原先高度的一半 */
  background: #000;
  overflow: hidden;
  display: flex;
  gap: 2px;
}

.video-area {
  flex: 1;
  position: relative;
  background: #222;
  border-radius: 4px;
  overflow: hidden;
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
  z-index: 2;
}

.video-area .video-background {
  width: 100%;
  height: 100%;
  position: relative;
}

.video-area .video-background img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.camera-off-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #666;
  font-size: 14px;
}

.camera-off-placeholder .el-icon {
  font-size: 32px;
  margin-bottom: 8px;
}

.teacher-video-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #FF7800;
  font-size: 14px;
}

.teacher-video-placeholder .placeholder-icon {
  margin-bottom: 8px;
}

.user-video-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #999;
  font-size: 14px;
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
  color: #52C41A;
  font-size: 14px;
}

.user-video-active .placeholder-icon {
  margin-bottom: 8px;
}

.live-indicator {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: white;
  font-size: 14px;
  font-weight: 600;
}

.live-dot {
  width: 8px;
  height: 8px;
  background: #FF4D4F;
  border-radius: 50%;
  margin-right: 8px;
  animation: pulse 2s infinite;
}

.video-background {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.video-background img {
  width: 100%;
  height: 100%;
  object-fit: cover;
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
  font-weight: 600;
}


/* 播放器控制按钮组 */
.player-controls {
  position: absolute;
  bottom: 20px;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 12px;
}

.control-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: rgba(0,0,0,0.6);
  color: white;
  border: none;
  border-radius: 20px;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.control-btn:hover {
  background: rgba(0,0,0,0.8);
}

.control-btn.active {
  background: rgba(255, 120, 0, 0.8);
}

/* 弹幕输入框 */
.message-popup {
  position: absolute;
  bottom: 80px;
  left: 50%;
  transform: translateX(-50%);
  background: rgba(0,0,0,0.8);
  border-radius: 24px;
  padding: 16px 20px;
  min-width: 300px;
}

.message-input-wrapper {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.danmu-input {
  background: rgba(255,255,255,0.1);
  border: 1px solid rgba(255,255,255,0.3);
  border-radius: 16px;
  padding: 10px 16px;
  color: white;
  font-size: 14px;
  outline: none;
}

.danmu-input::placeholder {
  color: rgba(255,255,255,0.6);
}

.message-input-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.char-count {
  font-size: 12px;
  color: rgba(255,255,255,0.6);
}

.danmu-send-btn {
  background: #FF7800;
  color: white;
  border: none;
  border-radius: 12px;
  padding: 6px 16px;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.danmu-send-btn:hover:not(:disabled) {
  background: #e55a00;
}

.danmu-send-btn:disabled {
  background: #666;
  cursor: not-allowed;
}

/* 清晰度选择面板 */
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

/* 视频信息栏 */
.video-info-bar {
  padding: 20px;
  border-top: 1px solid #F0F0F0;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.info-left {
  flex: 1;
}

.video-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
}

.video-meta {
  display: flex;
  gap: 16px;
  font-size: 14px;
  color: #666;
}

.info-right {
  display: flex;
  gap: 12px;
}

.queue-action-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  background: linear-gradient(135deg, #FF7800, #FF9D4D);
  color: white;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.queue-action-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255, 120, 0, 0.3);
}

.queue-badge {
  background: rgba(255, 255, 255, 0.3);
  color: white;
  font-size: 12px;
  padding: 2px 6px;
  border-radius: 8px;
  margin-left: 4px;
}

.queue-action-btn.queued {
  background: #999;
}

.queue-info {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
}

.queue-status {
  font-size: 14px;
}

.queue-position {
  font-size: 12px;
  opacity: 0.9;
}

/* 互动区域 */
.interaction-section {
  flex: 1;
  min-width: 0;
}

/* 老师列表样式 */
.teacher-list {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  width: 280px;
  flex-shrink: 0;
}

.teacher-list-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.teacher-list-header h3 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.teacher-count {
  background: #F0F8FF;
  color: #4A90E2;
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.teacher-list-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
  max-height: 400px;
  overflow-y: auto;
}

.teacher-item {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px;
  border: 1px solid #E5E5E5;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.teacher-item:hover {
  border-color: #FF7800;
  box-shadow: 0 4px 12px rgba(255, 120, 0, 0.15);
}

.teacher-item.active {
  border-color: #FF7800;
  background: #FFF4E6;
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
}

.teacher-status.busy {
  background: #FF9800;
}

.teacher-status.offline {
  background: #999;
}

.teacher-info {
  flex: 1;
  min-width: 0;
}

.teacher-name {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin-bottom: 4px;
}

.teacher-title {
  font-size: 12px;
  color: #666;
  margin-bottom: 2px;
}

.teacher-status-text {
  font-size: 12px;
  font-weight: 500;
}

.teacher-status-text.online {
  color: #52C41A;
}

.teacher-status-text.busy {
  color: #FF9800;
}

.teacher-status-text.offline {
  color: #999;
}

.teacher-queue-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
  flex-shrink: 0;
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
}

.teacher-queue-btn.in-queue {
  background: #52C41A;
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

/* 聊天区域样式 */
.chat-section {
  width: 100%;
  height: 500px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  display: flex;
  flex-direction: column;
}

.chat-header {
  padding: 16px 20px;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.chat-header h3 {
  font-size: 18px;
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
  flex: 1;
  padding: 16px 20px;
  overflow-y: auto;
  max-height: 300px;
}

.chat-message {
  margin-bottom: 12px;
}

.system-message {
  text-align: center;
  color: #999;
  font-size: 12px;
  padding: 8px 0;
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

/* 聊天输入区域 */
.chat-input-area {
  padding: 16px 20px;
  border-top: 1px solid #F0F0F0;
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

/* 右侧边栏样式 */
.speaker-card, .faq-sidebar, .teacher-list-sidebar {
  background: white;
  border-radius: 8px;
  overflow: hidden;
}

.speaker-header, .faq-header, .teacher-list-header {
  padding: 16px;
  background: #FAFAFA;
  border-bottom: 1px solid #F0F0F0;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.speaker-header h4, .faq-header h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
}

.faq-subtitle {
  font-size: 12px;
  color: #666;
  margin: 0;
}

.speaker-content {
  padding: 16px;
}

.speaker-compact {
  display: flex;
  align-items: center;
  gap: 12px;
}

.speaker-avatar-small {
  position: relative;
  flex-shrink: 0;
}

.speaker-status-small {
  position: absolute;
  bottom: -2px;
  right: -2px;
  width: 10px;
  height: 10px;
  border-radius: 50%;
  border: 2px solid white;
  box-shadow: 0 2px 4px rgba(0,0,0,0.2);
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
}

.speaker-title-small {
  font-size: 12px;
  color: #666;
  margin-bottom: 2px;
}

.speaker-department-small {
  font-size: 11px;
  color: #999;
}

.speaker-actions-compact {
  flex-shrink: 0;
}

.action-btn-small {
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
  transition: all 0.3s ease;
}

.action-btn-small:hover {
  background: #e55a00;
  transform: scale(1.05);
}

.no-speaker-compact {
  padding: 40px 20px;
  text-align: center;
  color: #999;
  font-size: 14px;
}

.no-speaker-text {
  color: #666;
}

/* FAQ样式 */
.faq-list {
  padding: 16px;
}

.faq-item {
  border-bottom: 1px solid #F0F0F0;
  cursor: pointer;
  transition: all 0.3s ease;
}

.faq-item:last-child {
  border-bottom: none;
}

.faq-question {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 0;
  transition: all 0.3s ease;
}

.faq-item:hover .faq-question {
  color: #FF7800;
}

.question-text {
  font-size: 14px;
  font-weight: 500;
  color: #333;
  flex: 1;
  margin-right: 8px;
}

.question-icon {
  width: 20px;
  height: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform 0.3s ease;
  color: #999;
}

.question-icon.expanded {
  transform: rotate(180deg);
}

.faq-answer {
  max-height: 0;
  overflow: hidden;
  transition: max-height 0.3s ease, padding 0.3s ease;
  font-size: 13px;
  color: #666;
  line-height: 1.5;
}

.faq-answer.expanded {
  max-height: 200px;
  padding: 0 0 12px 0;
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
  /* box-shadow: 0 2px 8px rgba(0,0,0,0.08); */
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
  margin-bottom: 4px;
}

.speaker-title {
  font-size: 14px;
  color: #666;
  margin-bottom: 8px;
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
.voice-blog-main {
  display: flex;
  gap: 20px;
}

.blog-article {
  flex: 1;
  background: white;
  border-radius: 8px;
  padding: 24px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.article-header {
  margin-bottom: 20px;
}

.university-badge {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 16px;
}

.badge-logo {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
}

.badge-name {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.article-title {
  font-size: 24px;
  font-weight: 700;
  color: #333;
  margin: 0 0 16px 0;
  line-height: 1.3;
}

.article-meta {
  display: flex;
  gap: 20px;
  margin-bottom: 20px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #666;
}

.article-excerpt {
  background: #F8F8F8;
  padding: 16px;
  border-radius: 8px;
  margin-bottom: 24px;
}

.article-excerpt p {
  font-size: 16px;
  color: #666;
  line-height: 1.6;
  margin: 0;
}

.blog-audio-player {
  margin-bottom: 32px;
}

.audio-player-container {
  display: flex;
  gap: 16px;
  align-items: center;
  padding: 16px;
  background: #F8F8F8;
  border-radius: 8px;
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
  background: #FF7800;
  border: none;
  border-radius: 50%;
  color: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s ease;
}

.audio-play-btn:hover {
  background: #e55a00;
  transform: scale(1.05);
}

.audio-play-btn.playing {
  background: #52C41A;
}

.audio-progress {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.progress-bar {
  height: 4px;
  background: #E0E0E0;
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

.audio-actions {
  display: flex;
  gap: 8px;
}

.action-btn {
  width: 32px;
  height: 32px;
  background: #F5F5F7;
  border: none;
  border-radius: 50%;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s;
}

.action-btn:hover {
  background: #E0E0E0;
}

.action-btn.muted {
  color: #999;
}

.article-content {
  margin-bottom: 32px;
}

.article-content h2 {
  font-size: 20px;
  font-weight: 600;
  color: #333;
  margin: 0 0 16px 0;
}

.article-content p {
  font-size: 16px;
  color: #666;
  line-height: 1.6;
  margin: 0 0 16px 0;
}

.article-content h3 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 12px 0;
}

.article-content ul {
  margin: 0 0 16px 20px;
}

.article-content li {
  font-size: 16px;
  color: #666;
  line-height: 1.6;
  margin-bottom: 8px;
}

.article-comments {
  border-top: 1px solid #F0F0F0;
  padding-top: 24px;
}

.comments-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.comments-header h3 {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.comments-count {
  font-size: 14px;
  color: #666;
}

.comment-form {
  margin-bottom: 24px;
}

.comment-input-area {
  display: flex;
  gap: 12px;
}

.comment-input-container {
  flex: 1;
}

.comment-textarea {
  width: 100%;
  padding: 12px;
  border: 1px solid #E5E5E5;
  border-radius: 8px;
  resize: vertical;
  font-size: 14px;
  line-height: 1.4;
  font-family: inherit;
}

.comment-textarea:focus {
  outline: none;
  border-color: #FF7800;
  box-shadow: 0 0 0 2px rgba(255, 120, 0, 0.1);
}

.comment-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 8px;
}

.submit-comment-btn {
  padding: 8px 16px;
  background: #FF7800;
  color: white;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.submit-comment-btn:hover:not(:disabled) {
  background: #e55a00;
}

.submit-comment-btn:disabled {
  background: #CCC;
  cursor: not-allowed;
}

.comments-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.comment-item {
  display: flex;
  gap: 12px;
}

.system-comment {
  text-align: center;
  color: #999;
  font-size: 12px;
  padding: 8px 0;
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
  min-width: 0;
}

.comment-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.comment-username {
  font-size: 12px;
  font-weight: 600;
  color: #333;
}

.comment-time {
  font-size: 11px;
  color: #999;
}

.comment-text {
  font-size: 14px;
  color: #666;
  line-height: 1.4;
  word-wrap: break-word;
}

/* 侧边栏 */
.blog-sidebar {
  width: 320px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.sidebar-card {
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  overflow: hidden;
}

.card-header {
  padding: 16px;
  background: #FAFAFA;
  border-bottom: 1px solid #F0F0F0;
}

.card-header h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.card-content {
  padding: 16px;
}

/* 语音宣讲排队样式 */
.queue-status-blog {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.queue-display-blog {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 16px;
  background: #FFF4E6;
  border-radius: 8px;
  border: 1px solid #FFE4CC;
}

/* 开放日信息 */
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
  font-size: 14px;
  color: #666;
}

.info-value {
  font-size: 14px;
  color: #333;
  font-weight: 500;
}

.status-badge {
  font-size: 12px;
  padding: 2px 8px;
  border-radius: 12px;
  font-weight: 600;
}

.status-badge.live {
  background: #FFF1F0;
  color: #FF4D4F;
}

.status-badge.paused {
  background: #FFF7E6;
  color: #FF7800;
}

.status-badge.offline {
  background: #F5F5F5;
  color: #999;
}

/* 热门标签 */
.tags-list {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tag {
  font-size: 12px;
  color: #FF7800;
  background: #FFF4E6;
  padding: 4px 8px;
  border-radius: 12px;
}

/* 相关推荐 */
.recommendation-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.recommendation-item {
  display: flex;
  gap: 12px;
  padding: 8px 0;
  border-bottom: 1px solid #F0F0F0;
}

.recommendation-item:last-child {
  border-bottom: none;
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
  min-width: 0;
}

.rec-info h5 {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin: 0 0 4px 0;
  line-height: 1.3;
}

.rec-info p {
  font-size: 12px;
  color: #666;
  margin: 0 0 4px 0;
}

.rec-status {
  font-size: 11px;
  padding: 2px 6px;
  border-radius: 10px;
  font-weight: 500;
}

.rec-status.live {
  background: #FFF1F0;
  color: #FF4D4F;
}

.rec-status.upcoming {
  background: #FFF7E6;
  color: #FF7800;
}

.rec-status.finished {
  background: #F5F5F5;
  color: #999;
}

/* 动画效果 */
@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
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

/* 弹幕样式 */
@keyframes danmu-scroll {
  from {
    transform: translateX(100%);
  }
  to {
    transform: translateX(-100%);
  }
}

.danmu-item {
  position: absolute;
  font-size: 16px;
  font-weight: 600;
  white-space: nowrap;
  text-shadow: 0 1px 2px rgba(0,0,0,0.5);
  pointer-events: none;
  z-index: 10;
}

/* 侧边栏老师列表样式 */
.teacher-list-content {
  max-height: 300px;
  overflow-y: auto;
}

.teacher-item-sidebar {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 16px;
  border-bottom: 1px solid #F0F0F0;
  cursor: pointer;
  transition: all 0.2s ease;
}

.teacher-item-sidebar:hover {
  background: #F8F8F8;
}

.teacher-item-sidebar.active {
  background: #FFF4E6;
  border-left: 3px solid #FF7800;
}

.teacher-item-sidebar:last-child {
  border-bottom: none;
}

.teacher-avatar-sidebar {
  position: relative;
  flex-shrink: 0;
}

.teacher-status-sidebar {
  position: absolute;
  bottom: -2px;
  right: -2px;
  width: 8px;
  height: 8px;
  border-radius: 50%;
  border: 2px solid white;
  box-shadow: 0 1px 2px rgba(0,0,0,0.2);
}

.teacher-status-sidebar.online {
  background: #52C41A;
}

.teacher-status-sidebar.busy {
  background: #FF9800;
}

.teacher-status-sidebar.offline {
  background: #999;
}

.teacher-info-sidebar {
  flex: 1;
  min-width: 0;
}

.teacher-name-sidebar {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.teacher-title-sidebar {
  font-size: 12px;
  color: #666;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.teacher-queue-section-sidebar {
  flex-shrink: 0;
}

.teacher-queue-btn-sidebar {
  width: 28px;
  height: 28px;
  background: #FF7800;
  border: none;
  border-radius: 50%;
  color: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s ease;
}

.teacher-queue-btn-sidebar:hover {
  background: #e55a00;
  transform: scale(1.05);
}

.teacher-queue-btn-sidebar.in-queue {
  background: #52C41A;
}

/* 标题区域老师信息样式 */
.teacher-info-title {
  display: flex;
  align-items: center;
  gap: 8px;
}

.teacher-label {
  color: rgba(255, 255, 255, 0.8);
  font-size: 16px;
  font-weight: 400;
}

.teacher-name {
  color: white;
  font-size: 16px;
  font-weight: 500;
  text-shadow: 0 1px 2px rgba(0, 0, 0, 0.3);
}
</style>