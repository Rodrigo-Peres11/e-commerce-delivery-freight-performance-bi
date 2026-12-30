-- ============================================================
-- PROJETO: E-COMMERCE DELIVERY & FREIGHT PERFORMANCE BI
-- ANÁLISE 04: RELAÇÃO ENTRE ATRASOS E SATISFAÇÃO DOS CLIENTES
-- BANCO DE DADOS: OLIST_ECOMMERCE_BI
-- SGBD: MYSQL
-- ============================================================


-- ============================================================
-- EXERCÍCIO 01 - NOTA MÉDIA CONFORME A PONTUALIDADE
-- ============================================================

-- Enunciado:
-- Comparar as notas médias dos pedidos entregues no prazo
-- e dos pedidos entregues com atraso.
--
-- Apresentar:
-- - Situação da entrega;
-- - Quantidade de pedidos avaliados;
-- - Nota média;
-- - Quantidade de avaliações negativas;
-- - Percentual de avaliações negativas;
-- - Quantidade de avaliações positivas;
-- - Percentual de avaliações positivas.

-- Resolução:
-- A primeira CTE classifica os pedidos conforme a pontualidade.
-- A segunda CTE calcula a nota média das avaliações por pedido.
-- A consulta principal relaciona as duas CTEs e calcula os
-- indicadores de satisfação para cada situação de entrega.

WITH entregas AS (
    SELECT
        order_id,
        CASE
            WHEN STR_TO_DATE(
                NULLIF(TRIM(order_delivered_customer_date), ''),
                '%Y-%m-%d %H:%i:%s'
            ) <= STR_TO_DATE(
                NULLIF(TRIM(order_estimated_delivery_date), ''),
                '%Y-%m-%d %H:%i:%s'
            )
            THEN 'No prazo'
            ELSE 'Atrasado'
        END AS situacao_entrega
    FROM orders
    WHERE order_status = 'delivered'
      AND STR_TO_DATE(
          NULLIF(TRIM(order_delivered_customer_date), ''),
          '%Y-%m-%d %H:%i:%s'
      ) IS NOT NULL
      AND STR_TO_DATE(
          NULLIF(TRIM(order_estimated_delivery_date), ''),
          '%Y-%m-%d %H:%i:%s'
      ) IS NOT NULL
),

avaliacoes AS (
    SELECT
        order_id,
        AVG(
            CAST(
                NULLIF(TRIM(review_score), '')
                AS DECIMAL(3,1)
            )
        ) AS nota_media
    FROM order_reviews
    WHERE CAST(
        NULLIF(TRIM(review_score), '')
        AS UNSIGNED
    ) BETWEEN 1 AND 5
    GROUP BY order_id
)

SELECT
    e.situacao_entrega,
    COUNT(*) AS pedidos_avaliados,
    ROUND(AVG(a.nota_media), 2) AS nota_media,
    SUM(
        CASE
            WHEN a.nota_media <= 2 THEN 1
            ELSE 0
        END
    ) AS avaliacoes_negativas,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN a.nota_media <= 2 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS percentual_negativas,
    SUM(
        CASE
            WHEN a.nota_media >= 4 THEN 1
            ELSE 0
        END
    ) AS avaliacoes_positivas,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN a.nota_media >= 4 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS percentual_positivas
FROM entregas AS e
INNER JOIN avaliacoes AS a
    ON e.order_id = a.order_id
GROUP BY
    e.situacao_entrega
ORDER BY
    e.situacao_entrega;


-- ============================================================
-- EXERCÍCIO 02 - DISTRIBUIÇÃO DAS AVALIAÇÕES
-- ============================================================

-- Enunciado:
-- Analisar a distribuição das avaliações dos clientes conforme
-- a situação da entrega.
--
-- Classificar as avaliações em:
-- - Negativa: nota média menor ou igual a 2;
-- - Intermediária: nota média maior que 2 e menor que 4;
-- - Positiva: nota média maior ou igual a 4.
--
-- Apresentar:
-- - Situação da entrega;
-- - Classificação da avaliação;
-- - Quantidade de pedidos;
-- - Percentual de participação em cada grupo.

-- Resolução:
-- A primeira CTE classifica os pedidos conforme a pontualidade.
-- A segunda CTE consolida as avaliações por pedido.
-- A terceira CTE relaciona as informações e classifica as notas.
-- A consulta principal agrupa os pedidos por situação e
-- classificação, calculando o percentual dentro de cada grupo.

WITH entregas AS (
    SELECT
        order_id,
        CASE
            WHEN STR_TO_DATE(
                NULLIF(TRIM(order_delivered_customer_date), ''),
                '%Y-%m-%d %H:%i:%s'
            ) <= STR_TO_DATE(
                NULLIF(TRIM(order_estimated_delivery_date), ''),
                '%Y-%m-%d %H:%i:%s'
            )
            THEN 'No prazo'
            ELSE 'Atrasado'
        END AS situacao_entrega
    FROM orders
    WHERE order_status = 'delivered'
      AND STR_TO_DATE(
          NULLIF(TRIM(order_delivered_customer_date), ''),
          '%Y-%m-%d %H:%i:%s'
      ) IS NOT NULL
      AND STR_TO_DATE(
          NULLIF(TRIM(order_estimated_delivery_date), ''),
          '%Y-%m-%d %H:%i:%s'
      ) IS NOT NULL
),

