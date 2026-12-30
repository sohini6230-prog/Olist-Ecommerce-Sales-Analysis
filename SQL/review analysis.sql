--Customer Review Analysis
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (), 2
    ) AS review_percentage
FROM `ecommerce-518706.ecommerce_analysis.order-reviews`
GROUP BY review_score
ORDER BY review_score;