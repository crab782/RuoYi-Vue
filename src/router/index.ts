import { createRouter, createWebHistory } from 'vue-router'
import { getToken } from '@/utils/token'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/login',
      name: 'login',
      component: () => import('../views/LoginView.vue'),
      meta: { title: '登录', public: true },
    },
    {
      path: '/register',
      name: 'register',
      component: () => import('../views/RegisterView.vue'),
      meta: { title: '注册', public: true },
    },
    {
      path: '/',
      name: 'dashboard',
      component: () => import('../views/DashboardView.vue'),
      meta: { title: '仪表盘' },
    },
    {
      path: '/profile',
      name: 'profile',
      component: () => import('../views/ProfileView.vue'),
      meta: { title: '用户中心' },
    },
    {
      path: '/foods',
      name: 'food-list',
      component: () => import('../views/FoodListView.vue'),
      meta: { title: '饮食列表' },
    },
    {
      path: '/foods/new',
      name: 'food-create',
      component: () => import('../views/FoodFormView.vue'),
      meta: { title: '新建饮食' },
    },
    {
      path: '/foods/:id/edit',
      name: 'food-edit',
      component: () => import('../views/FoodFormView.vue'),
      meta: { title: '编辑饮食' },
    },
    {
      path: '/foods/:id',
      name: 'food-detail',
      component: () => import('../views/FoodDetailView.vue'),
      props: true,
      meta: { title: '饮食详情' },
    },
    {
      path: '/records',
      name: 'record-list',
      component: () => import('../views/RecordListView.vue'),
      meta: { title: '饮食记录' },
    },
    {
      path: '/records/review',
      name: 'record-review',
      component: () => import('../views/RecordReviewView.vue'),
      meta: { title: '快速回顾' },
    },
    {
      path: '/records/quick',
      name: 'record-quick',
      component: () => import('../views/RecordQuickView.vue'),
      meta: { title: '快速记录' },
    },
    {
      path: '/records/new',
      name: 'record-create',
      component: () => import('../views/RecordFormView.vue'),
      meta: { title: '新增饮食记录' },
    },
    {
      path: '/records/:id/edit',
      name: 'record-edit',
      component: () => import('../views/RecordFormView.vue'),
      meta: { title: '编辑饮食记录' },
    },
    {
      path: '/records/:id',
      name: 'record-detail',
      component: () => import('../views/RecordDetailView.vue'),
      props: true,
      meta: { title: '饮食记录详情' },
    },
  ],
})

router.beforeEach((to) => {
  const token = getToken()

  if (to.meta.public) {
    if (token && (to.name === 'login' || to.name === 'register')) {
      return { path: '/' }
    }
    return true
  }

  if (!token) {
    return {
      name: 'login',
      query: { redirect: to.fullPath },
    }
  }

  return true
})

router.afterEach((to) => {
  const title = typeof to.meta.title === 'string' ? to.meta.title : ''
  document.title = title ? `${title} - 饮食记录` : '饮食记录'
})

export default router
