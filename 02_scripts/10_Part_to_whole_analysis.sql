/*
++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
10) Part-to-whole analysis (Proportional Analysis)
++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

-- Measure / Total Measure * 100 by Dimension, 
--> Sales / Total Sales * 100 by Category 
--> Quantity / Total Quantity * 100 by Country 

Purpose:
    - To find the proportion of each part relative to the whole.
    - To see which categories contribute the most to overall sales.

SQL Functions Used:
    - SUM(): Aggregates values per category.
    - Window Functions: SUM() OVER() for the overall total.
*/

-- Which categories contribute the most to overall sales?

WITH percentage_table AS(
SELECT 
	p.category,
	SUM(f.sales_amount) AS cat_sales
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p 
ON p.product_key = f.product_key	
GROUP BY p.category)

SELECT 
	category,
	cat_sales,
	SUM(cat_sales) OVER () total_sales,
	CONCAT(ROUND(CAST(cat_sales as FLOAT)/ SUM(cat_sales) OVER () * 100, 2), '%') AS percentage_
FROM percentage_table
ORDER BY percentage_ DESC