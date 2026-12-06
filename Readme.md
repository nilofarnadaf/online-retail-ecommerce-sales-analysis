# Online Retail E-commerce Sales Analysis

An end-to-end data analytics project using **Python, MySQL, and Power BI** to analyze online retail transactions, evaluate sales performance, understand customer purchasing behavior, and identify business growth opportunities.

---

## Project Overview

This project analyzes historical transaction data from a UK-based online retailer. The objective is to transform raw retail data into meaningful business insights using data cleaning, exploratory data analysis, SQL querying, and interactive dashboard development.

The analysis covers four key areas:

- Sales performance and revenue trends
- Customer purchasing behavior and segmentation
- Product performance and revenue contribution
- Country-wise sales and customer retention

The project follows an end-to-end data analyst workflow, from raw data preparation to business recommendations.

## Business Questions

This analysis aims to answer the following questions:

1. How much revenue does the business generate?
2. How does revenue change over time?
3. Which months have the highest and lowest sales?
4. Which customers contribute the most revenue?
5. How many customers make repeat purchases?
6. Which customer segments should the business focus on?
7. Which products generate the highest revenue and sales volume?
8. Which countries contribute the most to total revenue?
9. How do purchasing patterns differ across countries?
10. What does customer cohort analysis reveal about retention?

## Dataset

- **Dataset:** Online Retail E-commerce Dataset
- **Original records:** 541,909
- **Cleaned records:** 392,567
- **Period:** December 2010 – December 2011
- **Currency:** GBP (£)

The dataset contains transactional information from an online retailer, including:

| Column | Description |
|---|---|
| InvoiceNo | Unique transaction invoice number |
| StockCode | Product identifier |
| Description | Product name |
| Quantity | Number of units purchased |
| InvoiceDate | Transaction date and time |
| UnitPrice | Price per unit |
| CustomerID | Customer identifier |
| Country | Customer's country |

**Calculated fields:**
- `TotalPrice = Quantity × UnitPrice`
- `Year` – Extracted from InvoiceDate
- `Month` – Extracted from InvoiceDate

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory analysis |
| Pandas & NumPy | Data manipulation and preprocessing |
| Matplotlib & Seaborn | Data visualization |
| MySQL | Business analysis using SQL |
| Power BI | Interactive dashboard development |
| Excel | Data review and validation |
| Git & GitHub | Version control and project documentation |

## Project Workflow

### 1. Data Understanding & Cleaning – Python

- Inspected dataset structure, data types, missing values, and duplicates.
- Handled missing CustomerID and product descriptions.
- Removed cancelled or invalid sales transactions.
- Filtered non-positive quantities and unit prices.
- Identified and handled extreme quantity and price values.
- Converted InvoiceDate into datetime format.
- Created calculated columns for revenue, year, and month.
- Prepared the cleaned dataset for further analysis.

After preprocessing, the dataset contained **392,567 records** for analysis.

### 2. Exploratory Data Analysis – Python

Performed EDA to understand:

- Overall revenue and sales distribution.
- Monthly revenue trends.
- Top-performing products.
- Country-wise sales contribution.
- Customer purchasing patterns.
- Quantity and unit price distributions.

Used Matplotlib and Seaborn to create visualizations and identify business patterns.

### 3. SQL Business Analysis – MySQL

Developed **19 SQL business analysis queries** to explore sales, customers, products, countries, and retention.

**01. Sales Performance Analysis**
- Overall business KPIs
- Monthly revenue analysis
- Month-over-month revenue growth
- Year-over-year revenue growth
- Running total revenue

**02. Customer Analytics**
- Historical customer value analysis
- RFM customer segmentation
- Customer revenue contribution
- Repeat versus one-time customers
- Customer purchase frequency
- Customer spending segments

**03. Product Analytics**
- Top-selling products
- Product revenue contribution
- Product performance by country
- Declining product sales
- Product pair analysis

**04. Country & Advanced Analytics**
- Country-wise revenue ranking
- Revenue contribution by country
- Average Order Value by country
- Customer cohort analysis
- Customer retention patterns

SQL query results and findings are documented in the repository.

### 4. Power BI Dashboard

Developed an interactive Sales Performance Dashboard to monitor key business metrics and explore sales performance.

