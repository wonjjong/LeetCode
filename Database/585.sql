# Write your MySQL query statement below
SELECT  
    ROUND(SUM(tiv_2016),2) tiv_2016
FROM (
    SELECT 
        tiv_2016
    FROM Insurance i
    WHERE EXISTS ( 
        SELECT 1 
        FROM Insurance a 
        WHERE 
            a.tiv_2015 = i.tiv_2015
            AND i.pid != a.pid
    ) 
    AND (i.lat, i.lon) IN (
        select lat, lon 
        FROM Insurance 
        GROUP BY lat, lon
        HAVING COUNT(*) = 1
    )
) A

