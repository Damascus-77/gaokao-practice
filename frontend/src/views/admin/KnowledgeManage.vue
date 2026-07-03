<template>
  <el-card header="知识点管理">
    <el-select v-model="subjectId" placeholder="选择科目" @change="loadTree">
      <el-option v-for="s in subjects" :key="s.id" :label="s.name" :value="s.id" />
    </el-select>
    <el-tree :data="tree" node-key="id" :props="{label:'name',children:'children'}" style="margin-top:12px" />
  </el-card>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../../api/request'
const subjects = ref([])
const tree = ref([])
const subjectId = ref(null)

async function loadTree() {
  if (!subjectId.value) return
  const res = await request.get(`/knowledge-points/tree/${subjectId.value}`)
  tree.value = res.data || []
}
onMounted(async () => {
  const res = await request.get('/subjects')
  subjects.value = res.data || []
})
</script>
