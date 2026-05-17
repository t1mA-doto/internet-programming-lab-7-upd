<template>
  <div>
    <v-card class="mb-4" rounded="lg">
      <v-card-title class="d-flex align-center justify-space-between">
        <span>Услуги</span>

        <v-btn color="primary" prepend-icon="mdi-plus" @click="openDialog('add')">
          Добавить
        </v-btn>
      </v-card-title>
    </v-card>

    <v-data-table
      class="elevation-1"
      :headers="headers"
      :items="items"
      :loading="loading"
    >
      <template #item.starting_price="{ item }">
        {{ item.starting_price.toLocaleString('ru-RU') }} ₽
      </template>

      <template #item.note="{ item }">
        <span class="text-truncate d-inline-block" style="max-width: 360px;">{{ item.note || '-' }}</span>
      </template>

      <template #item.actions="{ item }">
        <v-btn icon="mdi-pencil" size="small" variant="text" @click="openDialog('edit', item)" />
        <v-btn icon="mdi-currency-rub" size="small" variant="text" @click="editPrice(item)" />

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
        <v-card-title>{{ dialogMode === 'add' ? 'Добавить услугу' : 'Редактировать услугу' }}</v-card-title>

        <v-card-text>
          <v-form ref="formRef" v-model="formValid">
            <v-text-field
              v-model="formData.name"
              class="mb-2"
              label="Название"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-text-field
              v-model.number="formData.starting_price"
              class="mb-2"
              label="Цена (₽)"
              :rules="[rules.required, rules.positive]"
              type="number"
              variant="outlined"
            />

            <v-textarea
              v-model="formData.note"
              label="Описание"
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

    <v-dialog v-model="priceDialog" max-width="400">
      <v-card>
        <v-card-title>Изменить цену</v-card-title>

        <v-card-text>
          <v-text-field
            v-model.number="newPrice"
            label="Цена (₽)"
            prepend-inner-icon="mdi-currency-rub"
            type="number"
            variant="outlined"
          />
        </v-card-text>

        <v-card-actions>
          <v-spacer />
          <v-btn @click="priceDialog = false">Отмена</v-btn>
          <v-btn color="primary" :loading="saving" @click="savePrice">Сохранить</v-btn>
        </v-card-actions>
      </v-card>
    </v-dialog>

    <v-dialog v-model="deleteDialog" max-width="400">
      <v-card>
        <v-card-title>Удаление</v-card-title>
        <v-card-text>Удалить услугу "{{ deleteItem?.name }}"?</v-card-text>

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
  import type { Service } from '@/types/database'
  import { onMounted, ref } from 'vue'
  import { createService, deleteService, getServices, updateService } from '@/db/database'

  const loading = ref(true)
  const items = ref<Service[]>([])
  const dialog = ref(false)
  const priceDialog = ref(false)
  const deleteDialog = ref(false)
  const dialogMode = ref<'add' | 'edit'>('add')
  const formValid = ref(false)
  const saving = ref(false)
  const deleting = ref(false)
  const formRef = ref()
  const snackbar = ref(false)
  const snackbarText = ref('')
  const snackbarColor = ref('success')
  const newPrice = ref(0)
  const editingPriceItem = ref<Service | null>(null)

  const headers = [
    { title: 'ID', key: 'id_service', width: '80px' },
    { title: 'Название', key: 'name' },
    { title: 'Цена', key: 'starting_price' },
    { title: 'Описание', key: 'note' },
    { title: 'Действия', key: 'actions', sortable: false, align: 'end' as const },
  ]

  const formData = ref({
    name: '',
    starting_price: 0,
    note: '',
  })

  const deleteItem = ref<Service | null>(null)
  const editingId = ref<number | null>(null)

  const rules = {
    required: (v: string) => !!v || 'Обязательное поле',
    positive: (v: number) => v > 0 || 'Цена должна быть больше 0',
  }

  async function loadData () {
    loading.value = true
    try {
      items.value = await getServices()
    } catch {
      showSnackbar('Ошибка загрузки данных', 'error')
    } finally {
      loading.value = false
    }
  }

  function openDialog (mode: 'add' | 'edit', item?: Service) {
    dialogMode.value = mode
    if (mode === 'add') {
      formData.value = { name: '', starting_price: 0, note: '' }
      editingId.value = null
    } else if (item) {
      formData.value = {
        name: item.name,
        starting_price: item.starting_price,
        note: item.note || '',
      }
      editingId.value = item.id_service || null
    }
    dialog.value = true
  }

  function editPrice (item: Service) {
    editingPriceItem.value = item
    newPrice.value = item.starting_price
    priceDialog.value = true
  }

  async function savePrice () {
    if (!editingPriceItem.value || !newPrice.value) return
    saving.value = true
    try {
      await updateService(editingPriceItem.value.id_service!, {
        ...editingPriceItem.value,
        starting_price: newPrice.value,
      })
      showSnackbar('Цена изменена')
      priceDialog.value = false
      await loadData()
    } catch {
      showSnackbar('Ошибка сохранения', 'error')
    } finally {
      saving.value = false
    }
  }

  async function saveItem () {
    const { valid } = await formRef.value.validate()
    if (!valid) return

    saving.value = true
    try {
      if (dialogMode.value === 'add') {
        await createService(formData.value)
        showSnackbar('Услуга добавлена')
      } else if (editingId.value) {
        await updateService(editingId.value, formData.value)
        showSnackbar('Услуга обновлена')
      }
      dialog.value = false
      await loadData()
    } catch {
      showSnackbar('Ошибка сохранения', 'error')
    } finally {
      saving.value = false
    }
  }

  function confirmDelete (item: Service) {
    deleteItem.value = item
    deleteDialog.value = true
  }

  async function deleteItemConfirm () {
    if (!deleteItem.value?.id_service) return
    deleting.value = true
    try {
      await deleteService(deleteItem.value.id_service)
      showSnackbar('Услуга удалена')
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
