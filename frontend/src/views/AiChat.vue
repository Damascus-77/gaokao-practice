<template>
  <div class="page">
    <div class="page-header"><h2><el-icon><ChatDotRound /></el-icon> AI 答疑助手</h2><p>向 AI 老师提问，获取解题思路和知识点讲解</p></div>
    <el-card class="chat-card">
      <div class="chat-messages" ref="chatRef">
        <div v-if="!messages.length" class="chat-welcome">
          <div class="welcome-icon"><el-icon :size="48"><MagicStick /></el-icon></div>
          <h3>你好！我是 AI 学习助手</h3>
          <p>你可以问我题目解法、知识点讲解、学习建议等任何问题</p>
        </div>
        <div v-for="(msg, idx) in messages" :key="idx" :class="['msg', msg.role==='user'?'msg-right':'msg-left']">
          <el-avatar :size="32" :icon="msg.role==='user'?UserFilled:MagicStick" />
          <div class="msg-bubble">{{ msg.content }}</div>
        </div>
        <div v-if="sending" class="msg msg-left"><el-avatar :size="32" :icon="MagicStick" /><div class="msg-bubble typing">思考中...</div></div>
      </div>
      <div class="chat-input-bar">
        <el-input v-model="input" placeholder="输入你的问题..." @keyup.enter="send" :disabled="sending" size="large" clearable />
        <el-button type="primary" :icon="Promotion" @click="send" :loading="sending" size="large" round>发送</el-button>
      </div>
    </el-card>
  </div>
</template>

<script setup>
import { ref, nextTick } from 'vue'
import request from '../api/request'
const messages = ref([])
const input = ref('')
const sending = ref(false)
const chatRef = ref(null)

async function send() {
  if (!input.value.trim() || sending.value) return
  const q = input.value; input.value = ''
  messages.value.push({ role: 'user', content: q })
  sending.value = true
  await nextTick(); chatRef.value.scrollTop = chatRef.value.scrollHeight
  try {
    const res = await request.post('/ai/chat', { message: q })
    messages.value.push({ role: 'ai', content: res.data?.reply || 'AI 未返回内容' })
  } catch (e) {
    messages.value.push({ role: 'ai', content: 'AI 服务暂时不可用' })
  } finally {
    sending.value = false
    await nextTick(); chatRef.value.scrollTop = chatRef.value.scrollHeight
  }
}
</script>

<style scoped>
.page { max-width: 800px; }.page-header{margin-bottom:20px}.page-header h2{font-size:22px;display:flex;align-items:center;gap:8px}.page-header p{color:#64748B;margin-top:4px}
.chat-card { height: 550px; display: flex; flex-direction: column; }
.chat-messages { flex: 1; overflow-y: auto; padding: 16px; }
.chat-welcome { text-align: center; padding: 60px 20px; color: #64748B; }
.welcome-icon { color: #5B6AF0; margin-bottom: 16px; }
.msg { display: flex; gap: 10px; margin-bottom: 16px; align-items: flex-start; }
.msg-right { flex-direction: row-reverse; }
.msg-bubble { max-width: 75%; padding: 10px 16px; border-radius: 14px; font-size: 14px; line-height: 1.6; }
.msg-left .msg-bubble { background: #F1F5F9; color: #334155; }
.msg-right .msg-bubble { background: linear-gradient(135deg, #5B6AF0, #8B5CF6); color: #fff; }
.typing { opacity: 0.6; }
.chat-input-bar { display: flex; gap: 12px; padding: 16px; border-top: 1px solid #E2E8F0; }
</style>
