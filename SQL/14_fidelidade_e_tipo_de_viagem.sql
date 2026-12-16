
-- ============================================================
-- DEMANDA 014 - FIDELIDADE E TIPO DE VIAGEM
-- Projeto: Airline Passenger Satisfaction
--
-- Objetivo:
-- Analisar a satisfação dos passageiros considerando
-- a fidelidade do cliente e o tipo de viagem.
-- ============================================================


-- ============================================================
-- 1. EXPLORAÇÃO DAS VARIÁVEIS CATEGÓRICAS
-- ============================================================

SELECT DISTINCT type_of_travel
FROM passenger_satisfaction;

SELECT DISTINCT customer_type
FROM passenger_satisfaction;


-- ============================================================
-- 2. VALIDAÇÃO DE VALORES AUSENTES
-- ============================================================

SELECT
    COUNT(*) AS totalPassageiros,

    COUNT(customer_type) AS customerTypeInformados,
    COUNT(type_of_travel) AS typeOfTravelInformados,

    COUNT(*) - COUNT(customer_type) AS customerTypeAusentes,
    COUNT(*) - COUNT(type_of_travel) AS typeOfTravelAusentes,

    ROUND(
        (COUNT(*) - COUNT(customer_type)) * 100.0 / COUNT(*),
        2
    ) AS percentCustomerTypeAusentes,

    ROUND(
        (COUNT(*) - COUNT(type_of_travel)) * 100.0 / COUNT(*),
        2
    ) AS percentTypeOfTravelAusentes

FROM passenger_satisfaction;


-- ============================================================
-- 3. DISTRIBUIÇÃO INDIVIDUAL DOS PASSAGEIROS
-- ============================================================

SELECT
    customer_type,
    COUNT(*) AS totalPassageiros

FROM passenger_satisfaction

GROUP BY customer_type
ORDER BY totalPassageiros DESC;


SELECT
    type_of_travel,
    COUNT(*) AS totalPassageiros

FROM passenger_satisfaction

GROUP BY type_of_travel
ORDER BY totalPassageiros DESC;


-- ============================================================
-- 4. DISTRIBUIÇÃO POR FIDELIDADE E TIPO DE VIAGEM
-- ============================================================

SELECT
    type_of_travel,
    customer_type,
    COUNT(*) AS totalPassageiros

FROM passenger_satisfaction

GROUP BY
    type_of_travel,
    customer_type

ORDER BY
    type_of_travel ASC,
    totalPassageiros DESC;


-- ============================================================
-- 5. ANÁLISE DE SATISFAÇÃO POR PERFIL
-- ============================================================

-- CTE 1: Contagem de passageiros por perfil

WITH total_por_perfil AS (

    SELECT
        type_of_travel,
        customer_type,

        COUNT(*) AS totalPassageiros,

        COUNT(
            CASE
                WHEN satisfaction = 'satisfied'
                THEN 1
            END
        ) AS totalSatisfeitos,

        COUNT(
            CASE
                WHEN satisfaction = 'neutral or dissatisfied'
                THEN 1
            END
        ) AS totalInsatisfeitos

    FROM passenger_satisfaction

    GROUP BY
        type_of_travel,
        customer_type

),

-- CTE 2: Cálculo dos indicadores de satisfação

indicadores_satisfacao AS (

    SELECT
        type_of_travel,
        customer_type,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,

        ROUND(
            totalSatisfeitos * 100.0 / totalPassageiros,
            2
        ) AS taxaSatisfacao,

        ROUND(
            totalInsatisfeitos * 100.0 / totalPassageiros,
            2
        ) AS taxaInsatisfacao

    FROM total_por_perfil

),

-- CTE 3: Ranking e recuperação da taxa anterior

ranking_por_perfil AS (

    SELECT
        type_of_travel,
        customer_type,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,
        taxaSatisfacao,
        taxaInsatisfacao,

        ROW_NUMBER() OVER (
            PARTITION BY type_of_travel
            ORDER BY
                taxaSatisfacao DESC,
                customer_type ASC
        ) AS rankingSatisfacao,

        LAG(taxaSatisfacao) OVER (
            PARTITION BY type_of_travel
            ORDER BY
                taxaSatisfacao DESC,
                customer_type ASC
        ) AS taxaSatisfacaoAnterior

    FROM indicadores_satisfacao

),

-- CTE 4: Diferença entre colocados no ranking

comparacao_por_perfil AS (

    SELECT
        type_of_travel,
        customer_type,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,
        taxaSatisfacao,
        taxaInsatisfacao,
        rankingSatisfacao,
        taxaSatisfacaoAnterior,

        ROUND(
            taxaSatisfacaoAnterior - taxaSatisfacao,
            2
        ) AS diferencaSatisfacaoPP

    FROM ranking_por_perfil

),

-- CTE 5: Recuperação das taxas por fidelidade

indicadores_fidelidade AS (

    SELECT
        type_of_travel,
        customer_type,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,
        taxaSatisfacao,
        taxaInsatisfacao,
        rankingSatisfacao,
        taxaSatisfacaoAnterior,
        diferencaSatisfacaoPP,

        MAX(
            CASE
                WHEN customer_type = 'Loyal Customer'
                THEN taxaSatisfacao
            END
        ) OVER (
            PARTITION BY type_of_travel
        ) AS taxaClientesFieis,

        MAX(
            CASE
                WHEN customer_type = 'disloyal Customer'
                THEN taxaSatisfacao
            END
        ) OVER (
            PARTITION BY type_of_travel
        ) AS taxaClientesNaoFieis

    FROM comparacao_por_perfil

)

-- Consulta final: Diferença de satisfação por fidelidade

SELECT
    type_of_travel,
    customer_type,
    totalPassageiros,
    totalSatisfeitos,
    totalInsatisfeitos,
    taxaSatisfacao,
    taxaInsatisfacao,
    rankingSatisfacao,
    taxaSatisfacaoAnterior,
    diferencaSatisfacaoPP,
    taxaClientesFieis,
    taxaClientesNaoFieis,

    ROUND(
        taxaClientesFieis - taxaClientesNaoFieis,
        2
    ) AS diferencaFidelidadePP

FROM indicadores_fidelidade

ORDER BY
    type_of_travel ASC,
    rankingSatisfacao ASC;
