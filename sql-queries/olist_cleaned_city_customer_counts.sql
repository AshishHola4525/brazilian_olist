/*Q25. Some customer city names contain leading/trailing spaces. Clean the city names and count customers by cleaned city.*/
SELECT TRIM(customer_city),COUNT(TRIM(customer_city)) as trimmed 
from customers
group by TRIM(customer_city);
