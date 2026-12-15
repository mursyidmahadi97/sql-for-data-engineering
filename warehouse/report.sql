SELECT sales_day, SUM(orders) AS orders, SUM(revenue) AS revenue,
    SUM(SUM(revenue)) OVER (ORDER BY sales_day) AS running_total
FROM mart.daily_sales
GROUP BY sales_day ORDER BY sales_day;

SELECT city, SUM(revenue) AS revenue,
    RANK() OVER (ORDER BY SUM(revenue) DESC) AS rank
FROM mart.daily_sales
GROUP BY city ORDER BY rank;