SELECT
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,

    ROUND(SUM(oi.price), 2) AS total_revenue,

    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id), 2
    ) AS average_order_value,

    ROUND(
        AVG(
            DATE_DIFF(
                DATE(o.order_delivered_customer_date),
                DATE(o.order_purchase_timestamp),
                DAY
            )
        ), 2
    ) AS average_delivery_days

FROM `ecommerce-518706.ecommerce_analysis.orders` o
JOIN `ecommerce-518706.ecommerce_analysis.order-items` oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL;