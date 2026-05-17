<template>
  <v-app>
    <v-navigation-drawer v-model="drawer" temporary>
      <v-list density="comfortable" nav>
        <v-list-item
          prepend-icon="mdi-view-dashboard"
          title="Главная"
          to="/"
        />

        <v-list-item
          prepend-icon="mdi-account-hard-hat"
          title="Сотрудники"
          to="/employees"
        />

        <v-list-item
          prepend-icon="mdi-account-group"
          title="Клиенты"
          to="/clients"
        />

        <v-list-item
          prepend-icon="mdi-car-wrench"
          title="Услуги"
          to="/services"
        />

        <v-list-item
          prepend-icon="mdi-car"
          title="Автомобили"
          to="/cars"
        />

        <v-list-item
          prepend-icon="mdi-clipboard-text"
          title="Детали работы"
          to="/work_details"
        />
      </v-list>
    </v-navigation-drawer>

    <v-app-bar color="primary" dark>
      <v-app-bar-nav-icon @click="drawer = !drawer" />
      <v-app-bar-title>Панель администратора</v-app-bar-title>
    </v-app-bar>

    <v-main>
      <v-container class="pa-4" fluid>
        <router-view />
      </v-container>
    </v-main>
  </v-app>
</template>

<script setup lang="ts">
  import { ref } from 'vue'
  const drawer = ref(false)
</script>
