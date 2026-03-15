# SQL E-commerce Data Analysis

This project demonstrates SQL-based analysis on a simulated e-commerce database.
The goal is to practice database design, SQL queries, and generating business insights from data.

## Database Tables

The database contains four tables:

* customers
* products
* orders
* order_items

These tables are connected using primary and foreign keys.

## Analysis Performed

Some of the business questions answered in this project:

* Total revenue generated
* Top selling products
* Revenue by product category
* Customers with the most orders
* Average order value
* Top customer in each city
* Running sales trend over time

## SQL Concepts Used

* Table creation
* Primary keys and foreign keys
* Data insertion
* Joins
* Aggregations (SUM, COUNT, AVG)
* Subqueries
* Window functions
* Ranking
* Running totals

## Project Files

```
sql-ecommerce-analysis
│
schema.sql
data_inserts.sql
analysis_queries.sql
README.md
```

## How to Run

1. Create a database in PostgreSQL
2. Run `schema.sql` to create the tables
3. Run `data_inserts.sql` to insert data
4. Run `analysis_queries.sql` to perform analysis

## Tools Used

* PostgreSQL
* SQL
