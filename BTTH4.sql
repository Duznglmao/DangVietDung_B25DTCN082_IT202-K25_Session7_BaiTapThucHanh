DROP DATABASE IF EXISTS BTTH4;
CREATE DATABASE BTTH4;
USE BTTH4;

CREATE TABLE Customers (
    ID INT PRIMARY KEY,
    Name VARCHAR(100)
);

CREATE TABLE Orders (
    ID INT PRIMARY KEY,
    TotalAmount DECIMAL(10,2),
    CustomerId INT
);

INSERT INTO Customers (ID, Name)
VALUES
    (1, 'Nguyen Van Minh'),
    (2, 'Tran Thi Ha');

INSERT INTO Orders (ID, TotalAmount, CustomerId)
VALUES
    (101, 500, 1),
    (102, 300, 1),
    (103, 200, NULL);

SELECT CustomerId
FROM Orders
WHERE CustomerId IS NOT NULL;

SELECT *
FROM (
    SELECT customer_id, SUM(total_amount) AS total_spent
    FROM Orders
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
) AS OrderSummary;

SELECT c.Name, o.TotalAmount
FROM Customers c
INNER JOIN Orders o
ON c.ID = o.CustomerId;