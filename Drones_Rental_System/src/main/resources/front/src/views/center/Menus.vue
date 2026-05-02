<script setup>
/**
 * @description 选项卡
 *
 * menuList 数据列表
 * item.label 名称
 * item.path 路径
 * item.query 查询参数
 *
 * menuEvent 菜单列表的点击事件
 */
import { inject } from 'vue'

let { menuList, menuEvent } = inject('center')
// 采用自带icon
const iconList = [
  'Notification',
  'Connection',
  'ChatDotRound',
  'PieChart',
  'Message',
  'Notebook',
  'Postcard',
  'DataLine',
  'OfficeBuilding',
  'School',
  'Coin',
  'Calendar',
  'CreditCard',
  'Refrigerator',
  'Paperclip',
  'TakeawayBox',
  'Apple',
  'Orange',
  'Coffee',
  'MapLocation',
  'Film',
  'Monitor',
  'Iphone',
  'DocumentAdd',
  'Document',
  'Tickets',
  'Memo',
]
</script>

<template>
  <div class="centermenu">
    <div class="biaoti2">
       <div class="title">我的菜单<i></i></div>
    </div>
    <div class="list">
      <div v-for="(item, index) in menuList" :key="index" class="item" @click="menuEvent(item)">
        <el-icon>
          <component :is="iconList[index]" />
        </el-icon>

        <span>{{ item.label }}</span>
      </div>
    </div>
  </div>
</template>

<style>
.centermenu {
  padding-top: 30px;
}
.centermenu .biaoti2{
    margin:20px 0;
  }

.centermenu .biaoti2 .title {
    font-size: 24px;
    color: #333;
    font-weight: 600;
  }

.centermenu .list {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    gap: 10px;
}

.centermenu .list .item {
      cursor: pointer;
      width: 48%;
      height: auto;
      display: flex;
      flex-direction: row;
      justify-content: center;
      align-items: center;
      gap: 10px;
      background: #fff;
      border-radius: 0px;
      color: #333;
      transition: transform 0.3s linear;
      margin:0 0 10px;
      padding:10px 0;
      border-bottom:1px solid #eee;
}

.centermenu .list .item:hover {
        color: #fff;
        background: var(--btn-bg-hover-color-);
        border-bottom:1px solid var(--btn-bg-hover-color-);
        transform: translateY(0px);
  }

.centermenu .list .item .el-icon {
      font-size: 30px;
}

.centermenu .list .item .span {
      line-height:1;
}

</style>
