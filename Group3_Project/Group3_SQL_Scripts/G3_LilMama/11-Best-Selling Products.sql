-- ============================================================
-- REQUIREMENT 11: Best-Selling Products
-- Owner: Shreyas Sonti
-- ============================================================

SELECT
    p.PRODUCT_NAME,
    SUM(ol.QUANTITY) AS Total_Sold
FROM PRODUCT p
JOIN ORDER_LINE ol
    ON p.PRODUCT_ID = ol.PRODUCT_ID
JOIN CUSTOMER_ORDER o
    ON ol.ORDER_ID = o.ORDER_ID
WHERE o.ORDER_STATUS = 'Completed'
  AND o.ORDER_TIME >= DATE_FORMAT(CURDATE() - INTERVAL 1 MONTH, '%Y-%m-01')
  AND o.ORDER_TIME < DATE_FORMAT(CURDATE(), '%Y-%m-01')
GROUP BY
    p.PRODUCT_ID,
    p.PRODUCT_NAME
ORDER BY
    Total_Sold DESC
LIMIT 5;