-- 01_movimentacoes.sql
-- Visão geral do volume de movimentações e período da base de vendas

SELECT 
    COUNT(*) AS total_movimentacoes,
    MIN(data) AS data_inicial,
    MAX(data) AS data_final,
    SUM(qtd_vendida) AS total_pecas_vendidas,
    ROUND(SUM(valor_total_venda), 2) AS faturamento_total
FROM movimentacao_vendas;