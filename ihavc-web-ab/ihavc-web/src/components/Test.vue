<template>
  <div>
    请求测试：{{ data }}
  </div>
</template>

<script lang="js" setup>
import { listUniversity } from '../api/system/university';
import { onMounted, ref } from 'vue';

const data = ref('')

onMounted(async () => {
  try {
    const res = await listUniversity()
    data.value = res.data 
  }
  catch (error) {
    data.value = error.data
  }
})
</script>

<style>

</style>