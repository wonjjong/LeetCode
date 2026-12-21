# Write your MySQL query statement below
SELECT name 
FROM Employee e
WHERE 
    id IN (
        select sub1.managerId 
        FROM Employee sub1 
        # WHERE sub1.managerId = e.id -- 상관 쿼리로 인하여 성능이 훨씬 안좋음 
        GROUP bY sub1.managerId
        HAVING count(1) >= 5
    )
