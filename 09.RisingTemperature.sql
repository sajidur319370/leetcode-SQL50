# Write your MySQL query statement below
SELECT W1.id FROM WEATHER AS W1 JOIN WEATHER AS W2
ON DATEDIFF(W1.recordDate,W2.recordDate) = 1
WHERE W1.temperature > W2.temperature;