CREATE DATABASE walmart_sales;
USE walmart_sales;

CREATE TABLE walmart (
    invoice_id VARCHAR(20) PRIMARY KEY,         -- unique IDs with hyphens
    branch CHAR(1),                             -- 'A', 'B', 'C'
    city VARCHAR(50),
    customer_type VARCHAR(20),
    gender VARCHAR(10),
    product_line VARCHAR(100),
    unit_price DECIMAL(10,2),
    quantity INT,
    tax_5 DECIMAL(10,2),
    total DECIMAL(10,2),
    date DATE,
    time TIME,
    payment VARCHAR(20),
    cogs DECIMAL(10,2),
    gross_margin_percentage DECIMAL(5,2),
    gross_income DECIMAL(10,2),
    rating DECIMAL(3,1)
);


SELECT*FROM WALMART;
SELECT*FROM WALMART LIMIT 10;
SELECT COUNT(*) FROM WALMART;
DESCRIBE WALMART;

SELECT 
    SUM(CASE WHEN invoice_id IS NULL THEN 1 ELSE 0 END) AS invoice_id_nulls,
    SUM(CASE WHEN branch IS NULL THEN 1 ELSE 0 END) AS branch_nulls,
    SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS city_nulls,
    SUM(CASE WHEN customer_type IS NULL THEN 1 ELSE 0 END) AS customer_type_nulls,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_nulls,
    SUM(CASE WHEN product_line IS NULL THEN 1 ELSE 0 END) AS product_line_nulls
FROM walmart;

SELECT invoice_id, COUNT(*) 
FROM walmart
GROUP BY invoice_id
HAVING COUNT(*) > 1;

ALTER TABLE walmart ADD COLUMN time_of_day VARCHAR(20);

UPDATE walmart
SET time_of_day = 
    CASE
        WHEN HOUR(time) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END;

SELECT 
    SUM(total) AS total_revenue,
    SUM(quantity) AS total_quantity,
    AVG(total) AS avg_transaction_value
FROM walmart;

SELECT 
    branch,
    city,
    SUM(total) AS branch_sales,
    COUNT(invoice_id) AS total_transactions
FROM walmart
GROUP BY branch, city
ORDER BY branch_sales DESC;

SELECT 
    product_line,
    SUM(total) AS total_sales
FROM walmart
GROUP BY product_line
ORDER BY total_sales DESC
LIMIT 5;

SELECT 
    payment,
    COUNT(invoice_id) AS total_transactions,
    SUM(total) AS total_sales
FROM walmart
GROUP BY payment
ORDER BY total_sales DESC;

SELECT 
    gender,
    SUM(total) AS total_spent,
    COUNT(invoice_id) AS transactions
FROM walmart
GROUP BY gender;

SELECT 
    customer_type,
    SUM(total) AS total_sales,
    AVG(total) AS avg_bill
FROM walmart
GROUP BY customer_type;

SELECT 
    time_of_day,
    SUM(total) AS total_sales
FROM walmart
GROUP BY time_of_day
ORDER BY total_sales DESC;

SELECT 
    MONTHNAME(date) AS month,
    SUM(total) AS total_sales
FROM walmart
GROUP BY MONTH(date)
ORDER BY total_sales DESC;

SELECT*FROM WALMART;

SELECT 
    product_line,
    ROUND(AVG(rating),2) AS avg_rating
FROM walmart
GROUP BY product_line
ORDER BY avg_rating DESC;

SELECT 
    branch,
    SUM(gross_income) AS total_gross_income
FROM walmart
GROUP BY branch
ORDER BY total_gross_income DESC;

DESCRIBE walmart;

SELECT 
    MONTHNAME(date) AS month,
    SUM(total) AS total_sales,
    COUNT(invoice_id) AS transactions
FROM walmart
GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY total_sales DESC;

CREATE VIEW walmart_kpi AS
SELECT 
  SUM(total) AS total_sales,
  SUM(gross_income) AS total_profit,
  ROUND(AVG(rating),2) AS avg_rating,
  COUNT(DISTINCT invoice_id) AS total_transactions
FROM walmart;

SELECT*FROM walmart_kpi;