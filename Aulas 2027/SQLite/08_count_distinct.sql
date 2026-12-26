/*
    ------- DISTINCT -------
    - Traz os distintos de uma linha, não de uma coluna
    - Olha para todas as colunas da query e deduplica e traz os valores distintos nessa combinação
    - Registros Únicos

    ------- COUNT x DISTINCT -------
    - COUNT: registros gerais
    - DISTINCT: registros únicos
*/

SELECT DISTINCT flTwitch FROM clientes;

-- Muda pois ele está retornando LINHAS DISTINTAS, não dados
SELECT DISTINCT flTwitch, flEmail FROM clientes;

-- Clientes distintos
SELECT COUNT(DISTINCT IdCliente) from clientes;

-- Quantas transações ocorreram em julho de 2025
SELECT COUNT(*), COUNT(DISTINCT IdTransacao) FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01';

-- Quantos clientes transacionaram em julho de 2025

-- Considera os registros que o cliente aparece (errado, generaliza)
SELECT COUNT(idCliente) FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01';

-- Considera os clientes que estão ligados a uma transação
SELECT
COUNT(DISTINCT idCliente) AS ClientesRelacionados
FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01';