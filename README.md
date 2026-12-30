# E-commerce Sales Performance Analysis

An end-to-end e-commerce analysis project using **Excel, SQL, Python, and Power BI** to explore sales performance, customer behaviour, product/category performance, and order losses in a practice dataset.



> **Dataset note:** This project uses a practice/sample dataset, not verified live business data. The findings are analytical observations from that dataset and should not be interpreted as claims about a real company.

## Project Overview

The project analyses three related datasets:

- **Orders** – order dates, customers, products, quantities, prices/values, order status, payment mode, ratings, shipping and coupon information.
- **Customers** – customer profile, location, registration information and customer tier.
- **Products** – product details, category, pricing, discount and stock information.

The dashboard from jun 2024 to jun 2026.

## Objectives

- Understand sales and revenue trends over time.
- Compare performance across states, cities and product categories.
- Measure delivered, cancelled and returned orders.
- Examine customer purchase behaviour and customer-tier performance.
- Explore discounts, coupons, shipping costs and customer ratings.
- Present findings through interactive Power BI report pages.

## Tools and Technologies

| Tool | Role in this project |
|---|---|
| Microsoft Excel | Pivot Table-based summaries and analysis |
| MySQL | Data tables, loading CSV files, joins, aggregations and business queries |
| Python | Data validation, customer/product analysis, monthly analysis, statistical exploration and chart generation |
| Power BI | Data modelling, DAX measures, interactive dashboard and KPI reporting |
| Python libraries | pandas, NumPy, Matplotlib, Seaborn, pathlib |

## Project Workflow

1. Loaded the Orders, Customers and Products datasets.
2. Explored and summarised the data in Excel using Pivot Tables.
3. Created relational tables and queried the data in MySQL.
4. Used Python to inspect data quality and perform exploratory and business analysis.
5. Built a multi-page Power BI dashboard to present the main metrics and findings.


## Analysis Performed

### Excel

- Created Pivot Tables to summarise the datasets.
- Compared measures across available categories and business dimensions.
- Used the summaries to explore patterns before dashboard reporting.

### SQL

The SQL script contains table creation and CSV-loading statements, followed by analytical queries using:

- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`
- Aggregate functions such as `COUNT`, `SUM`, `AVG`
- `CASE` expressions and conditional aggregation
- Joins between orders, customers and products
- Common table expressions (CTEs)
- Window functions such as `LAG`

Business topics covered in the queries include yearly/monthly sales, cancelled and returned orders, geography, categories, age groups, discount bands, payment modes, delivery time and ratings, shipping costs, coupons, customer types, customer tiers, stock coverage and month-over-month growth.

### Python

The Python script uses pandas and NumPy for data handling and analysis, and Matplotlib/Seaborn for charts.

- Loads Orders, Customers and Products CSV files.
- Standardises column names and removes empty/unnamed columns.
- Checks row counts, column counts, missing values and duplicate rows.
- Checks for customer IDs in Orders that do not match the Customers dataset.
- Filters the analysis dataset to `delivered`, `shipped` and `processing` statuses when those statuses are available.
- Analyses new and repeat customers, average orders per customer and average customer revenue.
- Analyses products, categories and monthly performance.
- Calculates profitability only when a profit or cost field is available.
- Calculates descriptive statistics and a correlation matrix.
- Exports analysis tables to an Excel workbook and saves charts in a results folder.

**Python output:** `python_results/Ecommerce_Python_Analysis.xlsx`, chart files under `python_results/charts/`.

### Power BI

The report contains three analysis pages:

1. **Sales Performance Overview**
   - Monthly and yearly growth indicators
   - Average delivery days, new-customer share, average order value and delivered-order percentage
   - Revenue by state and category
   - Monthly revenue trend, top cities and average order value by month

2. **Order Loss & Operational Analysis**
   - Repeat-customer percentage, cancellation percentage and return percentage
   - Revenue associated with cancelled and returned orders
   - Shipping cost on returned orders by state
   - Lost quantity/orders by category
   - Customer mix by category and order loss by discount band

3. **Customer & Product Analysis**
   - New- and repeat-customer revenue contribution
   - Customer and product/category performance
   - Average rating by category
   - Revenue and discount by category
   - Customer-tier performance and top products

## Selected Dashboard Metrics

The following figures were supplied and confirmed during project review:

| Metric | Value |
|---|---:|
| Total orders | 250,000 |
| Unique customers in Orders dataset | 39,848 |
| Dashboard customer count (rounded) | 40,000 |
| New-customer share | 16.04 % |
| Repeat-customer share | 83.96% |
| New-customer revenue contribution | 16.12% |
| Repeat-customer revenue contribution | 83.88% |
| Average delivery days | 5 |
| Average order value | 23.68K |
| Delivered-order percentage | 90.00% |
| Cancellation percentage  | 5.00% |
| Return percentage  | 5.00% |

Customer share and revenue contribution are different measures. They are intentionally reported separately.

## Key Observations

- Repeat customers account for **83.96% of customers** and contribute **83.88% of revenue** in the dashboard figures.
- New customers account for **16.04% of customers** and contribute **16.12% of revenue**.
- The dashboard reports a **90% delivered-order rate**, with cancellation and return rates each shown as **5%**.
- Electronics has the highest revenue among the categories shown in the sales overview, while Accessories was identified during project review as having more orders.
- The dashboard includes geographic comparisons, monthly trends, customer-tier comparisons, ratings and discount-related order-loss analysis.

These are descriptive observations. They do not, by themselves, establish that discounts, shipping costs or any other factor caused a change in sales or order outcomes.

## Data Quality Note

The customer master and order data do not currently reconcile:

- Orders table: **39,848** unique customer IDs.

## Repository Structure

The following is a suggested structure for publishing the project.

```text
Ecommerce-Sales-Analysis/
│
├── data/
│   ├── orders.csv
│   ├── customers.csv
│   └── product.csv
│
├── excel/
│   └── Ecommerce_Excel_Analysis.xlsx
│
├── sql/
│   └── sql_code.sql
│
├── python/
│   ├── python_work.py
│   └── python_results/
│       ├── Ecommerce_Python_Analysis.xlsx
│       └── charts/
│
├── dashboard/
│   ├── Ecommerce_Sales_Analysis.pbix
│   └── screenshots/
│       ├── sales-performance-overview.png
│       ├── order-loss-operational-analysis.png
│       └── customer-product-analysis.png
│
└── README.md
```

## How to Run

### 1. SQL

1. Install MySQL and open MySQL Workbench.
2. Create/select the `e_com` database.
3. Update the CSV file paths in the `LOAD DATA LOCAL INFILE` statements to match your computer.
4. Ensure the table definitions and column names match the columns referenced by the analytical queries.
5. Execute the SQL statements in the required order.

### 2. Python

1. Install Python.
2. Install the required packages:

   ```bash
   pip install pandas numpy matplotlib seaborn openpyxl
   ```

3. Place `python_work.py`, `orders.csv`, `customers.csv` and `product.csv` in the same project directory, or update the paths in the script.
4. Run:

   ```bash
   python python_work.py
   ```

5. Check the generated `python_results` folder and ZIP archive.

### 3. Power BI

1. Open the `.pbix` file in Power BI Desktop.
2. If prompted, update the data source paths.
3. Refresh the data to interact with the report.

## Limitations

- The dataset is for practice and does not represent verified real-world company performance.
- Some SQL statements refer to columns and tables that must exist in the database schema. Review the schema and align column names before running the entire SQL file; the script should not be assumed to execute unchanged in every MySQL environment.
- Python analysis uses `delivered`, `shipped` and `processing` orders when those statuses are present. Its analysis population may therefore differ from Power BI or SQL visuals that include all order statuses.
- Correlation and descriptive statistics show patterns in the dataset; they do not prove causation.
- Profitability is calculated only if the required profit or cost information is available in the loaded Orders data.

## Future Improvements

- Investigate and reconcile unmatched customer IDs.
- Standardise metric definitions and filters across Excel, SQL, Python and Power BI.
- Add automated validation checks for key measures.
- Improve documentation of data relationships and business assumptions.
- Add more detailed analysis of discount effectiveness and customer retention after validating the underlying calculations.

## Author

**Vishal Kajare**

[Email: vishalkajare02@gmail.com]

[LinkedIn: https://www.linkedin.com/in/vishal-kajare-30558141b]
