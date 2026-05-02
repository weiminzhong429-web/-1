<script setup>
/**
 * @description 标题 公共的
 * 很多子页面都会用这个标题组件: 
 * title 标题
 */
let { title } = defineProps(['title'])
</script>

<template>
  <div class="biaoti">
    <div class="title">{{ title }}<i></i></div>
</div>
</template>

<style>
/* 通用标题 */
.biaoti {
  width: 100%;
  height: auto;
  padding: 0px 10%;
  position:relative;
  text-align:center;
  margin:20px auto;
}
.biaoti .title {
  display:inline-block;
  width:auto;
  text-align:center;
  font-size: 32px;
  color: #333;
  font-weight: 600;
  padding:0px 20px;
}
.biaoti i {
  display: block;
  width: 400px;
  height: 48px;
  background: url(http://codegen.caihongy.cn/20251020/a6f62fb8a33943d2a041c0a73e777b99.png) no-repeat center center;
  margin:0px auto;
}
</style>