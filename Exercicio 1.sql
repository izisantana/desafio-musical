## Código referente a criação do database e utilização do mesmo no MYSQL
create database teste;
use teste;

## Código referente a criação da tabela no database
CREATE TABLE music_test_2(
id INT NOT NULL AUTO_INCREMENT primary key,
title varchar(255) NOT NULL,
artist varchar(255) NOT NULL,
top_genre varchar(255) NOT NULL,
year INT NOT NULL,
streams_thousand INT NOT NULL,
energy INT NOT NULL,
danceability INT NOT NULL,
loudness_dB INT NOT NULL,
liveness INT NOT NULL,
valence INT NOT NULL,
length_duration INT NOT NULL,
acousticness INT NOT NULL,
speechiness INT NOT NULL,
popularity INT NOT NULL
);

-- onde colocar o csv no MySQL
SELECT @@secure_file_priv; 

##Comando de import do arquivo csv
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/music_test.csv'
INTO TABLE music_test_2
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    @ignore,
    title,
    artist,
    top_genre,
    year,
    streams_thousand,
    energy,
    danceability,
    loudness_db,
    liveness,
    valence,
    length_duration,
    acousticness,
    speechiness,
    popularity
);
