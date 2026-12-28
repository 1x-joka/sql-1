-- Qual o dia da semana tem mais pedidos em 2025
SELECT
COUNT(*) AS qtdeTransacao,
strftime('%w', datetime(substr(DtCriacao, 1, 10))) AS diaSemana
FROM transacoes
WHERE DtCriacao >= '2025-01-01' AND DtCriacao < '2026-01-01'
GROUP BY 2
ORDER BY 1 DESC;