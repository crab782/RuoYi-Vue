<script setup lang="ts">
import { computed, reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, type FormInstance, type FormRules } from 'element-plus'
import { Food, Lock, User } from '@element-plus/icons-vue'
import { useAuthStore } from '@/stores/auth'

interface LoginForm {
  username: string
  password: string
}

const route = useRoute()
const router = useRouter()
const auth = useAuthStore()

const formRef = ref<FormInstance>()
const loading = ref(false)

const form = reactive<LoginForm>({
  username: '',
  password: '',
})

const rules: FormRules<LoginForm> = {
  username: [{ required: true, message: '请输入账号', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
}

const redirect = computed(() => {
  const value = route.query.redirect
  if (typeof value === 'string' && value.startsWith('/') && !value.startsWith('//')) {
    return value
  }
  return '/'
})

async function handleSubmit() {
  if (!formRef.value) {
    return
  }

  const valid = await formRef.value.validate().catch(() => false)
  if (!valid) {
    return
  }

  loading.value = true
  try {
    await auth.login({
      username: form.username.trim(),
      password: form.password,
    })
    ElMessage.success('登录成功')
    await router.replace(redirect.value)
  } catch (error) {
    ElMessage.error(error instanceof Error ? error.message : '登录失败')
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <div class="auth-page">
    <div class="auth-shell">
      <section class="auth-brand">
        <div class="brand-logo">
          <el-icon :size="28"><Food /></el-icon>
          <span>饮食记录</span>
        </div>
        <h1>记录每一餐，<br />看见更健康的自己</h1>
        <p class="brand-desc">管理日常饮食、追踪每日摄入，让每一笔记录都清晰可见。</p>
        <div class="brand-tags">
          <span>饮食管理</span>
          <span>快速记录</span>
          <span>热量趋势</span>
        </div>
      </section>

      <section class="auth-panel">
        <div class="panel-heading">
          <h2>欢迎登录</h2>
          <p>请输入账号和密码进入系统</p>
        </div>

        <el-form
          ref="formRef"
          :model="form"
          :rules="rules"
          label-position="top"
          size="large"
          @submit.prevent="handleSubmit"
        >
          <el-form-item label="账号" prop="username">
            <el-input
              v-model="form.username"
              :prefix-icon="User"
              placeholder="请输入账号"
              maxlength="30"
              autocomplete="username"
            />
          </el-form-item>

          <el-form-item label="密码" prop="password">
            <el-input
              v-model="form.password"
              :prefix-icon="Lock"
              type="password"
              placeholder="请输入密码"
              maxlength="64"
              show-password
              autocomplete="current-password"
              @keyup.enter="handleSubmit"
            />
          </el-form-item>

          <el-button
            type="primary"
            class="submit-button"
            :loading="loading"
            native-type="submit"
            @click="handleSubmit"
          >
            登录
          </el-button>
        </el-form>

        <div class="panel-footer">
          <span>还没有账号？</span>
          <RouterLink to="/register" class="footer-link">立即注册</RouterLink>
        </div>
      </section>
    </div>
  </div>
</template>

<style scoped>
.auth-page {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 100%;
  padding: 24px;
  background:
    radial-gradient(circle at 15% 20%, #d9ecff 0, transparent 32%),
    radial-gradient(circle at 85% 80%, #e6f0ff 0, transparent 36%),
    #f5f7fa;
}

.auth-shell {
  display: grid;
  grid-template-columns: 1.05fr 1fr;
  width: min(960px, 100%);
  min-height: 560px;
  overflow: hidden;
  background-color: #ffffff;
  border: 1px solid #e4e7ed;
  border-radius: 12px;
  box-shadow: 0 18px 50px rgb(31 45 61 / 10%);
}

.auth-brand {
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 48px;
  color: #ffffff;
  background: linear-gradient(145deg, #2f7fe8 0%, #409eff 55%, #66b1ff 100%);
}

.brand-logo {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 40px;
  font-size: 20px;
  font-weight: 600;
}

.auth-brand h1 {
  margin-bottom: 16px;
  font-size: 30px;
  font-weight: 600;
  line-height: 1.4;
}

.brand-desc {
  margin-bottom: 28px;
  font-size: 14px;
  line-height: 1.8;
  opacity: 0.9;
}

.brand-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.brand-tags span {
  padding: 6px 12px;
  font-size: 12px;
  background-color: rgb(255 255 255 / 16%);
  border: 1px solid rgb(255 255 255 / 28%);
  border-radius: 999px;
}

.auth-panel {
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 48px 52px;
}

.panel-heading {
  margin-bottom: 28px;
}

.panel-heading h2 {
  margin-bottom: 8px;
  color: #303133;
  font-size: 24px;
  font-weight: 600;
}

.panel-heading p {
  color: #909399;
  font-size: 14px;
}

.submit-button {
  width: 100%;
  margin-top: 8px;
}

.panel-footer {
  display: flex;
  justify-content: center;
  gap: 4px;
  margin-top: 24px;
  color: #909399;
  font-size: 14px;
}

.footer-link {
  color: #409eff;
  font-weight: 500;
}

.footer-link:hover {
  text-decoration: underline;
}

@media (width <= 760px) {
  .auth-shell {
    grid-template-columns: 1fr;
  }

  .auth-brand {
    display: none;
  }

  .auth-panel {
    padding: 36px 28px;
  }
}
</style>
