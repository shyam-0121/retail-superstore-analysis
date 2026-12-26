# Retail Chain Data Insights and BI Dashboard

Sales and profit analysis of a US Superstore dataset (2014 to 2017) using Python, MySQL and Power BI.

**Data:** 9,994 line items, 5,009 orders, 793 customers, 21 columns

## Key findings

- Total sales of $2.30M with $286K profit (12.5% margin)
- All 933 line items discounted above 40% made a loss, about $99.6K in total
- Furniture sold $742K but earned only $18K profit (about 2.5% margin)
- West was the top region: $725K sales and $108K profit
- Top 10 customers contribute only 6.7% of sales
- Average order value: $458.61

## Tools

Python (Pandas), MySQL 8, SQLAlchemy, Power BI

## Files

| File | Purpose |
|---|---|
| `Superstore_Clean.csv` | Input data for cleaning |
| `data_cleaning.py` | Converts dates, trims text, checks for invalid values |
| `final_Superstore.csv` | Cleaned data |
| `mysql_load.py` | Loads the cleaned data into MySQL |
| `superstore.sql` | 8 analysis queries |
| `Superstore.pbix` | 7-page Power BI dashboard |

## How to run

1. Install: `pip install pandas sqlalchemy mysql-connector-python`
2. Clean the data: `python data_cleaning.py`
3. In MySQL, run: `CREATE DATABASE superstore_db;`
4. Load the data: `python mysql_load.py` (it asks for your MySQL password)
5. Run the queries in `superstore.sql`
6. Open `Superstore.pbix` in Power BI Desktop

## Author

**Ghanashyam Kumbhar**, BCA, Shivaji University, Kolhapur
[LinkedIn](https://www.linkedin.com/in/shyamkumbhar01) | shyamkumbhar9816@gmail.com
