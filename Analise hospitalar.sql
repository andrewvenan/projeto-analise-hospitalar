-- ================================================
-- Projeto: Análise de Dados Hospitalares
-- Ferramenta: PostgreSQL
-- Fonte: Hospital Patient Records Dataset (Kaggle)
-- Autor: Seu Nome
-- Data: 2024
-- ================================================
-- Descrição: Análise exploratória de dados hospitalares
-- cobrindo custos, readmissões, tempo de internação
-- e satisfação dos pacientes por condição médica.
-- ================================================


-- ------------------------------------------------
-- ETAPA 1: Criação do banco de dados
-- ------------------------------------------------

CREATE DATABASE hospital_analytics;


-- ------------------------------------------------
-- ETAPA 2: Criação da tabela
-- ------------------------------------------------
-- Cada coluna recebe um tipo de dado adequado:
-- INTEGER para números inteiros
-- VARCHAR para textos com limite de caracteres
-- NUMERIC para valores monetários com casas decimais
-- ------------------------------------------------

CREATE TABLE pacientes (
    patient_id      INTEGER,
    age             INTEGER,
    gender          VARCHAR(10),
    condition       VARCHAR(50),
    procedure       VARCHAR(100),
    cost            NUMERIC(10,2),
    length_of_stay  INTEGER,
    readmission     VARCHAR(5),
    outcome         VARCHAR(20),
    satisfaction    INTEGER
);


-- ------------------------------------------------
-- ETAPA 3: Visualização geral dos dados
-- ------------------------------------------------
-- SELECT * traz todas as colunas da tabela
-- FROM indica de qual tabela buscar os dados
-- ------------------------------------------------

SELECT * FROM pacientes;


-- ------------------------------------------------
-- CONSULTA 1: Total de pacientes por condição médica
-- ------------------------------------------------
-- COUNT(*) conta o número de registros por grupo
-- GROUP BY agrupa os resultados por condição
-- ORDER BY DESC ordena do maior para o menor
-- ------------------------------------------------

SELECT 
    condition,
    COUNT(*) AS total_pacientes
FROM pacientes
GROUP BY condition
ORDER BY total_pacientes DESC;


-- ------------------------------------------------
-- CONSULTA 2: Custo médio por condição médica
-- ------------------------------------------------
-- AVG calcula a média dos valores da coluna cost
-- ROUND arredonda o resultado para 2 casas decimais
-- ------------------------------------------------

SELECT 
    condition,
    ROUND(AVG(cost), 2) AS custo_medio
FROM pacientes
GROUP BY condition
ORDER BY custo_medio DESC;


-- ------------------------------------------------
-- CONSULTA 3: Taxa de readmissão por condição
-- ------------------------------------------------
-- CASE WHEN atribui 1 para readmissão = 'Yes' e 0 para 'No'
-- SUM soma esses valores, resultando no total de readmissões
-- A divisão por COUNT(*) e multiplicação por 100 gera o percentual
-- O 100.0 garante resultado com casas decimais
-- ------------------------------------------------

SELECT 
    condition,
    COUNT(*) AS total_pacientes,
    SUM(CASE WHEN readmission = 'Yes' THEN 1 ELSE 0 END) AS total_readmissoes,
    ROUND(
        SUM(CASE WHEN readmission = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1
    ) AS taxa_readmissao_pct
FROM pacientes
GROUP BY condition
ORDER BY taxa_readmissao_pct DESC;


-- ------------------------------------------------
-- CONSULTA 4: Tempo médio de internação por condição
-- ------------------------------------------------
-- AVG calcula a média de dias internado
-- MIN traz o menor valor encontrado para aquela condição
-- MAX traz o maior valor encontrado para aquela condição
-- Juntos, MIN e MAX mostram a amplitude dos casos
-- ------------------------------------------------

SELECT 
    condition,
    ROUND(AVG(length_of_stay), 1) AS media_dias_internado,
    MIN(length_of_stay)           AS minimo_dias,
    MAX(length_of_stay)           AS maximo_dias
FROM pacientes
GROUP BY condition
ORDER BY media_dias_internado DESC;


-- ------------------------------------------------
-- CONSULTA 5: Satisfação média por procedimento
-- ------------------------------------------------
-- Cruza o procedimento realizado com a satisfação do paciente
-- Identifica quais procedimentos geram mais ou menos satisfação
-- ------------------------------------------------

SELECT 
    procedure,
    ROUND(AVG(satisfaction), 2) AS satisfacao_media,
    COUNT(*)                     AS total_pacientes
FROM pacientes
GROUP BY procedure
ORDER BY satisfacao_media DESC;


-- ------------------------------------------------
-- CONSULTA 6: Distribuição de desfechos por condição
-- ------------------------------------------------
-- Mostra quantos pacientes se recuperaram vs permaneceram estáveis
-- por condição médica
-- ------------------------------------------------

SELECT 
    condition,
    outcome,
    COUNT(*) AS total
FROM pacientes
GROUP BY condition, outcome
ORDER BY condition, total DESC;


-- ------------------------------------------------
-- CONSULTA 7: Painel resumo executivo por condição
-- ------------------------------------------------
-- Combina todas as métricas anteriores em uma única consulta
-- Entrega visão 360° de cada condição para apoio à decisão
-- ------------------------------------------------

SELECT 
    condition,
    COUNT(*)                                                                        AS total_pacientes,
    ROUND(AVG(cost), 0)                                                             AS custo_medio,
    ROUND(AVG(length_of_stay), 1)                                                   AS media_dias_internado,
    ROUND(AVG(satisfaction), 1)                                                     AS satisfacao_media,
    SUM(CASE WHEN readmission = 'Yes' THEN 1 ELSE 0 END)                           AS total_readmissoes,
    ROUND(
        SUM(CASE WHEN readmission = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1
    )                                                                               AS taxa_readmissao_pct
FROM pacientes
GROUP BY condition
ORDER BY custo_medio DESC;