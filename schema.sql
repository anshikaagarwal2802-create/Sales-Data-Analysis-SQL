CREATE TABLE SaleS (
    SaleID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    SaleDate DATE,
    Quantity INT,
    Price DECIMAL(10,2),
    Country VARCHAR(30)
);
INSERT INTO SaleS (SaleID, ProductName, Category, SaleDate, Quantity, Price, Country) VALUES
(1, 'Laptop', 'Electronics', '2025-01-15', 5, 70000.00, 'India'),
(2, 'Smartphone', 'Electronics', '2025-01-17', 10, 30000.00, 'India'),
(3, 'T-shirt', 'Clothing', '2025-02-05', 20, 500.00, 'USA'),
(4, 'Laptop', 'Electronics', '2025-02-10', 3, 70000.00, 'USA'),
(5, 'Jeans', 'Clothing', '2025-03-01', 15, 1200.00, 'India');
