
-- ============================================================
-- DEMANDA 012 - Distância do voo e satisfação dos passageiros
-- ============================================================

-- 1. Análise exploratória das distâncias

SELECT
    MAX(flight_distance) AS maiorDistancia,
    MIN(flight_distance) AS menorDistancia,
    ROUND(AVG(flight_distance), 2) AS mediaDistancia,
    COUNT(DISTINCT flight_distance) AS distanciasDistintas
FROM passenger_satisfaction;


-- 2. Verificação de valores ausentes

SELECT
    COUNT(*) AS totalPassageiros,
    COUNT(flight_distance) AS distanciasInformadas,
    COUNT(*) - COUNT(flight_distance) AS distanciasAusentes,
    ROUND(
        ((COUNT(*) - COUNT(flight_distance)) * 100.0) / COUNT(*),
        2
    ) AS percentualAusentes
FROM passenger_satisfaction;


-- 3. Análise de satisfação por faixa de distância

WITH classificacao_distancias AS (

    SELECT
        id,
        flight_distance,
        satisfaction,
        CASE
            WHEN flight_distance <= 500 THEN 'Muito Curta'
            WHEN flight_distance BETWEEN 501 AND 1000 THEN 'Curta'
            WHEN flight_distance BETWEEN 1001 AND 2000 THEN 'Média'
            WHEN flight_distance BETWEEN 2001 AND 3000 THEN 'Longa'
            ELSE 'Muito Longa'
        END AS faixaDistancia
    FROM passenger_satisfaction

),



total_por_faixa AS (
-- 4. Contagem de passageiros por faixa e satisfação
    SELECT
        faixaDistancia,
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
    FROM classificacao_distancias
    GROUP BY faixaDistancia

),



indicadores_satisfacao AS (
-- 5. Cálculo dos indicadores de satisfação
    SELECT
        faixaDistancia,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,
        ROUND(
            (totalSatisfeitos * 100.0) / totalPassageiros, 2
        ) AS taxaSatisfacao,
        ROUND(
            (totalInsatisfeitos * 100.0) / totalPassageiros, 2
        ) AS taxaInsatisfacao
    FROM total_por_faixa

)



SELECT
-- 6. Ranking de satisfação por faixa de distância
    faixaDistancia,
    totalPassageiros,
    totalSatisfeitos,
    totalInsatisfeitos,
    taxaSatisfacao,
    taxaInsatisfacao,
    ROW_NUMBER() OVER (
        ORDER BY taxaSatisfacao DESC, faixaDistancia ASC
    ) AS rankingSatisfacao
FROM indicadores_satisfacao
ORDER BY rankingSatisfacao ASC;
