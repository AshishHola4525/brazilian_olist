/*Q32. Top Sellers in Each State
Management wants to reward top-performing sellers. Calculate each seller's total revenue and identify the top 2 sellers in each seller_state, ranked by revenue.
Concepts: JOIN, SUM, subqueries, RANK() or DENSE_RANK(), PARTITION BY*/

SELECT xx.seller_id, xx.seller_state, xx.seller_revenue, xx.state_rank
FROM
(SELECT x.seller_id, x.seller_state, x.seller_revenue, 
        RANK() OVER (PARTITION BY seller_state ORDER BY seller_revenue DESC) AS state_rank
 FROM
 (SELECT sellers.seller_id, sellers.seller_state, SUM(price) AS seller_revenue
  FROM sellers
  JOIN order_items
  ON sellers.seller_id = order_items.seller_id
  GROUP BY sellers.seller_id, sellers.seller_state
 )x
)xx
WHERE state_rank <= 2;
