
-- 01. EXPLORAÇÃO DOS DADOS
-- ============================================================

-- Identificação das notas existentes

SELECT DISTINCT
    inflight_wifi_service
FROM passenger_satisfaction
ORDER BY inflight_wifi_service ASC;


-- Distribuição das avaliações

SELECT
    inflight_wifi_service,
    COUNT(*) AS totalPassageiros
FROM passenger_satisfaction
GROUP BY inflight_wifi_service
ORDER BY inflight_wifi_service ASC;


-- ============================================================
-- 02. QUALIDADE DOS DADOS
-- ============================================================

-- Identificação de valores nulos e notas iguais a zero

SELECT
    COUNT(*) AS totalPassageiros,

    COUNT(CASE
        WHEN inflight_wifi_service IS NULL THEN 1
    END) AS totalNulos,

    COUNT(CASE
        WHEN inflight_wifi_service = 0 THEN 1
    END) AS totalNotasZero

FROM passenger_satisfaction;


-- Observação:
-- O significado da nota zero não foi confirmado.
-- Os registros foram preservados na base de dados.


-- ============================================================
-- 03. AVALIAÇÃO MÉDIA GERAL DO WI-FI
-- ============================================================

-- Média considerando todas as avaliações

SELECT
    COUNT(*) AS totalPassageiros,
    ROUND(AVG(inflight_wifi_service), 2) AS mediaWifi,
    MIN(inflight_wifi_service) AS menorNota,
    MAX(inflight_wifi_service) AS maiorNota
FROM passenger_satisfaction;


-- Média desconsiderando as notas zero

SELECT
    COUNT(*) AS totalPassageiros,
    ROUND(AVG(inflight_wifi_service), 2) AS mediaWifi,
    MIN(inflight_wifi_service) AS menorNota,
    MAX(inflight_wifi_service) AS maiorNota
FROM passenger_satisfaction
WHERE inflight_wifi_service != 0;


-- ============================================================
-- 04. AVALIAÇÃO MÉDIA DO WI-FI POR CLASSE
-- ============================================================

SELECT
    class,
    COUNT(*) AS totalPassageiros,
    ROUND(AVG(inflight_wifi_service), 2) AS mediaWifi,
    MIN(inflight_wifi_service) AS menorNota,
    MAX(inflight_wifi_service) AS maiorNota

FROM passenger_satisfaction

WHERE inflight_wifi_service != 0

GROUP BY class
ORDER BY mediaWifi DESC;


-- ============================================================
-- 05. CLASSIFICAÇÃO DO WI-FI E SATISFAÇÃO DOS PASSAGEIROS
-- ============================================================

-- Classificação analítica proposta para o projeto:
-- Notas 1 e 2: Ruim
-- Nota 3: Regular
-- Notas 4 e 5: Bom
-- Demais valores: Avaliação não classificada


-- CTE 1: Classificação individual das avaliações

WITH classificacao_wifi AS (

    SELECT
        id,
        class,
        inflight_wifi_service,
        satisfaction,

        CASE
            WHEN inflight_wifi_service = 1
                OR inflight_wifi_service = 2 THEN 'Ruim'

            WHEN inflight_wifi_service = 3 THEN 'Regular'

            WHEN inflight_wifi_service = 4
                OR inflight_wifi_service = 5 THEN 'Bom'

            ELSE 'Avaliação não classificada'

        END AS categoriaWifi

    FROM passenger_satisfaction

),


-- CTE 2: Contagem de passageiros por categoria e satisfação

satisfacao_por_wifi AS (

    SELECT
        categoriaWifi,
        COUNT(*) AS totalPassageiros,

        COUNT(CASE
            WHEN satisfaction = 'satisfied' THEN 1
        END) AS totalSatisfeitos,

        COUNT(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN 1
        END) AS totalNeutrosInsatisfeitos

    FROM classificacao_wifi

    GROUP BY categoriaWifi

),


-- CTE 3: Cálculo dos percentuais de satisfação

percentual_por_wifi AS (

    SELECT
        categoriaWifi,
        totalPassageiros,
        totalSatisfeitos,
        totalNeutrosInsatisfeitos,

        ROUND(
            (totalSatisfeitos * 100.0) / totalPassageiros, 2
        ) AS percentualSatisfeitos,

        ROUND(
            (totalNeutrosInsatisfeitos * 100.0)
            / totalPassageiros, 2
        ) AS percentualNeutrosInsatisfeitos

    FROM satisfacao_por_wifi

)


-- Resultado principal da análise

SELECT
    categoriaWifi,
    totalPassageiros,
    totalSatisfeitos,
    totalNeutrosInsatisfeitos,
    percentualSatisfeitos,
    percentualNeutrosInsatisfeitos

FROM percentual_por_wifi

ORDER BY totalPassageiros DESC;


-- ============================================================
-- 06. VALIDAÇÃO DOS INDICADORES
-- ============================================================

-- Para executar esta validação, substitua o SELECT final
-- da seção 05 pela consulta abaixo, mantendo as três CTEs.

-- SELECT
--     categoriaWifi,
--     totalPassageiros,
--
--     totalSatisfeitos + totalNeutrosInsatisfeitos
--         AS validacaoPassageiros,
--
--     ROUND(
--         percentualSatisfeitos
--         + percentualNeutrosInsatisfeitos, 2
--     ) AS validacaoPercentual
--
-- FROM percentual_por_wifi;

-- Resultados esperados:
-- validacaoPassageiros = totalPassageiros
-- validacaoPercentual = 100.00


-- ============================================================
-- 07. CLASSES ABAIXO DA MÉDIA GERAL DO WI-FI
-- ============================================================

-- Subquery utilizada para calcular dinamicamente
-- a média geral do Wi-Fi, desconsiderando as notas zero.

SELECT
    class,
    ROUND(AVG(inflight_wifi_service), 2) AS mediaWifi

FROM passenger_satisfaction

WHERE inflight_wifi_service != 0

GROUP BY class

HAVING AVG(inflight_wifi_service) < (

    SELECT
        AVG(inflight_wifi_service)

    FROM passenger_satisfaction

    WHERE inflight_wifi_service != 0

)

ORDER BY mediaWifi DESC;
