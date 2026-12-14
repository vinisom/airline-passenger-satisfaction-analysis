- ============================================================
-- DEMANDA 010 - RANKING DE SERVIÇOS POR CLASSE DE VIAGEM
-- ============================================================

-- Objetivo:
-- Identificar os três serviços com as menores médias
-- de avaliação em cada classe de viagem.

-- CTE 1: cálculo das médias dos serviços por classe.
-- As avaliações iguais a zero são mantidas.

with  media_servicos_por_classe as (select 

    'conforto Dos Assentos' as Serviço,
    class, avg(seat_comfort)  as media
from passenger_satisfaction
group by class

union ALL

select 
    'Alimentação e bebidas' as Serviço,
    class, avg(food_and_drink)  as media

from passenger_satisfaction
group by class


union ALL

select 
    'Wi-Fi a bordo' as Serviço,
    class, avg(inflight_wifi_service)  as media

from passenger_satisfaction
group by class

union ALL

select 
    'Entretenimento a bordo' as Serviço,
    class, avg(inflight_entertainment)  as media

from passenger_satisfaction
group by class

union ALL

select 
    'Atendimento a bordo' as Serviço,
    class, avg(on_board_service) as media

FROM passenger_satisfaction

group by class

union ALL

select 
    'Espaço para as pernas' as Serviço,
    class, avg(leg_room_service) as media

FROM passenger_satisfaction

group by class

union ALL

select 
'Gestão de bagagens' as Serviço, 
class, avg (baggage_handling) as media

from passenger_satisfaction

group by class

union ALL

select 
'Atendimento no check-in' as Serviço, 
class, avg (checkin_service) as media

from passenger_satisfaction

group by class

union ALL


select 
'Serviço durante o voo' as Serviço, 
class, avg (inflight_service) as media

from passenger_satisfaction

group by class

union ALL

select 
'Limpeza' as Serviço, 
class, avg (cleanliness) as media

from passenger_satisfaction

group by class


),

ranking_servicos_por_classe as (

-- CTE 2: construção de rankings independentes por classe.
-- Ordenação crescente pela média de avaliação.
-- Desempate pelo nome do serviço em ordem decrescente.

select *,
        row_number() Over(PARTITION by class order by  media ASC, Serviço DESC) as Ranking
from media_servicos_por_classe

-- )
-- -- Resultado final: três serviços com as menores médias
-- -- de cada classe de viagem.
-- -- Arredondamento realizado somente na apresentação.


select 
        class, Serviço, round(media, 2) as media, Ranking
from ranking_servicos_por_classe

where ranking <=3
order by class ASC, ranking ASC