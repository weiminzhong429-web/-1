<script setup>
/**
 * @description 列表
 *
 * data.title 标题
 * data.subtitle 副标题
 * data.tableName 表名
 * data.list 单个列表的数据
 *
 * item.picture 图片
 * item.titles 标题列表,可能多个标题
 * item.img 价格,可能没有 undefined判断
 * item.user 发布人,可能没有 undefined判断
 * item.addtime 发布时间
 * item.thumbsupnum 点赞,可能没有 undefined判断
 * item.storeupnum 收藏,可能没有 undefined判断
 * item.clicknum 查看量,可能没有 undefined判断
 * item.browseduration 浏览时长,可能没有 undefined判断
 *
 * hideHeader 隐藏头部
 * detailEvent 点击详情事件
 * moreEvent 更多事件
 */
import { inject } from 'vue'
import dayjs from 'dayjs'

let { data, hideHeader } = defineProps(['data', 'hideHeader'])
let { detailEvent, moreEvent } = inject('start')
</script>

<template>
  <div class="listfront-default">

    <div class="item" v-for="item in data.list" :key="item.id" @click="detailEvent(data.tableName, item.id)">
      
      
      <div class="item-inner">
        <div v-if="item.img" class="img-box"><img :src="item.img" /></div>
        <div class="info-box">
            <div class="goodtitle" v-for="title in item.titles">{{ title }}</div>
            <div class="price" v-if="item.price !== undefined">￥ {{ item.price }}</div>
            <div class="user" v-if="item.user !== undefined"><span>发布人:</span><span>{{ item.user }}</span></div>
            <div class="time"><span>发布时间:</span><span>{{ dayjs(item.addtime).format('YYYY-MM-DD') }}</span></div>
            <div class="other" v-if="item.thumbsupnum !== undefined"><span>点赞:</span><span>{{ item.thumbsupnum }}</span></div>
            <div class="other" v-if="item.storeupnum !== undefined"><span>收藏:</span><span>{{ item.storeupnum }}</span></div>
            <div class="other" v-if="item.clicknum !== undefined"><span>查看:</span><span>{{ item.clicknum }}</span></div>
            <div class="other" v-if="item.browseduration !== undefined"><span>时长:</span><span>{{ item.browseduration }}</span></div>
        </div>

      </div>

    </div>

  </div>
</template>

<style>
.listfront-default {
  width: 100%;
  height: auto;
  padding: 20px 0;
  margin: 0;
  display: flex;
  flex-wrap: wrap;
  justify-content: flex-start;
  align-items: flex-start;
  gap: 20px;
}

.listfront-default .item {
    flex: 0 0 auto;
    width: calc(33% - 10px);
    height: auto;
    padding: 0px;
    border: 0px solid #eee;
    position: relative;
    cursor: pointer;
    background: #fff;
    transition: boxShadow 0.3s linear, transform 0.3s linear;
}

.listfront-default .item .item-inner {
    display: flex;
    gap: 0px;
}

.listfront-default .item .item-inner .img-box {
  width: 100%;
  max-height: 320px;
  overflow: hidden;
  position: relative;
}
.listfront-default .item .item-inner .img-box img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.listfront-default .item .img-box img {
  width: 100%;
  height: 320px;
  object-fit: cover;
  transition: transform 0.3s linear;
}
.listfront-default .item:hover .img-box img {
  transform: scale(1.05);
}

.listfront-default .item .item-inner .info-box {
	width:100%;
	height:50px;
	text-decoration:none;
	color:#FFFFFF;
	cursor:pointer;
	text-indent:1em;
	line-height:50px;
	/*初始化隐藏多余文字*/
	white-space:nowrap;
	overflow:hidden;
	text-overflow:ellipsis;
	float:left;
	position:absolute;
	bottom:0px;
	background-color:rgba(0,0,0,0.5);
	/* 背景变灰 */
	transition:all 0.6s;
}
.listfront-default .item:hover .item-inner .info-box {
	width:100%;
	height:300px;
	line-height:1.5;
	text-indent:1em;
  display:flex;
  flex-wrap:wrap;
  align-items: center;
  align-content: center;

	/*显示全部文字*/
	white-space:normal;
	word-break:break-word;
	text-overflow:inherit;
}
.listfront-default .item .item-inner .info-box .goodtitle {
  width:100%;
  font-size: 16px;
  color: #fff;
  font-weight: 600;
  margin-bottom: 6px;
}
.listfront-default .item .item-inner .info-box .price {
  width: 100%;
  color: #e72c59;
  font-size: 16px;
  font-weight: 600;
  margin: 0 0 6px;  
}
.listfront-default .item .item-inner .info-box .user{
  margin: 0 0 6px;
}
.listfront-default .item .item-inner .info-box .time{
  margin: 0 0 6px;
}
.listfront-default .item .item-inner .info-box .other {
  margin: 0 6px 6px 0;
  display: inline-block;
}
</style>
