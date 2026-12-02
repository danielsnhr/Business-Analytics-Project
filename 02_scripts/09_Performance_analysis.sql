/*
++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
09) Performance Analysis 
++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
- Current Measure - Target Measure 
--> Current Sales - Average Sales 
--> Current year sales - Previous years sales 
--> Current sales - Lowest sales 

Purpose:
    - To measure the performance of products, customers, or regions over time.
    - For benchmarking and identifying high-performing entities.
    - To track yearly trends and growth.

SQL Functions Used:
    - LAG(): Accesses data from previous rows.
    - AVG() OVER(): Computes average values within partitions.
    - CASE: Defines conditional logic for trend analysis.
*/

/*
Analyze the yearly performance of products by comparing their sales
to both the average sales performance of the product and the previous year's sales 
*/
WITH yearly_sales AS(
SELECT 
	YEAR(f.order_date) AS order_year,
	p.product_name,
	SUM(f.sales_amount) AS current_year_sales
	--AVG(f.sales_amount) AS avg_performance
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p 
ON f.product_key = p.product_key
WHERE f.order_date IS NOT NULL
GROUP BY p.product_name, YEAR(f.order_date)
)
--year-over-year analysis
SELECT 
	order_year,
	product_name,
	LAG(current_year_sales) OVER (PARTITION BY product_name ORDER BY order_year) previous_year_sales,
	current_year_sales,
	AVG(current_year_sales) OVER (PARTITION BY product_name) AS avg_sales,
	current_year_sales - AVG(current_year_sales) OVER (PARTITION BY product_name) AS yearly_diff_avg,
	CASE WHEN current_year_sales - AVG(current_year_sales) OVER (PARTITION BY product_name) > 0 THEN 'Improved'
		 WHEN current_year_sales - AVG(current_year_sales) OVER (PARTITION BY product_name) < 0 THEN 'Declined'
		 ELSE 'No Change'
	END performance	
FROM yearly_sales
ORDER BY product_name, order_year