avaliacoes AS (
    SELECT
        order_id,
        AVG(
            CAST(
                NULLIF(TRIM(review_score), '')
                AS DECIMAL(3,1)
            )
        ) AS nota_media
    FROM order_reviews
    WHERE CAST(
        NULLIF(TRIM(review_score), '')
        AS UNSIGNED
    ) BETWEEN 1 AND 5
    GROUP BY order_id
),

base AS (
    SELECT
        e.order_id,
        e.situacao_entrega,
        a.nota_media,
        CASE
            WHEN a.nota_media <= 2
                THEN 'Negativa'
            WHEN a.nota_media < 4
                THEN 'Intermediaria'
            ELSE 'Positiva'
        END AS classificacao_avaliacao
    FROM entregas AS e
    INNER JOIN avaliacoes AS a
        ON e.order_id = a.order_id
),

distribuicao AS (
    SELECT
        situacao_entrega,
        classificacao_avaliacao,
        COUNT(*) AS quantidade_pedidos
    FROM base
    GROUP BY
        situacao_entrega,
        classificacao_avaliacao
)

SELECT
    situacao_entrega,
    classificacao_avaliacao,
    quantidade_pedidos,
    ROUND(
        100.0 * quantidade_pedidos /
        SUM(quantidade_pedidos) OVER (
            PARTITION BY situacao_entrega
        ),
        2
    ) AS percentual
FROM distribuicao
ORDER BY
    situacao_entrega,
    classificacao_avaliacao;


-- ============================================================
-- EXERCÍCIO 03 - DURAÇÃO DO ATRASO E SATISFAÇÃO
-- ============================================================

-- Enunciado:
-- Avaliar a relação entre a duração dos atrasos e a satisfação
-- dos clientes.
--
-- Classificar os pedidos atrasados nas seguintes faixas:
-- - Até 3 dias;
-- - De 4 a 7 dias;
-- - De 8 a 15 dias;
-- - Mais de 15 dias.
--
-- Apresentar:
-- - Faixa de atraso;
-- - Quantidade de pedidos;
-- - Nota média;
-- - Quantidade de avaliações negativas;
-- - Percentual de avaliações negativas.

-- Resolução:
-- A primeira CTE calcula a duração dos atrasos em dias,
-- considerando também frações de dia.
-- A segunda CTE calcula a nota média das avaliações por pedido.
-- A terceira CTE relaciona as informações e classifica os
-- pedidos conforme a duração do atraso.
-- A consulta principal calcula os indicadores de satisfação
-- para cada faixa de atraso.

WITH entregas AS (
    SELECT
        order_id,
        TIMESTAMPDIFF(
            SECOND,
            STR_TO_DATE(
                NULLIF(TRIM(order_estimated_delivery_date), ''),
                '%Y-%m-%d %H:%i:%s'
            ),
            STR_TO_DATE(
                NULLIF(TRIM(order_delivered_customer_date), ''),
                '%Y-%m-%d %H:%i:%s'
            )
        ) / 86400.0 AS dias_atraso
    FROM orders
    WHERE order_status = 'delivered'
      AND STR_TO_DATE(
          NULLIF(TRIM(order_delivered_customer_date), ''),
          '%Y-%m-%d %H:%i:%s'
      ) IS NOT NULL
      AND STR_TO_DATE(
          NULLIF(TRIM(order_estimated_delivery_date), ''),
          '%Y-%m-%d %H:%i:%s'
      ) IS NOT NULL
),

avaliacoes AS (
    SELECT
        order_id,
        AVG(
            CAST(
                NULLIF(TRIM(review_score), '')
                AS DECIMAL(3,1)
            )
        ) AS nota_media
    FROM order_reviews
    WHERE CAST(
        NULLIF(TRIM(review_score), '')
        AS UNSIGNED
    ) BETWEEN 1 AND 5
    GROUP BY order_id
),

base AS (
    SELECT
        e.order_id,
        e.dias_atraso,
        a.nota_media,
        CASE
            WHEN e.dias_atraso <= 3
                THEN '01 - Até 3 dias'
            WHEN e.dias_atraso <= 7
                THEN '02 - De 4 a 7 dias'
            WHEN e.dias_atraso <= 15
                THEN '03 - De 8 a 15 dias'
            ELSE '04 - Mais de 15 dias'
        END AS faixa_atraso
    FROM entregas AS e
    INNER JOIN avaliacoes AS a
        ON e.order_id = a.order_id
    WHERE e.dias_atraso > 0
)

SELECT
    faixa_atraso,
    COUNT(*) AS quantidade_pedidos,
    ROUND(AVG(nota_media), 2) AS nota_media,
    SUM(
        CASE
            WHEN nota_media <= 2 THEN 1
            ELSE 0
        END
    ) AS avaliacoes_negativas,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN nota_media <= 2 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS percentual_negativas
FROM base
GROUP BY
    faixa_atraso
ORDER BY
    faixa_atraso;


-- ============================================================
-- FIM DA ANÁLISE 04
-- ============================================================