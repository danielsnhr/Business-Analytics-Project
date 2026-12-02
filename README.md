# Business Analytics Reports with SQL


**Summary:** Third project in my SQL series, built on the sales data warehouse from my [SQL Data Warehouse project](https://github.com/danielsnhr/data_warehouse) and the [EDA project](https://github.com/danielsnhr/EDA). I used advanced SQL to track sales trends, measure performance, segment customers and products, and package the results into two reusable business reports (customers and products).

![](https://github.com/danielsnhr/Business-Analytics-Project/blob/main/analytics_roadmap.png)

## Repository structure

```
├── 01_datasets/
│   ├── gold.dim_customers
│   ├── gold.dim_products
│   └── gold.fact_sales
└── 02_scripts/
    ├── 07_change_over_time_analysis.sql
    ├── 08_cumulative_analysis.sql
    ├── 09_performance_analysis.sql
    ├── 10_part_to_whole_analysis.sql
    ├── 11_data_segmentation.sql
    ├── 12_report_customers.sql
    └── 13_report_products.sql
├── README.md
├── analytics_roadmap.png
├── data_analysis_combined.png
├── data_model.png
```

## Quick navigation

| Section | What you'll find |
|---|---|
| [1) Final reports](#1-final-reports) | The customer and product reports |
| [2) Key findings](#2-key-findings) | Results and business insights |
| [3) Business questions answered](#3-business-questions-answered) | The questions this project answers |
| [4) The data](#4-the-data) | The three tables used |
| [5) Analysis techniques](#5-analysis-techniques) | Five analyses and the SQL queries used |
| [6) Reporting and reusability](#6-reporting-and-reusability) | Who can use these tables and where |
| [7) Project series](#7-project-series) | How this fits with the other two projects |

---
## 1) Final reports

The last two scripts combine all the analyses into SQL views that analysts can query directly or connect to Power BI or Tableau. Each report is built in three steps: base query, aggregations, final results.

### Customer report ([gold.report_customers](https://github.com/danielsnhr/Business-Analytics-Project/blob/main/02_scripts/12_Report_customers.sql))

| Part | Content |
|---|---|
| Details | Customer name, age |
| Segments | **VIP** (12+ months of history, spend over 5,000), **Regular** (12+ months, spend up to 5,000), **New** (under 12 months); age groups |
| Aggregations | Total orders, sales, quantity, products, last order date, lifespan in months |
| KPIs | Recency (months since last order), average order value, average monthly spend |

### Product report ([gold.report_products](https://github.com/danielsnhr/Business-Analytics-Project/blob/main/02_scripts/13_Report_products.sql))

| Part | Content |
|---|---|
| Details | Product name, category, subcategory, cost |
| Segments | **High**, **Mid-range** and **Low** performers by total sales |
| Aggregations | Total orders, customers, sales, quantity, lifespan, last sale date |
| KPIs | Recency, average selling price, average order revenue, average monthly revenue |

Both reports guard against division by zero, so a customer or product active for only one month still gets a valid average.

[↑ Back to menu](#quick-navigation)

## 2) Key findings

- **Seasonality:** December is the strongest month for sales and February the weakest
- **Yearly trend:** 2013 is the best full year; the 2014 drop is misleading because the data only covers January 2014
- **Category dependence:** Bikes generate about 69% of total sales, while Accessories and Clothing are minor contributors. Relying on one category is a business risk
- **Customer segments:** about 14,000 New, about 2,000 Regular and about 1,650 VIP customers
- **Product costs:** most products cost under 100, and the fewest cost over 1,000

[↑ Back to menu](#quick-navigation)

## 3) Business questions answered

- How are sales, customers and quantities changing over time? Is there seasonality?
- Is the business growing? How do running totals evolve?
- Which products are above or below their average, and up or down versus last year?
- Which categories contribute most to total sales?
- Who are our best customers, and how are customers and products grouped?
- What does a complete 360° view of each customer and each product look like?

[↑ Back to menu](#quick-navigation)

## 4) The data

Three tables from the warehouse Gold layer <p align="center">
  <img src="https://github.com/danielsnhr/Business-Analytics-Project/blob/main/data_model.png" alt="Data Model">
</p>:

| Table | Type | Contains |
|---|---|---|
| `gold.dim_customers` | Dimension | Customer name, country, gender, marital status, birth date |
| `gold.dim_products` | Dimension | Product name, category, subcategory, cost, product line |
| `gold.fact_sales` | Fact | Orders: dates, sales amount, quantity, price |

[↑ Back to menu](#quick-navigation)

## 5) Analysis techniques

| # | Analysis | Business question | SQL used |
|---|---|---|---|
| 1 | Change over time | How do sales, customers and quantity trend by year and month? | `YEAR`, `MONTH`, `DATETRUNC`, `FORMAT`, `GROUP BY` |
| 2 | Cumulative_Analysis | Is the business growing? What is the running total and moving average? | `SUM() OVER`, `AVG() OVER`, subqueries |
| 3 |Performance_Analysis| How does each product compare with its average and with the previous year? | `AVG() OVER`, `LAG()`, CTEs, `CASE WHEN` |
| 4 |Part-to-whole_Analysis| Which categories contribute most to total sales? | `SUM() OVER ()`, CTEs, `ROUND`, `CAST` |
| 5 |Segmentation_Analysis| How can customers and products be grouped by behavior or cost? | `CASE WHEN`, `DATEDIFF`, CTEs, subqueries |

[↑ Back to menu](#quick-navigation)

## 6) Reporting and reusability

Both reports are implemented as SQL views in the Gold layer.

They provide a prepared analytical dataset that can be:
- Queried directly in SQL.
- Connected to Power BI or Tableau for dashboard development.
- Used as a foundation for further aggregations and business analysis.
- Shared with other analysts and stakeholders without repeatedly rebuilding the underlying calculations.

[↑ Back to menu](#quick-navigation)


## 7) Project series

1. [SQL Data Warehouse](https://github.com/danielsnhr/data_warehouse): built the data foundation (Bronze, Silver, Gold)
2. [Exploratory Data Analysis (EDA) with SQL](https://github.com/danielsnhr/EDA): explored and profiled the data
3. **Business Analytics Reports with SQL** (this project): advanced analysis and reusable reports

[↑ Back to menu](#quick-navigation)
