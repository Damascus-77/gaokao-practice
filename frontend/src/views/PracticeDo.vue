<template>
  <div class="practice-do" v-if="currentQuestion">
    <!-- 顶部进度 -->
    <div class="top-bar">
      <div class="progress-wrap">
        <el-progress :percentage="progressPercent" :stroke-width="8" />
        <span class="progress-text">{{ currentIndex + 1 }} / {{ totalCount }}</span>
        <span class="timer-text"><el-icon><Timer /></el-icon> {{ formattedTime }}</span>
      </div>
      <div class="top-actions">
        <el-button size="small" @click="toggleBookmark" :type="isBookmarked ? 'warning' : 'default'">
          <el-icon><Star /></el-icon> {{ isBookmarked ? '已收藏' : '收藏' }}
        </el-button>
        <el-button size="small" type="primary" @click="finishPractice">交卷</el-button>
      </div>
    </div>

    <div class="practice-layout">
      <!-- 题目区域 -->
      <div class="question-area">
        <el-card class="question-card">
          <div class="question-header">
            <el-tag>{{ questionTypeLabel }}</el-tag>
            <el-tag type="info">{{ currentQuestion.year }}年 {{ currentQuestion.province }}</el-tag>
            <el-tag v-if="currentQuestion.mathCategory && currentQuestion.mathCategory !== '通用'"
              type="warning">{{ currentQuestion.mathCategory }}</el-tag>
            <span style="margin-left:auto;font-size:13px;color:#909399">
              {{ currentQuestion.source || '' }}
            </span>
          </div>

          <div class="question-content">{{ currentQuestion.content }}</div>

          <!-- 选择题选项 -->
          <div v-if="isChoice" class="options">
            <div
              v-for="opt in currentQuestion.options"
              :key="opt.optionKey"
              class="option-item"
              :class="{
                'option-selected': selectedAnswer === opt.optionKey,
                'option-correct': submitted && opt.isCorrect,
                'option-wrong': submitted && selectedAnswer === opt.optionKey && !opt.isCorrect
              }"
              @click="!submitted && selectOption(opt.optionKey)"
            >
              <span class="option-key">{{ opt.optionKey }}</span>
              <span class="option-content">{{ opt.content }}</span>
              <el-icon v-if="submitted && opt.isCorrect" class="check-icon" color="#67C23A"><CircleCheck /></el-icon>
              <el-icon v-if="submitted && selectedAnswer === opt.optionKey && !opt.isCorrect" class="check-icon" color="#F56C6C"><CircleClose /></el-icon>
            </div>
          </div>

          <!-- 填空题 -->
          <div v-if="isFillBlank" class="fill-input">
            <el-input v-model="fillAnswer" placeholder="请输入你的答案" :disabled="submitted" size="large" />
          </div>

          <!-- 操作区 -->
          <div class="actions">
            <el-button @click="prevQuestion" :disabled="currentIndex === 0" :icon="'ArrowLeft'">上一题</el-button>
            <el-button type="primary" @click="submitAnswer" :disabled="submitted || !canSubmit" size="large">
              {{ submitted ? '已确认' : '确认答案' }}
            </el-button>
            <el-button @click="nextQuestion" :disabled="currentIndex >= totalCount - 1">
              下一题 <el-icon><ArrowRight /></el-icon>
            </el-button>
          </div>

          <!-- 解析 -->
          <div v-if="submitted" class="analysis">
            <el-alert
              :title="isCurrentCorrect ? '回答正确！' : '回答错误'"
              :type="isCurrentCorrect ? 'success' : 'error'"
              :closable="false"
              show-icon
            />
            <div class="analysis-content" style="margin-top:12px">
              <p v-if="currentQuestion.answer"><strong>正确答案：</strong>{{ currentQuestion.answer }}</p>
              <p v-if="currentQuestion.analysis"><strong>解析：</strong>{{ currentQuestion.analysis }}</p>
            </div>
          </div>
        </el-card>
      </div>

      <!-- 答题卡 -->
      <div class="answer-area">
        <el-card header="答题卡" class="answer-sheet">
          <div class="sheet-grid">
            <div
              v-for="(q, idx) in questionStatus"
              :key="idx"
              class="sheet-item"
              :class="{
                'sheet-correct': q === 'correct',
                'sheet-wrong': q === 'wrong',
                'sheet-current': idx === currentIndex
              }"
              @click="jumpTo(idx)"
            >
              {{ idx + 1 }}
            </div>
          </div>
          <el-divider />
          <div class="sheet-legend">
            <span><span class="dot correct"></span> 正确</span>
            <span><span class="dot wrong"></span> 错误</span>
            <span><span class="dot current"></span> 当前</span>
          </div>
          <div style="margin-top:12px;font-size:13px;color:#606266">
            正确: {{ correctCount }} | 错误: {{ wrongCount }} | 未答: {{ totalCount - correctCount - wrongCount }}
          </div>
        </el-card>
      </div>
    </div>
  </div>

  <el-empty v-else description="没有题目数据，请返回重新选题" />
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import request from '../api/request'

