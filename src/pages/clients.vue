<template>
  <div>
    <v-card class="mb-4" rounded="lg">
      <v-card-title class="d-flex align-center justify-space-between">
        <span>Клиенты</span>

        <v-btn color="primary" prepend-icon="mdi-account-plus" @click="openDialog('add')">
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
      <template #item.full_name="{ item }">
        {{ item.last_name }} {{ item.name }}
      </template>

      <template #item.actions="{ item }">
        <v-btn icon="mdi-pencil" size="small" variant="text" @click="openDialog('edit', item)" />
        <v-btn icon="mdi-phone" size="small" variant="text" @click="callClient(item)" />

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
        <v-card-title>{{ dialogMode === 'add' ? 'Добавить клиента' : 'Редактировать клиента' }}</v-card-title>

        <v-card-text>
          <v-form ref="formRef" v-model="formValid">
            <v-text-field
              v-model="formData.last_name"
              class="mb-2"
              label="Фамилия"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-text-field
              v-model="formData.name"
              class="mb-2"
              label="Имя"
              :rules="[rules.required]"
              variant="outlined"
            />

            <v-text-field
              v-model="formData.telephone_number"
              label="Телефон"
              prepend-inner-icon="mdi-phone"
              :rules="[rules.required]"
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
        <v-card-text>Удалить клиента "{{ deleteItem?.last_name }} {{ deleteItem?.name }}"?</v-card-text>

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
  import type { Client } from '@/types/database'
  import { onMounted, ref } from 'vue'
  import { createClient, deleteClient, getClients, updateClient } from '@/db/database'

  const loading = ref(true)
  const items = ref<Client[]>([])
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
    { title: 'ID', key: 'id_client', width: '80px' },
    { title: 'ФИО', key: 'full_name' },
    { title: 'Телефон', key: 'telephone_number' },
    { title: 'Действия', key: 'actions', sortable: false, align: 'end' as const },
  ]

  const formData = ref({
    last_name: '',
    name: '',
    telephone_number: '',
  })

  const deleteItem = ref<Client | null>(null)
  const editingId = ref<number | null>(null)

  const rules = {
    required: (v: string) => !!v || 'Обязательное поле',
  }

  async function loadData () {
    loading.value = true
    try {
      items.value = await getClients()
    } catch {
      showSnackbar('Ошибка загрузки данных', 'error')
    } finally {
      loading.value = false
    }
  }

  function openDialog (mode: 'add' | 'edit', item?: Client) {
    dialogMode.value = mode
    if (mode === 'add') {
      formData.value = { last_name: '', name: '', telephone_number: '' }
      editingId.value = null
    } else if (item) {
      formData.value = {
        last_name: item.last_name,
        name: item.name,
        telephone_number: item.telephone_number,
      }
      editingId.value = item.id_client || null
    }
    dialog.value = true
  }

  async function saveItem () {
    const { valid } = await formRef.value.validate()
    if (!valid) return

    saving.value = true
    try {
      if (dialogMode.value === 'add') {
        await createClient(formData.value)
        showSnackbar('Клиент добавлен')
      } else if (editingId.value) {
        await updateClient(editingId.value, formData.value)
        showSnackbar('Клиент обновлён')
      }
      dialog.value = false
      await loadData()
    } catch {
      showSnackbar('Ошибка сохранения', 'error')
    } finally {
      saving.value = false
    }
  }

  function callClient (item: Client) {
    window.open(`tel:${item.telephone_number}`, '_self')
  }

  function confirmDelete (item: Client) {
    deleteItem.value = item
    deleteDialog.value = true
  }

  async function deleteItemConfirm () {
    if (!deleteItem.value?.id_client) return
    deleting.value = true
    try {
      await deleteClient(deleteItem.value.id_client)
      showSnackbar('Клиент удалён')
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
