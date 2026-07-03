<template>
  <div class="result-page">
    <div class="result-hero" :class="result.accuracy >= 60 ? 'hero-good' : 'hero-bad'">
      <div class="hero-circle">
        <svg viewBox="0 0 120 120"><circle cx="60" cy="60" r="54" fill="none" stroke="rgba(255,255,255,0.2)" stroke-width="8"/>
          <circle cx="60" cy="60" r="54" fill="none" stroke="#fff" stroke-width="8" stroke-linecap="round"
            :stroke-dasharray="339.292" :stroke-dashoffset="339.292 * (1 - result.accuracy / 100)" transform="rotate(-90 60 60)" style="transition: stroke-dashoffset 1s ease"/>
        </svg>
        <div class="hero-value">{{ result.accuracy }}<small>%</small></div>
      </div>
      <h2>{{ result.accuracy >= 80 ? '太棒了！' : result.accuracy >= 60 ? '继续加油！' : '多加练习！' }}</h2>
      <p>{{ result.accuracy >= 80 ? '你对知识掌握得很好' : result.accuracy >= 60 ? '还有一些薄弱环节需要巩固' : '建议重点复习错题涉及的知识点' }}</p>
    </div>

    <el-row :gutter="16" class="stats-row-result">
      <el-col :span="6"><div class="r-stat"><div class="r-num">{{ result.totalCount }}</div><div class="r-label">总题数</div></div></el-col>
      <el-col :span="6"><div class="r-stat correct"><div class="r-num">{{ result.correctCount }}</div><div class="r-label">✓ 正确</div></div></el-col>
      <el-col :span="6"><div class="r-stat wrong"><div class="r-num">{{ result.wrongCount }}</div><div class="r-label">✗ 错误</div></div></el-col>
      <el-col :span="6"><div class="r-stat"><div class="r-num">{{ result.timeFormatted || '--' }}</div><div class="r-label">⏱ 用时</div></div></el-col>
    </el-row>

    <div class="result-actions">
      <el-button type="primary" size="large" round @click="$router.push('/practice/config')"><el-icon><Refresh /></el-icon> 继续刷题</el-button>
      <el-button size="large" round @click="$router.push('/errors')"><el-icon><WarningFilled /></el-icon> 查看错题本</el-button>
      <el-button size="large" round @click="$router.push('/dashboard')"><el-icon><HomeFilled /></el-icon> 返回首页</el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
const result = ref({ totalCount: 0, correctCount: 0, wrongCount: 0, accuracy: 0 })
onMounted(() => {
  const stored = sessionStorage.getItem('practiceResult')
  if (stored) result.value = JSON.parse(stored)
})
</script>

<style scoped>
.result-page { max-width: 640px; margin: 0 auto; text-align: center; }
.result-hero {
  padding: 48px 24px; border-radius: 20px; color: #fff; margin-bottom: 24px;
}
.hero-good { background: linear-gradient(135deg, #22C55E, #10B981); }
.hero-bad { background: linear-gradient(135deg, #F59E0B, #EF4444); }
.hero-circle { position: relative; width: 140px; height: 140px; margin: 0 auto 20px; }
.hero-value { position: absolute; inset: 0; display: flex; align-items: center; justify-content: center; font-size: 36px; font-weight: 800; }
.hero-value small { font-size: 18px; margin-left: 2px; }
.result-hero h2 { font-size: 24px; margin-bottom: 4px; }
.result-hero p { opacity: 0.85; font-size: 14px; }

.stats-row-result { margin-bottom: 32px; }
.r-stat { background: #fff; border-radius: 14px; padding: 24px; border: 1px solid #E2E8F0; }
.r-num { font-size: 36px; font-weight: 700; }
.r-label { font-size: 14px; color: #64748B; margin-top: 4px; }
.r-stat.correct .r-num { color: #22C55E; }
.r-stat.wrong .r-num { color: #EF4444; }

.result-actions { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }
</style>
