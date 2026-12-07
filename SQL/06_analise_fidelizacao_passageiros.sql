-- select DISTINCT customer_type, type_of_travel
-- from passenger_satisfaction

-- select 

--     count(
--     CASE 
--         WHEN customer_type ISNULL THEN 1
--     end 
--     ) as totalNulosCustomer,

--     count(
--     CASE
--         WHEN type_of_travel ISNULL THEN 1
--     END) as totalNulosTravel,

--     count(
--     CASE
--         WHEN satisfaction ISNULL THEN 1
--     END) as totalSatisfaction

-- from passenger_satisfaction


-- select customer_type, count(*) as totalClientes
-- from passenger_satisfaction
-- group by customer_type
-- order by totalClientes DESC

-- select customer_type, type_of_travel, count(*) as totalClientes
-- from passenger_satisfaction
-- group by type_of_travel,customer_type
-- order by totalClientes DESC

with satisfacao_por_perfil as (

select 
    
    customer_type, type_of_travel,

     count(*) as totalClientes, 

     count(
     CASE
        WHEN satisfaction = 'satisfied' THEN 1
    END 
) as totalSatisfeito,

    count(CASE
        WHEN satisfaction = 'neutral or dissatisfied' THEN 1
    END) as totalNeutrosInsatisfeitos 

from passenger_satisfaction
group by type_of_travel,customer_type
order by totalClientes DESC

),

percentual_por_perfil as(

select
        customer_type,
        type_of_travel,
        totalClientes,
        totalSatisfeito,
        totalNeutrosInsatisfeitos,
        round((totalSatisfeito * 100.0) / totalClientes, 2) as percentualSatisfeitos,
        round(( totalNeutrosInsatisfeitos * 100.0) / totalClientes, 2) as percentualNeutrosInsatisfeitos
from satisfacao_por_perfil
),

percentualSatisfeitos as(

select
customer_type,
type_of_travel,
percentualSatisfeitos + percentualNeutrosInsatisfeitos as somaPercentuais

from percentual_por_perfil

)

-- select 
-- customer_type,
--         type_of_travel,
--         round(avg(Age),2)as mediaIdade,
--         round(avg(flight_distance),2)as mediaDistancia,
--         min(age) as menorIdade,
--         max(age) as maiorIdade,
--         min(flight_distance) as menorDistancia,
--          max(flight_distance) as maiorDistancia
-- from passenger_satisfaction

-- group by customer_type, type_of_travel
-- HAVING mediaIdade > 40


select 
customer_type,
        type_of_travel,
        round(avg(Age),2)as mediaIdade,
        round(avg(flight_distance),2)as mediaDistancia,
        min(age) as menorIdade,
        max(age) as maiorIdade,
        min(flight_distance) as menorDistancia,
         max(flight_distance) as maiorDistancia
from passenger_satisfaction

group by customer_type, type_of_travel


-- select 
--         sum(totalClientes) as totalClientes, 
--         sum (totalSatisfeito) as totalSatisfeitos,
--         sum(totalNeutrosInsatisfeitos) as totalNeutrosInsatisfeitos

-- from satisfacao_por_perfil


SELECT *
FROM percentual_por_perfil
ORDER BY percentualSatisfeitos DESC;
