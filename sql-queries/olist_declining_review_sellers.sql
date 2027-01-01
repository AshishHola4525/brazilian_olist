/*Q36. Seller Review Performance
Management wants to identify sellers whose review performance is declining. Calculate each seller's average review score by year, compare it with the previous year's average, and return sellers whose latest year's average is lower than their previous year's average.
For this question, compare each seller's latest year with review data against their previous available year.
Concepts: JOIN, AVG(), EXTRACT(), GROUP BY, LAG(), subqueries*/



SELECT xxx.seller_id,
       xxx.order_year,
       ROUND(xxx.current_review, 2) AS current_review,
       ROUND(xxx.previous_year_review, 2) AS previous_year_review
FROM
(
    SELECT xx.seller_id,
           xx.order_year,
           xx.current_review,
           xx.previous_year_review,
           ROW_NUMBER() OVER (
               PARTITION BY xx.seller_id
               ORDER BY xx.order_year DESC
           ) AS ranking
    FROM
    (
        SELECT x.seller_id,
               x.order_year,
               x.current_review,
               LAG(x.current_review) OVER (
                   PARTITION BY x.seller_id
                   ORDER BY x.order_year
               ) AS previous_year_review
        FROM
        (
            SELECT EXTRACT(YEAR FROM orders.order_purchase_timestamp) AS order_year,
                   sellers.seller_id,
                   AVG(order_reviews.review_score) AS current_review
            FROM sellers
            JOIN order_items
                ON sellers.seller_id = order_items.seller_id
            JOIN order_reviews
                ON order_items.order_id = order_reviews.order_id
            JOIN orders
                ON orders.order_id = order_items.order_id
            GROUP BY sellers.seller_id, order_year
        ) x
    ) xx
) xxx
WHERE xxx.ranking = 1
  AND xxx.previous_year_review > xxx.current_review;
