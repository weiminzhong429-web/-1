<script setup>
/**
 * @description 地图，选点
 */
import { ref } from 'vue'
import AMap from '@/components/AMap.vue'
defineOptions({
  inheritAttrs: false,
})
const { column, ruleForm, disabled } = defineProps({
  column: {
    type: Object,
    required: true,
  },
  ruleForm: {
    type: Object,
    required: true,
  },
  disabled: {
    type: Boolean,
    default: false,
  },
})

const configData = {
  mode: 'Address',
}
const dialogVisible = ref(false)

const selectedEvent = address => {
  ruleForm[column.columnName] = address
  dialogVisible.value = false
}
</script>

<template>
  <el-input
    v-model="ruleForm[column.columnName]"
    placeholder="请点击获取地址信息"
    readonly
    @click="dialogVisible = true"
  />
  <el-dialog
    class="yy-dialog"
    v-model="dialogVisible"
    title="地图"
    destroy-on-close
    :close-on-click-modal="false"
  >
    <AMap @getAddress="selectedEvent" :data="configData" />
  </el-dialog>
</template>
