#1)O Básico (WHERE + ORDER BY)
#Tabela: customer
#Missão: Mostre o first_name (nome) e o last_name (sobrenome) de todos os clientes que moram na cidade de "London" (a coluna na tabela customer é city_id, mas para facilitar, finja que existe uma coluna chamada city com o texto "London").
#Requisitos:
#1. Selecione apenas first_name e last_name.
#2. Use WHERE city = 'London' (aspas simples!).
#3. Ordene pelo first_name em ordem alfabética (ASC).
#select
#      customer.first_name as Nome_Cliente,
#      customer.last_name as Sobrenome_Cliente,
#      city.city as  Cidade
#from customer
#inner join address on address.address_id = customer.address_id
#inner join city on city.city_id = address.city_id


#2)Agregação (COUNT + GROUP BY + HAVING)
#Tabelas: customer e payment
#Missão: O gerente quer saber quantos pagamentos cada cliente fez, mas ele só quer ver os clientes que fizeram mais de 30 pagamentos.
#Requisitos:
#1. Faça um INNER JOIN entre customer e payment pelo customer_id.
#2. Selecione o first_name (como Nome_cliente) e use COUNT(payment_id) (como Qtd_pagamentos).
#3. Agrupe pelo first_name.
#4. Use HAVING para filtrar os que têm contagem maior que 30.
#select
#    customer.first_name as Nome_Cliente,
#    COUNT(payment.payment_id) as Qtd_pagamentos
#from customer
#inner join payment on payment.customer_id = customer.customer_id
#group by customer.first_name
#having  COUNT(payment.payment_id) > 30


#3)JOIN + Soma (INNER JOIN + SUM + WHERE)
#Tabelas: customer e payment
#Missão: Mostre o first_name do cliente e a soma total dos pagamentos dele, dando o apelido de total_pago. Considere apenas os pagamentos feitos no dia '2005-05-25'.
#Requisitos:
#1. Faça o INNER JOIN entre customer e payment.
#2. Filtre a data no WHERE (payment_date = '2005-05-25').
#3. Selecione o first_name e use SUM(amount) AS total_pago.
#4. Agrupe pelo first_name.
#select
#       customer.first_name as Nome_Cliente,
#       SUM(amount) as total_pago
#from customer
#inner join payment on payment.customer_id = customer.customer_id
#where payment.payment_date = '2005-05-25'
#group by customer.first_name,customer.customer_id


 
#4)Fatiamento (ORDER BY + LIMIT)
#Tabela: payment
#Missão: Mostre os 10 pagamentos mais altos da loja.
#Requisitos:
#1. Selecione payment_id, amount e payment_date.
#2. Ordene pelo amount em ordem decrescente (do maior para o menor).
#3. Use LIMIT 10.
#select payment_id, amount,payment_date from payment order by amount desc
#limit 10


#5) Condicional (CASE WHEN)
#Tabela: payment
#Missão: Crie uma nova coluna chamada categoria_pagamento.
#Requisitos:

#1. Se o amount for maior que 8.00, classifique como 'Alto'.
#2. Se for entre 4.00 e 8.00, classifique como 'Médio'.
#3. Se for menor que 4.00, classifique como 'Baixo'.
#4. Mostre o payment_id, o amount e a categoria_pagamento
#select
#    payment_id,amount,
#    case
#         when amount > 8.00 then "Alto"
#         when amount <= 8.00 and amount >= 4.00 then "Médio"
#         else "Baixo"
#         end as categoria_pagamento
#from payment


#6)LEFT JOIN (Achando quem não tem nada)
#Tabelas: customer e rental
#Missão: O time de marketing quer fazer uma campanha para clientes que nunca alugaram nenhum filme.
#Requisitos:

#1. Use a tabela customer como principal.
#2. Faça um LEFT JOIN com a tabela rental usando o customer_id.
#3. Filtre usando WHERE rental.rental_id IS NULL.
#4. Mostre o first_name e o last_name desses clientes.

select 
       first_name as Nome_Cliente,
       last_name as Sobrenome_Cliente
from customer
left JOIN rental on rental.customer_id = customer.customer_id
where rental.rental_id IS NULL
       

      




