-- ============================================================
-- REQUIREMENT 12: Peak Sales Hours
-- Owner: Shreyas Sonti
-- ============================================================

SELECT
    CONCAT(
        FLOOR(HOUR(ORDER_TIME) / 2) * 2,
        ':00 - ',
        FLOOR(HOUR(ORDER_TIME) / 2) * 2 + 2,
        ':00'
    ) AS Time_Range,
    COUNT(*) AS Order_Count
FROM CUSTOMER_ORDER
GROUP BY
    Time_Range
ORDER BY
    Order_Count DESC;
