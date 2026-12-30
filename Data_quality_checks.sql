SELECT table_name
FROM `ecommerce-518706.ecommerce_analysis.INFORMATION_SCHEMA.TABLES`
WHERE table_type = 'BASE TABLE'
ORDER BY table_name;

--checking duplicates for orders
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM `ecommerce-518706.ecommerce_analysis.orders`;

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM `ecommerce-518706.ecommerce_analysis.orders`
GROUP BY order_id
HAVING COUNT(*) > 1;

--checking duplicates for customers
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customer_ids,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM `ecommerce-518706.ecommerce_analysis.customers`;

--checking order status
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM `ecommerce-518706.ecommerce_analysis.orders`
GROUP BY order_status
ORDER BY total_orders DESC;

--checking review scores
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM `ecommerce-518706.ecommerce_analysis.order-reviews`
GROUP BY review_score
ORDER BY review_score;

