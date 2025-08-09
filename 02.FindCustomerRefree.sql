# Write your MySQL query statement below
SELECT name FROM Customer WHERE NOT Customer.referee_id = 2 or Customer.referee_id IS NULL ;