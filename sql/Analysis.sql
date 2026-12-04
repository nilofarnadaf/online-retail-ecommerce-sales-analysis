use online_retail;

-- 01. Sales Performance Analysis
-- 1. Overall Business KPIs
select round(sum(TotalPrice),2) as total_revenue,
	count(distinct InvoiceNo) as total_orders,
    count(distinct CustomerID) as total_customers,
    count(distinct StockCode) as total_products,
    sum(Quantity) as total_unit_sold,
    round(avg(UnitPrice),2) as avg_unit_price,
    round(sum(TotalPrice) / count(distinct InvoiceNo),2) as average_order_value
from sales;
-- 2. Monthly Revenue Trend
select Year,Month, round(sum(TotalPrice),2) as monthly_revenue,
	count(distinct InvoiceNo) as total_orders,
    count(distinct CustomerID) as total_customers 
from sales
group by Year,Month
order by Year,Month;
-- 3. Month-over-Month (MoM) Revenue Growth
with monthly_sales as (
	select Year,Month,sum(TotalPrice) as monthly_revenue
    from sales
    group by Year,Month
),
previous_month as (
	select Year,Month, monthly_revenue,
    lag(monthly_revenue) over (order by Year,Month) as previous_revenue
    from monthly_sales
)
select Year,Month, round(monthly_revenue,2) as current_revenue,
		round(previous_revenue,2) as previous_revenue,
        round(
			(monthly_revenue - previous_revenue) 
            / Nullif(previous_revenue, 0) * 100,
            2) as mom_growth_percentage
from previous_month
order by Year,Month;

-- 4. Running Total Revenue
with monthly_sales as (
	select Year,Month,sum(TotalPrice) as monthly_revenue
    from sales
    group by Year,Month
)
select Year,Month, round(monthly_revenue,2) as monthly_revenue,
	round(
		sum(monthly_revenue) over (order by Year,Month
        rows between unbounded preceding and current row),2
    ) as cumulative_revenue
from monthly_sales order by Year,Month;

-- 02. Customer Analytics
-- 5. Customer Purchase Frequency
with customer_orders as (
    SELECT CustomerID, count(distinct InvoiceNo) as total_orders,
        sum(TotalPrice) as total_revenue
FROM sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
),
frequency_category as (select CustomerID, total_orders,
    round(total_revenue,2) as total_revenue,
    case
        when total_orders = 1 then 'One-Time Customer'
        when total_orders between 2 and 30 then 'Occasional Customer'
        when total_orders between 31 and 100 then 'Regular Customer'
        else 'Frequent Customer'
    end as purchase_frequency
from customer_orders
)
select purchase_frequency,sum(total_orders) as orders,sum(total_revenue) as revenue 
from frequency_category
group by purchase_frequency;

-- 6. Customer Lifetime Value (CLV)
with customer_value as (
    SELECT CustomerID, sum(TotalPrice) as total_revenue,
        count(distinct InvoiceNo) as total_orders,
        sum(Quantity) as total_units
    FROM sales
    where CustomerID is not null
    GROUP BY CustomerID
)
select CustomerID, round(total_revenue,2) as total_revenue,
    total_orders, total_units,
    dense_rank() over (order by total_revenue desc) as customer_rank
from customer_value
order by total_revenue desc limit 100;

-- 7. Customer Segmentation by Spending
with customer_spending as (
    SELECT CustomerID, sum(TotalPrice) as total_spending
    FROM sales
    where CustomerID is not null
    GROUP BY CustomerID
),
spend_segment as (
	SELECT CustomerID,
    round(total_spending,2) as total_spending,
    case
        when total_spending < 100 then 'Low Spender'
        when total_spending <=5000 then 'Medium Spender'
        when total_spending <=10000 then 'High Spender'
        else 'Very High Spender'
    end as spending_category
	FROM customer_spending
)
select spending_category,count(customerid) as total_customers,sum(total_spending) as total_spend 
from spend_segment
group by spending_category;  

