SELECT est.COD_ITEM, 
       NOME_ITEM,
       MARCA,
       QT_DISPONIVEL

FROM estoque_atual AS est 

LEFT JOIN movimentacao_vendas AS vend 
ON est.COD_ITEM = vend.COD_ITEM

WHERE vend.COD_ITEM IS NULL


