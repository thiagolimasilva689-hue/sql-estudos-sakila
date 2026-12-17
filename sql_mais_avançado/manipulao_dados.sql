#4)Relatório de Pedidos (JOIN + WHERE)
#Escreva uma consulta que mostre o nome do cliente (clientes.nome), 
#o valor do pedido (pedidos.valor_total) e o status (pedidos.status). 
#Mostre apenas os pedidos com status 'Pago'. Ordene pelo valor do pedido do maior para o menor.


#4)Relatório de Pedidos (JOIN + WHERE)
#Escreva uma consulta que mostre o nome do cliente (clientes.nome), 
#o valor do pedido (pedidos.valor_total) e o status (pedidos.status). 
#Mostre apenas os pedidos com status 'Pago'. Ordene pelo valor do pedido do maior para o menor.
#select
  #     clientes.nome as Nome_cliente,
   #    pedidos.valor_total as Total_valor,
    #   pedidos.status as Status
#from clientes
#inner join pedidos on pedidos.id_cliente = clientes.id_cliente
#where Status = "Pago"
#order by Total_valor desc
 
#5) Ajuste de Preço (UPDATE)
#O cliente do pedido 102 (o Bruno) reclamou do preço. 
#Faça um UPDATE na tabela pedidos para aumentar o valor_total desse pedido em 10% (ex: se era 150, vai para 165).
#UPDATE pedidos
#      set valor_total = valor_total * 1.10
#      where id_pedido  = 102

#6)Limpeza de Dados (DELETE)
#A empresa decidiu cancelar todos os pedidos que estão com status 'Cancelado' e que o valor seja menor que 150.00. 
#Escreva o comando DELETE para apagar esses registros da tabela pedidos.
SELECT * FROM pedidos WHERE status = 'Cancelado' AND valor_total < 150.00;
DELETE FROM pedidos WHERE id_pedido = 104;


