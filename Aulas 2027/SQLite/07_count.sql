/*
    ------- COUNT -------
    - Olha para todas as colunas e verifica se nenhuma é nula (Conta quantas linhas têm)

    ------- COUNT(1) -------
    - Cria uma coluna nova com o valor 1 e verifica quantas tem o valor 1 (coincidentemente serão todas)
    - Tem o mesmo efeito de:
        SELECT *, 1 FROM clientes;
      A diferença é que ele conta quantas linhas tem o valor 1 (todas)

    ------- COUNT(*) x COUNT(1) -------
    - Em geral, diferença nenhuma, mas pode variar de Engine para Engine
*/

-- Quantidade de linhas (clientes)
SELECT COUNT(*) FROM clientes;