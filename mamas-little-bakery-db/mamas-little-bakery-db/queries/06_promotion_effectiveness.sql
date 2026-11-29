-- ============================================================
-- REQUIREMENT 6: Promotion Effectiveness
-- Owner: Andrew Amadasu 
-- ============================================================

SELECT
    PROMO_NAME,
    PRODUCT_NAME,
    SALES_BEFORE,
    SALES_DURING,
    ROUND(
        (SALES_DURING - SALES_BEFORE)
        / NULLIF(SALES_BEFORE, 0) * 100, -- NULLIF stops a divide-by-zero
        1
    ) AS GROWTH_RATE_PCT
FROM (
    SELECT
        pr.PROMO_ID,
        pr.PROMO_NAME,
        p.PRODUCT_NAME,
        SUM( -- The first SUM(CASE) counts units sold before the start date
            CASE
                WHEN co.ORDER_TIME < pr.PROMO_START
                THEN ol.QUANTITY
                ELSE 0
            END
        ) AS SALES_BEFORE,
        SUM( -- The second SUM(CASE)counts units sold between start and end.
            CASE
                WHEN DATE(co.ORDER_TIME)
                     BETWEEN pr.PROMO_START AND pr.PROMO_END
                THEN ol.QUANTITY
                ELSE 0
            END
        ) AS SALES_DURING
    FROM PROMOTION pr
    JOIN PRODUCT_PROMOTION pp
        ON pp.PROMO_ID = pr.PROMO_ID
    JOIN PRODUCT p
        ON p.PRODUCT_ID = pp.PRODUCT_ID
    JOIN ORDER_LINE ol
        ON ol.PRODUCT_ID = p.PRODUCT_ID
    JOIN CUSTOMER_ORDER co
        ON co.ORDER_ID = ol.ORDER_ID
    GROUP BY
        pr.PROMO_ID,
        pr.PROMO_NAME,
        p.PRODUCT_ID,
        p.PRODUCT_NAME
) AS t
ORDER BY
    PROMO_ID,
    PRODUCT_NAME;