<template>
  <div>
    <v-row class="mb-4">
      <v-col v-for="stat in stats" :key="stat.title" cols="12" md="3">
        <v-card elevation="2" rounded="lg">
          <v-card-text class="d-flex align-center justify-space-between">
            <div>
              <div class="text-caption text-medium-emphasis">{{ stat.title }}</div>
              <div class="text-h5 font-weight-bold">{{ stat.value }}</div>
            </div>

            <v-avatar :color="stat.color" size="48">
              <v-icon color="white" :icon="stat.icon" />
            </v-avatar>
          </v-card-text>
        </v-card>
      </v-col>
    </v-row>

    <v-row>
      <v-col cols="12" md="8">
        <v-card rounded="lg">
          <v-card-title class="d-flex align-center justify-space-between">
            <span>Последние заявки</span>
            <v-btn color="primary" prepend-icon="mdi-plus" size="small" to="/work_details">Новая</v-btn>
          </v-card-title>

          <v-data-table
            density="comfortable"
            :headers="headers"
            :items="recentOrders"
            :loading="loading"
          >
            <template #item.status="{ item }">
              <v-chip :color="item.status ? 'success' : 'grey'" size="small" variant="flat">
                {{ item.status ? 'В работе' : 'Запланировано' }}
              </v-chip>
            </template>
          </v-data-table>
        </v-card>
      </v-col>

      <v-col cols="12" md="4">
        <v-card class="mb-4" rounded="lg">
          <v-card-title>Быстрые действия</v-card-title>

          <v-card-text class="d-grid gap-2">
            <v-btn
              block
              color="primary"
              prepend-icon="mdi-car-plus"
              to="/cars"
              variant="tonal"
            >Добавить авто</v-btn>

            <v-btn block prepend-icon="mdi-account-plus" to="/clients" variant="tonal">Добавить клиента</v-btn>
            <v-btn block prepend-icon="mdi-briefcase-plus" to="/services" variant="tonal">Добавить услугу</v-btn>
          </v-card-text>
        </v-card>

        <v-card rounded="lg">
          <v-card-title>Популярные услуги</v-card-title>

          <v-card-text>
            <v-list density="compact">
              <v-list-item v-for="service in popularServices" :key="service.name">
                <v-list-item-title>{{ service.name }}</v-list-item-title>

                <template #append>
                  <v-chip color="primary" size="x-small">{{ service.count }}</v-chip>
                </template>
              </v-list-item>
            </v-list>
          </v-card-text>
        </v-card>
      </v-col>
    </v-row>
  </div>
</template>

<script setup lang="ts">
  import { computed, onMounted, ref } from 'vue'
  import { getCars, getClients, getEmployees, getServices, getWorkDetails } from '@/db/database'

  const loading = ref(true)
  const cars = ref<any[]>([])
  const clients = ref<any[]>([])
  const employees = ref<any[]>([])
  const services = ref<any[]>([])
  const workDetails = ref<any[]>([])

  const stats = computed(() => [
    { title: 'Автомобили', value: cars.value.length, icon: 'mdi-car', color: 'primary' },
    { title: 'Клиенты', value: clients.value.length, icon: 'mdi-account-group', color: 'success' },
    { title: 'Сотрудники', value: employees.value.length, icon: 'mdi-briefcase', color: 'warning' },
    { title: 'Заказы', value: workDetails.value.length, icon: 'mdi-clipboard-list', color: 'info' },
  ])

  const popularServices = computed(() => {
    const counts: Record<number, { name: string, count: number }> = {}
    for (const wd of workDetails.value) {
      if (!counts[wd.id_service]) {
        counts[wd.id_service] = { name: wd.service_name || `Услуга ${wd.id_service}`, count: 0 }
      }
      counts[wd.id_service].count++
    }
    return Object.values(counts)
      .sort((a, b) => b.count - a.count)
      .slice(0, 5)
  })

  const recentOrders = computed(() => {
    return workDetails.value.slice(0, 5)
  })

  const headers = [
    { title: 'Автомобиль', key: 'car_name' },
    { title: 'Услуга', key: 'service_name' },
    { title: 'Клиент', key: 'client_name' },
    { title: 'Статус', key: 'status' },
  ]

  async function loadData () {
    loading.value = true
    try {
      const [carData, clientData, employeeData, serviceData, workData] = await Promise.all([
        getCars(),
        getClients(),
        getEmployees(),
        getServices(),
        getWorkDetails(),
      ])

      const carMap = new Map(carData.map(c => [c.id_car, `${c.manufacturer} ${c.model}`]))
      const clientMap = new Map(clientData.map(c => [c.id_client, `${c.last_name} ${c.name}`]))
      const serviceMap = new Map(serviceData.map(s => [s.id_service, s.name]))

      workDetails.value = workData.map(wd => ({
        ...wd,
        car_name: carMap.get(wd.id_car) || `ID ${wd.id_car}`,
        client_name: clientMap.get(wd.id_client) || `ID ${wd.id_client}`,
        service_name: serviceMap.get(wd.id_service) || `ID ${wd.id_service}`,
      }))

      cars.value = carData
      clients.value = clientData
      employees.value = employeeData
      services.value = serviceData
    } catch (error) {
      console.error('Error loading data:', error)
    } finally {
      loading.value = false
    }
  }

  onMounted(loadData)
</script>
