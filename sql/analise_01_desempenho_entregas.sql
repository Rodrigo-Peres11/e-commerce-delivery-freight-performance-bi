-- Projeto: E-commerce Delivery & Freight Performance BI
-- Análise 01: Desempenho das Entregas
-- Banco: olist_ecommerce_bi
-- Tabela: orders
--
-- Observação:
-- As colunas de data foram importadas como TEXT.
-- A conversão é feita nas consultas, sem alterar a tabela bruta.

-- =========================================================
-- 1. INDICADORES GERAIS DE ENTREGA
-- =========================================================

WITH base_entregas AS (
    SELECT
        order_id,
        STR_TO_DATE(
            NULLIF(TRIM(order_purchase_timestamp), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_compra,
        STR_TO_DATE(
            NULLIF(TRIM(order_delivered_customer_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_entrega,
        STR_TO_DATE(
            NULLIF(TRIM(order_estimated_delivery_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_prevista
    FROM orders
    WHERE order_status = 'delivered'
)
SELECT
    COUNT(*) AS total_pedidos_entregues,
    SUM(
        CASE
            WHEN data_entrega IS NOT NULL
             AND data_prevista IS NOT NULL
            THEN 1 ELSE 0
        END
    ) AS entregas_com_datas_validas,
    SUM(
        CASE
            WHEN data_entrega <= data_prevista
            THEN 1 ELSE 0
        END
    ) AS entregas_no_prazo,
    SUM(
        CASE
            WHEN data_entrega > data_prevista
            THEN 1 ELSE 0
        END
    ) AS entregas_atrasadas,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN data_entrega <= data_prevista
                THEN 1 ELSE 0
            END
        ) /
        NULLIF(
            SUM(
                CASE
                    WHEN data_entrega IS NOT NULL
                     AND data_prevista IS NOT NULL
                    THEN 1 ELSE 0
                END
            ), 0
        ),
        2
    ) AS percentual_entregas_no_prazo,
    ROUND(
        AVG(
            CASE
                WHEN data_compra IS NOT NULL
                 AND data_entrega IS NOT NULL
                THEN TIMESTAMPDIFF(
                    HOUR,
                    data_compra,
                    data_entrega
                ) / 24.0
            END
        ),
        2
    ) AS tempo_medio_entrega_dias
FROM base_entregas;


-- =========================================================
-- 2. EVOLUÇÃO MENSAL DAS ENTREGAS
-- =========================================================

WITH base_entregas AS (
    SELECT
        order_id,
        STR_TO_DATE(
            NULLIF(TRIM(order_purchase_timestamp), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_compra,
        STR_TO_DATE(
            NULLIF(TRIM(order_delivered_customer_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_entrega,
        STR_TO_DATE(
            NULLIF(TRIM(order_estimated_delivery_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_prevista
    FROM orders
    WHERE order_status = 'delivered'
),
indicadores_mensais AS (
    SELECT
        DATE_FORMAT(data_compra, '%Y-%m') AS mes,
        COUNT(*) AS total_entregas,
        SUM(
            CASE
                WHEN data_entrega <= data_prevista
                THEN 1 ELSE 0
            END
        ) AS entregas_no_prazo,
        SUM(
            CASE
                WHEN data_entrega > data_prevista
                THEN 1 ELSE 0
            END
        ) AS entregas_atrasadas,
        ROUND(
            AVG(
                TIMESTAMPDIFF(
                    HOUR,
                    data_compra,
                    data_entrega
                ) / 24.0
            ),
            2
        ) AS media_dias_entrega
    FROM base_entregas
    WHERE data_compra IS NOT NULL
      AND data_entrega IS NOT NULL
      AND data_prevista IS NOT NULL
    GROUP BY DATE_FORMAT(data_compra, '%Y-%m')
)
SELECT
    mes,
    total_entregas,
    entregas_no_prazo,
    entregas_atrasadas,
    ROUND(
        100.0 * entregas_no_prazo /
        NULLIF(total_entregas, 0),
        2
    ) AS percentual_pontualidade,
    media_dias_entrega
FROM indicadores_mensais
ORDER BY mes;
