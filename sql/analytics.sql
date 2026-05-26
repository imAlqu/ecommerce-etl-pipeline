#Top 10 countries by revenue

SELECT "Country",
       ROUND(SUM(revenue)::numeric, 2) AS total_revenue,
       COUNT(DISTINCT "Invoice") AS total_orders
FROM sales
WHERE is_cancelled = false
GROUP BY "Country"
ORDER BY total_revenue DESC
LIMIT 10;



#Top 10 best selling products

SELECT "Description",
       SUM("Quantity") AS total_units_sold,
       ROUND(SUM(revenue)::numeric, 2) AS total_revenue
FROM sales
WHERE is_cancelled = false
AND is_return = false
GROUP BY "Description"
ORDER BY total_units_sold DESC
LIMIT 10;



#Monthly revenue trend

SELECT year,
       month,
       ROUND(SUM(revenue)::numeric, 2) AS monthly_revenue,
       COUNT(DISTINCT "Invoice") AS total_orders
FROM sales
WHERE is_cancelled = false
GROUP BY year, month
ORDER BY year, month;



#Return rate by country

SELECT "Country",
       COUNT(*) AS total_orders,
       SUM(CASE WHEN is_return = true THEN 1 ELSE 0 END) AS returns,
       ROUND(SUM(CASE WHEN is_return = true THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS return_rate_pct
FROM sales
GROUP BY "Country"
ORDER BY return_rate_pct DESC
LIMIT 10;



#Best day of the week for sales

SELECT day_of_week,
       COUNT(DISTINCT "Invoice") AS total_orders,
       ROUND(SUM(revenue)::numeric, 2) AS total_revenue
FROM sales
WHERE is_cancelled = false
GROUP BY day_of_week
ORDER BY total_revenue DESC;



#Top 10 customers by revenue

SELECT "Customer_ID",
       COUNT(DISTINCT "Invoice") AS total_orders,
       ROUND(SUM(revenue)::numeric, 2) AS total_spent
FROM sales
WHERE is_cancelled = false
AND "Customer_ID" != 0
GROUP BY "Customer_ID"
ORDER BY total_spent DESC
LIMIT 10;



#Running total revenue by month

SELECT year,
       month,
       ROUND(SUM(revenue)::numeric, 2) AS monthly_revenue,
       ROUND(SUM(SUM(revenue)) OVER (ORDER BY year, month)::numeric, 2) AS running_total
FROM sales
WHERE is_cancelled = false
GROUP BY year, month
ORDER BY year, month;



#Rank countries by revenue

SELECT "Country",
       ROUND(SUM(revenue)::numeric, 2) AS total_revenue,
       RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM sales
WHERE is_cancelled = false
GROUP BY "Country"
ORDER BY revenue_rank
LIMIT 15;



#Month over month growth

WITH monthly AS (
    SELECT year,
           month,
           ROUND(SUM(revenue)::numeric, 2) AS revenue
    FROM sales
    WHERE is_cancelled = false
    GROUP BY year, month
)
SELECT year,
       month,
       revenue,
       LAG(revenue) OVER (ORDER BY year, month) AS prev_month,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY year, month)) /
             NULLIF(LAG(revenue) OVER (ORDER BY year, month), 0) * 100, 2) AS growth_pct
FROM monthly
ORDER BY year, month;



#Executive KPI summary

SELECT
    COUNT(DISTINCT "Invoice") AS total_orders,
    COUNT(DISTINCT "Customer_ID") AS unique_customers,
    ROUND(SUM(revenue)::numeric, 2) AS total_revenue,
    ROUND(AVG(revenue)::numeric, 2) AS avg_order_value,
    SUM(CASE WHEN is_cancelled = true THEN 1 ELSE 0 END) AS cancelled_orders,
    SUM(CASE WHEN is_return = true THEN 1 ELSE 0 END) AS returned_orders,
    COUNT(DISTINCT "Country") AS countries_served
FROM sales;