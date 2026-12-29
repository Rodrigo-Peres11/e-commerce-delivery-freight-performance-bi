-- ============================================================
-- PROJETO: E-COMMERCE DELIVERY & FREIGHT PERFORMANCE BI
-- ANALISE 03: DESEMPENHO GEOGRAFICO DAS ENTREGAS
-- FERRAMENTA: MYSQL WORKBENCH
-- BANCO: olist_ecommerce_bi
--
-- OBJETIVO:
-- Avaliar o desempenho das entregas por estado e macrorregiao,
-- considerando pontualidade, atrasos e tempo de entrega.
--
-- TABELAS:
-- orders
-- customer
--
-- ============================================================


-- ============================================================
-- EXERCICIO 01: DESEMPENHO DAS ENTREGAS POR ESTADO
-- ============================================================

WITH base_entregas AS (
    SELECT
        o.order_id,
        c.customer_state AS estado,

        STR_TO_DATE(
            NULLIF(TRIM(o.order_purchase_timestamp), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_compra,

        STR_TO_DATE(
            NULLIF(TRIM(o.order_delivered_customer_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_entrega,

        STR_TO_DATE(
            NULLIF(TRIM(o.order_estimated_delivery_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_prevista

    FROM orders o

    INNER JOIN customer c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'delivered'
),

indicadores_estado AS (
    SELECT
        estado,

        COUNT(*) AS total_pedidos,

        SUM(
            CASE
                WHEN data_entrega IS NOT NULL
                 AND data_prevista IS NOT NULL
                THEN 1 ELSE 0
            END
        ) AS pedidos_com_datas_validas,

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
        ) AS tempo_medio_entrega_dias,

        ROUND(
            AVG(
                CASE
                    WHEN data_entrega > data_prevista
                    THEN TIMESTAMPDIFF(
                        HOUR,
                        data_prevista,
                        data_entrega
                    ) / 24.0
                END
            ),
            2
        ) AS atraso_medio_dias

    FROM base_entregas
    GROUP BY estado
)

SELECT
    estado,
    total_pedidos,
    pedidos_com_datas_validas,
    entregas_no_prazo,
    entregas_atrasadas,

    ROUND(
        100.0 * entregas_no_prazo /
        NULLIF(pedidos_com_datas_validas, 0),
        2
    ) AS percentual_no_prazo,

    ROUND(
        100.0 * entregas_atrasadas /
        NULLIF(pedidos_com_datas_validas, 0),
        2
    ) AS percentual_atrasadas,

    tempo_medio_entrega_dias,
    atraso_medio_dias

FROM indicadores_estado

ORDER BY percentual_no_prazo ASC;


-- ============================================================
-- EXERCICIO 02: DESEMPENHO DAS ENTREGAS POR MACRORREGIAO
-- ============================================================

WITH base_entregas AS (
    SELECT
        o.order_id,
        c.customer_state AS estado,

        STR_TO_DATE(
            NULLIF(TRIM(o.order_purchase_timestamp), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_compra,

        STR_TO_DATE(
            NULLIF(TRIM(o.order_delivered_customer_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_entrega,

        STR_TO_DATE(
            NULLIF(TRIM(o.order_estimated_delivery_date), ''),
            '%Y-%m-%d %H:%i:%s'
        ) AS data_prevista

    FROM orders o

    INNER JOIN customer c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'delivered'
),

base_regional AS (
    SELECT
        CASE
            WHEN estado IN ('AC', 'AP', 'AM', 'PA', 'RO', 'RR', 'TO')
                THEN 'Norte'

            WHEN estado IN ('AL', 'BA', 'CE', 'MA', 'PB', 'PE', 'PI', 'RN', 'SE')
                THEN 'Nordeste'

            WHEN estado IN ('DF', 'GO', 'MT', 'MS')
                THEN 'Centro-Oeste'

            WHEN estado IN ('ES', 'MG', 'RJ', 'SP')
                THEN 'Sudeste'

            WHEN estado IN ('PR', 'RS', 'SC')
                THEN 'Sul'
        END AS regiao,

        order_id,
        data_compra,
        data_entrega,
        data_prevista

    FROM base_entregas
),

indicadores_regionais AS (
    SELECT
        regiao,

        COUNT(*) AS total_pedidos,

        SUM(
            CASE
                WHEN data_entrega IS NOT NULL
                 AND data_prevista IS NOT NULL
                THEN 1 ELSE 0
            END
        ) AS pedidos_com_datas_validas,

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
        ) AS tempo_medio_entrega_dias,

        ROUND(
            AVG(
                CASE
                    WHEN data_entrega > data_prevista
                    THEN TIMESTAMPDIFF(
                        HOUR,
                        data_prevista,
                        data_entrega
                    ) / 24.0
                END
            ),
            2
        ) AS atraso_medio_dias

    FROM base_regional
    GROUP BY regiao
)

SELECT
    regiao,
    total_pedidos,
    pedidos_com_datas_validas,
    entregas_no_prazo,
    entregas_atrasadas,

    ROUND(
        100.0 * entregas_no_prazo /
        NULLIF(pedidos_com_datas_validas, 0),
        2
    ) AS percentual_no_prazo,

    ROUND(
        100.0 * entregas_atrasadas /
        NULLIF(pedidos_com_datas_validas, 0),
        2
    ) AS percentual_atrasadas,

    tempo_medio_entrega_dias,
    atraso_medio_dias

FROM indicadores_regionais

ORDER BY percentual_no_prazo ASC;


-- ============================================================
-- FIM DA ANALISE 03
-- ============================================================