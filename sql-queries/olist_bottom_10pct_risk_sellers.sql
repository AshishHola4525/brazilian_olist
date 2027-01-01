/*Q42
Seller Risk Analysis
Identify sellers whose revenue is in the bottom 10% of sellers within their state, and show each seller's revenue and state ranking.
Focus: PERCENT_RANK or NTILE, window functions, subqueries
*/


with seller_revenue as(
	select sellers.seller_id, sellers.seller_state, sum(price) as total_revenue
	from sellers
	join order_items
	on sellers.seller_id=order_items.seller_id
	group by sellers.seller_id,sellers.seller_state
	)
,
seller_ranking as
(
	select seller_id, seller_state, total_revenue,
	PERCENT_RANK() OVER(PARTITiON BY seller_state order BY total_revenue) as seller_state_ranking
	from seller_revenue
)


SELECT * from seller_ranking
where seller_state_ranking <=0.10
order by seller_state_ranking;
