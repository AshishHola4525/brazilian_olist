/*Q21. The business wants to understand seller performance. For each state, find the seller with the highest total revenue.*/
SELECT xx.seller_id,xx.seller_state,xx.seller_rank
from
(SELECT x.seller_id,x.seller_state,rank() over (partition by seller_state order by seller_revenue desc) as seller_rank
from
(SELECT sellers.seller_id, sellers.seller_state, sum(price) as seller_revenue
from sellers
join order_items
on sellers.seller_id=order_items.seller_id
group by sellers.seller_id,sellers.seller_state
)x
)xx
where seller_rank=1; 
