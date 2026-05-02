<script setup>
/**
 * @description 个人信息
 *
 * infoList 数据列表
 * item.label 名称
 * item.value 值
 *
 * userAvatar 头像
 */
import { inject } from 'vue'

let { infoList, userAvatar } = inject('center')
</script>

<template>
  <div class="centerinfo">
    <div class="subtitle">我的信息</div>

    <div class="centerinfo-inner">
      <!-- 头像 -->
      <div className="avatar">
        <img className="img" :src="userAvatar" draggable="false" />
      </div>

      <!-- 其它信息 -->
      <div class="info-list">
        <div v-for="(item, index) in infoList" :key="index" class="info-item">
          <span class="label">{{ item.label }}:</span>
          <span class="value">{{ item.value }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<style>
.centerinfo{
  width:100%;
  background: #fff;
  margin:20px 0 0;
}
.centerinfo .subtitle{
  width:100%;
  font-size:26px;
  text-align: left;
  margin:20px 0 0;
  font-weight: 600;
}
.centerinfo-inner {
  padding: 20px 0;
  background: #fff;
  border-radius: 8px;
  background: url() no-repeat center / 100% 100%;

  .avatar {
    text-align: center;
    margin-bottom: 20px;

    .img {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
  }

  .info-list {
    display: block;
    grid-template-columns: repeat(6, 1fr);
    grid-template-rows: repeat(2, 70px);
    display: flex;
    flex-wrap:wrap;
    align-items: center;
    justify-content: space-between;

    .info-item {
      width: 100%;
      height: auto;
      padding: 0 0 10px;
      display:inline-block;
      margin:0 0 20px;
      border-bottom:1px solid #eee;

      .label {
        color: #999;
      }

      .value {
        margin-left: 10px;
      }
    }
  }
}
</style>