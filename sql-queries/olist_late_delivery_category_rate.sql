/*Q35. Late Delivery by Product Category
Management wants to investigate delivery problems. For each product category, calculate the percentage of delivered orders that arrived after their estimated delivery date. Show only categories where more than 10% of delivered orders were late.
Concepts: JOIN, CASE, conditional aggregation, GROUP BY, HAVING*/

SELECT xx.product_category_name, 
       xx.total_delivered, 
       xx.late_delivered, 
       ROUND(xx.percentage_late_deliveries, 2) AS percentage_late_deliveries
FROM
(SELECT x.product_category_name, 
        x.total_delivered, 
        x.late_delivered, 
        (x.late_delivered * 100.0 / x.total_delivered) AS percentage_late_deliveries
 FROM
 (SELECT products.product_category_name, 
         COUNT(*) AS total_delivered,
         COUNT(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 END) AS late_delivered
  FROM products
  JOIN order_items
  ON products.product_id = order_items.product_id
  JOIN orders
  ON orders.order_id = order_items.order_id
  WHERE order_status = 'delivered'
  GROUP BY products.product_category_name
 )x
)xx
WHERE xx.percentage_late_deliveries > 10
ORDER BY xx.product_category_name;

