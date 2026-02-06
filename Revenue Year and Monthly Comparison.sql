WITH monthly_revenue AS (
    SELECT
        FORMAT(created_at, 'yyyy-MM') AS year_month,
        SUM(price_usd) AS total_revenue
    FROM orders
    GROUP BY FORMAT(created_at, 'yyyy-MM')
), --- Revenue grouped by month
yoy AS (
    SELECT
        year_month,
        total_revenue,
        LAG(total_revenue, 12) OVER (ORDER BY year_month) AS revenue_last_year
    FROM monthly_revenue
)
SELECT
    year_month,
    total_revenue,
    revenue_last_year,
    total_revenue - revenue_last_year AS yoy_change,
    CASE 
        WHEN revenue_last_year = 0 OR revenue_last_year IS NULL THEN NULL
        ELSE (total_revenue - revenue_last_year) * 1.0 / revenue_last_year
    END AS yoy_growth_rate
FROM yoy
ORDER BY year_month;
