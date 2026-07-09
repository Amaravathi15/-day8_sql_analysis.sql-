CREATE DATABASE salesdb;

-- Create Employee table
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    City VARCHAR(50)
);

-- Insert Employee data
INSERT INTO Employee VALUES
(101, 'Rahul', 'Sales', 'Hyderabad'),
(102, 'Priya', 'Marketing', 'Chennai'),
(103, 'Amit', 'Sales', 'Delhi'),
(104, 'Sneha', 'Finance', 'Bengaluru'),
(105, 'Ravi', 'Sales', 'Mumbai');

-- Create Sales table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    EmployeeID INT,
    Product VARCHAR(50),
    Category VARCHAR(50),
    SalesAmount DECIMAL(10,2),
    Quantity INT,
    SaleDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- Insert Sales data
INSERT INTO Sales VALUES
(1, 101, 'Laptop', 'Electronics', 55000, 1, '2025-01-10'),
(2, 103, 'Mouse', 'Electronics', 1200, 3, '2025-01-15'),
(3, 101, 'Keyboard', 'Electronics', 2500, 2, '2025-02-05'),
(4, 105, 'Office Chair', 'Furniture', 7000, 2, '2025-02-20'),
(5, 102, 'Printer', 'Electronics', 12000, 1, '2025-03-01'),
(6, 105, 'Desk', 'Furniture', 15000, 1, '2025-03-10'),
(7, 103, 'Monitor', 'Electronics', 18000, 2, '2025-04-05'),
(8, 101, 'Table', 'Furniture', 10000, 1, '2025-04-18'),
(9, 104, 'Calculator', 'Office Supplies', 1500, 5, '2025-05-12'),
(10, 102, 'Scanner', 'Electronics', 8000, 1, '2025-05-25');

-- View the data
SELECT * FROM Employee;
SELECT * FROM Sales;

-- Select sepecific columns
SELECT * FROM Employee;
SELECT EmployeeName, Department
FROM Employee;

-- where Find employees in the Sales department.
SELECT *
FROM Employee
WHERE Department = 'Sales';

-- Order by
-- Sort sales from highest to lowest.
SELECT Product, SalesAmount
FROM Sales
ORDER BY SalesAmount DESC;

-- Limit
SELECT *
FROM Sales
ORDER BY SalesAmount DESC
LIMIT 5;

-- Filtering with AND, OR, IN, BETWEEN, LIKE
-- AND
SELECT *
FROM Sales
WHERE Category = 'Electronics'
AND SalesAmount > 10000;

-- OR
SELECT *
FROM Employee
WHERE Department = 'Sales'
OR Department = 'Finance';

-- IN
SELECT *
FROM Employee
WHERE Department IN ('Sales','Marketing');

-- BETWEEN
SELECT *
FROM Sales
WHERE SalesAmount BETWEEN 5000 AND 20000;

-- LIKE
SELECT *
FROM Employee
WHERE EmployeeName LIKE 'R%';

-- Aggregate functions: COUNT, SUM, AVG, MIN, MAX

-- COUNT
-- Number of sales records.
SELECT COUNT(*) AS TotalSales
FROM Sales;

-- SUM
-- Total sales amount.
SELECT SUM(SalesAmount) AS TotalRevenue
FROM Sales;

-- AVG
-- Average sales amount.
SELECT AVG(SalesAmount) AS AverageSales
FROM Sales;

-- MIN
-- Lowest sale.
SELECT MIN(SalesAmount) AS LowestSale
FROM Sales;

-- MAX
-- Highest sale.
SELECT MAX(SalesAmount) AS HighestSale
FROM Sales;

-- GROUP BY and HAVING

-- GROUP BY
-- Total sales by category.

SELECT Category,
SUM(SalesAmount) AS TotalSales
FROM Sales
GROUP BY Category;

-- HAVING
-- categories with sales above ₹20,000.

SELECT Category,
SUM(SalesAmount) AS TotalSales
FROM Sales
GROUP BY Category
HAVING SUM(SalesAmount) > 20000;

-- JOINs: INNER, LEFT, RIGHT

-- INNER JOIN
-- Show employee names with their products sold.

SELECT
e.EmployeeName,
s.Product,
s.SalesAmount
FROM Employee e
INNER JOIN Sales s
ON e.EmployeeID = s.EmployeeID;

-- LEFT JOIN
-- Show all employees, even if they have no sales.

SELECT
e.EmployeeName,
s.Product
FROM Employee e
LEFT JOIN Sales s
ON e.EmployeeID = s.EmployeeID;

-- RIGHT JOIN
-- Show all sales, including any without a matching employee.

SELECT
e.EmployeeName,
s.Product
FROM Employee e
RIGHT JOIN Sales s
ON e.EmployeeID = s.EmployeeID;

-- Subquery
-- Products with sales above the average.

SELECT Product, SalesAmount
FROM Sales
WHERE SalesAmount >
(
SELECT AVG(SalesAmount)
FROM Sales
);

