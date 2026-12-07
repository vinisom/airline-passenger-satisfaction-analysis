with total_por_conforto as (
    select seat_comfort, count(*) totalPassageirosPorConforto
    from passenger_satisfaction
    where arrival_delay_in_minutes = 0
    group by seat_comfort
    
),

satisfacao_por_conforto as (
    select seat_comfort, satisfaction, count(*) as totalPassageirosPorSatisfacao
    from passenger_satisfaction
    where arrival_delay_in_minutes = 0
    group by seat_comfort, satisfaction
  
),

percentual_por_conforto AS(

select
    t1.seat_comfort, t1.totalPassageirosPorConforto, t2.satisfaction, t2.totalPassageirosPorSatisfacao,
        ROUND ((t2.totalPassageirosPorSatisfacao * 100.0) / t1.totalPassageirosPorConforto, 2) as percent

from total_por_conforto as t1
inner join satisfacao_por_conforto as t2
on t1.seat_comfort = t2.seat_comfort

)

select seat_comfort, sum(percent) as validPercent
from percentual_por_conforto
group by seat_comfort
order by validPercent ASC;

select count(*) as qtdAusentes
from passenger_satisfaction
where seat_comfort ISNULL


