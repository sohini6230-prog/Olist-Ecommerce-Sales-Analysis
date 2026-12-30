--Delivery Performance
-- how efficiently orders are delivered.
SELECT
    ROUND(
        AVG(
            DATE_DIFF(
                DATE(order_delivered_customer_date),
                DATE(order_purchase_timestamp),
                DAY
            )
        ), 2
    ) AS average_delivery_days,

    ROUND(
        AVG(
            DATE_DIFF(
                DATE(order_estimated_delivery_date),
                DATE(order_purchase_timestamp),
                DAY
            )
        ), 2
    ) AS estimated_delivery_days,

    COUNT(*) AS delivered_orders

FROM `ecommerce-518706.ecommerce_analysis.orders`
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
