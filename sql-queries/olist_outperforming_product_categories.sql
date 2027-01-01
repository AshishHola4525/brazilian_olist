/*Q41
Product Category Performance
Identify categories that generate above-average revenue while also having an average review score above the overall average.
Focus: joins, aggregation, subqueries, HAVING*/

WITH avg_revenue AS (
    SELECT products.product_category_name,
           SUM(price) AS category_revenue
    FROM products
    JOIN order_items
        ON products.product_id = order_items.product_id
    GROUP BY products.product_category_name
),
avg_review AS (
    SELECT products.product_category_name,
           AVG(review_score) AS avg_rev_score
    FROM order_reviews
    JOIN order_items
        ON order_reviews.order_id = order_items.order_id
    JOIN products
        ON products.product_id = order_items.product_id
    GROUP BY products.product_category_name
)
SELECT avg_revenue.product_category_name,
       avg_revenue.category_revenue,
       avg_review.avg_rev_score
FROM avg_revenue
JOIN avg_review
    ON avg_revenue.product_category_name =
       avg_review.product_category_name
WHERE avg_revenue.category_revenue >
      (SELECT AVG(category_revenue)
       FROM avg_revenue)
  AND avg_review.avg_rev_score >
      (SELECT AVG(review_score)
       FROM order_reviews);

