# Write your MySQL query statement below
SELECT t.person_name
FROM (
    SELECT 
        person_name,
        (select sum(weight) from Queue s where s.turn <= q.turn) total_weight 
    FROM Queue q
    ORDER BY q.turn
) t
WHERE  
    t.total_weight <= 1000
ORDER BY t.total_weight DESC 
LIMIT 1 
