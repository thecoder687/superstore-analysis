# Superstore Sales Analysis (EDA + SQL)

Exploratory data analysis and SQL analysis of 10,194 retail order lines
(2023-2026), focused on customer segments, product profitability and the
effect of discounting.

**Tools:** Python (pandas, seaborn, matplotlib), PostgreSQL, SQLAlchemy, Jupyter

**Dataset:** [Superstore Sales, Kaggle](https://www.kaggle.com/datasets/divyjain28/superstore-sales/data)

## Key findings

1. **Consumer is the largest segment, but Home Office is the most efficient.**
   Consumer earns the most profit (\\$136K), but Home Office has the highest
   profit margin (14.0% vs 11.6% for Consumer) and the highest average order
   value (~\\$473 vs ~\\$445).
2. **Three sub-categories lose money:** Tables (-\\$17.8K), Bookcases (-\\$3.6K)
   and Supplies (-\\$1.2K).
3. **Heavy discounts destroy profit.** Orders with discounts of 30% or less
   are profitable on average, but average profit per line item turns negative
   (about -\\$156) once the discount passes 30%.
4. **Technology is the top profit driver in all three segments**
   (about half of total profit), while Furniture contributes under $8K per
   segment.
5. **Shipping behaviour is nearly identical across segments:** about 60% of
   rows use Standard Class.

![Profit by segment and category](images/segment_category_heatmap.png)

## Repository structure

```
data/           Superstore.csv
notebooks/      SuperStoreEDA.ipynb  (EDA)
SQL/            00_create_table.sql, queries 01-06, load_postgres.py
images/         charts used in this README
```

## SQL queries

| File | Skill shown |
|---|---|
| 01_segment_summary.sql | Aggregation, COUNT DISTINCT |
| 02_loss_making_subcategories.sql | GROUP BY + HAVING |
| 03_top5_customers.sql | CTE |
| 04_rank_subcategories.sql | Window function (RANK) |
| 05_discount_impact.sql | CASE WHEN |
| 06_monthly_sales.sql | Date functions |

## How to run

1. Install PostgreSQL and create a database called `superstore`.
2. Run `SQL/00_create_table.sql`.
3. `pip install pandas sqlalchemy psycopg2-binary`
4. `PG_PASSWORD='your_password' python SQL/load_postgres.py`
5. Run the queries in `SQL/`, and open the notebook in `notebooks/`.

## Next steps

Extend the EDA with region/state analysis and the monthly trend, and build a
Tableau Public dashboard.