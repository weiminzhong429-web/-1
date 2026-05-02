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
  <img @click="dialogVisible = true" src="http://codegen.caihongy.cn/20251206/0669c51f301c4f7880e5be8ff6cafb3d.png" style="width:47px;height:47px"/>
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
  img{
  width:24px;
  height:24px;
  }
}
</style>

