<template>
  <el-card header="科目管理">
    <el-button type="primary" @click="dialogVisible=true">新增科目</el-button>
    <el-table :data="subjects" stripe style="margin-top:12px">
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="name" label="名称" />
      <el-table-column prop="code" label="编码" />
      <el-table-column prop="sortOrder" label="排序" width="80" />
      <el-table-column label="操作" width="150">
        <template #default="{ row }">
          <el-button size="small" @click="edit(row)">编辑</el-button>
          <el-button size="small" type="danger" @click="del(row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../../api/request'
const subjects = ref([])
const dialogVisible = ref(false)

async function load() {
  const res = await request.get('/subjects')
  subjects.value = res.data || []
}
function edit(row) {}
async function del(id) {
  await request.delete(`/subjects/${id}`)
  load()
}
onMounted(load)
</script>
