<script setup lang="ts">
import { computed } from 'vue'
import { RouterView, useRoute } from 'vue-router'
import { Food, HomeFilled, List } from '@element-plus/icons-vue'

const route = useRoute()

const activeMenu = computed(() => {
  // 详情页也归属到“饮食列表”菜单
  return route.path.startsWith('/foods') ? '/foods' : '/'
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
