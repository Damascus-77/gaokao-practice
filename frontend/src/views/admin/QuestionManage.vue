<template>
  <el-card header="题目管理">
    <el-form :inline="true">
      <el-form-item label="科目"><el-select v-model="filters.subjectId" placeholder="全部"><el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id"/></el-select></el-form-item>
      <el-form-item label="题型"><el-select v-model="filters.questionType" placeholder="全部"><el-option label="单选题" value="single_choice"/><el-option label="多选题" value="multi_choice"/><el-option label="填空题" value="fill_blank"/></el-select></el-form-item>
      <el-form-item><el-button type="primary" @click="load">查询</el-button></el-form-item>
    </el-form>
    <el-table :data="questions" stripe>
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="content" label="题目" show-overflow-tooltip />
      <el-table-column prop="questionType" label="题型" width="80" />
      <el-table-column prop="year" label="年份" width="80" />
      <el-table-column label="操作" width="100">
        <template #default="{row}"><el-button size="small" type="danger" @click="del(row.id)">删除</el-button></template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../../api/request'
const subjects=ref([]);const questions=ref([]);const filters=ref({subjectId:null,questionType:null})

async function load(){
  const params={}
  if(filters.value.subjectId) params.subjectId=filters.value.subjectId
  if(filters.value.questionType) params.questionType=filters.value.questionType
  const res=await request.get('/questions',{params})
  questions.value=res.data?.records||[]
}
async function del(id){await request.delete(`/questions/${id}`);load()}
onMounted(async()=>{
  const res=await request.get('/subjects')
  subjects.value=res.data||[]
  load()
})
</script>
