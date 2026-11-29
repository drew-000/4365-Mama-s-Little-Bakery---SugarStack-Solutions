-- ============================================================
-- REQUIREMENT 8: Nutrition and Allergy Compliance 
-- Owner: Carlos Vargas
-- ============================================================

SELECT p.PRODUCT_NAME,
'Nutritional information' AS MISSING_INFO_TYPE, -- fixed label
'No nutrition record' AS MISSING_DETAIL
FROM PRODUCT p
LEFT JOIN NUTRITION_INFORMATION n -- keep products with no match
ON n.PRODUCT_ID = p.PRODUCT_ID -- FK -> PK
WHERE p.PRODUCT_ACTIVITY = TRUE -- current menu only
AND n.NUTRITION_ID IS NULL -- NULL = no record found
 
UNION ALL -- stack next part's rows below
 
-- Part B: nutrition record exists but has blank fields
SELECT p.PRODUCT_NAME,
'Nutritional information',
CONCAT('Blank fields: ', CONCAT_WS(', ', -- joins names, skips NULLs
IF(n.SERVING_SIZE IS NULL, 'Serving size', NULL), -- name if blank
IF(n.CALORIES IS NULL, 'Calories', NULL),
IF(n.TOTAL_FAT_G IS NULL, 'Total fat', NULL),
IF(n.SATURATED_FAT_G IS NULL, 'Saturated fat', NULL),
IF(n.SODIUM_MG IS NULL, 'Sodium', NULL),
IF(n.TOTAL_CARBS_G IS NULL, 'Total carbs', NULL),
IF(n.SUGARS_G IS NULL, 'Sugars', NULL),
IF(n.PROTEIN_G IS NULL, 'Protein', NULL)))
FROM PRODUCT p
JOIN NUTRITION_INFORMATION n -- only products WITH a record
ON n.PRODUCT_ID = p.PRODUCT_ID
WHERE p.PRODUCT_ACTIVITY = TRUE
AND (n.SERVING_SIZE IS NULL OR n.CALORIES IS NULL OR n.TOTAL_FAT_G IS NULL
OR n.SATURATED_FAT_G IS NULL OR n.SODIUM_MG IS NULL OR n.TOTAL_CARBS_G IS NULL
OR n.SUGARS_G IS NULL OR n.PROTEIN_G IS NULL) -- at least one blank
 
UNION ALL
 
-- Part C: product has no allergy record
SELECT p.PRODUCT_NAME,
'Allergy information',
'No allergy record'
FROM PRODUCT p
LEFT JOIN ALLERGY_INFORMATION a
ON a.PRODUCT_ID = p.PRODUCT_ID
WHERE p.PRODUCT_ACTIVITY = TRUE
AND a.ALLERGY_INFO_ID IS NULL
 
UNION ALL
 
-- Part D: allergens not indicated (NULL = unknown is flagged; FALSE = confirmed free is not)
SELECT p.PRODUCT_NAME,
'Allergy information',
CONCAT('Not indicated: ', CONCAT_WS(', ',
IF(a.DAIRY IS NULL, 'Dairy', NULL),
IF(a.EGGS IS NULL, 'Eggs', NULL),
IF(a.FISH IS NULL, 'Fish', NULL),
IF(a.SHELLFISH IS NULL, 'Shellfish', NULL),
IF(a.SOY IS NULL, 'Soy', NULL),
IF(a.SESAME IS NULL, 'Sesame', NULL),
IF(a.WHEAT IS NULL, 'Wheat', NULL),
IF(a.PEANUTS IS NULL, 'Peanuts', NULL),
IF(a.TREE_NUTS IS NULL, 'Tree nuts', NULL)))
FROM PRODUCT p
JOIN ALLERGY_INFORMATION a
ON a.PRODUCT_ID = p.PRODUCT_ID
WHERE p.PRODUCT_ACTIVITY = TRUE
AND (a.DAIRY IS NULL OR a.EGGS IS NULL OR a.FISH IS NULL OR a.SHELLFISH IS NULL
OR a.SOY IS NULL OR a.SESAME IS NULL OR a.WHEAT IS NULL
OR a.PEANUTS IS NULL OR a.TREE_NUTS IS NULL)
 
ORDER BY PRODUCT_NAME, MISSING_INFO_TYPE; -- sorts the combined result