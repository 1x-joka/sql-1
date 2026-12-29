/*
    Quanto mais join tiver, mais custosa fica a query, pois mais dados serão carregados (mais memória será utilizada) e mais comparações serão feitas.

    ------- LEFT JOIN -------
    - tem como referência a tabela da esquerda, ela fica fixa e os campos da outra tabela em seguida podem variar (aparecer NULL ou não)
    - Ex.: se na tabela da esquerda (vendas) tem um cliente de ID = 4 que fez uma compra e na tabela da direita (clientes) nem existe um cliente com ID = 4, irá retornar NULL, pois é um "bug", ele nem existe, mas a tabela da esquerda fica fixa

    ------- INNER JOIN -------
    - interseção dos campos de ambas tabelas, o que for NULL não aparece
*/

-- Retornando o nome do respectivo produto (cruzando todos os dados)
SELECT * FROM transacao_produto
LEFT JOIN produtos ON transacao_produto.IdProduto = produtos.IdProduto; -- dando "match" entre o IdProduto da tabela transacao_produto e o IdProduto da tabela produtos

-- Outra forma
SELECT * FROM transacao_produto AS tp
LEFT JOIN produtos AS p ON tp.IdProduto = p.IdProduto;

-- -- Retornando SOMENTE o nome do respectivo produto
SELECT tp.*, p.DescNomeProduto
FROM transacao_produto AS tp
LEFT JOIN produtos AS p ON tp.IdProduto = p.IdProduto;