
#1)Filmes sem cópia por classificação (LEFT JOIN + WHERE IS NULL + GROUP BY)

#1)Usando as tabelas film e inventory:
#• Mostre a classificação (rating) e a quantidade de filmes que não possuem nenhum item no inventário (apelido qtd_sem_copia).
#• Ordene de qtd_sem_copia do maior para o menor.
#select
#        film.rating  as classificacão,
#	   count(film.film_id) as  qtd_sem_copia
#from film
#left join inventory on film.film_id = inventory.film_id
#where inventory.inventory_id is null
#group by  classificacão
#order by qtd_sem_copia desc


#2)Estoque de filmes PG-13 por loja (INNER JOIN em 3 tabelas + WHERE + GROUP BY)

#Usando as tabelas film, inventory e store:
#• Mostre o store.store_id e quantas cópias de filmes com rating = 'PG-13' existem em cada loja (apelido total_copias).
#• Ordene pelo store_id em ordem crescente.
#select
#    store.store_id as Id_loja,
#    count(film.film_id) as total_copias
#from store
#inner join inventory on inventory.store_id = store.store_id
#inner join film on film.film_id = inventory.film_id
#where film.rating = 'PG-13'
#GROUP BY store.store_id
#ORDER BY store.store_id ASC



#3)Faixas de preço com filtro pós-agrupamento (CASE WHEN + GROUP BY + HAVING)
#Usando apenas a tabela film:
#• Classifique cada filme com CASE WHEN em três faixas:
#	• 'Ate 1' se rental_rate <= 1.00
#	• 'Entre 1 e 3' se rental_rate > 1.00 e rental_rate <= 3.00
#	• 'Acima de 3' caso contrário
#• Dê a essa coluna o apelido faixa_preco.
#• Mostre faixa_preco e a quantidade de filmes em cada faixa (qtd_filmes), trazendo apenas as faixas com mais de 300 filmes.
#select
#      case
#           when rental_rate <= 1.00 then 'Ate 1'
#           when rental_rate > 1.00 and rental_rate <= 3.00 then 'Entre 1 e 3'
#           else 'Acima de 3'
#		end as faixa_preco,
#        count(film_id) as qtd_filmes
#from film
#group by faixa_preco
#having qtd_filmes > 300
 


#4)Ranking de filmes mais alugados (INNER JOIN em 3 tabelas + COUNT + GROUP BY + LIMIT)

#Usando as tabelas film, inventory e rental:
#• Mostre o film.title e quantas vezes cada filme foi alugado (apelido total_alugueis).
#• Traga os 10 filmes mais alugados, ordenados do maior para o menor. (Dica: atenção na coluna que você vai contar dentro do COUNT() para não contar cópia parada.)
select
       film.title as Titulo_Filme,
       count(rental.rental_id) as total_alugueis
from film
inner join inventory on inventory.film_id = film.film_id
inner join rental on rental.inventory_id = inventory.inventory_id
group by Titulo_Filme
order by total_alugueis  desc limit 10

        
