/*Q34. High-Value Customers by State
Management wants to target high-value customers. Find customers whose total spending is higher than the average total spending of customers in their own state.
Concepts: JOIN, SUM, AVG(), window functions or subqueries*/
select xx.customer_id,xx.customer_state
from
(select x.customer_id,x.customer_state,x.customer_spen, avg(x.customer_spen) over (partition by customer_state) as state_avg
from
(SELECT customers.customer_id,customers.customer_state, sum(price) as customer_spen
from customers
join orders
on customers.customer_id=orders.customer_id
join order_items
on order_items.order_id=orders.order_id
group by customers.customer_id,customers.customer_state
)x
)xx
where customer_spen>state_avg;
