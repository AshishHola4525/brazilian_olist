/*Q27. Some review comments are empty strings while others are NULL. Find how many reviews have no actual comment.*/
SELECT COUNT(*) AS no_comment
FROM order_reviews
WHERE review_comment_message IS NULL
   OR review_comment_message = '';
