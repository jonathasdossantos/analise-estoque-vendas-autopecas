SELECT cod_item, COUNT(*) AS qtd
FROM estoque_atual
GROUP BY cod_item
HAVING COUNT(*) > 1;

SELECT id_movimento, COUNT(*) AS qtd
FROM movimentacao_vendas
GROUP BY id_movimento
HAVING COUNT(*) > 1;
