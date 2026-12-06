# Online Retail E-commerce Sales Analysis

An end-to-end data analytics project using **Python, SQL, and Power BI** to analyze online retail sales, customer purchasing behavior, product performance, and country-wise revenue.

## Project Overview

This project analyzes an online retail transaction dataset to understand business performance and identify opportunities to improve sales, customer retention, and product strategy.

The analysis follows a complete data analytics workflow, starting with data cleaning and exploratory data analysis in Python, followed by business analysis using SQL and an interactive Power BI dashboard.

## Business Problem

An online retail business needs to understand its sales performance and customer behavior to make better business decisions.

This project focuses on answering questions such as:

- How is revenue changing over time?
- Which countries contribute the most to revenue?
- Who are the highest-value customers?
- Which products generate the most revenue and sales volume?
- How frequently do customers make repeat purchases?
- Which customer segments should the business focus on for retention?

## Dataset

- **Dataset:** UCI Online Retail Dataset
- **Original records:** 541,909
- **Cleaned records:** 392,567
- **Time period:** December 2010 – December 2011
- **Currency:** GBP (£)

The dataset contains transactional information, including invoice numbers, product details, quantities, unit prices, invoice dates, customer IDs, and countries.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation and preprocessing |
| Matplotlib & Seaborn | Data visualization |
| MySQL | Business analysis using SQL queries |
| Power BI | Interactive dashboard development |
| Excel | Data review and validation |
| Git & GitHub | Project version control and documentation |

## Project Workflow

### 1. Data Cleaning & Preparation – Python

- Inspected dataset structure, data types, and missing values.
- Handled missing Customer IDs and product descriptions.
- Removed invalid transactions with non-positive quantities or unit prices.
- Identified and handled outliers.
- Created calculated columns such as `TotalPrice`, `Year`, and `Month`.
- Prepared the cleaned dataset for SQL analysis.

### 2. Exploratory Data Analysis – Python

Performed EDA to understand:

- Overall sales and revenue distribution.
- Monthly and yearly sales trends.
- Top-performing products.
- Country-wise sales performance.
- Customer purchasing patterns.
- Quantity and unit price distributions.

Used Matplotlib and Seaborn to visualize patterns and communicate findings.

### 3. Business Analysis – MySQL

Developed SQL queries to answer business questions across four major areas.

**Sales Performance Analysis**
- Overall business KPIs.
- Monthly revenue and month-over-month growth.
- Year-over-year revenue growth.
- Running total revenue.

**Customer Analytics**
- Customer Lifetime Value (historical revenue).
- RFM customer segmentation.
- Customer revenue contribution.
- Repeat versus one-time customers.
- Customer purchase frequency and spending segments.

**Product Analytics**
- Top-selling products.
- Product revenue contribution.
- Product performance by country.
- Declining product sales.
- Product pair analysis.

**Country & Advanced Analytics**
- Country-wise revenue and sales contribution.
- Average Order Value by country.
- Customer cohort analysis.
- Customer retention patterns.

### 4. Power BI Dashboard

Created an interactive Sales Performance Dashboard to present key business metrics and findings.

**Dashboard Features**
- Total Revenue
- Total Orders
- Average Order Value (AOV)
- Total Customers
- Revenue by Country
- Monthly Revenue Trend
- Top 10 High-Value Customers
- Monthly Order Volume
- Year, Month, and Country slicers

The dashboard provides an overview of business performance and allows users to explore sales trends across different time periods and countries.

## Key Business Insights

### Overall Business Performance

| KPI | Result |
|---|---:|
| Total Revenue | £8,435,776.56 |
| Total Orders | 18,485 |
| Total Customers | 4,331 |
| Unique Products (StockCodes) | 3,663 |
| Units Sold | 4,827,368 |
| Average Order Value | £456.36 |

### Sales Performance
- November 2011 recorded the highest monthly revenue at approximately **£1.14 million**.
- May 2011 recorded month-over-month revenue growth of approximately **50.60%**.
- September 2011 recorded month-over-month revenue growth of approximately **46.42%**.

### Customer Analytics
- Repeat customers represented approximately **65.53%** of identified customers.
- One-time customers represented approximately **34.47%**.
- The highest-value customer generated approximately **£270,283** in historical revenue across 71 orders.
- The Very High Spender segment contained 98 customers and generated approximately **£3.21 million** in revenue.

### Product Analytics
- Regency Cakestand 3 Tier was the highest-revenue product, generating approximately **£142,264.75**.
- The top 20 products contributed approximately **12.11%** of total revenue.
- Product demand varied across countries, indicating different purchasing preferences.

### Country Analytics
- The United Kingdom generated approximately **£6.88 million**, contributing **81.54%** of total revenue.
- The Netherlands and EIRE were the next-largest revenue contributors.
- Country-level Average Order Value varied significantly, so order volume should also be considered when comparing markets.

## Business Recommendations

Based on the analysis:

1. **Customer Retention:** Develop targeted retention campaigns for At Risk and Lost customer segments.
2. **Repeat Purchases:** Encourage one-time customers to make repeat purchases through personalized offers.
3. **High-Value Customers:** Focus on retaining high-value customers through loyalty programs and exclusive promotions.
4. **Product Strategy:** Use product demand patterns to improve inventory planning and identify cross-selling opportunities.
5. **Market Expansion:** Investigate international markets to identify opportunities beyond the UK.
6. **Sales Monitoring:** Monitor monthly revenue trends to identify seasonal patterns and unusual changes.

## Project Outcome

This project helped me practice an end-to-end data analytics workflow, including data cleaning, exploratory analysis, SQL-based business problem solving, customer segmentation, and interactive dashboard development.

It demonstrates my ability to transform raw transactional data into meaningful business insights using Python, MySQL, and Power BI.

## Repository Structure

```text
online-retail-ecommerce-sales-analysis/
│
├── Python/
│   └── online_retail_EDA
│
├── SQL/
|    ├── Analysis.sql
│    └── Insights.md
│
├── PowerBI/
│   └── Dashboard.pbix
│
├── images/
│    └── Dashboard.png
│
└── README.md
```

## Author

**Nilofar Nadaf**

- GitHub: [github.com/nilofarnadaf](https://github.com/nilofarnadaf)
- LinkedIn: [linkedin.com/in/nilofar-nadaf-268979204](https://linkedin.com/in/nilofar-nadaf-268979204)

---

**Skills Demonstrated:** Data Cleaning | Exploratory Data Analysis | Python | Pandas | SQL | MySQL | Customer Segmentation | Business Analytics | Power BI | Data Visualization