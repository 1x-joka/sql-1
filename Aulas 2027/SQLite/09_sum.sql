/*
    ------- FUNÇÕES DE AGREGAÇÃO -------
    - "espreme" a coluna
    - SUM, AVG, MAX, MIN, etc..
    - Não funciona com WHERE, apenas com HAVING
*/

-- Quantos pontos foram adquiridos no mês de julho (mas existem negativos)
SELECT sum(QtdePontos) FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01';

-- Quantos pontos foram adquiridos no mês de julho (apenas positivos)
SELECT sum(QtdePontos) FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01' AND QtdePontos > 0;

-- Saldo de julho, os positivos e os negativos
SELECT IdTransacao, QtdePontos,

-- positivos
CASE
    WHEN QtdePontos > 0 THEN QtdePontos
END as QtdePontosPositivos,

-- negativos
CASE
    WHEN QtdePontos < 0 THEN QtdePontos
END as QtdePontosNegativos

FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01'
ORDER BY QtdePontos;

-- Quantos de saldo de julho, quantos os positivos e quantos os negativos
SELECT COUNT(QtdePontos),

COUNT(CASE
    WHEN QtdePontos > 0 THEN QtdePontos
END) as QtdePontosPositivos,
COUNT(CASE
    WHEN QtdePontos < 0 THEN QtdePontos
END) as QtdePontosNegativos

FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01'
ORDER BY QtdePontos;

-- Adicionando a quantidade de transações negativas de julho

SELECT COUNT(QtdePontos),

COUNT(CASE
    WHEN QtdePontos > 0 THEN QtdePontos
END) as QtdePontosPositivos,
COUNT(CASE
    WHEN QtdePontos < 0 THEN QtdePontos
END) as QtdePontosNegativos,

COUNT(CASE
    WHEN QtdePontos < 0 THEN QtdePontos
END) as QtdeTransacoesNegativas

FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01';