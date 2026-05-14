#Exercício 4: Cálculo da média de streams por gênero
SELECT
	g.genre_id,
    g.top_genre,
    ROUND(AVG(f.streams_thousand),1) AS media_streams
FROM fact_track f
JOIN dim_genre g
    ON f.genre_id = g.genre_id
GROUP BY g.top_genre, g.genre_id
