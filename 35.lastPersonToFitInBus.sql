# Write your MySQL query statement below

WITH Cummulative AS (
      SELECT 
      person_id,
      person_name,
      weight,
      turn,
      SUM(weight) OVER 
            (ORDER BY 
                  turn 
            ROWS BETWEEN 
                 UNBOUNDED PRECEDING 
            AND 
                 CURRENT 
            ROW 
            ) 
            AS  
            cummulative_weight
       FROM Queue
),
Diff AS (
    SELECT 
          person_id,
          person_name,
          cummulative_weight,
          1000 - cummulative_weight AS diff_weight
    FROM 
          Cummulative
    WHERE 
          cummulative_weight <= 1000
)
SELECT 
      person_name 
FROM   
      Diff
WHERE
    Diff.diff_weight = (
          SELECT 
              MIN(diff_weight)
          FROM Diff 
    );





