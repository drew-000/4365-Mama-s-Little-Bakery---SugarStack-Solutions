USE 4365project;
-- ============================================================
-- REQUIREMENT 1: Customer Loyalty Analysis
-- Owner: Aaron Tom
-- ============================================================
SELECT
    c.CUSTOMER_ID,
    c.CUST_FNAME,
    c.CUST_LNAME,
    c.CUST_EMAIL,
    c.CUST_PHONE,
    COUNT(o.ORDER_ID) AS TOTAL_PURCHASES
FROM CUSTOMER c
JOIN CUSTOMER_ORDER o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID
WHERE c.LOYALTY_ID IS NULL
GROUP BY
    c.CUSTOMER_ID,
    c.CUST_FNAME,
    c.CUST_LNAME,
    c.CUST_EMAIL,
    c.CUST_PHONE
HAVING COUNT(o.ORDER_ID) > 5
ORDER BY TOTAL_PURCHASES DESC;
