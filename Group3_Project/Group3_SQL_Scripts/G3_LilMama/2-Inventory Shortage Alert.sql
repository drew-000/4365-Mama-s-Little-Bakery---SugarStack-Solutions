USE 4365project;
-- ============================================================
-- REQUIREMENT 2: Inventory Shortage Alert
-- Owner: Aaron Tom
-- ============================================================

SELECT
    i.INGREDIENT_ID,
    ing.INGREDIENT_NAME,
    i.CURRENT_STOCK,
    i.MIN_STOCK
FROM INVENTORY i
JOIN INGREDIENT ing
    ON i.INGREDIENT_ID = ing.INGREDIENT_ID
WHERE i.CURRENT_STOCK < i.MIN_STOCK
ORDER BY i.CURRENT_STOCK ASC;