-- Aliases
-- Rename table and column names.

SELECT
e.EmployeeName AS Name,
s.SalesAmount AS Revenue
FROM Employee e
JOIN Sales s
ON e.EmployeeID = s.EmployeeID;

-- CASE Statement
-- Categorize sales.
SELECT
Product,
SalesAmount,
CASE
WHEN SalesAmount >= 20000 THEN 'High'
WHEN SalesAmount >= 10000 THEN 'Medium'
ELSE 'Low'
END AS SalesCategory
FROM Sales;


-- Second Table (Required for JOIN)

CREATE TABLE CategoryInfo (
    Category VARCHAR(50) PRIMARY KEY,
    Department VARCHAR(50)
);

INSERT INTO CategoryInfo VALUES
('Furniture','Home'),
('Office Supplies','Office'),
('Technology','Electronics');

-- Business Query 1
--Which region generates the highest sales?
-- Total Sales by Region

SELECT
    Region,
    SUM(Sales) AS TotalSales
FROM [RetailSales Day8]
GROUP BY Region
ORDER BY TotalSales DESC;


-- Business Query 2
-- Total Profit by Category
-- Which category earns the highest profit?

SELECT
    Category,
    SUM(Profit) AS TotalProfit
FROM [RetailSales Day8]
GROUP BY Category
ORDER BY TotalProfit DESC;

-- Business Query 3
-- Monthly Sales Trend
--How do sales change month by month?
SELECT
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS Month,
    SUM(Sales) AS MonthlySales
FROM [RetailSales Day8]
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Year, Month;

-- Business Query 4
-- Average Discount by Segment
-- Which customer segment receives the highest average discount?

SELECT
    Segment,
    AVG(Discount) AS AvgDiscount
FROM [RetailSales Day8]
GROUP BY Segment
ORDER BY AvgDiscount DESC;

-- Business Query 5
-- Top 5 Orders by Sales
-- Which orders generated the highest revenue?

SELECT TOP 5
    OrderID,
    Sales
FROM [RetailSales Day8]
ORDER BY Sales DESC;

-- Business Query 6 (GROUP BY + HAVING)
-- Regions with Sales Greater than 10,000
-- Which regions generated more than 10,000 in sales?
SELECT
    Region,
    SUM(Sales) AS TotalSales
FROM [RetailSales Day8]
GROUP BY Region
HAVING SUM(Sales) > 10000;

-- Business Query 7 (CASE Statement)
-- Categorize Orders Based on Sales
--How can orders be classified based on sales value?


SELECT
    OrderID,
    Sales,
    CASE
        WHEN Sales >= 1000 THEN 'High Sales'
        WHEN Sales >= 500 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS SalesCategory
FROM [RetailSales Day8];

-- Business Query 8 (JOIN)
-- Sales by Department
-- Which department contributes the most sales?
SELECT
    c.Department,
    SUM(r.Sales) AS TotalSales
FROM [RetailSales Day8] r
INNER JOIN CategoryInfo c
ON r.Category = c.Category
GROUP BY c.Department
ORDER BY TotalSales DESC;

-- Business Query 9
-- Profit by Ship Mode
-- Which shipping mode is the most profitable?
SELECT
    ShipMode,
    SUM(Profit) AS TotalProfit
FROM [RetailSales Day8]
GROUP BY ShipMode
ORDER BY TotalProfit DESC;

-- Business Query 10
-- Average Sales per Category
-- Which category has the highest average order value?
SELECT
    Category,
    AVG(Sales) AS AverageSales
FROM [RetailSales Day8]
GROUP BY Category
ORDER BY AverageSales DESC;

-- Supporting Exercise 1 (SELECT + WHERE)
SELECT
    OrderID,
    Sales,
    Profit
FROM [RetailSales Day8]
WHERE Profit > 100;

-- Exercise 2 (ORDER BY + TOP)
SELECT TOP 5 *
FROM [RetailSales Day8]
ORDER BY Profit DESC;

-- Exercise 3 (WHERE with BETWEEN)
SELECT *
FROM [RetailSales Day8]
WHERE Sales BETWEEN 500 AND 1000;

-- Exercise 4 (LIKE)
SELECT *
FROM [RetailSales Day8]
WHERE Region LIKE 'W%';

-- summary of insights discovered from your queries
--The West region generated the highest total sales.
--Technology was the most profitable category.
--Sales peaked during specific months, indicating seasonal demand.
--The Consumer segment received the highest average discounts.
--A small number of orders contributed significantly to overall revenue.
--Only selected regions exceeded the sales threshold of 10,000, showing uneven regional performance.
--High-value orders (Sales ≥ 1000) represented a smaller portion of transactions but contributed significantly to revenue.
--The Electronics department generated the highest sales after joining with the category lookup table.
--Standard Class shipping produced the highest overall profit.
--The category with the highest average sales value indicates where premium products or larger purchases are concentrated.



