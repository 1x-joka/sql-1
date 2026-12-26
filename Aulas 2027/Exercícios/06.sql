-- Lista de pedidos realizados no fim de semana

SELECT IdCliente, DtCriacao,
strftime('%w', datetime(substr(DtCriacao, 1, 10))) AS diaSemana
FROM transacoes
WHERE strftime('%w', datetime(substr(DtCriacao, 1, 10))) IN ('0', '6');