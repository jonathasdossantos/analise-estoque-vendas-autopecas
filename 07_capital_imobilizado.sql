SELECT 
    categoria,
    COUNT(cod_item) AS qtd_skus,
    SUM(vlr_custo_total) AS capital_imobilizado_total,
    ROUND(AVG(vlr_custo_unitario), 2) AS custo_medio_unitario
FROM estoque_atual
GROUP BY categoria
ORDER BY capital_imobilizado_total DESC;

