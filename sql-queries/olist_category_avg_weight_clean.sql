/*Q26. Some product weights are missing. Find the average product weight for each category, ignoring missing weights.*/
SELECT product_category_name, AVG(product_weight_g) AS avg_weight
FROM products
GROUP BY product_category_name;
