CREATE TABLE author (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE theme (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE book (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    publication_year INT,
    author_id BIGINT NOT NULL REFERENCES author(id),
    theme_id BIGINT NOT NULL REFERENCES theme(id)
);

INSERT INTO author (name)

VALUES ('Frank Herbert'), ('Isaac Asimov');

INSERT INTO theme (name)

VALUES ('Science-fiction');

-- À exécuter sur une base neuve : les IDs générés sont 1 et 2 pour author,
-- et 1 pour theme.
INSERT INTO book (title, publication_year, author_id, theme_id)

VALUES ('Dune', 1965, 1, 1),
    ('Fondation', 1951, 2, 1);


-- Requête pour vérifier que les données ont bien été insérées
SELECT b.id, b.title, b.publication_year,
 a.id AS author_id, a.name AS author_name,
 t.id AS theme_id, t.name AS theme_name
FROM book b
JOIN author a ON a.id = b.author_id
JOIN theme t ON t.id = b.theme_id
ORDER BY b.title;
