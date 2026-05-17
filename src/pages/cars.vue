<template>
  <div>
    <v-card class="mb-4" rounded="lg">
      <v-card-title class="d-flex align-center justify-space-between">
        <span>Автомобили</span>

        <v-btn color="primary" prepend-icon="mdi-plus" @click="openDialog('add')">
          Добавить
        </v-btn>
      </v-card-title>

      <v-card-text>
        <v-row>
          <v-col cols="12" md="4">
            <v-text-field
              v-model="search"
              clearable
              density="compact"
              label="Поиск"
              prepend-inner-icon="mdi-magnify"
              variant="outlined"
            />
          </v-col>
        </v-row>
      </v-card-text>
    </v-card>

    <v-data-table
      class="elevation-1"
      :headers="headers"
      :items="items"
      :loading="loading"
      :search="search"
    >
      <template #item.note="{ item }">
        <span class="text-truncate d-inline-block" style="max-width: 320px;">{{ item.note || '-' }}</span>
      </template>

      <template #item.actions="{ item }">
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

    <v-dialog v-model="dialog" max-width="500">
      <v-card>
        <v-card-title>{{ dialogMode === 'add' ? 'Добавить автомобиль' : 'Редактировать автомобиль' }}</v-card-title>

        <v-card-text>
          <v-form ref="formRef" v-model="formValid">
            <v-text-field
              v-model="formData.manufacturer"
              class="mb-2"
              label="Марка"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-text-field
              v-model="formData.model"
              class="mb-2"
              label="Модель"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-textarea
              v-model="formData.note"
              label="Примечание"
              rows="3"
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

    <v-dialog v-model="deleteDialog" max-width="400">
      <v-card>
        <v-card-title>Удаление</v-card-title>
        <v-card-text>Удалить автомобиль "{{ deleteItem?.manufacturer }} {{ deleteItem?.model }}"?</v-card-text>

        <v-card-actions>
          <v-spacer />
          <v-btn @click="deleteDialog = false">Отмена</v-btn>
          <v-btn color="error" :loading="deleting" @click="deleteItem">Удалить</v-btn>
        </v-card-actions>
      </v-card>
    </v-dialog>

    <v-snackbar v-model="snackbar" :color="snackbarColor" :timeout="3000">
      {{ snackbarText }}
    </v-snackbar>
  </div>
</template>

<script setup lang="ts">
  import type { Car } from '@/types/database'
  import { onMounted, ref } from 'vue'
  import { createCar, deleteCar, getCars, updateCar } from '@/db/database'

  const search = ref('')
  const loading = ref(true)
  const items = ref<Car[]>([])
  const dialog = ref(false)
  const deleteDialog = ref(false)
  const dialogMode = ref<'add' | 'edit'>('add')
  const formValid = ref(false)
  const saving = ref(false)
  const deleting = ref(false)
  const formRef = ref()
  const snackbar = ref(false)
  const snackbarText = ref('')
  const snackbarColor = ref('success')

  const headers = [
    { title: 'ID', key: 'id_car', width: '80px' },
    { title: 'Марка', key: 'manufacturer' },
    { title: 'Модель', key: 'model' },
    { title: 'Примечание', key: 'note' },
    { title: 'Действия', key: 'actions', sortable: false, align: 'end' as const },
  ]

  const formData = ref({
    manufacturer: '',
    model: '',
    note: '',
  })

  const deleteItem = ref<Car | null>(null)
  const editingId = ref<number | null>(null)

  const rules = {
    required: (v: string) => !!v || 'Обязательное поле',
  }

  async function loadData () {
    loading.value = true
    try {
      items.value = await getCars()
    } catch {
      showSnackbar('Ошибка загрузки данных', 'error')
    } finally {
      loading.value = false
    }
  }

  function openDialog (mode: 'add' | 'edit', item?: Car) {
    dialogMode.value = mode
    if (mode === 'add') {
      formData.value = { manufacturer: '', model: '', note: '' }
      editingId.value = null
    } else if (item) {
      formData.value = {
        manufacturer: item.manufacturer,
        model: item.model,
        note: item.note || '',
      }
      editingId.value = item.id_car || null
    }
    dialog.value = true
  }

  async function saveItem () {
    const { valid } = await formRef.value.validate()
    if (!valid) return

    saving.value = true
    try {
      if (dialogMode.value === 'add') {
        await createCar(formData.value)
        showSnackbar('Автомобиль добавлен')
      } else if (editingId.value) {
        await updateCar(editingId.value, formData.value)
        showSnackbar('Автомобиль обновлён')
      }
      dialog.value = false
      await loadData()
    } catch {
      showSnackbar('Ошибка сохранения', 'error')
    } finally {
      saving.value = false
    }
  }

  function confirmDelete (item: Car) {
    deleteItem.value = item
    deleteDialog.value = true
  }

  async function deleteItemConfirm () {
    if (!deleteItem.value?.id_car) return
    deleting.value = true
    try {
      await deleteCar(deleteItem.value.id_car)
      showSnackbar('Автомобиль удалён')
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
