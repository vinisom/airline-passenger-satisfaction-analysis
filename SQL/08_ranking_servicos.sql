
-- Objetivo:
-- Identificar os três melhores e os três piores serviços
-- com base na média das avaliações dos passageiros.

-- ============================================================
-- 1. RANKING PRINCIPAL DOS SERVIÇOS
-- ============================================================

-- Cálculo das médias sem arredondamento e mantendo os zeros.

WITH media_servicos AS (

    SELECT
        'Conforto dos assentos' AS servico,
        AVG(seat_comfort) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Alimentação e bebidas' AS servico,
        AVG(food_and_drink) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Wi-Fi a bordo' AS servico,
        AVG(inflight_wifi_service) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Entretenimento a bordo' AS servico,
        AVG(inflight_entertainment) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Atendimento a bordo' AS servico,
        AVG(on_board_service) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Espaço para as pernas' AS servico,
        AVG(leg_room_service) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Gestão de bagagens' AS servico,
        AVG(baggage_handling) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Atendimento no check-in' AS servico,
        AVG(checkin_service) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Serviço durante o voo' AS servico,
        AVG(inflight_service) AS media
    FROM passenger_satisfaction

    UNION ALL

    SELECT
        'Limpeza' AS servico,
        AVG(cleanliness) AS media
    FROM passenger_satisfaction

),

-- Construção dos rankings com Window Functions.
-- O nome do serviço é utilizado como critério de desempate.

ranking_servicos AS (

    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY media DESC, servico DESC
        ) AS rankingMelhores,

        ROW_NUMBER() OVER (
            ORDER BY media ASC, servico ASC
        ) AS rankingPiores

    FROM media_servicos

)

-- Seleção dos três melhores e três piores serviços.
-- Arredondamento realizado somente após calcular os rankings.

SELECT
    servico,
    ROUND(media, 2) AS media,
    rankingMelhores,
    rankingPiores
FROM ranking_servicos
WHERE rankingMelhores <= 3
   OR rankingPiores <= 3
ORDER BY rankingMelhores ASC;


-- ============================================================
-- 2. ANÁLISE COMPLEMENTAR DAS AVALIAÇÕES IGUAIS A ZERO
-- ============================================================

-- Objetivo:
-- Investigar a quantidade de avaliações iguais a zero
-- e comparar as médias com e sem essas avaliações.

-- O significado dos zeros não foi confirmado.
-- Portanto, foram mantidos no ranking principal.
-- O NULLIF() é utilizado apenas na análise complementar.

SELECT
    'Conforto dos assentos' AS servico,
    COUNT(CASE WHEN seat_comfort = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(seat_comfort), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(seat_comfort, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Alimentação e bebidas' AS servico,
    COUNT(CASE WHEN food_and_drink = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(food_and_drink), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(food_and_drink, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Wi-Fi a bordo' AS servico,
    COUNT(CASE WHEN inflight_wifi_service = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(inflight_wifi_service), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(inflight_wifi_service, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Entretenimento a bordo' AS servico,
    COUNT(CASE WHEN inflight_entertainment = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(inflight_entertainment), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(inflight_entertainment, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Atendimento a bordo' AS servico,
    COUNT(CASE WHEN on_board_service = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(on_board_service), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(on_board_service, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Espaço para as pernas' AS servico,
    COUNT(CASE WHEN leg_room_service = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(leg_room_service), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(leg_room_service, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Gestão de bagagens' AS servico,
    COUNT(CASE WHEN baggage_handling = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(baggage_handling), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(baggage_handling, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Atendimento no check-in' AS servico,
    COUNT(CASE WHEN checkin_service = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(checkin_service), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(checkin_service, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Serviço durante o voo' AS servico,
    COUNT(CASE WHEN inflight_service = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(inflight_service), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(inflight_service, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction

UNION ALL

SELECT
    'Limpeza' AS servico,
    COUNT(CASE WHEN cleanliness = 0 THEN 1 END) AS totalPassageirosZero,
    ROUND(AVG(cleanliness), 2) AS mediaComZero,
    ROUND(AVG(NULLIF(cleanliness, 0)), 2) AS mediaSemZero
FROM passenger_satisfaction;