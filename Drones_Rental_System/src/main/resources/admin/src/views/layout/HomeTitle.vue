
<script setup>
/**
 * @description 标题
 * 
 * switchShowMenu 隐藏/显示菜单的事件
 * projectName 项目名
 */
</script>
<template>
      <div class="header-title">
    <div class="logo" v-if="$projectImages.logo">
      <img :src="$projectImages.logo" draggable="false" />
    </div>

    <div class="title">{{ projectName }}</div>
  </div>
</template>
<style>
/* 标题 */
.header-title {
  flex: none;
  width: 36%;
  color: #E3FDFC;
  font-size: 24px;
  font-weight: 700;
}
</style>

  