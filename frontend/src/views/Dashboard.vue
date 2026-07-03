<template>
  <div class="dash">
    <div class="hero">
      <div class="hero-left">
        <h1>{{ greeting }}，{{ userStore.user?.nickname || '同学' }} 👋</h1>
        <p>每一次练习都在靠近你的目标</p>
        <div class="hero-actions">
          <el-button type="primary" size="large" round @click="$router.push('/practice/config')"><el-icon><EditPen /></el-icon> 开始刷题</el-button>
          <el-button size="large" round @click="$router.push('/papers')"><el-icon><Document /></el-icon> 浏览套卷</el-button>
        </div>
      </div>
      <div class="hero-right">
        <div class="hero-stat" v-for="s in heroStats" :key="s.label">
          <div class="hs-val">{{ s.value }}</div><div class="hs-label">{{ s.label }}</div>
        </div>
      </div>
    </div>

    <el-row :gutter="20" class="main-row">
      <el-col :span="16">
        <el-card>
          <template #header><div class="ch"><span>📊 最近刷题</span><el-button text type="primary" size="small" @click="$router.push('/statistics')">全部 →</el-button></div></template>
          <el-empty v-if="!sessions.length" description="还没有刷题记录" :image-size="80"><el-button type="primary" @click="$router.push('/practice/config')">去刷题</el-button></el-empty>
          <div v-else>
            <div v-for="s in sessions" :key="s.id" class="sess-item">
              <div class="sess-left">
                <div class="sess-subject">{{ s.subjectName }}</div>
                <div class="sess-meta">{{ s.questionCount }}题 · {{ s.correctCount }}✓ {{ s.wrongCount }}✗</div>
              </div>
              <div class="sess-right"><el-progress :percentage="s.accuracy" :stroke-width="10" :color="s.accuracy>70?'#22C55E':s.accuracy>40?'#F59E0B':'#EF4444'" style="width:160px"/></div>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="8">
        <el-card>
          <template #header><div class="ch"><span>📢 学习公告</span></div></template>
          <el-empty v-if="!notices.length" description="暂无" :image-size="60"/>
          <div v-else class="notice-list-dash">
            <div v-for="n in notices" :key="n.id" class="nd-item"><div class="nd-title">{{ n.title }}</div><div class="nd-text">{{ n.content }}</div></div>
          </div>
        </el-card>
        <el-card style="margin-top:16px">
          <template #header><div class="ch"><span>快捷入口</span></div></template>
          <div class="quick-2col">
            <div v-for="q in quickLinks" :key="q.label" class="q2-item" @click="$router.push(q.path)">
              <div class="q2-icon" :style="{background:q.bg}"><el-icon :size="18" :color="q.color"><component :is="q.icon"/></el-icon></div><span>{{ q.label }}</span>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useUserStore } from '../store/user'
import request from '../api/request'

const userStore = useUserStore()
const sessions = ref([]), notices = ref([])
const heroStats = ref([{label:'累计刷题',value:0},{label:'正确率',value:'0%'},{label:'错题',value:0},{label:'收藏',value:0}])
const quickLinks=[
  {label:'刷小题',icon:'EditPen',path:'/practice/config',bg:'#EEF2FF',color:'#5B6AF0'},
  {label:'错题本',icon:'WarningFilled',path:'/errors',bg:'#FFFBEB',color:'#F59E0B'},
  {label:'收藏夹',icon:'StarFilled',path:'/bookmarks',bg:'#FFF7ED',color:'#F97316'},
  {label:'AI答疑',icon:'ChatDotRound',path:'/ai-chat',bg:'#F5F3FF',color:'#8B5CF6'},
  {label:'学习统计',icon:'DataAnalysis',path:'/statistics',bg:'#F0FDF4',color:'#22C55E'},
  {label:'套卷浏览',icon:'Document',path:'/papers',bg:'#F8FAFC',color:'#64748B'},
]

const greeting = computed(() => { const h = new Date().getHours(); return h<12?'早上好':h<18?'下午好':'晚上好' })

onMounted(async()=>{
  try{const r=await request.get('/statistics/overview');if(r.data){heroStats.value[0].value=r.data.totalPractices||0;heroStats.value[1].value=(r.data.accuracy||0)+'%';heroStats.value[2].value=r.data.errorCount||0;heroStats.value[3].value=r.data.bookmarkCount||0}}catch(e){}
  try{const r=await request.get('/statistics/recent-sessions');if(r.data)sessions.value=r.data}catch(e){}
  try{const r=await request.get('/notices/active');if(r.data)notices.value=r.data}catch(e){}
})
</script>

<style scoped>
.dash{max-width:1100px}
.hero{background:linear-gradient(135deg,#5B6AF0,#8B5CF6);border-radius:20px;padding:36px 40px;display:flex;justify-content:space-between;align-items:center;color:#fff;margin-bottom:24px}
.hero h1{font-size:24px;margin-bottom:4px}
.hero p{opacity:.8;font-size:14px;margin-bottom:20px}
.hero-actions{display:flex;gap:12px}
.hero-right{display:flex;gap:32px}
.hs-val{font-size:28px;font-weight:700;text-align:center}
.hs-label{font-size:12px;opacity:.8;text-align:center;margin-top:2px}
.ch{display:flex;justify-content:space-between;align-items:center;font-weight:600}
.sess-item{display:flex;align-items:center;justify-content:space-between;padding:12px 0;border-bottom:1px solid #F1F5F9}
.sess-item:last-child{border:none}
.sess-subject{font-weight:500}
.sess-meta{font-size:13px;color:#64748B;margin-top:2px}
.quick-2col{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.q2-item{display:flex;align-items:center;gap:10px;padding:10px;border-radius:10px;cursor:pointer;transition:background .2s}
.q2-item:hover{background:#F8FAFC}
.q2-icon{width:36px;height:36px;border-radius:10px;display:flex;align-items:center;justify-content:center}
.q2-item span{font-size:13px;color:#475569}
.notice-list-dash{max-height:240px;overflow-y:auto}
.nd-item{padding:10px 0;border-bottom:1px solid #F1F5F9}
.nd-item:last-child{border:none}
.nd-title{font-weight:600;font-size:13px;margin-bottom:4px}
.nd-text{font-size:12px;color:#64748B;line-height:1.5;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden}
.main-row{margin-top:0}
</style>
