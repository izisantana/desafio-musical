
## Exercício 6: Consulta da tabela completa anonimizando as colunas de artista e gênero (utilizando IDs).
CREATE TABLE fact_track (
  fact_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255),
  year INT,
  length_duration INT,
  artist_id INT,
  genre_id INT,
  streams_thousand INT,
  energy INT,
  danceability INT,
  loudness_dB INT,
  liveness INT,
  valence INT,
  acousticness INT,
  speechiness INT,
  popularity INT,
  FOREIGN KEY (artist_id) REFERENCES dim_artist(artist_id),
  FOREIGN KEY (genre_id) REFERENCES dim_genre(genre_id)
);

INSERT INTO fact_track (
  title, year, length_duration, artist_id, genre_id,
  streams_thousand, energy, danceability, loudness_dB, liveness, valence, acousticness, speechiness, popularity
)
SELECT
  s.title,
  s.year,
  s.length_duration,
  a.artist_id,
  g.genre_id,
  s.streams_thousand,
  s.energy,
  s.danceability,
  s.loudness_dB,
  s.liveness,
  s.valence,
  s.acousticness,
  s.speechiness,
  s.popularity
FROM music_test_2 s
LEFT JOIN dim_artist a ON a.artist_name = s.artist
LEFT JOIN dim_genre  g ON g.top_genre  = s.top_genre;

SELECT * FROM teste.fact_track;