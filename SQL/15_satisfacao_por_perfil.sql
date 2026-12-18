-- DEMANDA 015
-- Satisfação por classe, fidelidade e tipo de viagem

-- 1. Exploração das variáveis categóricas

SELECT DISTINCT class
FROM passenger_satisfaction;

SELECT DISTINCT customer_type
FROM passenger_satisfaction;

SELECT DISTINCT type_of_travel
FROM passenger_satisfaction;


-- 2. Validação de valores ausentes

SELECT
    COUNT(*) AS totalPassageiros,
    COUNT(class) AS classInformados,
    COUNT(customer_type) AS customerTypeInformados,
    COUNT(type_of_travel) AS typeOfTravelInformados,

    COUNT(*) - COUNT(class) AS classAusentes,
    COUNT(*) - COUNT(customer_type) AS customerTypeAusentes,
    COUNT(*) - COUNT(type_of_travel) AS typeOfTravelAusentes,

    ROUND(
        (COUNT(*) - COUNT(class)) * 100.0 / COUNT(*), 2
    ) AS percentClassAusentes,

    ROUND(
        (COUNT(*) - COUNT(customer_type)) * 100.0 / COUNT(*), 2
    ) AS percentCustomerTypeAusentes,

    ROUND(
        (COUNT(*) - COUNT(type_of_travel)) * 100.0 / COUNT(*), 2
    ) AS percentTypeOfTravelAusentes

FROM passenger_satisfaction;


-- 3. Distribuição multidimensional

SELECT
    class,
    type_of_travel,
    customer_type,
    COUNT(*) AS totalPassageiros

FROM passenger_satisfaction

GROUP BY
    class,
    type_of_travel,
    customer_type

ORDER BY
    class ASC,
    type_of_travel ASC,
    totalPassageiros DESC;


-- 4. Análise de satisfação por perfil

WITH total_por_perfil AS (

    SELECT
        class,
        type_of_travel,
        customer_type,
        COUNT(*) AS totalPassageiros,

        COUNT(
            CASE
                WHEN satisfaction = 'satisfied' THEN 1
            END
        ) AS totalSatisfeitos,

        COUNT(
            CASE
                WHEN satisfaction = 'neutral or dissatisfied' THEN 1
            END
        ) AS totalInsatisfeitos

    FROM passenger_satisfaction

    GROUP BY
        class,
        type_of_travel,
        customer_type

),

indicadores_satisfacao AS (

    SELECT
        class,
        type_of_travel,
        customer_type,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,

        ROUND(
            totalSatisfeitos * 100.0 / totalPassageiros, 2
        ) AS taxaSatisfacao,

        ROUND(
            totalInsatisfeitos * 100.0 / totalPassageiros, 2
        ) AS taxaInsatisfacao

    FROM total_por_perfil

),

ranking_por_perfil AS (

    SELECT
        class,
        type_of_travel,
        customer_type,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,
        taxaSatisfacao,
        taxaInsatisfacao,

        ROW_NUMBER() OVER (
            PARTITION BY class, type_of_travel
            ORDER BY taxaSatisfacao DESC, customer_type ASC
        ) AS rankingSatisfacao

    FROM indicadores_satisfacao

),

indicadores_fidelidade AS (

    SELECT
        class,
        type_of_travel,
        customer_type,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,
        taxaSatisfacao,
        taxaInsatisfacao,
        rankingSatisfacao,

        MAX(
            CASE
                WHEN customer_type = 'Loyal Customer'
                THEN taxaSatisfacao
            END
        ) OVER (
            PARTITION BY class, type_of_travel
        ) AS taxaClientesFieis,

        MAX(
            CASE
                WHEN customer_type = 'disloyal Customer'
                THEN taxaSatisfacao
            END
        ) OVER (
            PARTITION BY class, type_of_travel
        ) AS taxaClientesNaoFieis

    FROM ranking_por_perfil

)

SELECT
    class,
    type_of_travel,
    customer_type,
    totalPassageiros,
    totalSatisfeitos,
    totalInsatisfeitos,
    taxaSatisfacao,
    taxaInsatisfacao,
    rankingSatisfacao,
    taxaClientesFieis,
    taxaClientesNaoFieis,

    ROUND(
        taxaClientesFieis - taxaClientesNaoFieis, 2
    ) AS diferencaFidelidadePP

FROM indicadores_fidelidade

ORDER BY
    class ASC,
    type_of_travel ASC,
    rankingSatisfacao ASC;