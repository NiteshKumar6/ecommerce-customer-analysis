-- E-commerce Customer Analysis
SELECT c.customer_id, COUNT(o.order_id) AS order_count, ROUND(SUM(o.order_value), 2) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY total_revenue DESC;

SELECT category, SUM(quantity) AS units_sold, ROUND(SUM(revenue), 2) AS revenue
FROM order_items
GROUP BY category
ORDER BY revenue DESC;

SELECT ROUND(100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_purchase_rate
FROM (
  SELECT customer_id, COUNT(order_id) AS order_count
  FROM orders
  GROUP BY customer_id
) customer_orders;
