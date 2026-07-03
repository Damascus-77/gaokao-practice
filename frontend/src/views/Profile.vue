<template>
  <div class="page">
    <div class="page-header"><h2><el-icon><User /></el-icon> 个人中心</h2></div>
    <el-card>
      <el-descriptions :column="2" border v-if="user">
        <el-descriptions-item label="用户名">{{ user.username }}</el-descriptions-item>
        <el-descriptions-item label="昵称">{{ user.nickname || '-' }}</el-descriptions-item>
        <el-descriptions-item label="邮箱">{{ user.email || '-' }}</el-descriptions-item>
        <el-descriptions-item label="注册时间">{{ user.createTime || '-' }}</el-descriptions-item>
        <el-descriptions-item label="角色">{{ userStore.isAdmin() ? '管理员' : '普通用户' }}</el-descriptions-item>
        <el-descriptions-item label="账号状态"><el-tag :type="user.status===1?'success':'danger'">{{ user.status===1?'正常':'禁用' }}</el-tag></el-descriptions-item>
      </el-descriptions>
    </el-card>
  </div>
</template>
<script setup>
import { computed } from 'vue'
import { useUserStore } from '../store/user'
const userStore = useUserStore()
const user = computed(() => userStore.user)
</script>
<style scoped>.page{max-width:800px}.page-header{margin-bottom:20px}.page-header h2{font-size:22px;display:flex;align-items:center;gap:8px}</style>
