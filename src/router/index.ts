import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'dashboard',
      component: () => import('../views/DashboardView.vue'),
      meta: { title: '仪表盘' },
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

export default router
