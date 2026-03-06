WITH category_revenue AS (
    SELECT 
        product_category_name,
        SUM(total_order_value) as revenue
    FROM olist_master_final
    GROUP BY 1
),
running_revenue AS (
    SELECT 
        product_category_name,
        revenue,
        SUM(revenue) OVER (ORDER BY revenue DESC) / SUM(revenue) OVER () * 100 as cumulative_pct
    FROM category_revenue
)
SELECT * FROM running_revenue WHERE cumulative_pct <= 85
ORDER BY cumulative_pct;