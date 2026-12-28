-- Qual o produto com mais pontos transacionados

SELECT IdProduto,
SUM(vlProduto * QtdeProduto) AS QuantosPontos
FROM transacao_produto
GROUP BY IdProduto
ORDER BY SUM(vlProduto * QtdeProduto) DESC