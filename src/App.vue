<script setup lang="ts">
import { computed, watch } from 'vue'
import { RouterView, useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  ArrowDown,
  Calendar,
  Food,
  HomeFilled,
  List,
  SwitchButton,
  Tickets,
  Timer,
  UserFilled,
} from '@element-plus/icons-vue'
import { useAuthStore } from '@/stores/auth'

const route = useRoute()
const router = useRouter()
const auth = useAuthStore()

const isPublicPage = computed(() => route.meta.public === true)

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

const avatarText = computed(() => (auth.username ? auth.username.slice(0, 1).toUpperCase() : '?'))

watch(
  () => route.fullPath,
  () => {
    if (auth.isLoggedIn && !auth.user) {
      auth.loadProfile().catch(() => {})
    }
  },
  { immediate: true },
)

function handleUserCommand(command: string) {
  if (command === 'profile') {
    router.push('/profile')
    return
  }
  if (command === 'logout') {
    auth.logout()
    ElMessage.success('已退出登录')
    router.replace('/login')
  }
}
</script>

<template>
  <RouterView v-if="isPublicPage" />

  <el-container v-else class="layout">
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

      <div class="layout-user">
        <el-dropdown
          trigger="click"
          placement="top-start"
          class="user-dropdown"
          @command="handleUserCommand"
        >
          <div class="user-card" :class="{ 'is-active': route.path.startsWith('/profile') }">
            <el-avatar :size="34" class="user-avatar">{{ avatarText }}</el-avatar>
            <div class="user-info">
              <span class="user-name">{{ auth.username || '未登录' }}</span>
              <span class="user-subtitle">用户中心</span>
            </div>
            <el-icon class="user-arrow"><ArrowDown /></el-icon>
          </div>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item command="profile" :icon="UserFilled">用户中心</el-dropdown-item>
              <el-dropdown-item command="logout" :icon="SwitchButton" divided>
                退出登录
              </el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>
      </div>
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

.layout-user {
  padding: 12px;
  border-top: 1px solid #e4e7ed;
}

.user-dropdown {
  display: block;
  width: 100%;
}

.user-card {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 10px;
  cursor: pointer;
  border-radius: 6px;
  transition: background-color 0.2s;
}

.user-card:hover,
.user-card.is-active {
  background-color: #ecf5ff;
}

.user-avatar {
  flex-shrink: 0;
  color: #ffffff;
  font-size: 14px;
  font-weight: 600;
  background-color: #409eff;
}

.user-info {
  display: flex;
  flex: 1;
  flex-direction: column;
  min-width: 0;
}

.user-name {
  overflow: hidden;
  color: #303133;
  font-size: 14px;
  font-weight: 500;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.user-subtitle {
  color: #909399;
  font-size: 12px;
}

.user-arrow {
  flex-shrink: 0;
  color: #909399;
  font-size: 12px;
}

.layout-main {
  overflow: auto;
  padding: 20px;
  background-color: #f5f7fa;
}
</style>
