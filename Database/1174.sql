# Write your MySQL query statement below
SELECT ROUND( SUM(CASE WHEN order_date = customer_pref_delivery_date then 1 else 0 end) / COUNT(1) * 100  , 2) immediate_percentage
FROM Delivery 
WHERE (customer_id, order_date) in (select sub.customer_id, MIN(order_date) from Delivery sub group by sub.customer_id )
