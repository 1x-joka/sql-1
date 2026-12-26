-- Lista de clientes com 100 a 200 pontos (inclusive ambos)

-- Maneira 1
SELECT idCliente, qtdePontos FROM clientes
WHERE qtdePontos >= 100 AND qtdePontos <= 200;

-- Maneira 2
SELECT idCliente, qtdePontos FROM clientes
WHERE qtdePontos BETWEEN 100 AND 200;