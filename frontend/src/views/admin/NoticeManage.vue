<template>
  <el-card header="公告管理">
    <el-button type="primary" @click="openDialog(null)">新增公告</el-button>
    <el-table :data="notices" stripe style="margin-top:12px">
      <el-table-column prop="id" label="ID" width="60" />
      <el-table-column prop="title" label="标题" />
      <el-table-column prop="content" label="内容" show-overflow-tooltip />
      <el-table-column prop="status" label="状态" width="80">
        <template #default="{ row }"><el-tag :type="row.status===1?'success':'info'">{{ row.status===1?'上线':'下线' }}</el-tag></template>
      </el-table-column>
      <el-table-column label="操作" width="200">
        <template #default="{ row }">
          <el-button size="small" @click="openDialog(row)">编辑</el-button>
          <el-button size="small" type="danger" @click="del(row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    <el-dialog v-model="dialogVisible" :title="editId?'编辑公告':'新增公告'" width="500px">
      <el-form :model="form" label-width="80px">
        <el-form-item label="标题"><el-input v-model="form.title" /></el-form-item>
        <el-form-item label="内容"><el-input v-model="form.content" type="textarea" :rows="4" /></el-form-item>
        <el-form-item label="状态"><el-radio-group v-model="form.status"><el-radio :value="1">上线</el-radio><el-radio :value="0">下线</el-radio></el-radio-group></el-form-item>
      </el-form>
      <template #footer><el-button @click="dialogVisible=false">取消</el-button><el-button type="primary" @click="save">保存</el-button></template>
    </el-dialog>
  </el-card>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import request from '../../api/request'
import { ElMessage } from 'element-plus'
const notices=ref([]); const dialogVisible=ref(false); const editId=ref(null)
const form=ref({title:'',content:'',status:1})

async function load(){
  const res=await request.get('/notices/list')
  notices.value=res.data?.records||[]
}
function openDialog(row){
  if(row){editId.value=row.id;form.value={title:row.title,content:row.content,status:row.status}}
  else{editId.value=null;form.value={title:'',content:'',status:1}}
  dialogVisible.value=true
}
async function save(){
  if(editId.value) await request.put(`/notices/${editId.value}`,form.value)
  else await request.post('/notices',form.value)
  dialogVisible.value=false; ElMessage.success('保存成功'); load()
}
async function del(id){await request.delete(`/notices/${id}`);ElMessage.success('已删除');load()}
onMounted(load)
</script>
