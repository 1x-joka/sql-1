/*
    ------- ORDER BY -------
    - Quanto mais where's (mais restrições) usar, menos processamento o computador vai precisar para realizar a seguinte tarefa
        Ex.: 
            Melhor: Primeiro eu filtro quem tem twitch e, com esses selecionados, eu ordeno
            Pior: Eu ordeno todos os 5000 registros e só depois eu removo quem tem twitch
*/

SELECT * FROM clientes
ORDER BY QtdePontos DESC; -- Decrescente

-- Top 10 clientes que mais têm pontos
SELECT * FROM clientes
ORDER BY QtdePontos DESC
LIMIT 10;

-- Clientes mais antigos e com mais pontos
SELECT * FROM clientes
ORDER BY DtCriacao ASC, QtdePontos DESC;

-- Clientes mais antigos, com mais pontos e que só tem twitch
SELECT * FROM clientes
WHERE flTwitch = 1
ORDER BY DtCriacao ASC, QtdePontos DESC;