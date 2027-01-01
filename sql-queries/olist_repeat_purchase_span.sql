/*Q37
Customer Repeat-Purchase Analysis
Management wants to understand customer loyalty. Identify customers who placed at least two orders and calculate the number of days between their first and latest order.
Focus: COUNT, MIN, MAX, date subtraction, HAVING*/
SELECT x.customer_unique_id, 
       x.no_of_orders, 
       x.first_order, 
       x.latest_order,
       (x.latest_order::DATE - x.first_order::DATE) AS difference
FROM
(SELECT customers.customer_unique_id, 
        COUNT(*) AS no_of_orders, 
        MIN(orders.order_purchase_timestamp) AS first_order, 
        MAX(orders.order_purchase_timestamp) AS latest_order
 FROM orders
 JOIN customers
 ON customers.customer_id = orders.customer_id
 GROUP BY customers.customer_unique_id
 HAVING COUNT(*) >= 2
)x
ORDER BY x.no_of_orders DESC;


