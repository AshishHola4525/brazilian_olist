/*Q23. Marketing wants to find customers who are becoming more valuable. Find customers whose spending in their latest year is higher than their spending in their previous year.*/
SELECT xx.customer_id, xx.year_orde, xx.current_price, xx.previ_year
FROM
(SELECT x.customer_id, x.year_orde, x.current_price, 
        LAG(current_price) OVER (PARTITION BY customer_id ORDER BY year_orde) AS previ_year,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY year_orde DESC) AS rn
 FROM
 (SELECT customers.customer_id, EXTRACT(YEAR FROM order_purchase_timestamp) AS year_orde, SUM(price) AS current_price
  FROM customers
  JOIN orders 
  ON customers.customer_id=orders.customer_id
  JOIN order_items
  ON orders.order_id=order_items.order_id
  GROUP BY customers.customer_id, year_orde
 )x
)xx
WHERE xx.rn = 1 
  AND xx.current_price > xx.previ_year;
