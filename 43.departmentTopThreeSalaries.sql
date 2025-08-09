# Write your MySQL query statement below
WITH RankedSalary AS(
    SELECT  
        e.id,
        e.name AS employee_name,
        e.salary,
        e.departmentId,
        d.name AS department_name,
        DENSE_RANK() OVER (
            PARTITION BY 
                e.departmentId 
            ORDER BY 
                e.salary DESC) 
            AS  rank_salary
    FROM 
        Employee e
    JOIN
        Department d
    ON e.departmentId = d.id
)
SELECT 
    department_name AS Department,
    employee_name AS Employee ,
    salary AS Salary
FROM 
    RankedSalary
WHERE
    rank_salary <=3