const router = useRouter()

const questions = ref([])
const currentIndex = ref(0)
const elapsedSeconds = ref(0)
let timerInterval = null
const formattedTime = computed(() => {
  const m = Math.floor(elapsedSeconds.value / 60)
  const s = elapsedSeconds.value % 60
  return `${m.toString().padStart(2,'0')}:${s.toString().padStart(2,'0')}`
})
const selectedAnswer = ref('')
const fillAnswer = ref('')
const submitted = ref(false)
const questionStatus = ref([])
const recordMap = ref({})
const sessionId = ref(null)
const isBookmarked = ref(false)
const bookmarkIds = ref(new Set())

const totalCount = computed(() => questions.value.length)
const currentQuestion = computed(() => questions.value[currentIndex.value] || null)
const progressPercent = computed(() =>
  totalCount.value > 0 ? Math.round((currentIndex.value + 1) / totalCount.value * 100) : 0
)
const isChoice = computed(() =>
  ['single_choice', 'multi_choice'].includes(currentQuestion.value?.questionType)
)
const isFillBlank = computed(() => currentQuestion.value?.questionType === 'fill_blank')
const questionTypeLabel = computed(() => {
  const map = { single_choice: '单选题', multi_choice: '多选题', fill_blank: '填空题' }
  return map[currentQuestion.value?.questionType] || ''
})
const canSubmit = computed(() => selectedAnswer.value || fillAnswer.value)
const correctCount = computed(() => questionStatus.value.filter(s => s === 'correct').length)
const wrongCount = computed(() => questionStatus.value.filter(s => s === 'wrong').length)
const isCurrentCorrect = computed(() => {
  const rec = recordMap.value[currentQuestion.value?.id]
  return rec && rec.isCorrect
})

function selectOption(key) {
  if (currentQuestion.value.questionType === 'single_choice') {
    selectedAnswer.value = key
  } else {
    const parts = selectedAnswer.value ? selectedAnswer.value.split(',') : []
    const idx = parts.indexOf(key)
    if (idx > -1) parts.splice(idx, 1)
    else parts.push(key)
    selectedAnswer.value = parts.sort().join(',')
  }
}

async function submitAnswer() {
  if (!canSubmit.value || submitted.value) return
  const answer = isFillBlank.value ? fillAnswer.value : selectedAnswer.value
  try {
    const res = await request.post('/practice/submit', {
      sessionId: sessionId.value,
      questionId: currentQuestion.value.id,
      userAnswer: answer
    })
    const isCorrect = res.data.isCorrect === 1
    recordMap.value[currentQuestion.value.id] = { answer, isCorrect }
    submitted.value = true
    questionStatus.value[currentIndex.value] = isCorrect ? 'correct' : 'wrong'
  } catch (e) {
    ElMessage.error('提交失败')
  }
}

async function toggleBookmark() {
  try {
    await request.post('/bookmarks', null, { params: { questionId: currentQuestion.value.id } })
    if (isBookmarked.value) {
      bookmarkIds.value.delete(currentQuestion.value.id)
    } else {
      bookmarkIds.value.add(currentQuestion.value.id)
    }
    isBookmarked.value = !isBookmarked.value
    ElMessage.success(isBookmarked.value ? '已收藏' : '已取消收藏')
  } catch (e) { /* ignore */ }
}

function prevQuestion() {
  if (currentIndex.value > 0) {
    currentIndex.value--
    resetAnswerState()
  }
}

function nextQuestion() {
  if (currentIndex.value < totalCount.value - 1) {
    currentIndex.value++
    resetAnswerState()
  }
}

function jumpTo(idx) {
  currentIndex.value = idx
  resetAnswerState()
}

