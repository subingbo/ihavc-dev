import { createRouter, createWebHistory } from "vue-router";

const routes = [
  {
    path: '/presentations',
    component: () => import('../views/briefing-web.vue')
  },
  {
    path: '/content',
    component: () => import('../views/university-web.vue')
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router