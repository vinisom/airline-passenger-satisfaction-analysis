
select 
        min(arrival_delay_in_minutes) AS menorAtraso,
        max(arrival_delay_in_minutes) AS maiorAtraso,
        avg(arrival_delay_in_minutes) AS mediaAtrasos
        
from passenger_satisfaction

with valores_nulos as (
    select 
        count(*) as totalAusentes 
    from passenger_satisfaction

where arrival_delay_in_minutes ISNULL
),

total_registros as (

 select count (*) as totalRegistros
         
    from passenger_satisfaction
)

select 
round((totalAusentes * 100.0) / totalRegistros,2)as percentAusentes
from valores_nulos as t1
cross join total_registros as t2 

with classificacao_atrasos as (
select 
    arrival_delay_in_minutes,

        CASE
            WHEN arrival_delay_in_minutes IS NULL THEN 'informação indisponível'
            WHEN arrival_delay_in_minutes = 0 THEN 'Sem atraso'
            WHEN arrival_delay_in_minutes BETWEEN 1 and 15 THEN  'atraso leve'
            WHEN arrival_delay_in_minutes BETWEEN 16 and 30 THEN 'atraso moderado'
            WHEN arrival_delay_in_minutes BETWEEN 31 and 60 THEN 'atraso elevado'

            ELSE 'atraso crítico'

        END as categoriaAtraso,
    satisfaction


from passenger_satisfaction

),

total_por_atraso as (

    select categoriaAtraso,  count(*) as totalPassageirosPorAtraso
    from classificacao_atrasos
    group by  categoriaAtraso
    order by totalPassageirosPorAtraso DESC
),

satisfacao_por_atraso as (

SELECT categoriaAtraso, satisfaction,
       COUNT(*) AS totalPassageirosPorSatisfacao
FROM classificacao_atrasos
GROUP BY satisfaction, categoriaAtraso
order by totalPassageirosPorSatisfacao DESC

),

 percentual_por_atraso as (
    SELECT 
        t1.categoriaAtraso, t2.satisfaction, t1.totalPassageirosPorAtraso, t2.totalPassageirosPorSatisfacao,
        round(( t2.totalPassageirosPorSatisfacao * 100.0) / t1.totalPassageirosPorAtraso, 2) as percent
    FROM total_por_atraso as t1

    inner join satisfacao_por_atraso as t2
    on t1.categoriaAtraso = t2.categoriaAtraso
)


select t1.categoriaAtraso,sum(percent)
from percentual_por_atraso
group by t1.categoriaAtraso;


select count(*) qtdNegativo
from passenger_satisfaction
where arrival_delay_in_minutes < 0;

SELECT COUNT(*) AS qtdFracionarios
FROM passenger_satisfaction
WHERE arrival_delay_in_minutes <>
      CAST(arrival_delay_in_minutes AS INTEGER);