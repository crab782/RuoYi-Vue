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
      path: '/records/:id',
      name: 'record-detail',
      component: () => import('../views/RecordDetailView.vue'),
      props: true,
      meta: { title: '饮食记录详情' },
    },
  ],
})

export default router
