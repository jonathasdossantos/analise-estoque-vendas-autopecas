SELECT vend.COD_ITEM,
       count(*) AS qt_de_movimentos

FROM movimentacao_vendas AS vend  

LEFT JOIN estoque_atual AS est
ON est.COD_ITEM = vend.COD_ITEM

WHERE est.COD_ITEM IS NULL

GROUP BY vend.COD_ITEM
