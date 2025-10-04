<template>
  <div>
    <h3>测试页面</h3>
    <div v-if="loading">加载中...</div>
    <div v-else-if="error">错误: {{ error }}</div>
    <div v-else>
      <h4>请求数据：</h4>
      <pre>{{ JSON.stringify(getData, null, 2) }}</pre>
    </div>
  </div>
</template>

<script lang="js" setup>
import api from '../utils/api'
import { onMounted, ref } from 'vue';

const getData = ref('')
const loading = ref(false)
const error = ref('')

onMounted(async () => {
  loading.value = true
  error.value = ''
  
  try {
    const res = await api.get('/system/university/getAllInfo')
    getData.value = res.data
    console.log('请求成功:', res)
  }
  catch(err) {
    console.log('请求失败:', err);
    error.value = err.msg || err.message || '请求失败'
  } finally {
    loading.value = false
  }
})
</script>

<style>

</style>