# Write your MySQL query statement below
WITH Desired AS (
    SELECT 'Low Salary' as category
    UNION ALL
    SELECT 'Average Salary' as category
    UNION ALL
    SELECT 'High Salary' as category
    
),
Original AS
(
    SELECT 
        *,
        CASE 
        WHEN income < 20000 THEN 'Low Salary'
        WHEN income BETWEEN 20000 AND 50000 THEN 'Average Salary'
        ELSE 'High Salary' END 
        AS category 
    FROM 
        Accounts a
)
SELECT 
    d.category,
    COUNT(o.category) AS accounts_count
FROM 
    Desired d LEFT JOIN Original o
ON 
    d.category = o.category
GROUP BY 
    d.category


