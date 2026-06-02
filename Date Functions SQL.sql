-- Databricks notebook source
SELECT COUNT(DISTINCT`Customer ID`) AS unque_customers, -- I am counting different customers in my table
       Date,
       YEAR(Date) AS trans_year, -- Exctract the year from the date column
       MONTH(Date) AS trans_month, -- Exctract the month from the date column
       MONTHNAME(Date) AS trans_month_name, -- Exactract the month name from the date column
       DAY(Date) AS trans_day, -- Exctract the day from the date column
       DAYNAME(Date) AS trans_day_name, -- Exctract the day name from the date column
       SUM(`Total Amount`) AS revenue, -- Calculate the total revenue

       `Product Category`
FROM workspace.default.retail_sales_dataset
GROUP BY ALL; -- Grouping my data based on all the columns that are not aggregated in my Select Statements
