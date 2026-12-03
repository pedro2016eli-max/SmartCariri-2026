-- Consulta 01: Sensores cadastrados
SELECT * FROM sensor;


-- Consulta 02: Registros de transito
SELECT * FROM transito
ORDER BY data_hora DESC;


-- Consulta 03: Media do fluxo de veiculos
SELECT ROUND(AVG(veiculos), 2) AS media_veiculos
FROM transito;


-- Consulta 04: Maior fluxo de veiculos
SELECT MAX(veiculos) AS maior_fluxo
FROM transito;


-- Consulta 05: Falhas na iluminacao publica
SELECT *
FROM iluminacao
WHERE status = 'Falha';


-- Consulta 06: Consumo medio de energia
SELECT ROUND(AVG(consumo_w), 2) AS consumo_medio
FROM iluminacao;


-- Consulta 07: Media de temperatura e umidade
SELECT
    ROUND(AVG(temperatura), 2) AS temperatura_media,
    ROUND(AVG(umidade), 2) AS umidade_media
FROM ambiental;


-- Consulta 08: Quantidade de registros por categoria
SELECT 'Transito' AS categoria, COUNT(*) AS total
FROM transito
UNION ALL
SELECT 'Iluminacao', COUNT(*)
FROM iluminacao
UNION ALL
SELECT 'Ambiental', COUNT(*)
FROM ambiental;


-- Consulta 09: Monitoramento de transito por local
SELECT
    s.localizacao,
    t.veiculos,
    t.data_hora
FROM transito t
JOIN sensor s ON t.id_sensor = s.id_sensor
ORDER BY t.data_hora DESC;
