<template>
  <div class="paper-detail">
    <el-card :header="paper?.name || '试卷详情'">
      <el-descriptions v-if="paper" border>
        <el-descriptions-item label="年份">{{ paper.year }}</el-descriptions-item>
        <el-descriptions-item label="省份">{{ paper.province }}</el-descriptions-item>
        <el-descriptions-item label="总分">{{ paper.totalScore }}</el-descriptions-item>
        <el-descriptions-item label="考试时长">{{ paper.duration }}分钟</el-descriptions-item>
      </el-descriptions>
      <el-empty v-else description="试卷信息加载中..." />
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import request from '../api/request'

const route = useRoute()
const paper = ref(null)

onMounted(async () => {
  const id = route.params.id
  if (id) {
    const res = await request.get(`/papers/${id}`)
    paper.value = res.data
  }
})
</script>
