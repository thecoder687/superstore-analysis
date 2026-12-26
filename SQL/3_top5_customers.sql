WITH customer_sales AS (
    SELECT customer_name, segment, ROUND(SUM(sales), 2) AS revenue
    FROM orders
    GROUP BY customer_name, segment
)
SELECT * FROM customer_sales
ORDER BY revenue DESC
LIMIT 5;