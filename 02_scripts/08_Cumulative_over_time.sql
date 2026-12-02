/*
+++++++++++++++++++++++++++++++++++++++++++++++++++++
08) Cumulative Over time 

- Cumulative Measure by Date Dimension 
--> Running Total Sales by Year 
--> Moving Average of Sales by Year 
+++++++++++++++++++++++++++++++++++++++++++++++++++++

Purpose:
    - To calculate running totals or moving averages for key metrics.
    - To track performance over time cumulatively.
    - Useful for growth analysis or identifying long-term trends.

SQL Functions Used:
    - Window Functions: SUM() OVER(), AVG() OVER()
*/

-- Total Sales per month 
SELECT 
	DATETRUNC(MONTH, order_date) AS order_month,
	SUM(sales_amount) as total_sales
FROM gold.fact_sales
WHERE DATETRUNC(MONTH, order_date) IS NOT NULL
GROUP BY DATETRUNC(MONTH, order_date)
ORDER BY DATETRUNC(MONTH, order_date)

-- Monthly Running Total Sales Resetting Annually
SELECT 
	order_date,
	total_sales,
	SUM(total_sales) OVER(
		PARTITION BY DATETRUNC(YEAR, order_date) 
		ORDER BY order_date)
		AS running_total_sales
FROM(
SELECT 
	DATETRUNC(MONTH, order_date) AS order_date,
	SUM(sales_amount) as total_sales
FROM gold.fact_sales
WHERE DATETRUNC(MONTH, order_date) IS NOT NULL
GROUP BY DATETRUNC(MONTH, order_date)
)t;

-- Monthly Running Total Sales 
SELECT 
	order_date,
	total_sales,
	SUM(total_sales) OVER(ORDER BY order_date) AS running_total_sales
FROM (
SELECT 
	DATETRUNC(MONTH, order_date) AS order_date,
	SUM(sales_amount) as total_sales
FROM gold.fact_sales
WHERE DATETRUNC(MONTH, order_date) IS NOT NULL
GROUP BY DATETRUNC(MONTH, order_date)
)t;

-- Yearly moving average price 
SELECT 
	order_date,
	total_sales,
	SUM(total_sales) OVER(ORDER BY order_date) AS running_total_sales,
	AVG(avg_price) OVER(ORDER BY order_date) AS avg_moving_price
FROM (
SELECT 
	DATETRUNC(YEAR, order_date) AS order_date,
	SUM(sales_amount) as total_sales,
	AVG(price) AS avg_price
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(YEAR, order_date)
)t