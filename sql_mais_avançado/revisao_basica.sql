#1)Filmes caros e longos
#Use a tabela film. Selecione o title e 
#o rental_rate dos filmes que têm duração (length) maior que 120 E preço de aluguel (rental_rate) maior que 3.00. 
#Ordene do mais caro para o mais barato
#select
#      film.title as Titulo_filme,
#      length as duracao_filme,
#      rental_rate as preco_aluguel
#from film
#where length > 120 and rental_rate > 3.00
#ORDER BY film.rental_rate DESC


#2)Atores sem "A"
#Use a tabela actor. Selecione o first_name e last_name de todos os atores cujo first_name não começa com a letra 'A'. 
#(Dica: use o operador LIKE ou NOT LIKE)
#select
#       first_name as Nome,
#       last_name as Sobrenome
#from actor
#where first_name NOT LIKE "A%"


#3)Resumo por classificação (Agregação)
#Use a tabela film. Mostre a classificação (rating) e a média de duração (length) dos filmes, 
#mas apenas para as classificações que possuem mais de 50 filmes no total. Agrupe por rating. 
#(Aqui você vai precisar de GROUP BY e HAVING)
#select
#       rating as classificação,
#       avg(length) as media_duração
#from film
#group by rating
#having  COUNT(*)  > 50