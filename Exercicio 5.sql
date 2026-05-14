#Exercício 5: Verificação do total de streams por artista em cada ano
SELECT
    a.artist_name,
    a.artist_id,
    f.year,
    SUM(f.streams_thousand) AS total_streams
FROM fact_track f
JOIN dim_artist a
    ON f.artist_id = a.artist_id
GROUP BY a.artist_id, a.artist_name, f.year