/*Q33. Monthly Revenue Trend
Management wants to monitor revenue trends. Calculate monthly revenue and the percentage change compared with the previous month.
Concepts: DATE_TRUNC, GROUP BY, LAG(), subqueries, arithmetic*/

select xx.order_month,xx.monthly_revenue, (((monthly_revenue-previous_month)*100.0)/NULLIF(xx.previous_month,0)) as precentage_change
from
(select x.monthly_revenue,x.order_month, lag(monthly_revenue) over(ORDER BY x.order_month) as previous_month
from
(SELECT SUM(price) as monthly_revenue,DATE_TRUNC('month',order_purchase_timestamp) as order_month
from order_items
join orders
on order_items.order_id=orders.order_id
group by DATE_TRUNC('month',order_purchase_timestamp)
)x
)xx
order by xx.order_month;
