-- Demanda 011: Relação entre atrasos e satisfação dos passageiros
-- Objetivo: Calcular a taxa de satisfação por faixa de atraso.

WITH classificacao_atrasos AS (

    SELECT
        id,
        arrival_delay_in_minutes,
        satisfaction,

        CASE
            WHEN arrival_delay_in_minutes = 0
                THEN 'Sem Atraso'

            WHEN arrival_delay_in_minutes BETWEEN 1 AND 15
                THEN 'Atraso Leve'

            WHEN arrival_delay_in_minutes BETWEEN 16 AND 30
                THEN 'Atraso moderado'

            WHEN arrival_delay_in_minutes BETWEEN 31 AND 60
                THEN 'Atraso elevado'

            WHEN arrival_delay_in_minutes > 60
                THEN 'Atraso Crítico'

            WHEN arrival_delay_in_minutes IS NULL
                THEN 'Atraso desconhecido'

        END AS faixaAtraso

    FROM passenger_satisfaction

),

total_por_faixa AS (

    SELECT
        faixaAtraso,
        COUNT(*) AS totalPassageiros,

        COUNT(CASE
            WHEN satisfaction = 'satisfied' THEN 1
        END) AS totalSatisfeitos,

        COUNT(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN 1
        END) AS totalInsatisfeitos

    FROM classificacao_atrasos

    GROUP BY faixaAtraso

)

SELECT
    faixaAtraso,
    totalPassageiros,
    totalSatisfeitos,
    totalInsatisfeitos,

    ROUND(
        totalSatisfeitos * 100.0 / totalPassageiros, 2
    ) AS taxaSatisfacao,

    ROUND(
        totalInsatisfeitos * 100.0 / totalPassageiros, 2
    ) AS taxaInsatisfacao

FROM total_por_faixa

WHERE faixaAtraso <> 'Atraso desconhecido'

ORDER BY CASE
    WHEN faixaAtraso = 'Sem Atraso' THEN 1
    WHEN faixaAtraso = 'Atraso Leve' THEN 2
    WHEN faixaAtraso = 'Atraso moderado' THEN 3
    WHEN faixaAtraso = 'Atraso elevado' THEN 4
    WHEN faixaAtraso = 'Atraso Crítico' THEN 5
END;