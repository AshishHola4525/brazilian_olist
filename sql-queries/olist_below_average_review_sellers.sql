/*Q24. Management wants to find potentially problematic sellers. Find sellers whose average review score is below the overall average review score.*/
SELECT x.seller_id,ROUND(x.avg_seller_review,2)
from
(SELECT sellers.seller_id, AVG(review_score) as avg_seller_review
from order_reviews
join order_items
on order_reviews.order_id=order_items.order_id
join sellers
on sellers.seller_id=order_items.seller_id
group by sellers.seller_id
)x
where x. avg_seller_review<(SELECT avg(review_score)
from order_reviews);

