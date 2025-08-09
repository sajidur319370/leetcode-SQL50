# Write your MySQL query statement below
SELECT
     m.name
FROM 
     Employee m
LEFT JOIN 
     Employee e
ON  
     m.id = e.managerId 
WHERE 
     e.managerId 
IS NOT NULL 
GROUP BY 
       m.id
HAVING
      COUNT(e.managerId) >= 5;
