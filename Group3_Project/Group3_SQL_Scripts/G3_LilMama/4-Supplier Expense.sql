-- ============================================================
-- REQUIREMENT 4: Supplier Expense 
-- Owner: Anh Vu Dinh
-- ============================================================

SELECT 
    s.SUPPLIER_ID,
    s.COMPANY_NAME,
    ex.CATEGORY,
    COUNT(ex.EXPENSE_ID) AS TOTAL_PURCHASES,
    SUM(ex.AMOUNT) AS TOTAL_SPENT
FROM SUPPLIER s
JOIN EXPENSE ex 
    ON s.SUPPLIER_ID = ex.SUPPLIER_ID
WHERE ex.EXPENSE_DATE >= '2026-01-01'
GROUP BY 
    s.SUPPLIER_ID, 
    s.COMPANY_NAME, 
    ex.CATEGORY
ORDER BY 
    TOTAL_SPENT DESC;