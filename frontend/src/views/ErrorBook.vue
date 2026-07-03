<template>
  <div class="pg">
    <div class="pg-hd"><h2><el-icon><WarningFilled /></el-icon> 错题本</h2><p>自动收集你做错的题目，可重做巩固</p></div>
    <el-card>
      <el-empty v-if="!errors.length" description="暂无错题，继续加油！🎉" :image-size="100"><el-button type="primary" @click="$router.push('/practice/config')">去刷题</el-button></el-empty>
      <div v-else>
        <div v-for="e in errors" :key="e.id" class="err-card">
          <div class="err-top">
            <el-tag size="small" type="danger">错{{ e.wrongCount }}次</el-tag>
            <el-tag size="small">{{ {single_choice:'单选',multi_choice:'多选',fill_blank:'填空'}[e.questionType] }}</el-tag>
            <el-tag size="small" type="info">{{ e.subjectName }}</el-tag>
            <el-tag size="small">{{ e.year }}年 {{ e.province }}</el-tag>
          </div>
          <div class="err-content">{{ e.content }}</div>
          <div class="err-answer">你的答案：<span class="wrong-ans">{{ e.wrongAnswer }}</span> 正确答案：<span class="right-ans">{{ e.answer }}</span></div>
          <div class="err-analysis" v-if="e.analysis">{{ e.analysis }}</div>
          <div class="err-actions">
            <el-button size="small" type="primary" plain @click="openRedo(e)">重做</el-button>
            <el-button size="small" type="danger" plain @click="remove(e.id)">移除</el-button>
          </div>
        </div>
      </div>
    </el-card>

    <el-dialog v-model="redoVisible" title="错题重做" width="560px">
      <div v-if="redoQ">
        <div class="err-top" style="margin-bottom:12px">
          <el-tag size="small" type="info">{{ redoQ.subjectName }}</el-tag>
          <el-tag size="small">{{ redoQ.year }}年</el-tag>
        </div>
        <div class="redo-content">{{ redoQ.content }}</div>
        <el-input v-model="redoAnswer" placeholder="输入你的答案" size="large" :disabled="redoSubmitted" style="margin-top:16px" />
        <el-alert v-if="redoSubmitted" :title="redoCorrect?'✅ 回答正确！':'❌ 回答错误'"
          :type="redoCorrect?'success':'error'" :closable="false" style="margin-top:12px">
          <template v-if="!redoCorrect">正确答案：{{ redoQ.answer }}</template>
        </el-alert>
      </div>
      <template #footer>
        <el-button @click="redoVisible=false">关闭</el-button>
        <el-button v-if="!redoSubmitted" type="primary" @click="submitRedo" :disabled="!redoAnswer.trim()">提交</el-button>
        <template v-if="redoSubmitted && redoCorrect">
          <el-button @click="keepError">保留在错题本</el-button>
          <el-button type="success" @click="removeAfterRedo">移出错题本</el-button>
        </template>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../api/request'
import { ElMessage } from 'element-plus'
const errors = ref([])
const redoVisible = ref(false), redoQ = ref(null), redoAnswer = ref('')
const redoSubmitted = ref(false), redoCorrect = ref(false), redoEid = ref(null)

async function load(){ const r = await request.get('/error-book'); errors.value = r.data?.records || [] }
async function remove(id){ await request.delete(`/error-book/${id}`); ElMessage.success('已移除'); load() }

function openRedo(e) {
  redoEid.value = e.id; redoQ.value = e; redoAnswer.value = ''
  redoSubmitted.value = false; redoCorrect.value = false; redoVisible.value = true
}
function submitRedo() {
  if (!redoAnswer.value.trim()) return
  redoCorrect.value = redoAnswer.value.trim() === (redoQ.value.answer || '').trim()
  redoSubmitted.value = true
}
async function removeAfterRedo() {
  await request.delete(`/error-book/${redoEid.value}`)
  ElMessage.success('做对了！已从错题本移除'); redoVisible.value = false; load()
}
function keepError() { ElMessage.info('已保留，继续加油！'); redoVisible.value = false }

onMounted(load)
</script>

<style scoped>
.pg{max-width:900px}.pg-hd{margin-bottom:20px}.pg-hd h2{font-size:22px;display:flex;align-items:center;gap:8px}.pg-hd p{color:#64748B;margin-top:4px}
.err-card{background:#fff;border:1px solid #FEE2E2;border-radius:12px;padding:16px;margin-bottom:12px}
.err-top{display:flex;gap:6px;flex-wrap:wrap;margin-bottom:10px}
.err-content{font-size:15px;line-height:1.7;margin-bottom:8px;color:#1E293B}
.err-answer{font-size:13px;margin-bottom:4px}.wrong-ans{color:#EF4444;font-weight:600}.right-ans{color:#22C55E;font-weight:600}
.err-analysis{font-size:13px;color:#64748B;background:#F8FAFC;padding:8px 12px;border-radius:8px;margin-bottom:8px}
.err-actions{display:flex;gap:8px}
.redo-content{font-size:15px;line-height:1.7;padding:12px;background:#F8FAFC;border-radius:8px;color:#1E293B}
</style>
