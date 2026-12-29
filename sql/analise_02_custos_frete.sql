-- Projeto: E-commerce Delivery & Freight Performance BI
-- Análise 02: Custos de Frete
-- Banco: olist_ecommerce_bi
--
-- Tabelas utilizadas: order_items, orders e customer.
-- price e freight_value foram importados como TEXT e são convertidos
-- durante as consultas. Os valores são consolidados por pedido antes
-- dos relacionamentos geográficos para evitar duplicidade.

-- =========================================================
-- 1. CONSOLIDAÇÃO DOS VALORES POR PEDIDO
-- =========================================================

WITH frete_por_pedido AS (
    SELECT
        order_id,
        COUNT(*) AS quantidade_itens,
        ROUND(SUM(CAST(NULLIF(TRIM(price), '') AS DECIMAL(10,2))), 2)
            AS valor_total_produtos,
        ROUND(SUM(CAST(NULLIF(TRIM(freight_value), '') AS DECIMAL(10,2))), 2)
            AS valor_total_frete
    FROM order_items
    GROUP BY order_id
)
SELECT *
FROM frete_por_pedido
ORDER BY valor_total_frete DESC;


-- =========================================================
-- 2. INDICADORES GERAIS DE CUSTOS DE FRETE
-- =========================================================

WITH frete_por_pedido AS (
    SELECT
        order_id,
        COUNT(*) AS quantidade_itens,
        SUM(CAST(NULLIF(TRIM(price), '') AS DECIMAL(10,2)))
            AS valor_total_produtos,
        SUM(CAST(NULLIF(TRIM(freight_value), '') AS DECIMAL(10,2)))
            AS valor_total_frete
    FROM order_items
    GROUP BY order_id
)
SELECT
    COUNT(*) AS total_pedidos,
    SUM(quantidade_itens) AS total_itens,
    ROUND(SUM(valor_total_produtos), 2) AS faturamento_produtos,
    ROUND(SUM(valor_total_frete), 2) AS custo_total_frete,
    ROUND(AVG(valor_total_frete), 2) AS frete_medio_por_pedido,
    ROUND(
        SUM(valor_total_frete) /
        NULLIF(SUM(valor_total_produtos), 0) * 100,
        2
    ) AS percentual_frete_sobre_produtos
FROM frete_por_pedido;


-- =========================================================
-- 3. INDICADORES DE FRETE POR ESTADO
-- =========================================================

WITH frete_por_pedido AS (
    SELECT
        order_id,
        SUM(CAST(NULLIF(TRIM(price), '') AS DECIMAL(10,2)))
            AS valor_total_produtos,
        SUM(CAST(NULLIF(TRIM(freight_value), '') AS DECIMAL(10,2)))
            AS valor_total_frete
    FROM order_items
    GROUP BY order_id
),
base_geografica AS (
    SELECT
        o.order_id,
        c.customer_state,
        f.valor_total_produtos,
        f.valor_total_frete
    FROM orders o
    INNER JOIN customer c
        ON o.customer_id = c.customer_id
    INNER JOIN frete_por_pedido f
        ON o.order_id = f.order_id
)
SELECT
    customer_state AS estado,
    COUNT(*) AS total_pedidos,
    ROUND(SUM(valor_total_produtos), 2) AS valor_total_produtos,
    ROUND(SUM(valor_total_frete), 2) AS custo_total_frete,
    ROUND(AVG(valor_total_frete), 2) AS frete_medio_por_pedido,
    ROUND(
        SUM(valor_total_frete) /
        NULLIF(SUM(valor_total_produtos), 0) * 100,
        2
    ) AS percentual_frete_sobre_produtos
FROM base_geografica
GROUP BY customer_state
ORDER BY frete_medio_por_pedido DESC;


-- =========================================================
-- 4. INDICADORES DE FRETE POR MACRORREGIÃO
-- =========================================================

WITH frete_por_pedido AS (
    SELECT
        order_id,
        SUM(CAST(NULLIF(TRIM(price), '') AS DECIMAL(10,2)))
            AS valor_total_produtos,
        SUM(CAST(NULLIF(TRIM(freight_value), '') AS DECIMAL(10,2)))
            AS valor_total_frete
    FROM order_items
    GROUP BY order_id
),
base_geografica AS (
    SELECT
        o.order_id,
        c.customer_state,
        CASE
            WHEN c.customer_state IN ('AC', 'AP', 'AM', 'PA', 'RO', 'RR', 'TO')
                THEN 'Norte'
            WHEN c.customer_state IN ('AL', 'BA', 'CE', 'MA', 'PB', 'PE', 'PI', 'RN', 'SE')
                THEN 'Nordeste'
            WHEN c.customer_state IN ('DF', 'GO', 'MT', 'MS')
                THEN 'Centro-Oeste'
            WHEN c.customer_state IN ('ES', 'MG', 'RJ', 'SP')
                THEN 'Sudeste'
            WHEN c.customer_state IN ('PR', 'RS', 'SC')
                THEN 'Sul'
        END AS regiao,
        f.valor_total_produtos,
        f.valor_total_frete
    FROM orders o
    INNER JOIN customer c
        ON o.customer_id = c.customer_id
    INNER JOIN frete_por_pedido f
        ON o.order_id = f.order_id
)
SELECT
    regiao,
    COUNT(*) AS total_pedidos,
    ROUND(SUM(valor_total_produtos), 2) AS valor_total_produtos,
    ROUND(SUM(valor_total_frete), 2) AS custo_total_frete,
    ROUND(AVG(valor_total_frete), 2) AS frete_medio_por_pedido,
    ROUND(
        SUM(valor_total_frete) /
        NULLIF(SUM(valor_total_produtos), 0) * 100,
        2
    ) AS percentual_frete_sobre_produtos
FROM base_geografica
GROUP BY regiao
ORDER BY frete_medio_por_pedido DESC;
