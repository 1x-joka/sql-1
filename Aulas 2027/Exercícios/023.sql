-- Em 2024, quantas transações de 'Lovers' tivemos

SELECT COUNT(t1.IdTransacao)
FROM transacoes AS t1 -- como essa tabela não tem a informação de qual produto foi vendido, linkamos com a outra (join)

LEFT JOIN transacao_produto AS t2 ON t1.IdTransacao = t2.IdTransacao

-- substituindo o "AND t2.IdProduto IN ('1', '13')" no where por outro join
-- a tabela "produtos" está à direita do join anterior (transacao_produto)
LEFT JOIN produtos AS t3 ON t2.IdProduto = t3.IdProduto

WHERE DtCriacao >= '2024-01-01' AND DtCriacao < '2025-01-01' AND t3.DescCategoriaProduto = 'lovers';