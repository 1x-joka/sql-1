-- Qual o produto mais transacionado

SELECT IdProduto,
SUM(QtdeProduto) AS QuantosProdutos
FROM transacao_produto
GROUP BY IdProduto
ORDER BY COUNT(*) DESC