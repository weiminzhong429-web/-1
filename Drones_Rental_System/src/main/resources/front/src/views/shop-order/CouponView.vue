<script setup>
const { list, merchantName } = defineProps(['list', 'merchantName'])
</script>
<template>
  <div class="coupon-view">
    <div class="coupon-item" v-for="item in list" :key="item.id">
      <div class="coupon-left">
        <div class="name">{{ item.name }}</div>
        <div>满 {{ item.fullamount }} 减 {{ item.discountamount }}</div>
        <div>有效期: {{ item.endtime }}</div>
        <template v-if="merchantName">
          <div v-if="item[merchantName]">仅限【{{ item[merchantName] }}】的商品</div>
          <div v-else>通用</div>
        </template>
      </div>
      <div class="coupon-right">
        <div class="price">¥{{ item.discountamount }}</div>
        <slot name="button" :item="item"></slot>
      </div>
    </div>
    <div class="no-coupon" v-if="!list.length">没有券</div>
  </div>
</template>
<style>
.coupon-view {
  width: 100%;
  display: flex;
  flex-wrap: wrap;
  gap: 15px;
  background: #eee;
  padding: 10px;

  .coupon-item {
    width: calc(33.33% - 10px);
    background: url(../../assets/img/coupon.png);
    background-repeat: no-repeat;
    background-position: 50%;
    background-size: cover;
    padding: 30px 20px;

    position: relative;
    display: flex;
  }
  .name {
    font-weight: 600;
  }
  .price {
    font-weight: 600;
    color: #ff0800;
    font-size: 20px;
  }

  .is-forbid {
    filter: grayscale(100%);
  }

  .coupon-left {
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 6px;
    color: #000;
    font-size: 14px;
  }

  .coupon-right {
    display: flex;
    flex-direction: column;
    align-items: center;

    .price {
      color: #ff0800;
      font-size: 20px;
      padding: 0 0 10px;
    }
  }

  .no-coupon {
    width: 100%;
    text-align: center;
    padding: 20px 0;
  }

  img{
    width: 80px;
  }  
}
</style>
