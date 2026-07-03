<template>
  <div class="config-page">
    <div class="config-header">
      <h2><el-icon><EditPen /></el-icon> 刷小题 - 选择题目</h2>
      <p>选择科目、知识点、题型等条件，开始针对性练习</p>
    </div>

    <el-card class="config-card">
      <el-form :model="form" label-width="100px" size="large">
        <el-form-item label="选择科目">
          <el-select v-model="form.subjectId" placeholder="请选择科目" @change="onSubjectChange" class="full-width">
            <el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id">
              <span style="float:left">{{ s.name }}</span>
              <span style="float:right;color:#8492a6;font-size:13px">{{ s.code }}</span>
            </el-option>
          </el-select>
        </el-form-item>

        <el-form-item label="知识点范围">
          <el-checkbox v-model="checkAllKnowledge" @change="onCheckAllChange" style="margin-bottom:8px;font-weight:500">
            全选 / 取消全选
          </el-checkbox>
          <div class="tree-box">
            <el-tree :data="knowledgeTree" show-checkbox node-key="id" :props="{ label: 'name', children: 'children' }"
              :check-strictly="false" @check="onKnowledgeCheck" ref="treeRef" default-expand-all />
          </div>
        </el-form-item>

        <el-form-item label="题目类型">
          <el-checkbox-group v-model="form.questionTypes" class="type-group">
            <el-checkbox-button label="single_choice">单选题</el-checkbox-button>
            <el-checkbox-button label="multi_choice">多选题</el-checkbox-button>
            <el-checkbox-button label="fill_blank">填空题</el-checkbox-button>
          </el-checkbox-group>
        </el-form-item>

        <el-row :gutter="16">
          <el-col :span="12">
            <el-form-item label="年份">
              <el-select v-model="form.yearStart" placeholder="起始" style="width:100px">
                <el-option v-for="y in years" :key="y" :label="y.toString()" :value="y" />
              </el-select>
              <span style="margin:0 8px;color:#94A3B8">至</span>
              <el-select v-model="form.yearEnd" placeholder="结束" style="width:100px">
                <el-option v-for="y in years" :key="y" :label="y.toString()" :value="y" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="地区">
              <el-select v-model="form.provinces" multiple placeholder="不限省份" style="width:100%" collapse-tags collapse-tags-tooltip>
                <el-option v-for="p in provinces" :key="p" :label="p" :value="p" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-form-item label="题目数量">
          <el-radio-group v-model="countType" @change="onCountTypeChange" class="count-group">
            <el-radio-button :value="10">10 题</el-radio-button>
            <el-radio-button :value="20">20 题</el-radio-button>
            <el-radio-button :value="30">30 题</el-radio-button>
            <el-radio-button :value="50">50 题</el-radio-button>
            <el-radio-button :value="0">自定义</el-radio-button>
          </el-radio-group>
          <el-input-number v-if="countType===0" v-model="form.count" :min="1" :max="100" style="margin-left:12px;width:120px" />
        </el-form-item>

        <el-form-item>
          <el-button type="primary" size="large" @click="startPractice" :disabled="!canStart" :loading="loading" class="start-btn">
            <el-icon><VideoPlay /></el-icon> 开始刷题
          </el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import request from '../api/request'

const router = useRouter()
const treeRef = ref(null)
const loading = ref(false)
const subjects = ref([])
const knowledgeTree = ref([])
const provinces = ref([])
const years = ref([])
const checkedKnowledgeIds = ref([])
const checkAllKnowledge = ref(false)
const countType = ref(10)

const form = reactive({
  subjectId: null, questionTypes: ['single_choice', 'multi_choice', 'fill_blank'],
  yearStart: 2020, yearEnd: 2025, provinces: [], count: 10
})

const canStart = computed(() => form.subjectId && form.questionTypes.length > 0 && form.count > 0)

function onSubjectChange(id) { checkAllKnowledge.value = false; loadKnowledgeTree(id) }
function onCountTypeChange(v) { if (v !== 0) form.count = v }
function onKnowledgeCheck(node, data) { checkedKnowledgeIds.value = data.checkedKeys }
function onCheckAllChange(checked) { checked ? treeRef.value.setCheckedNodes(knowledgeTree.value) : treeRef.value.setCheckedKeys([]) }

async function loadKnowledgeTree(subjectId) {
  try { const res = await request.get(`/knowledge-points/tree/${subjectId}`); knowledgeTree.value = res.data || [] } catch (e) {}
}

async function startPractice() {
  if (!canStart.value) return
  loading.value = true
  const params = {
    subjectId: form.subjectId,
    knowledgePointIds: checkedKnowledgeIds.value.length > 0 ? checkedKnowledgeIds.value : null,
    questionType: form.questionTypes.join(','),
    yearStart: form.yearStart, yearEnd: form.yearEnd,
    provinces: form.provinces.length > 0 ? form.provinces : null,
    count: form.count
  }
  try {
    const questionsRes = await request.post('/questions/random-pick', params)
    if (!questionsRes.data || questionsRes.data.length === 0) {
      ElMessage.warning('没有符合条件的高考真题，请调整筛选条件')
      loading.value = false; return
    }
    const sessionRes = await request.post('/practice/start', params)
    sessionStorage.setItem('practiceQuestions', JSON.stringify(questionsRes.data))
    sessionStorage.setItem('practiceSessionId', sessionRes.data.id)
    ElMessage.success(`已为你抽取 ${questionsRes.data.length} 道题目`)
    router.push('/practice/do')
  } catch (e) {
    ElMessage.error('抽题失败，请重试')
  } finally { loading.value = false }
}

onMounted(async () => {
  try {
    const [s, p, y] = await Promise.all([request.get('/subjects'), request.get('/regions'), request.get('/regions/years')])
    subjects.value = s.data || []; provinces.value = p.data || []; years.value = y.data || []
  } catch (e) {}
})
</script>

<style scoped>
.config-page { max-width: 860px; margin: 0 auto; }
.config-header { margin-bottom: 24px; }
.config-header h2 { font-size: 22px; display: flex; align-items: center; gap: 8px; }
.config-header p { color: #64748B; margin-top: 4px; font-size: 14px; }
.config-card { padding: 8px; }
.full-width { width: 100%; }
.tree-box { border: 1px solid #E2E8F0; border-radius: 12px; padding: 12px; max-height: 280px; overflow: auto; background: #F8FAFC; }
.type-group :deep(.el-checkbox-button__inner) { border-radius: 8px !important; padding: 8px 20px; }
.count-group :deep(.el-radio-button__inner) { padding: 8px 18px; }
.start-btn { padding: 12px 40px; font-size: 16px; border-radius: 12px; height: auto; }
</style>
