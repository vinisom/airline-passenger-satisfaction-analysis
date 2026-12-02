--  select 
--  satisfaction, count(id) as qtd,
--  count(id) * 100.0 / (select count(*) from passenger_satisfaction) as percentual
--  from passenger_satisfaction
--  group by satisfaction

with total_passageiros as (

select 
    count(id) as qtdeTotalPassageiros
from passenger_satisfaction

),

total_satisfacao as (
select satisfaction, count(id) totalSatisfacao

from passenger_satisfaction

group by satisfaction

)

select 
    round(( totalSatisfacao * 100.0)  / qtdeTotalPassageiros, 2)as percentual,
    satisfaction,
    totalSatisfacao
from total_passageiros as t1
cross join total_satisfacao as t2
 
