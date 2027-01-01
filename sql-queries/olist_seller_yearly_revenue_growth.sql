/*Q40
Seller Revenue Growth
Calculate each seller's yearly revenue and identify sellers whose revenue increased compared with their previous available year.
Focus: LAG, yearly aggregation, percentage change
*/


select xx.seller_id,xx.sold_year,xx.yearly_revenue,xx.previous_year_revenue
from
(select x.seller_id,x.sold_year,x.yearly_revenue, LAG(yearly_revenue) over (partition by seller_id order by sold_year) as previous_year_revenue
from
(SELECT sellers.seller_id,EXTRACT(year from order_purchase_timestamp) as sold_year, sum(price) as yearly_revenue
from sellers
join order_items
on sellers.seller_id=order_items.seller_id
join orders
on orders.order_id=order_items.order_id
group by sellers.seller_id,sold_year
)x
)xx
where xx.yearly_revenue>xx.previous_year_revenue
order by xx.seller_id;

