-- Qual a categoria de produtos mais vendidos

SELECT COUNT(tp.IdTransacao) AS qtdeTransacoes,
p.DescCategoriaProduto
FROM transacao_produto AS tp
LEFT JOIN produtos AS p ON tp.IdProduto = p.IdProduto
GROUP BY p.DescCategoriaProduto
ORDER BY qtdeTransacoes DESC
LIMIT 1;