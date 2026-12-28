-- Média de saldo em conta dos usuários
SELECT
AVG(QtdePontos) AS MediaCarteiraClientes,
SUM(QtdePontos) / COUNT(IdCliente) AS MediaCarteiraClientes
FROM clientes;

-- Menor quantidade de pontos em uma carteira
SELECT MIN(QtdePontos) as MinimoCarteira FROM clientes;

-- Maior quantidade de pontos em uma carteira
SELECT MAX(QtdePontos) as MaximoCarteira FROM clientes;

-- Quantas pessoas têm Twitch
SELECT
SUM(flTwitch) as QtdeTwitch -- usa-se SUM ao invés de COUNT pois COUNT considera 0 e 1, o SUM soma 0 + 1 retornando apenas quem tem
FROM clientes;