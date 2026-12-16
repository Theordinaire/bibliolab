<script setup>
import { ref, onMounted, computed } from 'vue';

const books = ref([]);
const search = ref('');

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

/*trier les livres en fonction du texte dans le text field*/
const filteredBooks = computed(() => {
  const searchTerm = search.value.toLowerCase();
  return books.value.filter(book => {
    return (
      book.title.toLowerCase().includes(searchTerm) ||
      book.author.name.toLowerCase().includes(searchTerm) ||
      book.theme.name.toLowerCase().includes(searchTerm)
    );
  });
});

</script>

<template>
  <v-container>
    <h1 class="text-h4 mb-6">Catalogue BiblioLab</h1>

    <v-text-field v-model="search" label="Rechercher un livre" placeholder="Titre, auteur, thème..."></v-text-field>

    <v-row>
      <v-col v-for="book in filteredBooks" :key="book.id" cols="12" sm="6" md="3">
        <v-card variant="outlined">
          <v-tile>
            <v-img src="@/assets/placeholder.jpg" height="233px" width="100%"/>
          </v-tile>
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