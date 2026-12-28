-- Quantos clientes tem email cadastrado

SELECT COUNT(*) as TotalClientesEmailCadastrado FROM clientes
WHERE flEmail = 1;

-- Outra forma

SELECT SUM(flEmail) as TotalClientesEmailCadastrado from clientes;