-- Gostaria de entender se existem diferenças nos níveis de satisfação entre as classes de viagem.

-- Será que os passageiros da classe executiva apresentam uma satisfação superior aos passageiros da classe econômica?

-- Precisamos identificar quais classes apresentam os melhores e os piores indicadores de satisfação para direcionarmos nossas futuras investigações.

-- dentificar as classes de viagem existentes.

-- Calcular a quantidade de passageiros por classe.

-- Calcular a quantidade de satisfeitos e neutros ou insatisfeitos por classe.

-- Calcular o percentual de satisfação dentro de cada classe.

-- Comparar os indicadores e apresentar insights ao gestor.

-- select DISTINCT Class
-- from passenger_satisfaction

-- select count(id), Class as total_passageiros
-- from passenger_satisfaction
-- group by Class

-- select  class, satisfaction, count(*) as totalPassageiros
-- from passenger_satisfaction

-- group by class, satisfaction

with total_por_classe as (

    select Class, count(*) as total_passageiros_por_Classe
    from passenger_satisfaction
    group by Class

),

satisfacao_por_classe as (

select  
    class,
    satisfaction, 
    count(id) as totalPassageiros
from passenger_satisfaction

group by class, satisfaction

),

percentual_por_classe as (

select 
    t1.Class,
    t2.satisfaction,
    t1.total_passageiros_por_classe,
    t2.totalPassageiros,
ROUND ((totalPassageiros * 100.0) / total_passageiros_por_Classe, 2 ) as percentual
from total_por_classe as t1
inner join satisfacao_por_classe as t2
on t1.Class = t2.Class
)

SELECT 
    Class,
    SUM(percentual) AS totalPercentual
FROM percentual_por_classe
GROUP BY Class;