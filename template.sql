-- ============================================================================
-- Problem: [Problem Title]
-- Platform: [Platform Name (e.g., LeetCode, HackerRank, DataLemur)]
-- Difficulty: [Easy / Medium / Hard]
-- Concepts Used: [e.g., Window Functions, CTEs, Joins, GROUP BY]
-- Date: [YYYY-MM-DD]
-- ============================================================================

-- Solution:
-- ----------------------------------------------------------------------------

SELECT 
    column_name,
    COUNT(column_name) AS total_count
FROM 
    table_name
WHERE 
    condition
GROUP BY 
    column_name
ORDER BY 
    total_count DESC;
