SELECT category, sub_category,
       ROUND(SUM(profit), 2) AS profit,
       RANK() OVER (PARTITION BY category ORDER BY SUM(profit) DESC) AS rank_in_category
FROM orders
GROUP BY category, sub_category
ORDER BY category, rank_in_category;
