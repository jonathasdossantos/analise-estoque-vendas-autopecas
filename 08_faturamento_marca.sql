SELECT 
    e.marca,
    COUNT(m.id_movimento) AS qtd_transacoes,
    SUM(m.qtd_vendida) AS pecas_vendidas,
    SUM(m.valor_total_venda) AS faturamento_total
FROM movimentacao_vendas m
JOIN estoque_atual e ON m.cod_item = e.cod_item
GROUP BY e.marca
ORDER BY faturamento_total DESC;