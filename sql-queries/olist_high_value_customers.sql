/*Q20. Management wants to identify high-value customers. Find customers whose total spending is above the average spending of all customers.*/
SELECT xx.customer_id, xx.customer_spending, xx.average_spending
FROM
(SELECT x.customer_id, x.customer_spending, AVG(customer_spending) OVER() AS average_spending
FROM
(SELECT customers.customer_id, SUM(price) AS customer_spending
FROM customers
JOIN orders
ON customers.customer_id=orders.customer_id
JOIN order_items
ON orders.order_id=order_items.order_id
GROUP BY customers.customer_id
)x
)xx
WHERE customer_spending>average_spending;
