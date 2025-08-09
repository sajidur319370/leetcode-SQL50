# Write your MySQL query statement below
SELECT 
     ROUND(
          SUM(
              IF(DATEDIFF(A.event_date,F.first_login_date)=1,1,0)
             )/COUNT(DISTINCT A.player_id), 2
           )
           AS fraction
FROM 
     Activity  A
LEFT JOIN
         (SELECT 
                 player_id ,
                 MIN( event_date)
                 AS first_login_date
         FROM 
                 Activity
         GROUP BY 
                player_id)  F
ON
     A.player_id = F.player_id;
