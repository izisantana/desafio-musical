## Exercícios
## 2: Criar tabela dimensão (artista e gênero):
#Dimensão Artista
CREATE TABLE dim_artist (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_name VARCHAR(255) UNIQUE
);
INSERT INTO dim_artist (artist_name)
SELECT DISTINCT artist
FROM music_test_2;

## Dimensão Gênero

CREATE TABLE dim_genre (
   genre_id INT AUTO_INCREMENT PRIMARY KEY,
   top_genre VARCHAR(255) UNIQUE
);

INSERT INTO dim_genre (top_genre)
SELECT DISTINCT top_genre
FROM music_test_2;
