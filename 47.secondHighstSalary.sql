# Write your MySQL query statement below
WITH RankedSalary AS(
    SELECT 
       *,
       DENSE_RANK()  OVER(ORDER BY salary DESC) AS ranked 
    FROM 
       Employee
)
SELECT
    (
    SELECT 
        salary  
    FROM 
        RankedSalary 
     WHERE 
        ranked = 2 
    LIMIT 1
    ) 
AS  SecondHighestSalary;
