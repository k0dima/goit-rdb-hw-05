WITH temp AS (
  SELECT
	od.order_id,
	od.quantity
  FROM order_details AS od
  WHERE od.quantity > 10
)

SELECT
  temp.order_id,
  AVG(temp.quantity) AS avg_quantity
FROM temp
GROUP BY temp.order_id