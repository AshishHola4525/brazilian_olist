/*Q30. Some orders have missing delivery dates. Calculate the average delivery time, making sure orders without a delivery date do not distort the calculation.*/
SELECT
    order_delivered_customer_date - order_purchase_timestamp AS avg_deliver_time
FROM orders;
