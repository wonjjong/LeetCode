# Write your MySQL query statement below
WITH cte AS (
    SELECT 
        player_id, MIN(event_date) first_login
    FROM 
        Activity
    GROUP BY player_id
)
SELECT
    ROUND(count(a.player_id) / count(c.player_id), 2) as fraction
FROM cte c 
LEFT JOIN Activity a 
    ON c.player_id = a.player_id 
    AND a.event_date = DATE_ADD(c.first_login, INTERVAL 1 DAY)
