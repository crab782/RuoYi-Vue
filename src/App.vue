<script setup lang="ts">
import { computed } from 'vue'
import { RouterView, useRoute } from 'vue-router'
import { Calendar, Food, HomeFilled, List, Tickets, Timer } from '@element-plus/icons-vue'

const route = useRoute()

const activeMenu = computed(() => {
  // 详情页也归属到对应列表/功能菜单
  if (route.path.startsWith('/foods')) {
    return '/foods'
  }
  if (route.path.startsWith('/records/review')) {
    return '/records/review'
  }
  if (route.path.startsWith('/records/quick')) {
    return '/records/quick'
  }
  if (route.path.startsWith('/records')) {
    return '/records'
  }
  return '/'
})
</script>

<template>
  <el-container class="layout">
    <el-aside width="220px" class="layout-aside">
      <div class="layout-logo">
        <el-icon :size="22"><Food /></el-icon>
        <span>饮食记录</span>
      </div>

      <el-menu
        router
        :default-active="activeMenu"
        class="layout-menu"
        background-color="#ffffff"
        text-color="#303133"
        active-text-color="#409eff"
      >
        <el-menu-item index="/">
          <el-icon><HomeFilled /></el-icon>
          <span>仪表盘</span>
        </el-menu-item>
        <el-menu-item index="/foods">
          <el-icon><List /></el-icon>
          <span>饮食列表</span>
        </el-menu-item>
        <el-menu-item index="/records">
          <el-icon><Tickets /></el-icon>
          <span>饮食记录</span>
        </el-menu-item>
        <el-menu-item index="/records/review">
          <el-icon><Calendar /></el-icon>
          <span>快速回顾</span>
        </el-menu-item>
        <el-menu-item index="/records/quick">
          <el-icon><Timer /></el-icon>
          <span>快速记录</span>
        </el-menu-item>
      </el-menu>
    </el-aside>

    <el-main class="layout-main">
      <RouterView />
    </el-main>
  </el-container>
</template>

<style scoped>
.layout {
  height: 100%;
}

.layout-aside {
  display: flex;
  flex-direction: column;
  background-color: #ffffff;
  border-right: 1px solid #e4e7ed;
}

.layout-logo {
  display: flex;
  align-items: center;
  gap: 8px;
  height: 56px;
  padding: 0 20px;
  color: #303133;
  font-size: 16px;
  font-weight: 600;
  border-bottom: 1px solid #e4e7ed;
}

.layout-menu {
  flex: 1;
  border-right: none;
}

.layout-menu :deep(.el-menu-item.is-active) {
  background-color: #ecf5ff;
}

.layout-menu :deep(.el-menu-item) {
  position: relative;
}

.layout-menu :deep(.el-menu-item.is-active)::before {
  position: absolute;
  top: 0;
  bottom: 0;
  left: 0;
  width: 3px;
  background-color: #409eff;
  content: '';
}

.layout-main {
  overflow: auto;
  padding: 20px;
  background-color: #f5f7fa;
}
</style>
