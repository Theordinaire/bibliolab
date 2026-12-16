package fr.cours.bibliolab_api.repository;

import fr.cours.bibliolab_api.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;

public interface BookRepository extends JpaRepository<Book, Long> {
}