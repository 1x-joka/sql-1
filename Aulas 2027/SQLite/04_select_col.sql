/*
    Após o "*," nomeie a nova coluna
    Isso não modifica a entidade/tabela original, apenas calcula o que eu quero e me retorna em coluna

    ------- AS -------
    - Apelidando
*/

SELECT IdCliente, QtdePontos,
QtdePontos + 10,
QtdePontos * 2
FROM clientes;

SELECT IdCliente, QtdePontos,
QtdePontos + 10 AS QtdePontosPlus10,
QtdePontos * 2 AS QtdePontosDouble
FROM clientes;

-- "Fatiando" a data e hora (string) apenas para data (string)
SELECT IdCliente, DtCriacao,
substr(DtCriacao, 1, 10) AS dtSubString -- Função que faz isso
FROM clientes;

-- Transformando a data e hora (string) para data e hora real
SELECT IdCliente, DtCriacao,
substr(DtCriacao, 1, 10) AS dtSubString,
datetime(substr(DtCriacao, 1, 10)) as dtCriacaoNova -- Função que faz isso
FROM clientes;

-- Retornando o dia da semana através da data (domingo = 0)
SELECT IdCliente, DtCriacao,
substr(DtCriacao, 1, 10) AS dtSubString,
datetime(substr(DtCriacao, 1, 10)) as dtCriacaoNova,
strftime('%w', datetime(substr(DtCriacao, 1, 10))) AS diaSemana -- Função que faz isso
FROM clientes;