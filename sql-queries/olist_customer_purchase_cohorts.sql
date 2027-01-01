/*Q39
Customer Purchase Cohorts
Group customers by the year of their first order and compare how many customers from each cohort made purchases in later years.
Focus: CTEs/subqueries, MIN, distinct customers, conditional aggregation
*/

WITH cohort_year AS (
    SELECT 
        customers.customer_unique_id, 
        EXTRACT(YEAR FROM MIN(orders.order_purchase_timestamp)) AS cohort_year
    FROM orders
    JOIN customers
    ON orders.customer_id = customers.customer_id
    GROUP BY customers.customer_unique_id
)

SELECT 
    cy.cohort_year,
    COUNT(DISTINCT cy.customer_unique_id) AS total_cohort_customers,
    COUNT(DISTINCT CASE WHEN EXTRACT(YEAR FROM o.order_purchase_timestamp) = 2016 THEN cy.customer_unique_id END) AS active_in_2016,
    COUNT(DISTINCT CASE WHEN EXTRACT(YEAR FROM o.order_purchase_timestamp) = 2017 THEN cy.customer_unique_id END) AS active_in_2017,
    COUNT(DISTINCT CASE WHEN EXTRACT(YEAR FROM o.order_purchase_timestamp) = 2018 THEN cy.customer_unique_id END) AS active_in_2018
FROM cohort_year cy
JOIN customers c
ON cy.customer_unique_id = c.customer_unique_id
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY cy.cohort_year
ORDER BY cy.cohort_year;
