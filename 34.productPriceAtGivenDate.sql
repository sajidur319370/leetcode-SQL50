# Write your MySQL query statement below

WITH Diff1 AS(
    SELECT 
          * , 
          DATEDIFF(2019-08-16,change_date) AS diff
    FROM 
          Products 
    ORDER BY
           product_id
),
Diff2 AS(
    SELECT 
          product_id,
          MIN(diff) AS min_diff
    FROM 
          Diff1
    WHERE 
          diff >= 0 
    GROUP BY 
         product_id
)
SELECT  
      Diff1.product_id,
      IF(Diff1.diff = Diff2.min_diff,new_price,10) 
      AS price  
FROM 
      Diff1
LEFT JOIN 
      Diff2
ON 
      Diff1.product_id = Diff2.product_id
WHERE 
      Diff1.diff = Diff2.min_diff 
      OR 
      Diff2.min_diff IS NULL
GROUP BY 
      Diff1.product_id;
