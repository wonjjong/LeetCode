# Write your MySQL query statement below
WITH cte AS (
    SELECT 
        num,
        LAG(num,1) OVER (order by id) prev_num,
        LAG(num,2) OVER (order by id) prev_prev_num
    FROM Logs 
)
SELECT 
    num 'ConsecutiveNums'
FROM cte 
WHERE 
    num = prev_num 
    AND prev_num = prev_prev_num 
GROUP BY num