-- 8. RFM Customer Segmentation
with customer_rfm as (
    select CustomerID,
        count(distinct InvoiceNo) as frequency,
        sum(TotalPrice) as monetary_value,
        DATEDIFF((select max(InvoiceDate) from sales), max(InvoiceDate)) as recency
    from sales
    WHERE CustomerID is not null
    group by CustomerID
),
RFM_Scores as (
    select CustomerID, frequency, monetary_value, recency,
        NTILE(5) over (order by recency desc) as recency_score,
        NTILE(5) over (order by frequency asc) as frequency_score,
        NTILE(5) over (order by monetary_value asc) as monetary_score
    from customer_rfm
),
rfm as (SELECT CustomerID, frequency, ROUND(monetary_value,2) as monetary_value, recency,
    recency_score, frequency_score, monetary_score,
    concat(recency_score, frequency_score, monetary_score) as RFM_Score,
    CASE 
        WHEN recency_score>=4 and frequency_score >=4 and monetary_score>=4
            THEN 'Champions'
        WHEN recency_score>=3 and frequency_score >=4
            THEN 'Loyal Customers'
        WHEN recency_score>=4 and frequency_score <=2
            THEN 'New Customers'
		WHEN recency_score<=2 and frequency_score <=2
            THEN 'Lost Customers'
        WHEN recency_score<=2 and frequency_score <=3
            THEN 'At Risk Customers'
        ELSE  'Potential Loyal Customers'
    END AS customer_segment
from RFM_Scores
)
select customer_segment, count(customerId) as total_customers 
from rfm 
group by customer_segment
order by total_customers desc;

-- 9. Customer Revenue Contribution
with customer_revenue as (
    select CustomerID, sum(TotalPrice) as total_revenue
    from sales
    WHERE CustomerID IS NOT NULL
    group by CustomerID
)
select CustomerID, round(total_revenue,2) as total_revenue,
    round(total_revenue / sum(total_revenue)over()* 100.0,2
    ) as revenue_contribution_percentage,
    dense_rank() over (order by total_revenue desc) as revenue_rank
from customer_revenue
order by total_revenue desc;

-- 10. Repeat vs One-Time Customers
with customer_orders as (
    select CustomerID, count(distinct InvoiceNo) as total_orders
    from sales
    WHERE CustomerID IS NOT NULL
    group by CustomerID
),
customer_types as (
    select CustomerID, total_orders,
    case 
        when total_orders > 1 then 'Repeat Customer'
        else 'One-Time Customer'
    end as customer_type
    from customer_orders
)
select customer_type, count(*) as customers,
    round(count(*) / sum(count(*)) over() * 100.0,2) as customer_percentage
from customer_types
group by customer_type;

select count(distinct Description), count(distinct StockCode) from sales;
-- 03. Product Analytics
-- 11. Top 10 Products by Revenue and Quantity
select StockCode,max(Description) as product_name,
    sum(Quantity) as total_quantity_sold,
    round(sum(TotalPrice),2) as total_revenue,
    count(distinct InvoiceNo) as total_orders
from sales
GROUP BY  StockCode
ORDER BY total_quantity_sold desc limit 10; 

-- 12. Top 3 Products by Country
with country_product_sales as (
    select Country, StockCode,max(Description) as product_name,
        sum(Quantity) as total_quantity_sold,
        round(sum(TotalPrice),2) as total_revenue
    from sales
    group by Country,StockCode
),
ranked_products as (
    select Country, product_name, total_quantity_sold, total_revenue,
        DENSE_RANK() over (PARTITION BY Country order by total_quantity_sold desc)
        as product_rank
    from country_product_sales
)
select Country,product_name, total_quantity_sold, total_revenue,product_rank
from ranked_products where product_rank<=3
order by Country,product_rank;

-- 13. Product Revenue Contribution and Pareto Analysis

with product_sales as (
    select StockCode, max(Description) as product_name,
        round(sum(TotalPrice),2) as total_revenue
    from sales
    group by StockCode
),
product_contribution as(
    select product_name,total_revenue,
    round(sum(total_revenue)over (),2) as overall_revenue,
    sum(total_revenue) over (ORDER BY total_revenue DESC
        rows BETWEEN UNBOUNDED PRECEDING and CURRENT ROW)
    as cumulative_revenue
    from product_sales
)
select product_name,total_revenue as product_revenue,
    round(total_revenue/overall_revenue *100.0,2) as revenue_cont_pct,
    round(cumulative_revenue/overall_revenue *100.0,2) as cum_revenue_pct
from product_contribution
order by total_revenue desc limit 20;

