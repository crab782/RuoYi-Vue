<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { HomeFilled, SwitchButton } from '@element-plus/icons-vue'
import { useAuthStore } from '@/stores/auth'

const router = useRouter()
const auth = useAuthStore()

const loading = ref(false)

const avatarText = computed(() => (auth.username ? auth.username.slice(0, 1).toUpperCase() : '?'))

async function loadProfile() {
  loading.value = true
  try {
    await auth.loadProfile()
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '加载用户信息失败')
  } finally {
    loading.value = false
  }
}

function handleLogout() {
  auth.logout()
  ElMessage.success('已退出登录')
  router.replace('/login')
}

onMounted(() => {
  if (!auth.user) {
    loadProfile()
  }
})
</script>

<template>
  <div class="page">
    <div class="page-header">
      <h2 class="page-title">用户中心</h2>
    </div>

    <div v-loading="loading" class="page-body profile-body">
      <div class="profile-summary">
        <el-avatar :size="64" class="profile-avatar">{{ avatarText }}</el-avatar>
        <div class="profile-meta">
          <h3>{{ auth.username || '-' }}</h3>
          <span>已登录账号</span>
        </div>
      </div>

      <el-alert
        title="密码采用 BCrypt 单向加密存储，后端不会保存或返回明文密码。"
        type="info"
        :closable="false"
        show-icon
        class="profile-alert"
      />

      <el-descriptions :column="1" border class="profile-descriptions">
        <el-descriptions-item label="账号">
          {{ auth.user?.username ?? '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="用户 ID">
          {{ auth.user?.id ?? '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="密码">
          <el-tag type="success" disable-transitions>已加密存储</el-tag>
        </el-descriptions-item>
      </el-descriptions>

      <div class="profile-actions">
        <el-button type="primary" :icon="HomeFilled" @click="router.push('/')">返回仪表盘</el-button>
        <el-button type="danger" plain :icon="SwitchButton" @click="handleLogout">
          退出登录
        </el-button>
      </div>
    </div>
  </div>
</template>

<style scoped>
.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.profile-body {
  max-width: 720px;
  padding: 24px;
}

.profile-summary {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 20px;
}

.profile-avatar {
  color: #ffffff;
  font-size: 24px;
  font-weight: 600;
  background-color: #409eff;
}

.profile-meta h3 {
  margin-bottom: 4px;
  color: #303133;
  font-size: 20px;
  font-weight: 600;
}

.profile-meta span {
  color: #909399;
  font-size: 13px;
}

.profile-alert {
  margin-bottom: 20px;
}

.profile-descriptions {
  margin-bottom: 20px;
}

.profile-actions {
  display: flex;
  gap: 12px;
}
</style>
