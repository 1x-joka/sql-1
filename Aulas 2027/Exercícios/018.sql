-- Qual o valor médio de pontos positivos por dia

SELECT
SUM(QtdePontos) AS TotalPontos,
COUNT(substr(DtCriacao, 1, 10)) AS qtdDiasRepetidos,
COUNT(DISTINCT substr(DtCriacao, 1, 10)) AS qtdDiasUnicos,
SUM(QtdePontos) / COUNT(DISTINCT substr(DtCriacao, 1, 10)) AS MediaPontosDia
FROM transacoes
WHERE QtdePontos > 0;