# Write your MySQL query statement below
WITH Friends AS(
    SELECT 
      requester_id , 
      accepter_id
    FROM  
      RequestAccepted

    UNION

    SELECT 
      accepter_id,
      requester_id 
    FROM  
      RequestAccepted
),
Total AS(
    SELECT 
        requester_id AS id,
        COUNT(requester_id) AS num
    FROM
        Friends
    GROUP BY 
        requester_id
)
SELECT
    id,
    num
FROM 
    Total
WHERE
    num = (
        SELECT 
            MAX(num) 
        FROM Total
    )
;
