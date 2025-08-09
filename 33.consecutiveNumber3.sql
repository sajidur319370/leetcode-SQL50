WITH ranked AS (
  SELECT *,
         ROW_NUMBER() OVER () AS rn
  FROM logs
),
grouped AS (
  SELECT *,
         rn - ROW_NUMBER() OVER (PARTITION BY num ORDER BY rn) AS grp
  FROM ranked
)
SELECT DISTINCT num AS  ConsecutiveNums
/*, COUNT(*) AS count, MIN(id) AS start_id, MAX(id) AS end_id */
FROM grouped
GROUP BY num, grp
HAVING COUNT(*) >= 3;
