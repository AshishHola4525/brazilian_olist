/*Q29. Some product descriptions have a length of 0 while others are NULL. Find the average description length while treating missing values appropriately.*/
SELECT AVG(NULLIF(product_description_length, 0)) AS length_avg
FROM products;
