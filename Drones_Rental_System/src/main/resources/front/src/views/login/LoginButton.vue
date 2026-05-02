<script setup></script>
<template>
  <el-button class="login-btn" native-type="submit" type="primary">登录</el-button>
</template>
<style>
.login-btn {
  border: 0px solid transparent;
  border-radius: 45px;
  padding: 4px 15px;
  margin-bottom: 20px;
  width: 100%;
  font-size: 24px;
  height: 45px;

  background: var(--btn-bg-color-);
  box-shadow: 0 4px 15px rgb(from var(--btn-bg-color-) r g b / 0.3);
  position: relative;
  overflow: hidden;

  &::before {
    content: '';
    position: absolute;
    top: 50%;
    left: 50%;
    width: 0;
    height: 0;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.5);
    transform: translate(-50%, -50%);
    transition: width 0.6s, height 0.6s;
  }

  &:active::before {
    width: 300px;
    height: 300px;
  }

  &:hover {
    background: var(--btn-bg-hover-color-);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgb(from var(--btn-bg-color-) r g b / 0.5);
  }
}
</style>

