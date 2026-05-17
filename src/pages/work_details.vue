<template>
  <div>
    <v-card class="mb-4" rounded="lg">
      <v-card-title class="d-flex align-center justify-space-between">
        <span>Детали работы</span>

        <div class="d-flex ga-2">
          <v-btn prepend-icon="mdi-filter-variant" variant="outlined" @click="filterDialog = true">
            Фильтр
          </v-btn>

          <v-btn color="primary" prepend-icon="mdi-plus" @click="openDialog('add')">
            Добавить
          </v-btn>
        </div>
      </v-card-title>
    </v-card>

    <v-data-table
      class="elevation-1"
      :headers="headers"
      :items="items"
      :loading="loading"
    >
      <template #item.status="{ item }">
        <v-chip :color="item.status ? 'success' : 'grey'" variant="flat">
          {{ item.status ? 'В работе' : 'Запланировано' }}
        </v-chip>
      </template>

      <template #item.starting_price="{ item }">
        {{ Number(item.starting_price).toLocaleString('ru-RU') }} ₽
      </template>

      <template #item.actions="{ item }">
        <v-btn icon="mdi-eye" size="small" variant="text" @click="viewDetails(item)" />
        <v-btn icon="mdi-pencil" size="small" variant="text" @click="openDialog('edit', item)" />

        <v-btn
          color="error"
          icon="mdi-delete"
          size="small"
          variant="text"
          @click="confirmDelete(item)"
        />
      </template>

      <template #loading>
        <v-skeleton-loader type="table-row@5" />
      </template>
    </v-data-table>

    <v-dialog v-model="dialog" max-width="600">
      <v-card>
        <v-card-title>{{ dialogMode === 'add' ? 'Создать заказ' : 'Редактировать заказ' }}</v-card-title>

        <v-card-text>
          <v-form ref="formRef" v-model="formValid">
            <v-select
              v-model="formData.id_service"
              class="mb-2"
              item-title="name"
              item-value="id_service"
              :items="services"
              label="Услуга"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-select
              v-model="formData.id_car"
              class="mb-2"
              item-title="car_name"
              item-value="id_car"
              :items="cars"
              label="Автомобиль"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-select
              v-model="formData.id_client"
              class="mb-2"
              item-title="client_name"
              item-value="id_client"
              :items="clients"
              label="Клиент"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-select
              v-model="formData.id_employee"
              class="mb-2"
              item-title="employee_name"
              item-value="id_employee"
              :items="employees"
              label="Сотрудник"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-text-field
              v-model="formData.entry_date"
              class="mb-2"
              label="Дата"
              :rules="[rules.required]"
              type="date"
              variant="outlined"
            />

            <v-switch
              v-model="formData.status"
              class="mb-2"
              color="success"
              label="Статус (выполнено)"
            />

            <v-text-field
              v-model.number="formData.summary_price"
              label="Итоговая цена (₽)"
              type="number"
              variant="outlined"
            />
          </v-form>
        </v-card-text>

        <v-card-actions>
          <v-spacer />
          <v-btn @click="dialog = false">Отмена</v-btn>
          <v-btn color="primary" :loading="saving" @click="saveItem">Сохранить</v-btn>
        </v-card-actions>
      </v-card>
    </v-dialog>

    <v-dialog v-model="filterDialog" max-width="500">
      <v-card>
        <v-card-title>Фильтр</v-card-title>

        <v-card-text>
          <v-select
            v-model="filterStatus"
            class="mb-2"
            clearable
            :items="statusOptions"
            label="Статус"
            variant="outlined"
          />

          <v-select
            v-model="filterService"
            clearable
            item-title="name"
            item-value="id_service"
            :items="services"
            label="Услуга"
            variant="outlined"
          />
        </v-card-text>

        <v-card-actions>
          <v-spacer />
          <v-btn @click="clearFilters">Сбросить</v-btn>
          <v-btn color="primary" @click="applyFilters">Применить</v-btn>
        </v-card-actions>
      </v-card>
    </v-dialog>

    <v-dialog v-model="viewDialog" max-width="500">
      <v-card>
        <v-card-title>Детали заказа</v-card-title>

        <v-card-text>
          <v-list>
            <v-list-item>
              <v-list-item-title>Услуга</v-list-item-title>
              <v-list-item-subtitle>{{ viewItem?.service_name }}</v-list-item-subtitle>
            </v-list-item>

            <v-list-item>
              <v-list-item-title>Автомобиль</v-list-item-title>
              <v-list-item-subtitle>{{ viewItem?.car_name }}</v-list-item-subtitle>
            </v-list-item>

            <v-list-item>
              <v-list-item-title>Клиент</v-list-item-title>
              <v-list-item-subtitle>{{ viewItem?.client_name }}</v-list-item-subtitle>
            </v-list-item>

            <v-list-item>
              <v-list-item-title>Сотрудник</v-list-item-title>
              <v-list-item-subtitle>{{ viewItem?.employee_name }}</v-list-item-subtitle>
            </v-list-item>

            <v-list-item>
              <v-list-item-title>Дата</v-list-item-title>
              <v-list-item-subtitle>{{ viewItem?.entry_date }}</v-list-item-subtitle>
            </v-list-item>

            <v-list-item>
              <v-list-item-title>Цена</v-list-item-title>
              <v-list-item-subtitle>{{ Number(viewItem?.starting_price).toLocaleString('ru-RU') }} ₽</v-list-item-subtitle>
            </v-list-item>
          </v-list>
        </v-card-text>

        <v-card-actions>
          <v-spacer />
          <v-btn @click="viewDialog = false">Закрыть</v-btn>
        </v-card-actions>
      </v-card>
    </v-dialog>

    <v-dialog v-model="deleteDialog" max-width="400">
      <v-card>
        <v-card-title>Удаление</v-card-title>
        <v-card-text>Удалить заказ?</v-card-text>

        <v-card-actions>
          <v-spacer />
          <v-btn @click="deleteDialog = false">Отмена</v-btn>
          <v-btn color="error" :loading="deleting" @click="deleteItemConfirm">Удалить</v-btn>
        </v-card-actions>
      </v-card>
    </v-dialog>

    <v-snackbar v-model="snackbar" :color="snackbarColor" :timeout="3000">
      {{ snackbarText }}
    </v-snackbar>
  </div>