function resetAnswerState() {
  const rec = recordMap.value[currentQuestion.value?.id]
  if (rec) {
    selectedAnswer.value = rec.answer
    submitted.value = true
  } else {
    selectedAnswer.value = ''
    fillAnswer.value = ''
    submitted.value = false
  }
  isBookmarked.value = bookmarkIds.value.has(currentQuestion.value?.id)
}

async function finishPractice() {
  const unanswered = totalCount.value - correctCount.value - wrongCount.value
  const msg = unanswered > 0 ? `还有 ${unanswered} 题未作答，确定提交吗？` : '确定提交并查看结果吗？'
  try {
    await ElMessageBox.confirm(msg, '提示', { confirmButtonText: '确定', cancelButtonText: '继续刷题' })
    clearInterval(timerInterval)
    const res = await request.get(`/practice/result/${sessionId.value}`)
    const result = { ...res.data, timeUsed: elapsedSeconds.value, timeFormatted: formattedTime.value }
    sessionStorage.setItem('practiceResult', JSON.stringify(result))
    router.push('/practice/result')
  } catch (e) { /* canceled */ }
}

onMounted(() => {
  const stored = sessionStorage.getItem('practiceQuestions')
  const storedSessionId = sessionStorage.getItem('practiceSessionId')
  if (stored) {
    questions.value = JSON.parse(stored)
    questionStatus.value = new Array(questions.value.length).fill('')
  } else {
    ElMessage.warning('没有题目数据，请先选题')
    router.push('/practice/config')
    return
  }
  if (storedSessionId) sessionId.value = parseInt(storedSessionId)
  // 开始计时
  timerInterval = setInterval(() => { elapsedSeconds.value++ }, 1000)
})
</script>

<style scoped>
.top-bar { display: flex; align-items: center; gap: 16px; margin-bottom: 20px; justify-content: space-between; }
.progress-wrap { flex: 1; display: flex; align-items: center; gap: 12px; }
.progress-text, .timer-text { white-space: nowrap; font-size: 14px; color: #606266; }
.timer-text { font-weight: 600; color: #5B6AF0; display: flex; align-items: center; gap: 4px; }

.practice-layout { display: flex; gap: 20px; align-items: flex-start; }
.question-area { flex: 1; min-width: 0; }
.answer-area { width: 200px; flex-shrink: 0; }

.question-card { min-height: 400px; }
.question-header { display: flex; align-items: center; gap: 8px; margin-bottom: 20px; }
.question-content { font-size: 16px; line-height: 1.8; margin-bottom: 24px; white-space: pre-wrap; }

.options { display: flex; flex-direction: column; gap: 12px; }
.option-item {
  display: flex; align-items: center; gap: 12px; padding: 12px 16px;
  border: 2px solid #e4e7ed; border-radius: 8px; cursor: pointer; transition: all 0.2s;
}
.option-item:hover { border-color: #409EFF; background: #ecf5ff; }
.option-selected { border-color: #409EFF; background: #ecf5ff; }
.option-correct { border-color: #67C23A; background: #f0f9eb; }
.option-wrong { border-color: #F56C6C; background: #fef0f0; }
.option-key { font-weight: bold; font-size: 18px; color: #409EFF; width: 28px; flex-shrink: 0; }
.option-content { flex: 1; }

.fill-input { margin-bottom: 24px; }
.actions { display: flex; gap: 12px; margin-top: 24px; justify-content: center; }
.analysis { margin-top: 20px; }

.answer-sheet { position: sticky; top: 20px; }
.sheet-grid { display: flex; flex-wrap: wrap; gap: 8px; }
.sheet-item {
  width: 36px; height: 36px; display: flex; align-items: center; justify-content: center;
  border: 1px solid #dcdfe6; border-radius: 4px; font-size: 13px; cursor: pointer; transition: all 0.2s;
}
.sheet-item:hover { border-color: #409EFF; }
.sheet-current { border-color: #409EFF !important; border-width: 2px; font-weight: bold; }
.sheet-correct { border-color: #67C23A; background: #f0f9eb; color: #67C23A; }
.sheet-wrong { border-color: #F56C6C; background: #fef0f0; color: #F56C6C; }
.sheet-legend { display: flex; gap: 16px; font-size: 12px; }
.dot { display: inline-block; width: 12px; height: 12px; border-radius: 2px; margin-right: 4px; vertical-align: middle; }
.dot.correct { background: #f0f9eb; border: 1px solid #67C23A; }
.dot.wrong { background: #fef0f0; border: 1px solid #F56C6C; }
.dot.current { border: 2px solid #409EFF; }
</style>