**Dashboard Features**

- Total Revenue
- Total Orders
- Average Order Value (AOV)
- Total Customers
- Monthly Revenue Trend
- Monthly Order Volume
- Revenue by Country
- Top 10 High-Value Customers
- Year, Month, and Country slicers

The dashboard uses GBP (£) currency formatting and provides an interactive view of business performance.

---

## Key Business Insights

### 1. Overall Business Performance

| KPI | Result |
|---|---:|
| Total Revenue | £8,435,776.56 |
| Total Orders | 18,485 |
| Identified Customers | 4,331 |
| Unique Products (StockCodes) | 3,663 |
| Units Sold | 4,827,368 |
| Average Order Value | £456.36 |

### 2. Sales Performance

- November 2011 recorded the highest monthly revenue at approximately **£1.14 million**.
- May 2011 recorded month-over-month revenue growth of approximately **50.60%**.
- September 2011 recorded month-over-month revenue growth of approximately **46.42%**.
- Revenue trends show noticeable monthly fluctuations, making seasonal sales monitoring important.

### 3. Customer Analytics

- Repeat customers represented approximately **65.53%** of identified customers.
- One-time customers represented approximately **34.47%**.
- Customer 14646 generated approximately **£270,283** in historical revenue across 71 orders.
- The Very High Spender segment contained 98 customers and generated approximately **£3.21 million** in revenue.
- RFM analysis identified Champions, Loyal, Potential Loyal, At Risk, Lost, and New customer segments.

### 4. Product Analytics

- Regency Cakestand 3 Tier was the highest-revenue product, generating approximately **£142,264.75**.
- Jumbo Bag Red Retrospot recorded the highest sales quantity among the analyzed products, with **44,878 units**.
- The top 20 products contributed approximately **12.11%** of total revenue.
- Product demand varied across countries, indicating differences in customer preferences.

### 5. Country Analytics

- The United Kingdom generated approximately **£6.88 million**, contributing **81.54%** of total revenue.
- The Netherlands and EIRE were the next-largest revenue contributors.
- The Netherlands recorded an Average Order Value of approximately **£2,994.82**, although its order volume was much lower than the UK's.

---

## Business Recommendations

Based on the analysis, the following actions could help improve business performance:

1. **Customer Retention:** Develop targeted re-engagement campaigns for At Risk and Lost customer segments.
2. **Repeat Purchases:** Encourage one-time customers to make repeat purchases through personalized offers.
3. **High-Value Customers:** Introduce loyalty programs and personalized promotions for high-value customers.
4. **Inventory Planning:** Monitor product demand and seasonal sales patterns to support better inventory decisions.
5. **Product Bundling:** Use frequently purchased product combinations to identify cross-selling opportunities.
6. **Market Expansion:** Investigate international markets to identify opportunities beyond the UK.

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
├── README.md
│
├── .gitignore
└── .gitattributes
```

## Project Outcome

Through this project, I practiced an end-to-end data analytics workflow, including:

- Cleaning and preparing real-world transactional data.
- Performing exploratory data analysis using Python.
- Writing SQL queries to solve business problems.
- Applying customer segmentation and cohort analysis.
- Building an interactive Power BI dashboard.
- Translating analytical findings into business recommendations.

This project demonstrates practical skills in data analysis, SQL, business understanding, and data visualization.

## Dataset Source

- **Platform:** Kaggle
- **Dataset Name:** Online Retail E-commerce Dataset

[View Dataset on Kaggle](https://www.kaggle.com/datasets/ineubytes/online-retail-ecommerce-dataset)

The dataset contains online retail transaction records used for sales performance, customer behavior, product analysis, and country-wise revenue analysis.

## Author

**Nilofar Nadaf**

- GitHub: [github.com/nilofarnadaf](https://github.com/nilofarnadaf)
- LinkedIn: [linkedin.com/in/nilofar-nadaf-268979204](https://linkedin.com/in/nilofar-nadaf-268979204)

---

**Skills Demonstrated:** Python | Pandas | NumPy | Exploratory Data Analysis | MySQL | SQL | Customer Segmentation | RFM Analysis | Cohort Analysis | Power BI | Data Visualization | Business Analytics