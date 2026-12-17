use gdb023;

select * from dim_customer;
select * from dim_product;
select * from fact_gross_price;
select * from fact_manufacturing_cost;
select * from fact_pre_invoice_deductions;
select * from fact_sales_monthly;

/* 1.Provide the list of markets in which customer "Atliq Exclusive" 
operates its business in the APAC region. */

Select DISTINCT(market)
from dim_customer
where customer = "Atliq Exclusive" AND region = "APAC"
Order by market;


/* 2.What is the percentage of unique product increase in 
2021 vs. 2020? The final output contains these fields,
unique_products_2020
unique_products_2021
percentage_chg */

with unique_products as (
	select 
		count(distinct case when fiscal_year = '2020' then product_code end) as unique_products_2020,
		count(distinct case when fiscal_year = '2021' then product_code end) as unique_products_2021
	from fact_sales_monthly
	where fiscal_year in ('2020', '2021')
)
select
	unique_products_2020, unique_products_2021,
    ROUND((unique_products_2021 - unique_products_2020) * 100.0 / unique_products_2020, 2) as 'percentage_chg'
from unique_products;

/* 3. Provide a report with all the unique product counts for each
segment and sort them in descending order of product counts. 
The final output contains 2 fields,
segment
product_count */

select segment, count(distinct(product_code)) as product_count
from dim_product
group by segment
order by product_count desc;


/* 4. Follow-up: Which segment had the most increase in unique
products in 2021 vs 2020? The final output contains these fields,
segment
product_count_2020
product_count_2021
difference */

with unique_product_difference as
(
	select
		count(distinct case when f.fiscal_year = '2020' then f.product_code end) as product_count_2020,
		count(distinct case when f.fiscal_year = '2021' then f.product_code end) as product_count_2021,
        d.segment as segment
	from fact_sales_monthly f
    join dim_product d
	on f.product_code = d.product_code
	where f.fiscal_year in ('2020', '2021')
    group by d.segment
)
select segment, product_count_2020, product_count_2021, 
(product_count_2021 - product_count_2020) as difference
from unique_product_difference 
order by difference desc;


/* 5. Get the products that have the highest and lowest manufacturing costs.
The final output should contain these fields,
product_code
product
manufacturing_cost */

with product_cost as
(
	select d.product, f.product_code, sum(f.manufacturing_cost) as Manufacturing_cost
	from  fact_manufacturing_cost f
	join dim_product d
	on f.product_code = d.product_code
	group by f.product_code, d.product
    order by Manufacturing_cost desc
)
select product, product_code, Manufacturing_cost
from product_cost
where Manufacturing_cost = (select max(Manufacturing_cost) from product_cost) 
    or Manufacturing_cost = (select min(Manufacturing_cost) from product_cost);

/*  6. Generate a report which contains the top 5 customers who received an
average high pre_invoice_discount_pct for the fiscal year 2021 and in the
Indian market. The final output contains these fields,
customer_code
customer
average_discount_percentage */

select d.customer_code, d.customer, avg(f.pre_invoice_discount_pct) as average_discount_percentage
from dim_customer d
join fact_pre_invoice_deductions f
on d.customer_code = f.customer_code
where f.fiscal_year = '2021' AND d.market = 'India'
group by d.customer_code, d.customer
order by average_discount_percentage desc
LIMIT 5;

/* 7. Get the complete report of the Gross sales amount for the customer “Atliq
Exclusive” for each month. This analysis helps to get an idea of low and
high-performing months and take strategic decisions.
The final report contains these columns:
Month
Year
Gross sales Amount */

SELECT 
    MONTH(s.date) AS Month, 
    YEAR(s.date) AS Year, 
    SUM(g.gross_price) AS 'Gross_sales_Amount'
FROM fact_sales_monthly s
JOIN fact_gross_price g 
ON s.product_code = g.product_code 
WHERE s.customer_code IN (SELECT customer_code FROM dim_customer WHERE customer = 'Atliq Exclusive')
GROUP BY Month, Year
order by Gross_sales_Amount desc;


/* 8. In which quarter of 2020, got the maximum total_sold_quantity? The final
output contains these fields sorted by the total_sold_quantity,
Quarter
total_sold_quantity */

Select quarter(date) as Quarter, sum(sold_quantity) as total_sold_quantity
from fact_sales_monthly
where fiscal_year = '2020'
group by  Quarter
order by total_sold_quantity desc;

-- q1 -> jan, feb, march
-- q2 -> apr, may, june
-- q3 -> july, aug, sep
-- q4 -> oct, nov, dec

/* 9. Which channel helped to bring more gross sales in the fiscal year 2021
and the percentage of contribution? The final output contains these fields,
channel
gross_sales_mln
percentage */

WITH channel_gross_sales AS (
    SELECT c.channel, SUM(s.sold_quantity * p.gross_price) AS gross_sales_mln
    FROM dim_customer c
    JOIN fact_sales_monthly s ON c.customer_code = s.customer_code
    JOIN fact_gross_price p ON s.product_code = p.product_code
    WHERE p.fiscal_year = '2021'
    GROUP BY c.channel
)

SELECT channel, gross_sales_mln, (gross_sales_mln / SUM(gross_sales_mln) ) * 100 AS percentage
FROM channel_gross_sales
ORDER BY gross_sales_mln DESC;


/* 10. Get the Top 3 products in each division that have a high
total_sold_quantity in the fiscal_year 2021? The final output contains these
fields,
division
product_code
product
total_sold_quantit */

WITH product_rank AS (
	select p.division, p.product_code, p.product, sum(s.sold_quantity) as total_sold_quantity,
			row_number() over (partition by p.division order by sum(s.sold_quantity) desc ) as p_rank
	from dim_product p
	join fact_sales_monthly s on p.product_code = s.product_code
	where s.fiscal_year = '2021' 
	group by p.division,  p.product_code, p.product
)
select division, product_code, product, total_sold_quantity, p_rank
from product_rank
where p_rank <= 3;


