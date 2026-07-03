<template>
  <div class="login-page">
    <div class="login-bg-shapes">
      <div class="shape shape-1"></div>
      <div class="shape shape-2"></div>
      <div class="shape shape-3"></div>
    </div>
    <div class="login-card">
      <div class="login-icon">
        <div class="icon-circle">
          <el-icon :size="36"><School /></el-icon>
        </div>
      </div>
      <h2>Amazing Teaching</h2>
      <p class="subtitle">高考真题在线练习平台</p>
      <el-form :model="form" :rules="rules" ref="formRef" size="large">
        <el-form-item prop="username">
          <el-input v-model="form.username" placeholder="请输入用户名" :prefix-icon="User" class="custom-input" />
        </el-form-item>
        <el-form-item prop="password">
          <el-input v-model="form.password" type="password" placeholder="请输入密码" :prefix-icon="Lock" show-password class="custom-input" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="loading" class="login-btn" @click="handleLogin">
            {{ loading ? '登录中...' : '登 录' }}
          </el-button>
        </el-form-item>
      </el-form>
      <div class="footer-link">
        还没有账号？<el-link type="primary" @click="$router.push('/register')">立即注册</el-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import request from '../api/request'
import { useUserStore } from '../store/user'

const router = useRouter()
const userStore = useUserStore()
const formRef = ref(null)
const loading = ref(false)

const form = reactive({ username: '', password: '' })
const rules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }]
}

async function handleLogin() {
  const valid = await formRef.value.validate().catch(() => false)
  if (!valid) return
  loading.value = true
  try {
    const res = await request.post('/login', form)
    userStore.setUser(res.data)
    ElMessage.success({ message: '登录成功，欢迎回来！', duration: 2000 })
    // 管理员跳转管理页
    if (userStore.isAdmin()) {
      router.push('/admin/subjects')
    } else {
      router.push('/dashboard')
    }
  } catch (e) { /* handled by interceptor */ }
  finally { loading.value = false }
}
</script>

<style scoped>
.login-page {
  height: 100vh; display: flex; align-items: center; justify-content: center;
  background: linear-gradient(135deg, #5B6AF0 0%, #8B5CF6 50%, #6366F1 100%);
  position: relative; overflow: hidden;
}
.login-bg-shapes { position: absolute; inset: 0; }
.shape { position: absolute; border-radius: 50%; opacity: 0.1; }
.shape-1 { width: 500px; height: 500px; background: #fff; top: -150px; right: -100px; animation: float 8s ease-in-out infinite; }
.shape-2 { width: 300px; height: 300px; background: #fff; bottom: -80px; left: -60px; animation: float 6s ease-in-out infinite reverse; }
.shape-3 { width: 200px; height: 200px; background: #fff; top: 50%; left: 10%; animation: float 10s ease-in-out infinite 1s; }
@keyframes float { 0%, 100% { transform: translateY(0) scale(1); } 50% { transform: translateY(-20px) scale(1.05); } }

.login-card {
  width: 420px; padding: 48px 40px; background: rgba(255,255,255,0.95);
  backdrop-filter: blur(20px); border-radius: 20px;
  box-shadow: 0 25px 80px rgba(0,0,0,0.15); position: relative; z-index: 1;
}
.login-icon { text-align: center; margin-bottom: 16px; }
.icon-circle {
  width: 68px; height: 68px; border-radius: 50%;
  background: linear-gradient(135deg, #5B6AF0, #8B5CF6);
  display: inline-flex; align-items: center; justify-content: center; color: #fff;
}
.login-card h2 { text-align: center; font-size: 24px; font-weight: 700; color: #1E293B; margin-bottom: 4px; }
.subtitle { text-align: center; color: #64748B; font-size: 14px; margin-bottom: 36px; }

.custom-input :deep(.el-input__wrapper) {
  border-radius: 10px; box-shadow: 0 0 0 1px #E2E8F0; padding: 4px 12px;
  transition: all 0.2s;
}
.custom-input :deep(.el-input__wrapper:hover) { box-shadow: 0 0 0 1px #5B6AF0; }

.login-btn {
  width: 100%; height: 48px; border-radius: 10px; font-size: 16px; font-weight: 600;
  letter-spacing: 4px; margin-top: 8px;
  background: linear-gradient(135deg, #5B6AF0, #8B5CF6); border: none;
  transition: all 0.3s;
}
.login-btn:hover { transform: translateY(-1px); box-shadow: 0 8px 25px rgba(91,106,240,0.4); }

.footer-link { text-align: center; font-size: 14px; color: #64748B; margin-top: 24px; }
</style>
