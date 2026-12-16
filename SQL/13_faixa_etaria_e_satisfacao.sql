
-- ============================================================
-- DEMANDA 013 - Faixa etária e satisfação dos passageiros
-- Objetivo: analisar a satisfação por faixa etária e classe
-- ============================================================


-- 1. Exploração das idades

SELECT
    MIN(age) AS menorIdade,
    MAX(age) AS maiorIdade,
    ROUND(AVG(age), 2) AS mediaIdade,
    COUNT(DISTINCT age) AS idadesDistintas
FROM passenger_satisfaction;


-- 2. Verificação de valores ausentes

SELECT
    COUNT(*) AS totalPassageiros,
    COUNT(age) AS idadesInformadas,
    COUNT(*) - COUNT(age) AS idadesAusentes,
    ROUND(
        ((COUNT(*) - COUNT(age)) * 100.0) / COUNT(*), 2
    ) AS percentAusentes
FROM passenger_satisfaction;


-- 3. Classificação etária dos passageiros

WITH classificacao_etaria AS (
    SELECT
        id,
        age,
        class,
        satisfaction,
        CASE
            WHEN age <= 12 THEN 'Crianças'
            WHEN age BETWEEN 13 AND 17 THEN 'Adolescentes'
            WHEN age BETWEEN 18 AND 29 THEN 'Jovens Adultos'
            WHEN age BETWEEN 30 AND 44 THEN 'Adultos'
            WHEN age BETWEEN 45 AND 59 THEN 'Adultos de meia-idade'
            ELSE 'Idosos'
        END AS faixaEtaria
    FROM passenger_satisfaction
),



total_por_faixa_e_classe AS (
-- 4. Contagem de passageiros por faixa etária e classe
    SELECT
        class,
        faixaEtaria,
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

    FROM classificacao_etaria
    GROUP BY faixaEtaria, class
),



indicadores_satisfacao AS (
-- 5. Cálculo dos indicadores de satisfação
    SELECT
        class,
        faixaEtaria,
        totalPassageiros,
        totalSatisfeitos,
        totalInsatisfeitos,

        ROUND(
            (totalSatisfeitos * 100.0) / totalPassageiros, 2
        ) AS taxaSatisfacao,

        ROUND(
            (totalInsatisfeitos * 100.0) / totalPassageiros, 2
        ) AS taxaInsatisfacao

    FROM total_por_faixa_e_classe
)



SELECT

-- 6. Ranking de satisfação por classe
    class,
    faixaEtaria,
    totalPassageiros,
    totalSatisfeitos,
    totalInsatisfeitos,
    taxaSatisfacao,
    taxaInsatisfacao,

    ROW_NUMBER() OVER (
        PARTITION BY class
        ORDER BY taxaSatisfacao DESC, faixaEtaria ASC
    ) AS rankingSatisfacao

FROM indicadores_satisfacao
ORDER BY class ASC, rankingSatisfacao ASC;