-- 14. Products with Declining Sales
with monthly_product_sales as (
    select StockCode, max(Description) as product_name,
        Year,Month,
        round(sum(TotalPrice),2) as total_revenue
    from sales
    group by StockCode,Year,Month
),
product_growth AS (
    SELECT
        stockcode,product_name,
        Year,Month,
        total_revenue as monthly_revenue,
        lag(total_revenue) over (partition by stockcode
        ORDER BY Year,Month ) as previous_month_revenue
    from monthly_product_sales
)
select product_name,Year,Month,
    monthly_revenue as current_revenue,previous_month_revenue,
    round((monthly_revenue - previous_month_revenue) /
    nullif(previous_month_revenue,0)*100.0,2) as revenue_change_pct
from product_growth
WHERE previous_month_revenue IS NOT NULL
  AND monthly_revenue < previous_month_revenue
ORDER BY revenue_change_pct ASC limit 20;

-- 04. Country Analytics
-- 15. Country Revenue Ranking
with country_sales as (
    select country,
        round(sum(TotalPrice),2) as total_revenue,
        count(distinct InvoiceNo) as total_orders,
        count(distinct CustomerID) as total_customers
    from sales
    GROUP BY country
)
select country, total_revenue, total_orders,total_customers,
    DENSE_RANK() over(order by total_revenue desc) as country_rank
from country_sales
order by total_revenue desc;

-- 16. Country Revenue Contribution
with country_revenue as (
    select Country,
    round(sum(TotalPrice),2) as total_revenue
from sales
group by Country
)
select country,total_revenue,
    round(total_revenue / sum(total_revenue) over() *100.0,2)
    as revenue_contribution_pct
from country_revenue
order by total_revenue desc;

-- 17. Average Order Value by Country
with country_order_revenue as(
    select Country,InvoiceNo,
        round(sum(TotalPrice),2) as order_revenue
    from sales
    group by Country, InvoiceNo
)
select Country,count(*) as total_order,
    round(sum(order_revenue),2) as country_revenue,
    round(avg(order_revenue),2) as average_order_value
from country_order_revenue
GROUP BY Country
ORDER BY average_order_value desc;

-- 05. Advanced Business Analysis
-- 18. Product Pair Analysis
CREATE TEMPORARY TABLE sample_sales AS
SELECT *
FROM sales
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo IN (
      SELECT InvoiceNo
      FROM (
          SELECT DISTINCT InvoiceNo
          FROM sales
          ORDER BY InvoiceNo
          LIMIT 1000
      ) AS temp
  );
CREATE TEMPORARY TABLE sample_sales_2 AS
SELECT * FROM sample_sales;

select s1.stockcode as prod_code_1,s1.description as product_1, 
	s2.stockcode as prod_code_2,s2.description as product_2,
	count(distinct s1.invoiceno) as times_purchased_together
from sample_sales s1 join sample_sales_2 s2 
on s1.InvoiceNo=s2.InvoiceNo and s1.stockcode < s2.stockcode
GROUP BY s1.stockcode,s1.description,s2.stockcode,s2.description
having count(distinct s1.invoiceno) >=2
order by times_purchased_together DESC
limit 20;

-- 19. Customer Cohort Analysis
with customer_first_purchase as (
    select customerID, MIN(InvoiceDate) as first_pur_date,
        DATE_FORMAT(MIN(InvoiceDate), '%Y-%m') AS cohort_month
    from sales
    group by customerID
),
customer_activity as (
    select distinct customerID, DATE_FORMAT(InvoiceDate,'%Y-%m') as activity_month
    from sales
),
cohort_data as (
    select fp.CustomerID, fp.cohort_month,ca.activity_month,
        TIMESTAMPDIFF(
                MONTH,STR_TO_DATE(CONCAT(fp.cohort_month, '-01'), '%Y-%m-%d'),
                STR_TO_DATE(CONCAT(ca.activity_month,'-01'),'%Y-%m-%d')
            ) as cohort_index
    from customer_first_purchase fp
    JOIN customer_activity ca
    ON fp.CustomerID=ca.CustomerID
)
SELECT cohort_month, cohort_index,
    count(distinct CustomerID) as active_customers
from cohort_data
group by cohort_month, cohort_index
order by cohort_month, cohort_index;
