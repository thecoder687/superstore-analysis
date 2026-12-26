SELECT CASE WHEN discount <= 0.1 THEN '1 Low (0-10%)'
            WHEN discount <= 0.3 THEN '2 Medium (10-30%)'
            WHEN discount <= 0.5 THEN '3 High (30-50%)'
            ELSE '4 Very High (50%+)' END AS discount_tier,
       COUNT(*) AS line_items,
       ROUND(AVG(profit), 2) AS avg_profit
FROM orders
GROUP BY discount_tier
ORDER BY discount_tier;