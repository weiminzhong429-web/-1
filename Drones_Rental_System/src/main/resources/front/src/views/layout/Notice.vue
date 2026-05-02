<script setup>
/**
 * @description 说明
 * 1. content: 公告内容
 */
import { ref, inject } from 'vue'
const { noticeContent } = inject('header')

const dialogVisible = ref(false)
</script>

<template>
  <div class="notice">
    <el-button @click="dialogVisible = true"><el-icon><Bell /></el-icon>查看公告</el-button>
    <el-dialog v-model="dialogVisible" title="公告" width="500">
      <div class="ql-snow ql-editor notice-content" v-html="noticeContent"></div>
    </el-dialog>
  </div>
</template>
<style>
.notice {
  display: flex;
  justify-content: center;
  align-items: center;
}
.notice .el-button{
  background:none;
  border:0px;
  font-size: inherit;
  color:#069ef5;
}
.notice .el-icon{
  color:#069ef5;
  font-size: 24px;
  margin:0 5px 0 0 ;
}

</style>

