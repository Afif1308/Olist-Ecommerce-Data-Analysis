WITH monthly_revenue AS (
    SELECT 
        DATE_TRUNC('month', order_purchase_timestamp) AS month,
        SUM(total_order_value) AS revenue
    FROM olist_master_final
    GROUP BY 1
)
SELECT 
    TO_CHAR(month, 'Mon YYYY') AS periode, -- Format bulan agar lebih cantik (Jan 2017)
    ROUND(revenue, 2) AS current_revenue,
    ROUND(LAG(revenue) OVER (ORDER BY month), 2) AS last_month_revenue,
    ROUND(((revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month)) * 100, 2) || '%' AS growth_percentage
FROM monthly_revenue
ORDER BY month;