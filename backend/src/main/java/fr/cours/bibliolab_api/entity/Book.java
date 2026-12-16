package fr.cours.bibliolab_api.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "book")
@Getter
@Setter
public class Book {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 100, unique = true)
    private String title;

    @Column(name = "publication_year", nullable = false)
    private Integer publication_year;

    @Column(name = "author_id",nullable = false)
    private long author_id;

    @Column(name = "theme_id",nullable = false)
    private long theme_id;
}