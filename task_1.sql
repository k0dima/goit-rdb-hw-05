SELECT 
*,
(SELECT customer_id FROM orders o WHERE o.id = od.order_id) customer_id 
FROM order_details od;