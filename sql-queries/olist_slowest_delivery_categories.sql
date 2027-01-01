/*Q22. The logistics team wants to investigate delivery performance. Find the three product categories with the longest average delivery time.*/
select x.product_category_name,x.time_taken
from
(SELECT products.product_category_name, avg(orders.order_delivered_customer_date-orders.order_purchase_timestamp) as time_taken
from products
join order_items
on products.product_id=order_items.product_id
join orders
on orders.order_id=order_items.order_id
group by products.product_category_name
)x
order by time_taken desc
limit 3;
