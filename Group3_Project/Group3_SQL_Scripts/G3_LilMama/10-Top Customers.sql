-- ============================================================
-- REQUIREMENT 10: Top Customers
-- Owner: Carlos Vargas
-- ============================================================

SELECT SPENDING_RANK, CUSTOMER_NAME, TOTAL_SPENDING
FROM (
-- total and rank for each customer
SELECT CONCAT(c.CUST_FNAME, ' ', c.CUST_LNAME) AS CUSTOMER_NAME,
SUM(ol.QUANTITY * ol.UNIT_PRICE) AS TOTAL_SPENDING,
RANK() OVER (ORDER BY SUM(ol.QUANTITY * ol.UNIT_PRICE) DESC)
AS SPENDING_RANK -- ties share a rank
FROM CUSTOMER c
JOIN CUSTOMER_ORDER co ON co.CUSTOMER_ID = c.CUSTOMER_ID -- walk-ins drop out
JOIN ORDER_LINE ol ON ol.ORDER_ID = co.ORDER_ID
WHERE co.ORDER_TIME >= CURDATE() - INTERVAL 1 YEAR -- past 12 months
AND co.ORDER_STATUS <> 'Cancelled'
GROUP BY c.CUSTOMER_ID, c.CUST_FNAME, c.CUST_LNAME -- by ID: same names stay separate
) ranked
WHERE SPENDING_RANK <= 5 -- top 5 (ties for 5th all shown)
ORDER BY SPENDING_RANK, CUSTOMER_NAME;
