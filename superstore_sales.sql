use PortfolioProject;

select top 10* FROM superstore_sales;

select count(*) as total_rows from superstore_sales;

create view sales_by_month as select YEAR([order_date]) as order_year,MONTH([order_date]) as order_month,SUM(sales) as total_sales,SUM(profit) as total_profit from superstore_sales group by YEAR([order_date]),MONTH([order_date]);

select * from sales_by_month;

create view sales_by_category as select category,SUM(sales) as total_sales,SUM(profit) as total_profit from superstore_sales group by category;

select * from sales_by_category;

create view sales_by_region as select region,SUM(sales) as total_sales,SUM(profit) as total_profit from superstore_sales group by region;

select * from sales_by_region;

create view top_customers as select top 10 customer_name,SUM(sales) as total_sales,SUM(profit) as total_profit from superstore_sales group by customer_name order by total_sales desc;

select * from top_customers;

select * from sales_by_category;

