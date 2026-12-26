-- Selecione os produtos que contêm 'churn' no nome

/*
    ------- LIKE -------
    "Parecido"
    Problema: custoso, pois compara a string toda
    Custoso = tempo de processamento = perda de dinheiro

    ------- QUANDO USAR LIKE, IN E = -------
    Principalmente em bancos de dados grandes, se você sabe o que você quer buscar, opte pelo =, em segundo plano pelo IN, e em terceiro LIKE
*/

-- Maneira iniciante
SELECT * FROM produtos
WHERE DescNomeProduto = 'Churn_10pp' OR DescNomeProduto = 'Churn_2pp' OR DescNomeProduto = 'Churn_5pp';

-- Maneira inteligente 1
SELECT * FROM produtos
WHERE DescNomeProduto IN ('Churn_10pp', 'Churn_2pp', 'Churn_5pp');

-- Maneira inteligente 2
SELECT * FROM produtos
WHERE DescNomeProduto LIKE 'Churn%'; -- Comece com Churn e o resto tanto faz

-- Maneira inteligente 2
SELECT * FROM produtos
WHERE DescNomeProduto LIKE '%pp'; -- Tanto faz com que começa mas termina com pp

SELECT * FROM produtos
WHERE DescNomeProduto LIKE '%Botas%'; -- Tem que ter Botas no nome (tanto faz onde)

-- Melhor maneira de todas, pois é a menos custosa, pois não compara cada string (LIKE) nem faz o computador comparar cada valor no banco a cada valor da lista (IN)
SELECT * FROM produtos
WHERE DescCategoriaProduto = 'churn_model'; 