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
      path: '/foods/:id',
      name: 'food-detail',
      component: () => import('../views/FoodDetailView.vue'),
      props: true,
      meta: { title: '饮食详情' },
    },
  ],
})

export default router
