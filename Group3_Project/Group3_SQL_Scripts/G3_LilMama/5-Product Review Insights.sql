-- ============================================================
-- REQUIREMENT 5: Product Review Insights
-- Owner: Anh Vu Dinh
-- Top 3 products with the highest and lowest average ratings.
-- REVIEW now links directly to PRODUCT (PRODUCT_REVIEW was removed).
-- ============================================================

(SELECT
    'Highest' AS RANK_GROUP,
    p.PRODUCT_NAME,
    COUNT(r.REVIEW_ID) AS REVIEW_COUNT,
    ROUND(AVG(r.RATING), 2) AS AVG_RATING
FROM PRODUCT p
JOIN REVIEW r
    ON r.PRODUCT_ID = p.PRODUCT_ID
GROUP BY
    p.PRODUCT_ID,
    p.PRODUCT_NAME
ORDER BY
    AVG_RATING DESC,
    REVIEW_COUNT DESC,
    p.PRODUCT_NAME
LIMIT 3)

UNION ALL

(SELECT
    'Lowest' AS RANK_GROUP,
    p.PRODUCT_NAME,
    COUNT(r.REVIEW_ID) AS REVIEW_COUNT,
    ROUND(AVG(r.RATING), 2) AS AVG_RATING
FROM PRODUCT p
JOIN REVIEW r
    ON r.PRODUCT_ID = p.PRODUCT_ID
GROUP BY
    p.PRODUCT_ID,
    p.PRODUCT_NAME
ORDER BY
    AVG(r.RATING) ASC,
    COUNT(r.REVIEW_ID) DESC,
    p.PRODUCT_NAME
LIMIT 3);
