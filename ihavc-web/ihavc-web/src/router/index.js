import { createRouter, createWebHistory } from "vue-router";
import LoginExample from '../components/LoginExample.vue'

const routes = [
  {
    path: '/',
    component: () => import('../components/Test.vue')
  },
  {
    path: '/presentations',
    component: () => import('../views/briefing-web.vue')
  },
  {
    path: '/content',
    component: () => import('../views/university-web.vue')
  },
  {
    path: '/login-example',
    name: 'login-example',
    component: LoginExample
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router