---Listar produtos que tiveram vendas no período,
--- mas estão com qt_disponivel = 0 no armazém.

SELECT mov.ID_MOVIMENTO,
       mov.COD_ITEM,
       mov.QTD_VENDIDA,
       est.COD_ITEM,
       est.NOME_ITEM,
       est.QT_DISPONIVEL

FROM movimentacao_vendas AS mov

LEFT JOIN estoque_atual AS est
ON mov.COD_ITEM = est.COD_ITEM

WHERE QTD_VENDIDA > 0 AND QT_DISPONIVEL = 0



