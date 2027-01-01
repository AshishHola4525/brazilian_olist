/*Q31. Customer Retention Analysis
Management wants to identify loyal customers. Find customers who placed orders in at least 3 different years. Show each customer's ID, total number of orders, and number of distinct years in which they placed orders.
Concepts: COUNT, COUNT(DISTINCT), GROUP BY, HAVING*/

SELECT customers.customer_id, 
       COUNT(orders.order_id) AS no_of_orders, 
       COUNT(DISTINCT EXTRACT(YEAR FROM order_purchase_timestamp)) AS yearly_count
FROM orders
JOIN customers
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id
HAVING COUNT(DISTINCT EXTRACT(YEAR FROM order_purchase_timestamp)) >= 3
ORDER BY customers.customer_id;
