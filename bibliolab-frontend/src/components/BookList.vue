<script setup>
const books = [
  { id: 1, title: 'Dune', publicationYear: 1965,
    author: { id: 1, name: 'Frank Herbert' }, theme: { id: 1, name: 'Science-fiction' } },
  { id: 2, title: 'Fondation', publicationYear: 1951,
    author: { id: 2, name: 'Isaac Asimov' }, theme: { id: 1, name: 'Science-fiction' } },
]
</script>

<template>
  <v-container>
    <h1 class="text-h4 mb-6">Catalogue BiblioLab</h1>

    <v-row>
      <v-col v-for="book in books" :key="book.id" cols="12" sm="6" md="3">
        <v-card variant="outlined">
          <v-card-title>{{ book.title }}</v-card-title>
          <v-card-subtitle>{{ book.author.name }} · {{ book.publicationYear }}</v-card-subtitle>
          <v-card-text>
            <v-chip size="small">Thème : {{ book.theme.name }}</v-chip>
          </v-card-text>
        </v-card>
      </v-col>
    </v-row>
  </v-container>
</template>