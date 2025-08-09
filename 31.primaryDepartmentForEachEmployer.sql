# Write your MySQL query statement below
    
       
SELECT 
     n.employee_id , 
     n.department_id
FROM 
     Employee n 
LEFT JOIN 
        (
        SELECT 
             employee_id, primary_flag
        FROM 
             Employee 
        WHERE 
             primary_flag = Y
        ) p
ON
     n.employee_id = p.employee_id 
WHERE
     n.primary_flag = p.primary_flag
OR   p.primary_flag IS NULL;
