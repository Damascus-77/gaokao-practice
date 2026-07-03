<template>
  <div class="page">
    <div class="page-header"><h2><el-icon><DataAnalysis /></el-icon> 学习统计</h2><p>可视化你的学习数据</p></div>
    <el-row :gutter="20">
      <el-col :span="8" v-for="s in stats" :key="s.label">
        <div class="stat-card-sm"><div class="sn">{{ s.value }}</div><div class="sl">{{ s.label }}</div></div>
      </el-col>
    </el-row>
    <el-card style="margin-top:20px">
      <template #header>各科目正确率</template>
      <el-empty v-if="!subjectData.length" description="暂无数据，开始刷题后显示" :image-size="100" />
      <div v-else v-for="d in subjectData" :key="d.subjectName" class="sub-bar">
        <span class="bar-label">{{ d.subjectName }}</span>
        <el-progress :percentage="d.accuracy" :stroke-width="12" :color="d.accuracy>70?'#22C55E':'#F59E0B'" />
      </div>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../api/request'
const stats = ref([{label:'累计刷题',value:0},{label:'正确率',value:'0%'},{label:'错题数',value:0},{label:'收藏数',value:0},{label:'刷题次数',value:0},{label:'正确题数',value:0}])
const subjectData = ref([])
onMounted(async () => {
  try {
    const [o, s] = await Promise.all([request.get('/statistics/overview'), request.get('/statistics/by-subject')])
    if (o.data) { stats.value[0].value = o.data.totalPractices||0; stats.value[1].value = (o.data.accuracy||0)+'%'; stats.value[2].value = o.data.errorCount||0; stats.value[3].value = o.data.bookmarkCount||0; stats.value[4].value = o.data.sessionCount||0; }
    if (s.data) subjectData.value = s.data
  } catch(e){}
})
</script>
<style scoped>
.page{max-width:1000px}.page-header{margin-bottom:20px}.page-header h2{font-size:22px;display:flex;align-items:center;gap:8px}.page-header p{color:#64748B;margin-top:4px}
.stat-card-sm{background:#fff;border-radius:14px;padding:24px;text-align:center;border:1px solid #E2E8F0}.sn{font-size:28px;font-weight:700}.sl{font-size:13px;color:#64748B;margin-top:4px}
.sub-bar{display:flex;align-items:center;gap:16px;padding:12px 0;border-bottom:1px solid #F1F5F9}.bar-label{font-weight:500;min-width:60px}
</style>
