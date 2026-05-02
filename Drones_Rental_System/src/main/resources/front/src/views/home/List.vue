<script setup>
/**
 * @description 列表+动画
 *
 * 动画样式: https://animate.style/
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
import { inject, onUnmounted, ref } from 'vue'
import { useIntersectionObserver } from '@vueuse/core'
import dayjs from 'dayjs'

let { data, hideHeader } = defineProps(['data', 'hideHeader'])
let { detailEvent, moreEvent } = inject('start')

const boxRef = ref(null)
const animateClass = ref('')

// 元素可见时，增加动画
let { stop: productStop } = useIntersectionObserver(
  boxRef,
  ([{ isIntersecting }]) => {
    if (isIntersecting) {
      // 这里修改 动画，https://animate.style/
      animateClass.value = 'animate__animated animate__fadeInUp'
      //productStop()
    } 
    //else {
      //animateClass.value = ''
    //}
  },
  // 0.01 目标元素与视口的交叉比例达到 ‌1%‌ 时触发回调函数
  { threshold: 0 }
)
onUnmounted(() => {
  productStop()
})
</script>

<template>
  <div class="goods-4" ref="boxRef">
    <div class="inner">

      <div class="biaoti">
        <div class="subtitle">{{ data.subtitle }}</div>
        <div class="title">{{ data.comments }}</div>
        <i></i>
        <el-button class="more" color="#848C74" @click="moreEvent(data.tableName)">查看更多</el-button>
      </div>

      <div class="content">

        <div class="item" v-for="item in data.list" :key="item.id" @click="detailEvent(data.tableName, item.id)">
          <div class="img-box" v-if="item.img"><img :src="item.img" draggable="false" /></div>
          <div class="info-box">
            <div class="text" v-for="title in item.titles">{{ title }}</div>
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
  </div>
</template>

<style>
.goods-4 {
  width: 100%;
  padding:0;
  color:#999;
  margin:40px 0 40px;
}

.goods-4 .biaoti {
  width: 100%;
  height: auto;
  padding: 10px 10%;
  position:relative;
  text-align:center;
}
.goods-4 .biaoti .subtitle {
  font-size: 50px;
  line-height: 56px;
  color: #fff;
  font-family: impact !important;
  display:none;
}
.goods-4 .biaoti .title {
  display:inline-block;
  width:auto;
  text-align:center;
  font-size: 32px;
  color: #333;
  font-weight: 600;
  padding:0px 20px;
  min-width:50%;

}
.goods-4 .biaoti i {
  display: block;
  width: 400px;
  height: 48px;
  background: url(http://codegen.caihongy.cn/20251020/a6f62fb8a33943d2a041c0a73e777b99.png) no-repeat center center;
  margin:0px auto;
}
.goods-4 .biaoti .more{
  position:absolute;
  right:10%;
  top:50px;
  background:#fff;
  color:#333;
  border:0;
}

.goods-4 .content {
  width: 100%;
  height: auto;
  padding: 20px 10%;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 30px;
}

.goods-4 .content .item {
  width: 100%;
  height: auto;
  background:#fff;
  padding: 0px;
  border: 0px solid #eee;
  cursor: pointer;
  position:relative;
}
.goods-4 .content .item:nth-child(1) {
  grid-column: 1 / 3;
  grid-row: 1; 
}

.goods-4 .content .item:nth-child(8) {
  grid-column: 4 / 6;
  grid-row: 2; 
}
.goods-4 .content .item .img-box {
  width: 100%;
  max-height: 280px;
  overflow: hidden;
  position: relative;
}
.goods-4 .content .item .img-box img {
  width: 100%;
  height: 280px;
  object-fit: cover;
  transition: transform 0.3s linear;
}
.goods-4 .content .item:hover .img-box img {
  transform: scale(1.05);
}
.goods-4 .content .item .info-box {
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
.goods-4 .content .item:hover .info-box {
	width:100%;
	height:260px;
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
.goods-4 .content .item .info-box .text {
  font-size: 16px;
  color: #fff;
  font-weight: 600;
  margin-bottom: 6px;
}
.goods-4 .content .item:hover .info-box .text {
}
.goods-4 .content .item .info-box .price {
  font-size: 16px;
  color: #e72c59;
  font-weight: 600;
  margin-bottom: 6px;
}
.goods-4 .content .item .info-box .user{
  margin: 0 0 6px;
 }
.goods-4 .content .item .info-box .time{
  margin: 0 0 6px;
 }
.goods-4 .content .item .info-box .other {
  margin: 0 6px 6px 0;
  display: inline-block;
}
</style>
