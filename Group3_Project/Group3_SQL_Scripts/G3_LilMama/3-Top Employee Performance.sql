-- ============================================================
-- REQUIREMENT 3: Top Employee Performance
-- Owner: Anh Vu Dinh
-- ============================================================

SELECT
    e.EMPLOYEE_ID,
    e.EMPLOYEE_FNAME,
    e.EMPLOYEE_LNAME,
    r.TITLE,
    COUNT(oa.ASSIGNMENT_ID) AS COMPLETED_ASSIGNMENTS
FROM EMPLOYEE e
JOIN ROLE r
    ON e.ROLE_ID = r.ROLE_ID
JOIN ORDER_ASSIGNMENT oa
    ON e.EMPLOYEE_ID = oa.EMPLOYEE_ID
WHERE oa.COMPLETED_TIME IS NOT NULL
  AND oa.ASSIGNED_TIME >= '2026-01-01'
GROUP BY
    e.EMPLOYEE_ID,
    e.EMPLOYEE_FNAME,   
    e.EMPLOYEE_LNAME,
    r.TITLE
ORDER BY
    COMPLETED_ASSIGNMENTS DESC;
