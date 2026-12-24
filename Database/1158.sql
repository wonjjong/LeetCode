# Write your MySQL query statement below
SELECT
    Users.user_id buyer_id,
    Users.join_date,
    count(Orders.order_id) orders_in_2019
FROM Users
LEFT JOIN Orders 
    ON Users.user_id = Orders.buyer_id
    AND YEAR(Orders.order_date) = 2019
group by Users.user_id
