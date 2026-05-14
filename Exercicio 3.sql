## Exercício 3: Cálculo do total de streams por gênero
# Total de Streams por gênero

SELECT
    g.genre_id,
    g.top_genre,
    SUM(f.streams_thousand) AS total_streams
FROM fact_track f
JOIN dim_genre g
    ON f.genre_id = g.genre_id
GROUP BY g.genre_id, g.top_genre

