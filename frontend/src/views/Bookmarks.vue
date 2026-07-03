<template>
  <div class="pg">
    <div class="pg-hd"><h2><el-icon><StarFilled /></el-icon> 收藏夹</h2><p>你收藏的题目</p></div>
    <el-card>
      <el-empty v-if="!list.length" description="还没有收藏" :image-size="100"><el-button type="primary" @click="$router.push('/practice/config')">去刷题</el-button></el-empty>
      <div v-else>
        <div v-for="b in list" :key="b.id" class="bm-card">
          <div class="bm-top">
            <el-tag size="small">{{ {single_choice:'单选',multi_choice:'多选',fill_blank:'填空'}[b.questionType] }}</el-tag>
            <el-tag size="small" type="info">{{ b.subjectName }}</el-tag>
            <el-tag size="small">{{ b.year }}年 {{ b.province }}</el-tag>
            <span style="margin-left:auto;font-size:12px;color:#94A3B8">{{ b.createTime }}</span>
          </div>
          <div class="bm-content">{{ b.content }}</div>
          <div class="bm-answer">答案：<b>{{ b.answer }}</b></div>
          <el-button size="small" type="danger" plain @click="toggle(b.questionId)">取消收藏</el-button>
        </div>
      </div>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../api/request'
import { ElMessage } from 'element-plus'
const list=ref([])
async function load(){const r=await request.get('/bookmarks');list.value=r.data?.records||[]}
async function toggle(qid){await request.post(`/bookmarks?questionId=${qid}`);ElMessage.success('已取消');load()}
onMounted(load)
</script>
<style scoped>
.pg{max-width:900px}.pg-hd{margin-bottom:20px}.pg-hd h2{font-size:22px;display:flex;align-items:center;gap:8px}.pg-hd p{color:#64748B;margin-top:4px}
.bm-card{background:#fff;border:1px solid #E2E8F0;border-radius:12px;padding:16px;margin-bottom:12px}
.bm-top{display:flex;gap:6px;align-items:center;margin-bottom:10px}
.bm-content{font-size:15px;line-height:1.7;margin-bottom:8px;color:#1E293B}
.bm-answer{font-size:13px;color:#22C55E;margin-bottom:8px}
</style>
