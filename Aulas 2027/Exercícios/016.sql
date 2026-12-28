-- Qual cliente fez mais transações no ano de 2024

SELECT IdCliente, COUNT(*) FROM transacoes
WHERE DtCriacao >= '2024-01-01' AND DtCriacao < '2025-01-01'
GROUP BY IdCliente
LIMIT 1;