<template>
  <el-dialog
    v-model="previewDialogVisible"
    :title="previewMaterialName"
    width="80%"
    center
    append-to-body
    @opened="handleDialogOpened"
    @close="handleDialogClose"
    class="preview-dialog"
  >
    <div class="preview-container">
      <!-- 图片预览 -->
      <el-image
        v-if="previewImageUrl"
        :src="previewImageUrl"
        fit="contain"
        class="preview-image"
        :preview-src-list="[previewImageUrl]"
        :initial-index="0"
      />
      <!-- PDF预览 -->
      <div v-if="previewPdfUrl" class="pdf-preview-wrapper">
        <div v-if="isPdfLoading" class="pdf-loading">
          <el-icon class="is-loading"><Loading /></el-icon>
          <p>正在加载PDF...</p>
        </div>
        <div v-show="!isPdfLoading" class="pdf-content">
          <div class="pdf-controls">
            <el-button
              size="small"
              :disabled="currentPage <= 1"
              @click="prevPage"
            >
              上一页
            </el-button>
            <span class="page-info">
              {{ currentPage }} / {{ totalPages }}
            </span>
            <el-button
              size="small"
              :disabled="currentPage >= totalPages"
              @click="nextPage"
            >
              下一页
            </el-button>
          </div>
          <canvas ref="pdfCanvasRef" class="pdf-canvas"></canvas>
        </div>
      </div>
      <!-- 不支持预览的文件 -->
      <div v-if="!previewImageUrl && !previewPdfUrl" class="preview-placeholder">
        <el-icon><Document /></el-icon>
        <p>此文件不支持预览</p>
      </div>
    </div>
  </el-dialog>
</template>

<script setup>
import { ref, nextTick } from 'vue'
import { ElMessage } from 'element-plus'
import { Document, Loading } from '@element-plus/icons-vue'
import * as pdfjsLib from 'pdfjs-dist'
import pdfWorker from 'pdfjs-dist/build/pdf.worker.min.mjs?url'

// 使用本地worker（Vite方式）
pdfjsLib.GlobalWorkerOptions.workerSrc = pdfWorker

// 预览相关状态
const previewDialogVisible = ref(false)
const previewImageUrl = ref('')
const previewMaterialName = ref('')
const previewPdfUrl = ref('')
const pdfCanvasRef = ref(null)
// 不要用ref包裹PDF.js对象，使用普通变量
let pdfDoc = null
let currentPdfUrl = '' // 保存当前PDF URL
const currentPage = ref(1)
const totalPages = ref(0)
const isPdfLoading = ref(false)

// 判断文件是否为图片
const isImage = (fileName) => {
  if (!fileName) return false
  const imageExtensions = ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp', '.svg']
  const lowerFileName = fileName.toLowerCase()
  return imageExtensions.some(ext => lowerFileName.endsWith(ext))
}

// 判断文件是否为PDF
const isPdf = (fileName) => {
  if (!fileName) return false
  const lowerFileName = fileName.toLowerCase()
  return lowerFileName.endsWith('.pdf')
}

// 打开预览对话框
const openPreview = (material) => {
  if (isImage(material.name)) {
    // 如果是图片，也使用对话框预览
    previewMaterialName.value = material.name
    previewImageUrl.value = material.url
    previewPdfUrl.value = ''
    currentPdfUrl = ''
    previewDialogVisible.value = true
    return true
  } else if (isPdf(material.name)) {
    // 如果是PDF文件，保存URL并打开对话框
    currentPdfUrl = material.url
    previewMaterialName.value = material.name
    previewPdfUrl.value = material.url
    previewImageUrl.value = ''
    currentPage.value = 1
    previewDialogVisible.value = true
    // 注意：PDF加载将在@opened事件中进行
    return true
  } else {
    // 非图片文件显示提示
    previewMaterialName.value = material.name
    previewImageUrl.value = ''
    previewPdfUrl.value = ''
    currentPdfUrl = ''
    previewDialogVisible.value = true
    return true
  }
}

// 对话框完全打开后的回调
const handleDialogOpened = () => {
  // 使用nextTick确保v-if条件渲染完成
  nextTick(() => {
    // 处理 ref 可能返回数组的情况
    let canvasElement = null
    if (Array.isArray(pdfCanvasRef.value)) {
      canvasElement = pdfCanvasRef.value[0]
    } else if (pdfCanvasRef.value) {
      canvasElement = pdfCanvasRef.value
    }

    if (!canvasElement) {
      setTimeout(() => {
        if (Array.isArray(pdfCanvasRef.value) && pdfCanvasRef.value[0]) {
          canvasElement = pdfCanvasRef.value[0]
          loadPdf(currentPdfUrl)
        } else if (pdfCanvasRef.value && !Array.isArray(pdfCanvasRef.value)) {
          canvasElement = pdfCanvasRef.value
          loadPdf(currentPdfUrl)
        } else {
          const canvas = document.querySelector('.pdf-canvas')
          if (canvas) {
            pdfCanvasRef.value = canvas
            loadPdf(currentPdfUrl)
          }
        }
      }, 200)
    } else {
      pdfCanvasRef.value = canvasElement
      loadPdf(currentPdfUrl)
    }
  })
}

