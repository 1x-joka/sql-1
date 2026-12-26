/*
    Aspas simples = acessa o valor de um campo/coluna/atributo (compara dois valores)
    Aspas duplas = referência a um campo/coluna/atributo (compara dois campos)

    ------- WHERE -------
    - Filtra as linhas
*/

SELECT * FROM produtos
WHERE DescCategoriaProduto = 'rpg'
LIMIT 10;