<template>
  <el-card header="用户管理">
    <el-table :data="users" stripe>
      <el-table-column prop="id" label="ID" width="60" />
      <el-table-column prop="username" label="用户名" />
      <el-table-column prop="nickname" label="昵称" />
      <el-table-column prop="status" label="状态" width="80">
        <template #default="{row}"><el-tag :type="row.status===1?'success':'danger'">{{ row.status===1?'正常':'禁用' }}</el-tag></template>
      </el-table-column>
      <el-table-column prop="createTime" label="注册时间" />
      <el-table-column label="操作" width="200">
        <template #default="{row}">
          <el-button size="small" @click="toggle(row)">{{ row.status===1?'禁用':'启用' }}</el-button>
          <el-button size="small" type="danger" @click="del(row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../../api/request'
import { ElMessage } from 'element-plus'
const users=ref([])
async function load(){const res=await request.get('/users/list');users.value=res.data?.records||[]}
async function toggle(r){await request.put(`/users/status/${r.id}`,{status:r.status===1?0:1});ElMessage.success('已更新');load()}
async function del(id){await request.delete(`/users/${id}`);ElMessage.success('已删除');load()}
onMounted(load)
</script>
