# Musical

## Descrição
Este projeto teve como objetivo tratar, organizar e analisar uma base de dados de músicas em formato CSV, utilizando Excel, Google Colab e MySQL Workbench.

## Arquivos do projeto
O projeto é composto pelos seguintes arquivos:

- `music_test.csv` — base de dados principal em CSV
- `music_test_2.csv` — base utilizada após o tratamento
- `Music Test.xlsx` — arquivo em planilha utilizado na etapa de limpeza inicial
- `musical.py` — script em Python utilizado no Google Colab
- `dim_artist.csv` — tabela dimensão de artistas
- `dim_genre.csv` — tabela dimensão de gêneros
- `fact_track.csv` — tabela fato final
- `media_streams_genre_table.csv` — resultado da média de streams por gênero
- `media_streams_year_table.csv` — resultado do total de streams por artista em cada ano
- `total_streams_table.csv` — resultado do total de streams por gênero

### Scripts SQL
Os arquivos SQL foram organizados de acordo com cada solicitação realizada no exercício:

- `Exercicio 1.sql` — importação do arquivo para o banco de dados
- `Exercicio 2.sql` — criação de tabelas dimensão a partir do arquivo bruto
- `Exercicio 3.sql` — cálculo do total de streams por gênero
- `Exercicio 4.sql` — cálculo da média de streams por gênero
- `Exercicio 5.sql` — verificação do total de streams por artista em cada ano
- `Exercicio 6.sql` — consulta da tabela completa anonimizando as colunas de artista e gênero, utilizando IDs

## Etapas do processo

### 1. Limpeza inicial da base
A base original apresentava inconsistências de formatação em algumas linhas, especialmente registros com aspas excedentes e caracteres extras ao final da linha. Como a tentativa inicial de verificação no Google Colab não foi suficiente para resolver o problema, a limpeza inicial foi realizada no Excel.

Nessa etapa, foram identificadas linhas quebradas e utilizado o recurso **Dados > Texto para Colunas** para redistribuir corretamente as informações em suas respectivas colunas. Também foi removido o `;;` presente ao final de alguns registros.

### 2. Padronização no Google Colab
Após a limpeza inicial no Excel, o arquivo foi carregado no Google Colab para padronização. Nessa etapa, foi utilizada a biblioteca `pandas` para leitura da planilha e a única alteração realizada foi a conversão da coluna **Length (Duration)** para tipo inteiro. Depois disso, o arquivo foi exportado novamente em CSV.

### 3. Importação para o banco de dados
Com a base tratada, foi criado um banco de dados no MySQL Workbench e realizada a importação do arquivo CSV para uma tabela inicial com os dados brutos.

### 4. Criação das tabelas dimensão
A partir da tabela bruta, foram criadas as tabelas dimensão:

- `dim_artist`
- `dim_genre`

Essas tabelas armazenam os valores únicos de artistas e gêneros, cada um associado a um identificador numérico.

### 5. Criação da tabela fato
Também foi criada a tabela `fact_track`, contendo os principais atributos das músicas. Nessa tabela, as colunas textuais de artista e gênero foram substituídas pelos respectivos IDs, por meio de relacionamentos com as tabelas dimensão.

### 6. Consultas realizadas
Após a modelagem do banco, foram executadas consultas SQL para atender às solicitações do exercício:

- importação do arquivo para o banco de dados;
- criação de tabelas dimensão a partir do arquivo bruto;
- cálculo do total de streams por gênero;
- cálculo da média de streams por gênero;
- verificação do total de streams por artista em cada ano;
- consulta da tabela completa anonimizando as colunas de artista e gênero com uso de IDs.

## Estrutura final
A estrutura final do projeto ficou organizada em:

- base bruta importada;
- tabelas dimensão para artista e gênero;
- tabela fato com os dados principais;
- arquivos CSV com resultados das consultas;
- scripts SQL separados por exercício.

## Ferramentas utilizadas
- Excel
- Google Colab
- Python
- Pandas
- MySQL Workbench

## Resultado
Ao final do processo, a base foi limpa, padronizada e modelada em uma estrutura mais organizada para análise em SQL. Isso permitiu executar as consultas propostas e gerar saídas estruturadas para cada etapa do exercício.
