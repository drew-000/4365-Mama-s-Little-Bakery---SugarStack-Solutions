-- ============================================================
-- REQUIREMENT 7: Catering Revenue
-- Owner: Andrew Amadasu 
-- ============================================================

SELECT
    e.EVENT_TYPE,
    COUNT(c.CATERING_ID) AS NUMBER_OF_ORDERS, -- COUNT gives the number of orders
    SUM(i.INVOICE_TOTAL) AS TOTAL_REVENUE -- SUM gives the revenue
FROM EVENT e
JOIN CATERING c -- Join EVENT to CATERING to get each order's event type
    ON c.EVENT_ID = e.EVENT_ID 
JOIN INVOICE i -- then to INVOICE to get the amount.
    ON i.CATERING_ID = c.CATERING_ID
GROUP BY -- GROUP BY makes one row per event type
    e.EVENT_TYPE
ORDER BY
    TOTAL_REVENUE DESC;
    -- Supplier invoices have no CATERING_ID, so they never join in and don't inflate revenue