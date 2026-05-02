<script setup>
import { inject } from 'vue'
let { banners, bannerEvent, showBanner } = inject('header')
</script>

<template>
  <div v-if="showBanner" class="banner-wrapper-forum">
    <el-carousel height="300px" trigger="hover" :autoplay="false" :interval="5000">
      <el-carousel-item v-for="item in banners" :key="item.id">
        <img class="img" :src="item.picture" @click="bannerEvent(item)" draggable="false" />
      </el-carousel-item>
    </el-carousel>
  </div>
</template>

<style>
.banner-wrapper-forum {
  margin-top: 20px;
  .el-carousel {
    height: 100%;
    min-height: 300px;
  }
  .img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
}
</style>
