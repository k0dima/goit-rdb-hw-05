SELECT
  sub.order_id,
  AVG(sub.quantity) AS avg_quantity
FROM (
  SELECT
    od.order_id,
    od.quantity
  FROM order_details AS od
  WHERE od.quantity > 10
) AS sub
GROUP BY sub.order_id;
