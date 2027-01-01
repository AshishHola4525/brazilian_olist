/*Q28. Some product category names contain inconsistent capitalization. Standardize them to lowercase and calculate total revenue for each standardized category.*/
SELECT LOWER(product_category_name) AS lowered_name,
       SUM(price) AS total_revenue
FROM products
JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY lowered_name;
