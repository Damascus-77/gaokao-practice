<template>
  <div class="page">
    <div class="page-header"><h2><el-icon><MagicStick /></el-icon> AI 智能推荐</h2><p>基于你的错题记录，AI 为你推荐强化练习</p></div>
    <el-card>
      <el-button type="primary" size="large" @click="getRecommend" :loading="loading" round>
        <el-icon><MagicStick /></el-icon> 分析我的薄弱点并推荐题目
      </el-button>
      <el-empty v-if="!recommendations.length && !loading" description="点击按钮获取 AI 个性化推荐" :image-size="100" style="margin-top:32px" />
      <div v-if="aiAdvice" class="ai-advice">
        <h4>🤖 AI 学习建议</h4>
        <p>{{ aiAdvice }}</p>
      </div>
      <el-table v-if="recommendations.length" :data="recommendations" stripe style="margin-top:20px">
        <el-table-column prop="content" label="推荐题目" show-overflow-tooltip />
        <el-table-column prop="questionType" label="题型" width="80">
          <template #default="{row}">{{ {single_choice:'单选',multi_choice:'多选',fill_blank:'填空'}[row.questionType] }}</template>
        </el-table-column>
        <el-table-column prop="year" label="年份" width="70" />
        <el-table-column label="操作" width="100">
          <template #default><el-button size="small" type="primary" plain>去练习</el-button></template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import request from '../api/request'
const recommendations = ref([])
const aiAdvice = ref('')
const loading = ref(false)

async function getRecommend() {
  loading.value = true
  try {
    const res = await request.post('/ai/recommend')
    recommendations.value = res.data?.questions || []
    aiAdvice.value = res.data?.aiAdvice || ''
  } catch (e) {} finally { loading.value = false }
}
</script>
<style scoped>.page{max-width:1000px}.page-header{margin-bottom:20px}.page-header h2{font-size:22px;display:flex;align-items:center;gap:8px}.page-header p{color:#64748B;margin-top:4px}.ai-advice{background:#F0FDF4;border-radius:12px;padding:16px;margin-top:20px}.ai-advice h4{margin-bottom:8px}</style>
