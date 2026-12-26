/*
    ------- CASE -------
    - Como se fosse um if em Python
    - Testa na ordem que foi definida, se respeitar a primeira condição ele nem testa o resto
    - Cria uma coluna nova com os seguintes valores respeitados pela respectiva condição
*/

SELECT IdCliente, QtdePontos,

CASE
    WHEN QtdePontos <= 500 THEN 'Ponei' -- Quando a QtdePontos for menor que 500 ele é Ponei
    WHEN QtdePontos <= 1000 THEN 'Ponei Premium'
    WHEN QtdePontos <= 5000 THEN 'Mago Aprendiz'
    WHEN QtdePontos <= 10000 THEN 'Mago Mestre'
    ELSE 'Mago Supremo'
END AS NomeGrupo,

CASE
    WHEN QtdePontos <= 1000 THEN 1
    ELSE 0
END AS flPonei,

CASE
    WHEN QtdePontos >= 1001 THEN 1
    ELSE 0
END as flMago

FROM clientes
ORDER BY QtdePontos DESC;

-- Filtrando todos os magos
SELECT IdCliente, QtdePontos,

CASE
    WHEN QtdePontos <= 500 THEN 'Ponei' -- Quando a QtdePontos for menor que 500 ele é Ponei
    WHEN QtdePontos <= 1000 THEN 'Ponei Premium'
    WHEN QtdePontos <= 5000 THEN 'Mago Aprendiz'
    WHEN QtdePontos <= 10000 THEN 'Mago Mestre'
    ELSE 'Mago Supremo'
END AS NomeGrupo,

CASE
    WHEN QtdePontos <= 1000 THEN 1
    ELSE 0
END AS flPonei,

CASE
    WHEN QtdePontos >= 1001 THEN 1
    ELSE 0
END as flMago

FROM clientes
WHERE flMago = 1
ORDER BY QtdePontos DESC;

-- Filtrando todos os poneis
SELECT IdCliente, QtdePontos,

CASE
    WHEN QtdePontos <= 500 THEN 'Ponei' -- Quando a QtdePontos for menor que 500 ele é Ponei
    WHEN QtdePontos <= 1000 THEN 'Ponei Premium'
    WHEN QtdePontos <= 5000 THEN 'Mago Aprendiz'
    WHEN QtdePontos <= 10000 THEN 'Mago Mestre'
    ELSE 'Mago Supremo'
END AS NomeGrupo,

CASE
    WHEN QtdePontos <= 1000 THEN 1
    ELSE 0
END AS flPonei,

CASE
    WHEN QtdePontos >= 1001 THEN 1
    ELSE 0
END as flMago

FROM clientes
WHERE flPonei = 1
ORDER BY QtdePontos DESC;