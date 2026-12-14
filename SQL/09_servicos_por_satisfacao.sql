-- ============================================================
-- DEMANDA 009 - RELAÇÃO ENTRE SERVIÇOS E SATISFAÇÃO
-- ============================================================

-- Objetivo:
-- Identificar os três serviços com as maiores diferenças
-- de avaliação entre passageiros satisfeitos e
-- passageiros neutros ou insatisfeitos.


-- CTE 1: cálculo das médias por grupo de satisfação.
-- As avaliações iguais a zero são mantidas.

WITH media_servicos AS (

    SELECT
        'Conforto dos assentos' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN seat_comfort
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN seat_comfort
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Alimentação e bebidas' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN food_and_drink
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN food_and_drink
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Wi-Fi a bordo' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN inflight_wifi_service
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN inflight_wifi_service
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Entretenimento a bordo' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN inflight_entertainment
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN inflight_entertainment
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Atendimento a bordo' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN on_board_service
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN on_board_service
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Espaço para as pernas' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN leg_room_service
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN leg_room_service
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Gestão de bagagens' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN baggage_handling
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN baggage_handling
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Atendimento no check-in' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN checkin_service
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN checkin_service
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Serviço durante o voo' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN inflight_service
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN inflight_service
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Limpeza' AS servico,
        AVG(CASE
            WHEN satisfaction = 'satisfied' THEN cleanliness
        END) AS mediaSatisfeitos,
        AVG(CASE
            WHEN satisfaction = 'neutral or dissatisfied' THEN cleanliness
        END) AS mediaInsatisfeitos
    FROM passenger_satisfaction

),


diferenca_servicos AS (

-- -- CTE 2: cálculo da diferença entre as médias.
    SELECT
        *,
        mediaSatisfeitos - mediaInsatisfeitos AS diferenca
    FROM media_servicos

),



ranking_servicos AS (

-- CTE 3: classificação dos serviços pela maior diferença.
-- O nome do serviço é utilizado como critério de desempate.

    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY diferenca DESC, servico ASC
        ) AS ranking
    FROM diferenca_servicos

)

-- Resultado final: TOP 3 serviços.
-- Arredondamento realizado somente na apresentação.

SELECT
    servico,
    ROUND(mediaSatisfeitos, 2) AS mediaSatisfeitos,
    ROUND(mediaInsatisfeitos, 2) AS mediaInsatisfeitos,
    ROUND(diferenca, 2) AS diferenca,
    ranking
FROM ranking_servicos
WHERE ranking <= 3
ORDER BY ranking ASC;