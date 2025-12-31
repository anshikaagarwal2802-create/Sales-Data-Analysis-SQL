
--Month-wise Total Sales Analysis 
SELECT 
    DATE_FORMAT(SaleDate, '%Y-%m') AS month,
    COUNT(SaleId) AS total_orders,
    SUM(Quantity) AS total_quantity_sold,
    SUM(Price) AS total_sales
FROM SaleS
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m')
ORDER BY month;
--tried some variation
SELECT *
FROM SaleS
WHERE MONTH(SaleDate) = 1 AND YEAR(SaleDate) = 2025;
--Top Selling Product Analysis
SELECT 
    ProductName,
    SUM(Quantity) AS total_quantity_sold
FROM SaleS
GROUP BY ProductName
ORDER BY total_quantity_sold DESC;
--Top product by REVENUE
SELECT 
    ProductName,
    SUM(Quantity*price) AS total_revenue
FROM SaleS
GROUP BY ProductName
ORDER BY total_revenue DESC;
--Top 1 Product
SELECT 
    SaleId,
    SUM(Quantity) AS total_quantity_sold
FROM SaleS
GROUP BY SaleId
ORDER BY total_quantity_sold DESC
limit 1
;

--top product on basis of revenue
SELECT 
    SaleId,ProductName,
    SUM(Quantity*Price) AS revenue
FROM SaleS
GROUP BY SaleId
ORDER BY revenue DESC
LIMIT 1;