</template>

<script setup lang="ts">
  import type { Car, Client, Employee, Service } from '@/types/database'
  import { computed, onMounted, ref } from 'vue'
  import { createWorkDetails, deleteWorkDetails, getCars, getClients, getEmployees, getServices, getWorkDetails } from '@/db/database'

  const loading = ref(true)
  const items = ref<any[]>([])
  const allItems = ref<any[]>([])
  const dialog = ref(false)
  const filterDialog = ref(false)
  const viewDialog = ref(false)
  const deleteDialog = ref(false)
  const dialogMode = ref<'add' | 'edit'>('add')
  const formValid = ref(false)
  const saving = ref(false)
  const deleting = ref(false)
  const formRef = ref()
  const snackbar = ref(false)
  const snackbarText = ref('')
  const snackbarColor = ref('success')
  const viewItem = ref<any>(null)

  const cars = ref<Car[]>([])
  const clients = ref<Client[]>([])
  const employees = ref<Employee[]>([])
  const services = ref<Service[]>([])

  const filterStatus = ref<boolean | null>(null)
  const filterService = ref<number | null>(null)

  const statusOptions = [
    { title: 'В работе', value: true },
    { title: 'Запланировано', value: false },
  ]

  const headers = [
    { title: 'ID авто', key: 'id_car', width: '100px' },
    { title: 'Услуга', key: 'service_name' },
    { title: 'Автомобиль', key: 'car_name' },
    { title: 'Клиент', key: 'client_name' },
    { title: 'Сотрудник', key: 'employee_name' },
    { title: 'Дата', key: 'entry_date' },
    { title: 'Цена', key: 'starting_price' },
    { title: 'Статус', key: 'status' },
    { title: 'Действия', key: 'actions', sortable: false, align: 'end' as const },
  ]

  const formData = ref({
    id_service: null as number | null,
    id_car: null as number | null,
    id_client: null as number | null,
    id_employee: null as number | null,
    entry_date: new Date().toISOString().split('T')[0],
    status: false,
    summary_price: null as number | null,
  })

  const deleteItem = ref<any>(null)

  const rules = {
    required: (v: any) => !!v || 'Обязательное поле',
  }

  async function loadData () {
    loading.value = true
    try {
      const [work, carData, clientData, employeeData, serviceData] = await Promise.all([
        getWorkDetails(),
        getCars(),
        getClients(),
        getEmployees(),
        getServices(),
      ])

      const carMap = new Map(carData.map(c => [c.id_car, `${c.manufacturer} ${c.model}`]))
      const clientMap = new Map(clientData.map(c => [c.id_client, `${c.last_name} ${c.name}`]))
      const employeeMap = new Map(employeeData.map(e => [e.id_employee, `${e.last_name} ${e.name}`]))

      allItems.value = work.map(item => ({
        ...item,
        car_name: carMap.get(item.id_car) || `ID ${item.id_car}`,
        client_name: clientMap.get(item.id_client) || `ID ${item.id_client}`,
        employee_name: employeeMap.get(item.id_employee) || `ID ${item.id_employee}`,
      }))

      items.value = allItems.value

      cars.value = carData.map(c => ({
        ...c,
        car_name: `${c.manufacturer} ${c.model}`,
      }))
      clients.value = clientData.map(c => ({
        ...c,
        client_name: `${c.last_name} ${c.name}`,
      }))
      employees.value = employeeData.map(e => ({
        ...e,
        employee_name: `${e.last_name} ${e.name}`,
      }))
      services.value = serviceData
    } catch {
      showSnackbar('Ошибка загрузки данных', 'error')
    } finally {
      loading.value = false
    }
  }

  function applyFilters () {
    items.value = allItems.value.filter(item => {
      if (filterStatus.value !== null && item.status !== filterStatus.value) return false
      if (filterService.value !== null && item.id_service !== filterService.value) return false
      return true
    })
    filterDialog.value = false
  }

  function clearFilters () {
    filterStatus.value = null
    filterService.value = null
    items.value = allItems.value
    filterDialog.value = false
  }

  function openDialog (mode: 'add' | 'edit', item?: any) {
    dialogMode.value = mode
    if (mode === 'add') {
      formData.value = {
        id_service: null,
        id_car: null,
        id_client: null,
        id_employee: null,
        entry_date: new Date().toISOString().split('T')[0],
        status: false,
        summary_price: null,
      }
    } else if (item) {
      formData.value = {
        id_service: item.id_service,
        id_car: item.id_car,
        id_client: item.id_client,
        id_employee: item.id_employee,
        entry_date: item.entry_date,
        status: item.status,
        summary_price: item.summary_price,
      }
    }
    dialog.value = true
  }

  function viewDetails (item: any) {
    viewItem.value = item
    viewDialog.value = true
  }

  async function saveItem () {
    const { valid } = await formRef.value.validate()
    if (!valid) return

    saving.value = true
    try {
      await createWorkDetails(formData.value)
      showSnackbar('Заказ создан')
      dialog.value = false
      await loadData()
    } catch {
      showSnackbar('Ошибка сохранения', 'error')
    } finally {
      saving.value = false
    }
  }

  function confirmDelete (item: any) {
    deleteItem.value = item
    deleteDialog.value = true
  }

  async function deleteItemConfirm () {
    if (!deleteItem.value) return
    deleting.value = true
    try {
      await deleteWorkDetails(deleteItem.value.id_car, deleteItem.value.id_client, deleteItem.value.id_service)
      showSnackbar('Заказ удалён')
      deleteDialog.value = false
      await loadData()
    } catch {
      showSnackbar('Ошибка удаления', 'error')
    } finally {
      deleting.value = false
    }
  }

  function showSnackbar (text: string, color = 'success') {
    snackbarText.value = text
    snackbarColor.value = color
    snackbar.value = true
  }

  onMounted(loadData)
</script>
