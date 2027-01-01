/*Q19. Management wants to identify repeat customers. Find customers who placed orders in at least two different years.*/
SELECT
    customer_id,
    COUNT(DISTINCT EXTRACT(YEAR FROM order_purchase_timestamp)) AS years_ordered
FROM orders
GROUP BY customer_id
HAVING COUNT(DISTINCT EXTRACT(YEAR FROM order_purchase_timestamp)) >= 2
ORDER BY customer_id;
