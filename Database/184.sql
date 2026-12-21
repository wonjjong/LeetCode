# Write your MySQL query statement below
SELECT 
    d.name 'Department',
    e.name 'Employee',
    e.salary 'Salary'
FROM Employee e
INNER JOIN Department d 
    ON e.departmentId = d.id 
INNER JOIN (
    SELECT 
        MAX(ee.salary) salary,
        ee.departmentId departmentId 
    FROM Employee ee
    GROUP BY ee.departmentId 
) c 
    ON 
        e.salary = c.salary 
        AND e.departmentId = c.departmentId
