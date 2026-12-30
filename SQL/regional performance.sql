--Which Brazilian states generate the highest revenue, and which states have lower sales?
SELECT
    c.customer_state AS state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(AVG(oi.price), 2) AS average_item_price
FROM `ecommerce-518706.ecommerce_analysis.orders` o
INNER JOIN `ecommerce-518706.ecommerce_analysis.customers` c
    ON o.customer_id = c.customer_id
INNER JOIN `ecommerce-518706.ecommerce_analysis.order-items` oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_revenue DESC;

--revenue contribution
WITH state_sales AS (
    SELECT
        c.customer_state AS state,
        SUM(oi.price) AS revenue
    FROM `ecommerce-518706.ecommerce_analysis.orders` o
    JOIN `ecommerce-518706.ecommerce_analysis.customers` c
        ON o.customer_id = c.customer_id
    JOIN `ecommerce-518706.ecommerce_analysis.order-items` oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_state
)
SELECT
    state,
    ROUND(revenue, 2) AS total_revenue,
    ROUND(
        SAFE_DIVIDE(revenue, SUM(revenue) OVER ()) * 100,
        2
    ) AS revenue_contribution_percentage
FROM state_sales
ORDER BY revenue DESC
LIMIT 5;