// 加载PDF文档
const loadPdf = async (url) => {
  isPdfLoading.value = true
  try {
    const loadingTask = pdfjsLib.getDocument(url)
    pdfDoc = await loadingTask.promise
    totalPages.value = pdfDoc.numPages
    currentPage.value = 1
    await renderPdfPage(currentPage.value)
  } catch (error) {
    console.error('加载PDF失败:', error)
    ElMessage.error('PDF加载失败')
  } finally {
    isPdfLoading.value = false
  }
}

// 渲染PDF页面
const renderPdfPage = async (pageNum) => {
  if (!pdfDoc) {
    console.error('PDF文档未加载')
    return
  }

  if (!pdfCanvasRef.value) {
    console.error('Canvas元素未找到')
    ElMessage.error('Canvas元素未找到')
    return
  }

  try {
    // 处理 ref 可能返回数组的情况
    let canvas = pdfCanvasRef.value
    if (Array.isArray(canvas)) {
      canvas = canvas[0]
    }

    // 检查是否是真正的canvas元素
    if (!(canvas instanceof HTMLCanvasElement)) {
      console.error('pdfCanvasRef不是canvas元素:', canvas)
      ElMessage.error('Canvas元素类型错误')
      return
    }

    const context = canvas.getContext('2d')
    if (!context) {
      console.error('无法获取canvas上下文')
      ElMessage.error('无法获取canvas上下文')
      return
    }

    // PDF.js对象不被Vue响应式包裹，直接使用
    const page = await pdfDoc.getPage(pageNum)

    // 计算合适的缩放比例
    const viewport = page.getViewport({ scale: 1.5 })
    canvas.width = viewport.width
    canvas.height = viewport.height

    // 直接调用render，不解构
    const renderContext = {
      canvasContext: context,
      viewport: viewport
    }
    await page.render(renderContext).promise
  } catch (error) {
    console.error('渲染PDF页面失败:', error)
    ElMessage.error('PDF渲染失败')
  }
}

// 上一页
const prevPage = async () => {
  if (currentPage.value <= 1) return
  currentPage.value--
  await renderPdfPage(currentPage.value)
}

// 下一页
const nextPage = async () => {
  if (currentPage.value >= totalPages.value) return
  currentPage.value++
  await renderPdfPage(currentPage.value)
}

// 对话框关闭时清理资源
const handleDialogClose = () => {
  // 清理PDF文档对象
  if (pdfDoc) {
    pdfDoc = null
  }
  // 重置状态
  currentPage.value = 1
  totalPages.value = 0
  previewPdfUrl.value = ''
  previewImageUrl.value = ''
  currentPdfUrl = ''
}

// 暴露方法给父组件使用
defineExpose({
  openPreview,
  isImage,
  isPdf
})
</script>

<style scoped>
/* 预览对话框样式 */
.preview-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 500px;
  max-height: 75vh;
  background: #fff;
  border-radius: 8px;
  padding: 20px;
  overflow: auto;
}

.preview-image {
  width: 100%;
  max-width: 100%;
  height: auto;
  display: block;
}

/* 对话框样式调整 */
.preview-dialog :deep(.el-dialog__body) {
  padding: 10px 20px;
  max-height: 80vh;
  overflow: auto;
}

.preview-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  color: #999;
}

.preview-placeholder .el-icon {
  font-size: 64px;
}

.preview-placeholder p {
  font-size: 16px;
  margin: 0;
}

/* PDF预览样式 */
.pdf-preview-wrapper {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  width: 100%;
}

.pdf-loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  padding: 40px;
  color: #666;
}

.pdf-loading .el-icon {
  font-size: 32px;
  color: #1890ff;
}

.pdf-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  width: 100%;
}

.pdf-controls {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 8px 16px;
  background: #f5f5f5;
  border-radius: 8px;
}

.page-info {
  font-size: 14px;
  color: #333;
  font-weight: 500;
  min-width: 60px;
  text-align: center;
}

.pdf-canvas {
  max-width: 100%;
  height: auto;
  border: 1px solid #e5e7eb;
  border-radius: 4px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}
</style>
