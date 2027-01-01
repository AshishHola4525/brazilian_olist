/*Q38
Monthly Revenue Contribution
Calculate each month's revenue and its percentage contribution to total revenue across all months.
Focus: aggregation, subqueries, window functions
*/

select xx.order_year,xx.order_month,xx.monthly_revenue,xx.total_revenue, ROUND(((xx.monthly_revenue*100.0)/xx.total_revenue),2) as percentage_revenue
from
(select x.order_year,x.order_month,x.monthly_revenue,sum(monthly_revenue) OVER() as total_revenue
from
(select  EXTRACT(year from order_purchase_timestamp) as order_year,
EXTRACT(month from order_purchase_timestamp) as order_month, sum(price) as monthly_revenue
from orders
join order_items
on orders.order_id=order_items.order_id
group by order_month,order_year
)x
)xx;
