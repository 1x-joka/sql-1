-- Quantas listas de presença tiveram
SELECT COUNT(*) FROM transacao_produto
WHERE IdProduto = 11;

-- Quantas mensagens no chat tiveram
SELECT COUNT(*) FROM transacao_produto
WHERE IdProduto = 5;

-- OUTRA FORMA
-- agrupando por alguma característica (IdProduto)
SELECT IdProduto, COUNT(*) FROM transacao_produto
GROUP BY IdProduto;

-- Usuário que mais juntou pontos em julho
SELECT IdCliente, SUM(QtdePontos) -- 1 cliente fez várias transações com vários pontos diferentes, aqui a gente espreme todas as transações dele em 1 só e soma os pontos que cada uma teve
FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01'
GROUP BY IdCliente
ORDER BY SUM(QtdePontos) DESC;

-- Top 10 usuários que mais juntaram pontos em julho
SELECT IdCliente, SUM(QtdePontos)
FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01'
GROUP BY IdCliente
ORDER BY SUM(QtdePontos) DESC
LIMIT 10;

-- Quem teve mais de 4000 pontos acumulados em julho
SELECT IdCliente, SUM(QtdePontos)
FROM transacoes
WHERE DtCriacao >= '2025-07-01' AND DtCriacao < '2025-08-01'
GROUP BY IdCliente
HAVING SUM(QtdePontos) >= 4000 -- "WHERE do GROUP BY", "filtro da agregação"
ORDER BY SUM(QtdePontos) DESC
LIMIT 10;