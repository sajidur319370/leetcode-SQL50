# Write your MySQL query statement below
(WITH user_count_rating AS(
    SELECT 
    user_id, 
    COUNT(user_id) AS user_count
    FROM MovieRating
    GROUP BY user_id
),
user_max_count AS(
    SELECT MAX(user_count)  AS max_count
    FROM user_count_rating
)
SELECT s.name AS results
FROM MovieRating U
JOIN user_count_rating G ON G.user_id = U.user_id
JOIN user_max_count M ON  M.max_count = G.user_count
JOIN Users s ON s.user_id = U.user_id
ORDER BY s.name ASC
LIMIT 1)

UNION ALL 

(WITH movie_avg_rating AS(
    SELECT 
    movie_id, 
    AVG(rating) AS movie_avg FROM MovieRating
    WHERE created_at BETWEEN '2020-02-01' AND '2020-02-28'
    GROUP BY movie_id
),
movie_max_avg_rating AS (
    SELECT MAX(movie_avg) AS max_avg
    FROM movie_avg_rating
)
SELECT e.title AS results
FROM MovieRating T
JOIN movie_avg_rating A ON A.movie_id = T.movie_id
JOIN movie_max_avg_rating M ON M.max_avg = A.movie_avg
JOIN Movies e ON e.movie_id = T.movie_id
ORDER BY e.title
LIMIT 1)


