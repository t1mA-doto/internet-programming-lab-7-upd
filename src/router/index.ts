/**
 * router/index.ts
 *
 * Manual routes for ./src/pages/*.vue
 */

// Composables
import { createRouter, createWebHistory } from 'vue-router'
import Cars from '@/pages/cars.vue'
import Clients from '@/pages/clients.vue'
import Employees from '@/pages/employees.vue'
import Index from '@/pages/index.vue'
import Services from '@/pages/services.vue'
import Work_details from '@/pages/work_details.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      component: Index,
    },
    {
      path: '/employees',
      component: Employees,
    },
    {
      path: '/clients',
      component: Clients,
    },
    {
      path: '/cars',
      component: Cars,
    },
    {
      path: '/services',
      component: Services,
    },
    {
      path: '/work_details',
      component: Work_details,
    },
  ],
})

export default router
