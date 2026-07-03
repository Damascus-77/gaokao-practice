<template>
  <div class="page">
    <div class="page-header"><h2><el-icon><Document /></el-icon> 套卷浏览</h2><p>浏览历年高考真题试卷（仅查看，不做题）</p></div>
    <el-card>
      <el-form :inline="true" class="filter-form">
        <el-form-item label="科目"><el-select v-model="f.subjectId" placeholder="全部" clearable @change="load"><el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id"/></el-select></el-form-item>
        <el-form-item label="年份"><el-select v-model="f.year" placeholder="全部" clearable @change="load"><el-option v-for="y in years" :key="y" :label="y.toString()" :value="y"/></el-select></el-form-item>
        <el-form-item label="省份"><el-select v-model="f.province" placeholder="全部" clearable @change="load"><el-option v-for="p in provinces" :key="p" :label="p" :value="p"/></el-select></el-form-item>
      </el-form>
      <el-empty v-if="!papers.length" description="暂无试卷数据" :image-size="100" />
      <el-table v-else :data="papers" stripe>
        <el-table-column prop="name" label="试卷名称" />
        <el-table-column prop="year" label="年份" width="80" />
        <el-table-column prop="province" label="省份" width="80" />
        <el-table-column prop="totalScore" label="总分" width="80" />
        <el-table-column label="操作" width="120">
          <template #default="{row}"><el-button type="primary" size="small" plain @click="$router.push(`/papers/${row.id}`)">查看详情</el-button></template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../api/request'
const subjects=ref([]), provinces=ref([]), years=ref([]), papers=ref([])
const f=ref({subjectId:null,year:null,province:null})
async function load(){
  const params={}; if(f.value.subjectId) params.subjectId=f.value.subjectId; if(f.value.year) params.year=f.value.year; if(f.value.province) params.province=f.value.province
  const r=await request.get('/papers',{params}); papers.value=r.data?.records||[]
}
onMounted(async()=>{
  const [s,p,y]=await Promise.all([request.get('/subjects'),request.get('/regions'),request.get('/regions/years')])
  subjects.value=s.data||[]; provinces.value=p.data||[]; years.value=y.data||[]; load()
})
</script>
<style scoped>.page{max-width:1000px}.page-header{margin-bottom:20px}.page-header h2{font-size:22px;display:flex;align-items:center;gap:8px}.page-header p{color:#64748B;margin-top:4px}.filter-form{margin-bottom:8px}</style>
