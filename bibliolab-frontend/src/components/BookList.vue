<script setup>
import { ref, onMounted } from 'vue';

const books = ref([]);

onMounted(
async () => {
  try {
    const response = await fetch('http://localhost:8080/api/books');
    const data = await response.json();
    books.value = data;
  } catch (error) {
    console.error('Erreur lors de la récupération des livres', error);
  }
});
</script>

<template>
  <v-container>
    <h1 class="text-h4 mb-6">Catalogue BiblioLab</h1>

    <v-row>
      <v-col v-for="book in books" :key="book.id" cols="12" sm="6" md="3">
        <v-card variant="outlined">
          <v-card-title>{{ book.title }}</v-card-title>
          <v-card-subtitle>{{ book.author.name }} · {{ book.publication_year }}</v-card-subtitle>
          <v-card-text>
            <v-chip size="small">Thème : {{ book.theme.name }}</v-chip>
          </v-card-text>
        </v-card>
      </v-col>
    </v-row>
  </v-container>
</template>