--How much revenue does Olist generate each month, and how does the number of orders change?
SELECT
    o.order_id,
    o.order_purchase_timestamp,
    o.order_status,
    oi.price,
    oi.freight_value
FROM `ecommerce-518706.ecommerce_analysis.orders` AS o
INNER JOIN `ecommerce-518706.ecommerce_analysis.order-items` AS oi
    ON o.order_id = oi.order_id
LIMIT 10;

--monthly revenue calculation
SELECT
    FORMAT_DATE(
        '%Y-%m',
        DATE(o.order_purchase_timestamp)
    ) AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(SUM(oi.freight_value), 2) AS total_freight,
    ROUND(AVG(oi.price), 2) AS average_item_price
FROM `ecommerce-518706.ecommerce_analysis.orders` AS o
INNER JOIN `ecommerce-518706.ecommerce_analysis.order-items` AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY sales_month
ORDER BY sales_month;

--Month-over-Month Revenue Growth
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC(
            DATE(o.order_purchase_timestamp),
            MONTH
        ) AS sales_month,

        SUM(oi.price) AS total_revenue

    FROM `ecommerce-518706.ecommerce_analysis.orders` o

    INNER JOIN `ecommerce-518706.ecommerce_analysis.order-items` oi
        ON o.order_id = oi.order_id

    WHERE o.order_status = 'delivered'

    GROUP BY sales_month
),

calendar AS (
    SELECT month
    FROM UNNEST(
        GENERATE_DATE_ARRAY(
            (SELECT MIN(sales_month) FROM monthly_sales),
            (SELECT MAX(sales_month) FROM monthly_sales),
            INTERVAL 1 MONTH
        )
    ) AS month
),

complete_sales AS (
    SELECT
        c.month AS sales_month,
        COALESCE(m.total_revenue, 0) AS total_revenue
    FROM calendar c
    LEFT JOIN monthly_sales m
        ON c.month = m.sales_month
),

growth AS (
    SELECT
        sales_month,
        total_revenue,

        LAG(total_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue

    FROM complete_sales
)

SELECT
    FORMAT_DATE('%Y-%m', sales_month) AS sales_month,
    ROUND(total_revenue, 2) AS current_revenue,
    ROUND(previous_month_revenue, 2) AS previous_revenue,

    ROUND(
        SAFE_DIVIDE(
            total_revenue - previous_month_revenue,
            previous_month_revenue
        ) * 100, 2
    ) AS revenue_growth_percentage

FROM growth
ORDER BY sales_month;