--Which product categories generate the highest revenue for Olist?
SELECT
    COALESCE(
        p.product_category_name,
        'Unknown Category'
    ) AS product_category,
    COUNT(*) AS total_items,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(SUM(oi.freight_value), 2) AS total_freight
FROM `ecommerce-518706.ecommerce_analysis.orders` AS o
INNER JOIN `ecommerce-518706.ecommerce_analysis.order-items` AS oi
    ON o.order_id = oi.order_id
INNER JOIN `ecommerce-518706.ecommerce_analysis.products` AS p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY product_category
ORDER BY total_revenue DESC;

--revenue contribution
WITH category_sales AS (
    SELECT
        COALESCE(p.product_category_name, 'Unknown Category') AS product_category,
        SUM(oi.price) AS revenue

    FROM `ecommerce-518706.ecommerce_analysis.orders` o

    JOIN `ecommerce-518706.ecommerce_analysis.order-items` oi
        ON o.order_id = oi.order_id

    JOIN `ecommerce-518706.ecommerce_analysis.products` p
        ON oi.product_id = p.product_id

    WHERE o.order_status = 'delivered'

    GROUP BY product_category
)

SELECT
    product_category,
    ROUND(revenue, 2) AS total_revenue,

    ROUND(
        SAFE_DIVIDE(
            revenue,
            SUM(revenue) OVER ()
        ) * 100, 2
    ) AS revenue_contribution_percentage

FROM category_sales
ORDER BY total_revenue DESC;