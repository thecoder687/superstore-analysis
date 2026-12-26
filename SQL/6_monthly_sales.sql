SELECT TO_CHAR(order_date, 'YYYY-MM') AS month,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales), 0) AS sales
FROM orders
GROUP BY month
ORDER BY month;