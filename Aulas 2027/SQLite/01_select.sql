/*
	Data - Hora: Timestamp
	Sim/Não: Boolean

	------- Constraints -------
	- Assim como PKs e FKs, servem para garantir a integridade dos dados
	- NN (not null): a mais comum
	- Não são mais muito usadas, pois oneram o SGBD

	------- SELECT -------
	- Não precisa de tabela (ex.: SELECT 'Olá Mundo!';)
    - Seleciona as colunas

    ------- FROM -------
    - Apenas para tabelas

    ------- LIMIT -------
    - Último comando da Query
    - Comando mais geral (utilizado na maioria dos SGBDs)

    ------- TOP -------
    - Usado em alguns SBGDs, mas a mesma função do LIMIT
*/

SELECT IdCliente, QtdePontos, DtCriacao FROM clientes
LIMIT 10; -- retorna os 10 PRIMEIROS QUE ELE CONSEGUIR, pois toda hora chega cliente no banco